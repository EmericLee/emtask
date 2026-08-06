import '../../core/utils/app_logger.dart';
import '../../domain/entities/calendar.dart';
import '../../domain/repositories/sync_repository.dart';
import '../datasources/caldav/caldav_client.dart';
import '../datasources/caldav/caldav_exceptions.dart';
import '../datasources/caldav/caldav_models.dart';
import '../datasources/caldav/ical_serializer.dart';
import '../database/app_database.dart';
import 'calendar_repository_impl.dart';
import 'task_repository_impl.dart';

class SyncRepositoryImpl implements SyncRepository {
  SyncRepositoryImpl({
    required AppDatabase db,
    required CalDavClient client,
  })  : _db = db,
        _client = client,
        _tasks = TaskRepositoryImpl(db),
        _calendars = CalendarRepositoryImpl(db: db, client: client);

  final AppDatabase _db;
  final CalDavClient _client;
  final TaskRepositoryImpl _tasks;
  final CalendarRepositoryImpl _calendars;

  static const String _tag = 'Sync';

  @override
  Future<SyncResult> fullSync({bool allDayDates = false}) async {
    final pushResult = await push(allDayDates: allDayDates);
    if (pushResult.error != null) {
      AppLogger.instance.e(_tag, 'push 失败，中止全量同步（不执行 pull）');
      return SyncResult(
        uploaded: pushResult.uploaded,
        deleted: pushResult.deleted,
        error: pushResult.error,
        finishedAt: DateTime.now().toUtc(),
      );
    }
    // 直接全量拉取，不经过 sync-collection 增量逻辑
    return _pullInternal(forceFullPull: true);
  }

  @override
  Future<SyncResult> sync({bool allDayDates = false}) async {
    try {
      final pushResult = await push(allDayDates: allDayDates);
      // push 失败时停止同步，继续 pull 会用远端数据覆盖本地修改
      if (pushResult.error != null) {
        AppLogger.instance.e(_tag, 'push 失败，中止同步（不执行 pull）');
        return SyncResult(
          uploaded: pushResult.uploaded,
          deleted: pushResult.deleted,
          error: pushResult.error,
          finishedAt: DateTime.now().toUtc(),
        );
      }
      final pullResult = await pull();
      return SyncResult(
        uploaded: pushResult.uploaded,
        downloaded: pullResult.downloaded,
        updated: pullResult.updated,
        deleted: pullResult.deleted + pushResult.deleted,
        conflicts: 0,
        finishedAt: DateTime.now().toUtc(),
      );
    } catch (e, s) {
      AppLogger.instance.e(_tag, '完整同步异常', error: e, stackTrace: s);
      return SyncResult(
        error: e,
        finishedAt: DateTime.now().toUtc(),
      );
    }
  }

  @override
  Future<SyncResult> push({bool allDayDates = false}) async {
    var uploaded = 0;
    var deleted = 0;
    try {
      // 上传 dirty 任务
      final dirty = await _tasks.getDirty();
      AppLogger.instance.i(_tag, '待上传(dirty)任务: ${dirty.length}');
      for (final task in dirty) {
        final cal = await _calendars.getByUrl(task.calendarUrl);
        if (cal == null) {
          AppLogger.instance.w(_tag, '跳过任务 uid=${task.uid}：找不到日历 ${task.calendarUrl}');
          continue;
        }

        final ical = IcalSerializer.serialize(task, allDayDates: allDayDates);
        // 优先使用已存储的 href（来自上次同步），没有时才按 uid 计算
        final taskHref = task.href ?? _taskHref(cal.url, task.uid);

        if (task.etag == null) {
          AppLogger.instance.d(_tag, '新建任务: $taskHref');
          try {
            final etag = await _client.createTask(
              taskHref: taskHref,
              icalData: ical,
            );
            await _tasks.markSynced(task, etag: etag, href: taskHref);
          } on CalDavException catch (e) {
            // 400 "uid already exists"：任务在远端已存在但 href 不同，
            // 查找正确的 href 并更新
            if (e.statusCode == 400 &&
                (e.responseBody ?? '').contains('already exists')) {
              AppLogger.instance.w(_tag,
                  'UID已存在(400)，查找正确href: ${task.uid}');
              final etag = await _findAndUpdateRemote(
                cal.url, task.uid, ical, taskHref,
              );
              await _tasks.markSynced(task, etag: etag.value, href: etag.href);
            } else {
              rethrow;
            }
          }
        } else {
          AppLogger.instance.d(_tag, '更新任务: $taskHref');
          try {
            final etag = await _client.updateTask(
              taskHref: taskHref,
              icalData: ical,
              etag: task.etag!,
            );
            await _tasks.markSynced(task, etag: etag, href: taskHref);
          } on CalDavException catch (e) {
            if (e.statusCode == 412) {
              // 412：远端资源在此 href 不存在，可能 href 已变更或资源被删除
              AppLogger.instance.w(_tag,
                  '远端资源不存在(412)，查找正确href: ${task.uid}');
              final etag = await _findAndUpdateRemote(
                cal.url, task.uid, ical, taskHref,
              );
              await _tasks.markSynced(task, etag: etag.value, href: etag.href);
            } else {
              rethrow;
            }
          }
        }
        uploaded++;
      }

      // 删除 deleted 任务
      final deletedTasks = await _tasks.getDeleted();
      AppLogger.instance.i(_tag, '待删除任务: ${deletedTasks.length}');
      for (final task in deletedTasks) {
        if (task.href != null && task.etag != null) {
          try {
            await _client.deleteTask(
              taskHref: task.href!,
              etag: task.etag,
            );
          } on CalDavException catch (e) {
            // 404 视为远端已删除，仍清理本地
            if (e.statusCode != 404) rethrow;
            AppLogger.instance.w(_tag, '远端已不存在: ${task.href}');
          }
        }
        await _db.hardDeleteTask(task.localId);
        deleted++;
      }

      // 注意：此处不主动刷新日历的 syncToken。
      // sync-collection 响应中的 resources 包含自旧 token 以来的所有变化
      // （含其他客户端的修改），若只取新 token 而丢弃 resources 会造成丢更新。
      // token 的更新交给随后的 pull 自然完成：
      // - pull 用旧 token 请求，服务器返回 [自己刚 push 的 + 别人修改的] + 新 token
      // - 自己刚 push 的任务会被 upsertTaskFromRemote 的 etag 短路跳过
      // - 别人修改的任务被正常 upsert，不丢更新
      AppLogger.instance.i(_tag, 'push 完成: ↑$uploaded 上传 ✗$deleted 删除');
      return SyncResult(
        uploaded: uploaded,
        deleted: deleted,
        finishedAt: DateTime.now().toUtc(),
      );
    } catch (e, s) {
      AppLogger.instance.e(_tag, 'push 异常', error: e, stackTrace: s);
      return SyncResult(
        uploaded: uploaded,
        deleted: deleted,
        error: e,
        finishedAt: DateTime.now().toUtc(),
      );
    }
  }

  @override
  Future<SyncResult> pull() => _pullInternal(forceFullPull: false);

  Future<SyncResult> _pullInternal({required bool forceFullPull}) async {
    final pullMode = forceFullPull ? '强制全量' : '增量优先';
    AppLogger.instance.i(_tag, 'pull 模式: $pullMode');
    var downloaded = 0;
    var updated = 0;
    var deleted = 0;
    var fullPullCount = 0;
    var incrementalCount = 0;
    var fallbackCount = 0;
    try {
      final remoteCalendars = await _calendars.refreshFromRemote();
      AppLogger.instance.i(_tag, '本地日历数: ${remoteCalendars.length}');

      for (final cal in remoteCalendars) {
        if (!cal.syncEnabled) {
          AppLogger.instance.d(_tag, '跳过日历(未启用同步): ${cal.displayName}');
          continue;
        }
        if (!cal.supportsTasks) {
          AppLogger.instance.d(_tag, '跳过日历(不支持VTODO): ${cal.displayName}');
          continue;
        }

        if (forceFullPull) {
          AppLogger.instance.i(_tag, '全量拉取日历: ${cal.displayName}');
          final counts = await _fullPullCalendar(cal);
          downloaded += counts.downloaded;
          deleted += counts.deleted;
          updated++;
          fullPullCount++;
          continue;
        }

        // ctag 预检：远端 ctag 与本地相同则跳过 sync-collection，减少不必要的请求
        // ctag 是 calendarserver 扩展，当日历内容变化时即改变，可作为低成本的变更检测
        String? remoteCtag;
        try {
          final info = await _client.getCalendarProperties(cal.url);
          remoteCtag = info?.ctag;
        } catch (e) {
          AppLogger.instance
              .d(_tag, '获取 ctag 失败 [${cal.displayName}]，跳过预检: $e');
        }
        if (remoteCtag != null &&
            cal.ctag != null &&
            remoteCtag == cal.ctag) {
          AppLogger.instance
              .d(_tag, 'ctag 未变化，跳过 [${cal.displayName}]');
          updated++;
          incrementalCount++;
          continue;
        }

        try {
          final result = await _client.syncCollection(
            calendarHref: cal.url,
            syncToken: cal.syncToken,
          );
          AppLogger.instance.i(_tag,
              '增量拉取 [${cal.displayName}]: ↑${result.resources.length} ✗${result.deletedHrefs.length}');

          for (final r in result.resources) {
            if (await _processRemoteResource(r, cal.url)) {
              downloaded++;
            }
          }

          for (final href in result.deletedHrefs) {
            await _db.hardDeleteByHref(href);
            deleted++;
          }

          // sync-collection 成功后同时更新 ctag 和 syncToken，
          // 下次 pull 即可依赖 ctag 预检跳过无变更的日历
          await _calendars.update(cal.copyWith(
            ctag: remoteCtag,
            syncToken: result.syncToken,
          ));
          updated++;
          incrementalCount++;
        } on CalDavException catch (e) {
          AppLogger.instance.w(_tag,
              '增量拉取失败，回退全量 [${cal.displayName}]: $e');
          final counts = await _fullPullCalendar(cal);
          downloaded += counts.downloaded;
          deleted += counts.deleted;
          updated++;
          fallbackCount++;
        }
      }

      final modeSummary = [
        if (incrementalCount > 0) '增量$incrementalCount',
        if (fullPullCount > 0) '全量$fullPullCount',
        if (fallbackCount > 0) '回退全量$fallbackCount',
      ].join('+');
      AppLogger.instance.i(_tag,
          'pull 完成: ↓$downloaded 下载 ~$updated 日历 ✗$deleted 删除 (模式:$modeSummary)');
      return SyncResult(
        downloaded: downloaded,
        updated: updated,
        deleted: deleted,
        finishedAt: DateTime.now().toUtc(),
      );
    } catch (e, s) {
      AppLogger.instance.e(_tag, 'pull 异常', error: e, stackTrace: s);
      return SyncResult(
        downloaded: downloaded,
        updated: updated,
        deleted: deleted,
        error: e,
        finishedAt: DateTime.now().toUtc(),
      );
    }
  }

  /// 全量拉取回退方案：下载日历下所有 VTODO，对比本地 href 删除远端已不存在的。
  ///
  /// 用于 sync-collection 不可用或 token 失效时。同时刷新 ctag 和 syncToken。
  Future<({int downloaded, int deleted})> _fullPullCalendar(
    Calendar cal,
  ) async {
    var downloaded = 0;
    var deleted = 0;

    final remoteTasks = await _client.listVTodos(cal.url);
    AppLogger.instance.i(_tag, '全量拉取 ${cal.displayName}: ${remoteTasks.length} 个 VTODO');

    final remoteHrefs = <String>{};
    for (final r in remoteTasks) {
      remoteHrefs.add(r.href);
      if (await _processRemoteResource(r, cal.url)) {
        downloaded++;
      }
    }

    // 删除远端已不存在的本地任务
    final localTasks = await _db.getAllTasks(calendarUrl: cal.url);
    for (final local in localTasks) {
      if (local.href != null && !remoteHrefs.contains(local.href!)) {
        await _db.hardDeleteTask(local.localId);
        deleted++;
      }
    }

    // 刷新 ctag 和 syncToken
    try {
      final info = await _client.getCalendarProperties(cal.url);
      if (info != null) {
        await _calendars.update(cal.copyWith(
          ctag: info.ctag,
          syncToken: info.syncToken,
        ));
      }
    } catch (e) {
      AppLogger.instance.w(_tag, '获取日历属性失败: ${cal.url}  $e');
    }

    return (downloaded: downloaded, deleted: deleted);
  }

  /// 处理单个远端资源：解析 iCal 数据并 upsert 到本地。
  /// 若 icalData 为 null（部分服务器在 sync-collection/calendar-query 响应中
  /// 不返回 calendar-data），则通过 GET 请求补取任务数据。
  /// 返回是否成功处理。
  Future<bool> _processRemoteResource(
    DavTaskResource r,
    String calendarUrl,
  ) async {
    var icalData = r.icalData;
    if (icalData == null || icalData.isEmpty) {
      try {
        final fetched = await _client.getTask(r.href);
        icalData = fetched.icalData;
      } catch (e) {
        AppLogger.instance.w(_tag, 'GET 补取失败: ${r.href}  $e');
        return false;
      }
    }
    if (icalData == null || icalData.isEmpty) return false;

    // sync-collection 会返回日历下所有变更资源（含 VEVENT），
    // 非 VTODO 资源静默跳过，不作为解析错误处理。
    if (!icalData.contains('BEGIN:VTODO')) {
      AppLogger.instance.d(_tag, '跳过非 VTODO 资源: ${r.href}');
      return false;
    }

    final task = IcalSerializer.parseVTodo(
      icalData,
      calendarUrl: calendarUrl,
      href: r.href,
      etag: r.etag,
    );
    if (task == null) {
      AppLogger.instance.w(_tag, '解析失败: ${r.href}');
      return false;
    }
    await _db.upsertTaskFromRemote(task);
    return true;
  }

  /// 任务资源的 HREF：`<calendarUrl>/<uid>.ics`
  static String _taskHref(String calendarUrl, String uid) {
    final base = calendarUrl.endsWith('/')
        ? calendarUrl
        : '$calendarUrl/';
    return '$base$uid.ics';
  }

  /// 在远端日历中按 UID 查找任务，找到则更新，找不到则新建。
  ///
  /// 用于 412/400 错误恢复：远端资源 href 可能与本地不一致。
  /// 返回新的 etag 和实际使用的 href。
  Future<({String value, String href})> _findAndUpdateRemote(
    String calendarUrl,
    String uid,
    String icalData,
    String fallbackHref,
  ) async {
    // 列出日历下所有 VTODO，按 UID 匹配
    final remoteTasks = await _client.listVTodos(calendarUrl);
    DavTaskResource? match;
    for (final r in remoteTasks) {
      if (r.icalData == null) continue;
      // 在 iCalendar 数据中搜索 UID 行
      if (r.icalData!.contains('UID:$uid')) {
        match = r;
        break;
      }
    }

    if (match != null) {
      AppLogger.instance.i(_tag, '找到远端任务，更新: ${match.href}');
      final etag = await _client.updateTask(
        taskHref: match.href,
        icalData: icalData,
        etag: match.etag ?? '*',
      );
      return (value: etag, href: match.href);
    } else {
      // 远端确实不存在，新建
      AppLogger.instance.i(_tag, '远端未找到，新建: $fallbackHref');
      final etag = await _client.createTask(
        taskHref: fallbackHref,
        icalData: icalData,
      );
      return (value: etag, href: fallbackHref);
    }
  }
}
