// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get appTitle => 'EM Task';

  @override
  String get common_followSystem => '跟随系统';

  @override
  String get nav_tasks => '任务';

  @override
  String get nav_calendars => '日历';

  @override
  String get nav_sync => '同步';

  @override
  String get nav_settings => '设置';

  @override
  String get theme_sky => '天空蓝';

  @override
  String get theme_meadow => '草地绿';

  @override
  String get theme_blossom => '桃花粉';

  @override
  String get theme_forest => '森林绿';

  @override
  String get theme_ocean => '海洋蓝';

  @override
  String get theme_rose => '玫红';

  @override
  String get theme_slate => '石板灰';

  @override
  String get theme_midnight => '夜色';

  @override
  String get theme_cosmos => '深空';

  @override
  String get theme_amethyst => '暗夜紫';

  @override
  String get theme_obsidian => '黑曜';

  @override
  String get settings_title => '设置';

  @override
  String get settings_appearance => '外观';

  @override
  String get settings_mode => '模式';

  @override
  String get settings_darkPresetFixed => '当前为深色风格配色，固定深色模式';

  @override
  String get settings_lightPresetFixed => '当前为浅色风格配色，固定浅色模式';

  @override
  String get settings_light => '浅色';

  @override
  String get settings_dark => '深色';

  @override
  String get settings_colorScheme => '配色';

  @override
  String get settings_language => '语言';

  @override
  String get settings_taskList => '任务列表';

  @override
  String get settings_filterOrphan => '过滤孤儿任务';

  @override
  String get settings_orphanTree => '树状';

  @override
  String get settings_orphanPrefix => '前缀';

  @override
  String get settings_orphanTreeDesc => '树状：向上追溯父任务链，保持完整树状结构。';

  @override
  String get settings_orphanPrefixDesc => '前缀：孤儿任务提升为根，标题前显示父路径前缀。';

  @override
  String get settings_showTimeInDate => '日期字段显示时间';

  @override
  String get settings_showTimeInDateDesc => '关闭时仅显示日期，开启后日期选择器可设置时分';

  @override
  String get settings_about => '关于';

  @override
  String settings_aboutPlatform(String platform) {
    return 'EM Task · 平台：$platform';
  }

  @override
  String settings_version(String version) {
    return '版本：$version';
  }

  @override
  String get common_all => '全部';

  @override
  String get common_delete => '删除';

  @override
  String get common_loadFailed => '加载失败';

  @override
  String get tasks_pageTitle => '任务';

  @override
  String get tasks_emptyTitle => '暂无任务';

  @override
  String get tasks_emptyMessage => '暂没有待办任务';

  @override
  String get tasks_newTask => '新任务';

  @override
  String get tasks_viewMode => '视图模式';

  @override
  String get tasks_viewImportant => '重要';

  @override
  String get tasks_viewCurrent => '当前';

  @override
  String get tasks_viewAll => '全部';

  @override
  String get tasks_viewCompleted => '完成';

  @override
  String get tasks_sortMode => '排序方式';

  @override
  String get tasks_sortManual => '手动';

  @override
  String get tasks_sortAlphabetical => '字母';

  @override
  String get tasks_sortDueDate => '截止时间';

  @override
  String get tasks_sortEdited => '编辑时间';

  @override
  String get tasks_moreOptions => '更多选项';

  @override
  String get tasks_showExtendedAttr => '显示扩展属性';

  @override
  String get tasks_currentViewRange => '当前视图时间范围…';

  @override
  String get tasks_showCompletedRange => '显示完成的任务…';

  @override
  String get tasks_moreActions => '更多操作';

  @override
  String get tasks_addSubtask => '添加子任务';

  @override
  String get tasks_expand => '展开';

  @override
  String get tasks_collapse => '折叠';

  @override
  String get tasks_createInCalendar => '在此清单创建任务';

  @override
  String get tasks_setDefaultCalendarFirst => '请先在日历页面设置默认日历';

  @override
  String get tasks_noAvailableCalendar => '无可用日历';

  @override
  String tasks_quickAddHint(String calendar) {
    return '快速添加任务到「$calendar」…';
  }

  @override
  String get tasks_filterByCalendar => '按清单过滤';

  @override
  String get tasks_calendarLabel => '清单';

  @override
  String get tasks_allCalendars => '全部清单';

  @override
  String get tasks_filterByTag => '按标签过滤';

  @override
  String get tasks_tagLabel => '标签';

  @override
  String tasks_dueWithin(String range) {
    return '截止 $range 内';
  }

  @override
  String get tasks_range1day => '1 天';

  @override
  String get tasks_range3days => '3 天';

  @override
  String get tasks_range7days => '7 天';

  @override
  String get tasks_range1week => '1 周';

  @override
  String get tasks_range1month => '1 月';

  @override
  String get tasks_range3months => '3 月';

  @override
  String get tasks_range1year => '1 年';

  @override
  String get tasks_rangeCurrentYear => '当年';

  @override
  String tasks_rangeNdays(int count) {
    return '$count 天';
  }

  @override
  String get tasks_completedRangeOff => '不显示';

  @override
  String tasks_remoteCreated(String time) {
    return '远端创建 $time';
  }

  @override
  String tasks_remoteModified(String time) {
    return '远端修改 $time';
  }

  @override
  String tasks_localModified(String time) {
    return '本地修改 $time';
  }

  @override
  String get tasks_pendingSync => '待同步';

  @override
  String get tasks_synced => '已同步';

  @override
  String tasks_priorityWithLabel(String priority) {
    return '优先级：$priority';
  }

  @override
  String tasks_deleteFailed(String error) {
    return '删除失败：$error';
  }

  @override
  String tasks_updateFailed(String error) {
    return '更新失败：$error';
  }

  @override
  String get sync_title => '同步';

  @override
  String sync_withPending(int count) {
    return '同步（$count 项待同步）';
  }

  @override
  String sync_failed(String error) {
    return '同步失败：$error';
  }

  @override
  String get sync_completedNoChange => '同步完成，无变更';

  @override
  String sync_completed(String details) {
    return '同步完成 $details';
  }

  @override
  String get pdf_noPrintableTasks => '没有可打印的任务';

  @override
  String get pdf_generating => '正在生成 PDF...';

  @override
  String pdf_fileName(String date) {
    return '任务清单_$date.pdf';
  }

  @override
  String get pdf_saveDialogTitle => '保存 PDF 文件';

  @override
  String pdf_saved(String path) {
    return '已保存：$path';
  }

  @override
  String get pdf_open => '打开';

  @override
  String get pdf_export => '导出 PDF 文件';

  @override
  String pdf_generationFailed(String error) {
    return '生成 PDF 失败：$error';
  }

  @override
  String get status_needsAction => '需要操作';

  @override
  String get status_inProcess => '进行中';

  @override
  String get status_completed => '已完成';

  @override
  String get status_cancelled => '已取消';

  @override
  String get priority_none => '无';

  @override
  String get priority_high => '高';

  @override
  String get priority_medium => '中';

  @override
  String get priority_low => '低';

  @override
  String get common_cancel => '取消';

  @override
  String get common_confirm => '确定';

  @override
  String get common_yes => '是';

  @override
  String get common_no => '否';

  @override
  String get taskDetail_deleteTitle => '删除任务';

  @override
  String taskDetail_deleteConfirm(String summary) {
    return '确定要删除「$summary」吗？';
  }

  @override
  String get taskDetail_newTask => '新建任务';

  @override
  String get taskDetail_title => '任务详情';

  @override
  String get taskDetail_notFound => '任务不存在';

  @override
  String get taskDetail_close => '关闭';

  @override
  String get taskDetail_titleLabel => '标题';

  @override
  String get taskDetail_priorityLabel => '优先级';

  @override
  String get taskDetail_statusLabel => '状态';

  @override
  String get taskDetail_startLabel => '开始时间';

  @override
  String get taskDetail_dueLabel => '截止时间';

  @override
  String get taskDetail_completedLabel => '完成时间';

  @override
  String get taskDetail_calendarLabel => '所属清单';

  @override
  String get taskDetail_notSet => '未设置';

  @override
  String get taskDetail_time => '时间';

  @override
  String get taskDetail_clear => '清除';

  @override
  String get taskDetail_progress => '完成进度';

  @override
  String get taskDetail_notStarted => '未开始';

  @override
  String get taskDetail_descriptionLabel => '描述';

  @override
  String get taskDetail_save => '保存';

  @override
  String get taskDetail_addDescription => '点击添加描述';

  @override
  String get taskDetail_tagHint => '输入或选择标签';

  @override
  String get taskDetail_syncInfo => '同步信息';

  @override
  String get taskDetail_createdLabel => '创建时间';

  @override
  String get taskDetail_modifiedLabel => '最后修改';

  @override
  String get taskDetail_pendingLabel => '待同步';

  @override
  String get taskDetail_enterTitle => '请输入任务标题';

  @override
  String get taskDetail_configureAccount => '请先在设置中配置 CalDAV 账户';

  @override
  String get taskDetail_selectStatus => '选择状态';

  @override
  String get taskDetail_selectPriority => '选择优先级';

  @override
  String get taskDetail_tagsLabel => '标签（用逗号分隔）';

  @override
  String get taskDetail_createButton => '创建任务';

  @override
  String get taskDetail_invalidId => '无效的任务 ID';

  @override
  String get calendars_title => '日历';

  @override
  String get calendars_refreshed => '已从远端刷新日历列表';

  @override
  String calendars_refreshFailed(String error) {
    return '刷新失败：$error';
  }

  @override
  String calendars_loadFailed(String error) {
    return '加载失败：$error';
  }

  @override
  String get calendars_emptyTitle => '尚未配置日历';

  @override
  String get calendars_emptyMessage => '请先在「设置」中配置 CalDAV 账户';

  @override
  String calendars_taskCount(int count) {
    return '$count 任务';
  }

  @override
  String get calendars_setDefault => '设为默认';

  @override
  String get calendars_default => '默认';

  @override
  String calendars_setDefaultDone(String name) {
    return '已将「$name」设为默认日历';
  }

  @override
  String get syncPage_accountSaved => '已保存账户配置';

  @override
  String syncPage_saveFailed(String error) {
    return '保存失败：$error';
  }

  @override
  String get syncPage_log => '日志';

  @override
  String get syncPage_caldavAccount => 'CalDAV 账户';

  @override
  String get syncPage_syncStatus => '同步状态';

  @override
  String get syncPage_syncing => '同步中…';

  @override
  String get syncPage_syncReady => '同步就绪';

  @override
  String get syncPage_pendingUpload => '待上传';

  @override
  String get syncPage_lastUpload => '上次上传';

  @override
  String get syncPage_lastDownload => '上次下载';

  @override
  String get syncPage_lastDelete => '上次删除';

  @override
  String syncPage_error(String error) {
    return '错误：$error';
  }

  @override
  String get syncPage_syncNow => '立即同步';

  @override
  String get syncPage_fullSync => '全量同步';

  @override
  String get syncPage_pushOnly => '仅上传';

  @override
  String get syncPage_pullOnly => '仅下载';

  @override
  String get syncPage_connectionTest => '连接测试';

  @override
  String get syncPage_nextcloudTest => 'Nextcloud 连接测试';

  @override
  String get syncPage_testHint => '点击下方按钮测试与 Nextcloud 的连接。';

  @override
  String get syncPage_runTest => '运行测试';

  @override
  String get syncPage_syncSettings => '同步设置';

  @override
  String get syncPage_editAccount => '编辑账户';

  @override
  String get syncPage_serverUrl => '服务器地址';

  @override
  String get syncPage_username => '用户名';

  @override
  String get syncPage_appPassword => '应用密码';

  @override
  String get syncPage_appPasswordHint => 'Nextcloud：在「安全」设置中生成应用密码';

  @override
  String get syncPage_displayName => '显示名称（可选）';

  @override
  String get syncPage_trustSelfSigned => '信任自签名证书';

  @override
  String get syncPage_trustSelfSignedDesc => '内网 / UOS 本地部署常用';

  @override
  String get syncPage_save => '保存';

  @override
  String get syncPage_testStep1 => '1. 基础连通 (GET /status.php)';

  @override
  String get syncPage_testStep2 => '2. 列出日历 (PROPFIND)';

  @override
  String get syncPage_testStep3 => '3. 查询 VTODO (REPORT)';

  @override
  String get syncPage_testPassed => '测试通过';

  @override
  String get syncPage_testFailed => '测试失败';

  @override
  String syncPage_testStep1Ok(int statusCode) {
    return '成功（HTTP $statusCode）';
  }

  @override
  String syncPage_testStep2Ok(int count) {
    return '成功：共 $count 个日历（含 VTODO 支持）';
  }

  @override
  String syncPage_testStep3Ok(int count) {
    return '成功：共 $count 个 VTODO';
  }

  @override
  String get syncPage_testStep3Skipped => '跳过（无支持 VTODO 的日历）';

  @override
  String syncPage_testStepFail(String error) {
    return '失败：$error';
  }

  @override
  String get syncPage_syncInterval => '同步检查间隔';

  @override
  String get syncPage_interval5min => '5 分钟';

  @override
  String get syncPage_interval10min => '10 分钟';

  @override
  String get syncPage_interval15min => '15 分钟';

  @override
  String get syncPage_interval30min => '30 分钟';

  @override
  String get syncPage_intervalDesc =>
      'dirty 任务 10 秒后自动上传；上传后 5 分钟未拉取则拉取；超过此处设置的间隔未拉取则强制拉取。';

  @override
  String syncPage_logCount(int count) {
    return '日志 ($count)';
  }

  @override
  String get syncPage_close => '关闭';

  @override
  String get syncPage_autoScroll => '自动滚动';

  @override
  String get syncPage_clearLog => '清空日志';

  @override
  String get syncPage_noLogs => '暂无日志';

  @override
  String get syncPage_noAccount => '未配置账户，请先在「设置」中填写并保存。';

  @override
  String get syncPage_testConnection => '测试连接';

  @override
  String get syncPage_forgetAccount => '遗忘账号';

  @override
  String get syncPage_forgetAccountConfirm =>
      '确定要清除所有账号信息和配置吗？此操作不可恢复，将恢复到初始状态。';

  @override
  String get syncPage_forgetAccountDone => '已清除所有账号信息';

  @override
  String syncPage_forgetAccountFailed(String error) {
    return '清除失败：$error';
  }

  @override
  String get pdf_currentList => '当前任务清单';

  @override
  String pdf_generatedAt(String time) {
    return '生成时间：$time';
  }

  @override
  String pdf_taskCount(int count) {
    return '任务总数：$count';
  }

  @override
  String pdf_headerTitle(String time) {
    return '当前任务清单  ·  $time';
  }
}

/// The translations for Chinese, as used in Taiwan (`zh_TW`).
class AppLocalizationsZhTw extends AppLocalizationsZh {
  AppLocalizationsZhTw() : super('zh_TW');

  @override
  String get appTitle => 'EM Task';

  @override
  String get common_followSystem => '跟隨系統';

  @override
  String get nav_tasks => '任務';

  @override
  String get nav_calendars => '日曆';

  @override
  String get nav_sync => '同步';

  @override
  String get nav_settings => '設定';

  @override
  String get theme_sky => '天空藍';

  @override
  String get theme_meadow => '草地綠';

  @override
  String get theme_blossom => '桃花粉';

  @override
  String get theme_forest => '森林綠';

  @override
  String get theme_ocean => '海洋藍';

  @override
  String get theme_rose => '玫紅';

  @override
  String get theme_slate => '石板灰';

  @override
  String get theme_midnight => '夜色';

  @override
  String get theme_cosmos => '深空';

  @override
  String get theme_amethyst => '暗夜紫';

  @override
  String get theme_obsidian => '黑曜';

  @override
  String get settings_title => '設定';

  @override
  String get settings_appearance => '外觀';

  @override
  String get settings_mode => '模式';

  @override
  String get settings_darkPresetFixed => '目前為深色風格配色，固定深色模式';

  @override
  String get settings_lightPresetFixed => '目前為淺色風格配色，固定淺色模式';

  @override
  String get settings_light => '淺色';

  @override
  String get settings_dark => '深色';

  @override
  String get settings_colorScheme => '配色';

  @override
  String get settings_language => '語言';

  @override
  String get settings_taskList => '任務列表';

  @override
  String get settings_filterOrphan => '過濾孤兒任務';

  @override
  String get settings_orphanTree => '樹狀';

  @override
  String get settings_orphanPrefix => '前綴';

  @override
  String get settings_orphanTreeDesc => '樹狀：向上追溯父任務鏈，保持完整樹狀結構。';

  @override
  String get settings_orphanPrefixDesc => '前綴：孤兒任務提升為根，標題前顯示父路徑前綴。';

  @override
  String get settings_showTimeInDate => '日期欄位顯示時間';

  @override
  String get settings_showTimeInDateDesc => '關閉時僅顯示日期，開啟後日期選擇器可設定時分';

  @override
  String get settings_about => '關於';

  @override
  String settings_aboutPlatform(String platform) {
    return 'EM Task · 平台：$platform';
  }

  @override
  String settings_version(String version) {
    return '版本：$version';
  }

  @override
  String get common_all => '全部';

  @override
  String get common_delete => '刪除';

  @override
  String get common_loadFailed => '載入失敗';

  @override
  String get tasks_pageTitle => '任務';

  @override
  String get tasks_emptyTitle => '暫無任務';

  @override
  String get tasks_emptyMessage => '暫沒有待辦任務';

  @override
  String get tasks_newTask => '新任務';

  @override
  String get tasks_viewMode => '視圖模式';

  @override
  String get tasks_viewImportant => '重要';

  @override
  String get tasks_viewCurrent => '當前';

  @override
  String get tasks_viewAll => '全部';

  @override
  String get tasks_viewCompleted => '完成';

  @override
  String get tasks_sortMode => '排序方式';

  @override
  String get tasks_sortManual => '手動';

  @override
  String get tasks_sortAlphabetical => '字母';

  @override
  String get tasks_sortDueDate => '截止時間';

  @override
  String get tasks_sortEdited => '編輯時間';

  @override
  String get tasks_moreOptions => '更多選項';

  @override
  String get tasks_showExtendedAttr => '顯示擴展屬性';

  @override
  String get tasks_currentViewRange => '當前視圖時間範圍…';

  @override
  String get tasks_showCompletedRange => '顯示完成的任務…';

  @override
  String get tasks_moreActions => '更多操作';

  @override
  String get tasks_addSubtask => '添加子任務';

  @override
  String get tasks_expand => '展開';

  @override
  String get tasks_collapse => '折疊';

  @override
  String get tasks_createInCalendar => '在此清單創建任務';

  @override
  String get tasks_setDefaultCalendarFirst => '請先在日曆頁面設定預設日曆';

  @override
  String get tasks_noAvailableCalendar => '無可用日曆';

  @override
  String tasks_quickAddHint(String calendar) {
    return '快速添加任務到「$calendar」…';
  }

  @override
  String get tasks_filterByCalendar => '按清單過濾';

  @override
  String get tasks_calendarLabel => '清單';

  @override
  String get tasks_allCalendars => '全部清單';

  @override
  String get tasks_filterByTag => '按標籤過濾';

  @override
  String get tasks_tagLabel => '標籤';

  @override
  String tasks_dueWithin(String range) {
    return '截止 $range 內';
  }

  @override
  String get tasks_range1day => '1 天';

  @override
  String get tasks_range3days => '3 天';

  @override
  String get tasks_range7days => '7 天';

  @override
  String get tasks_range1week => '1 週';

  @override
  String get tasks_range1month => '1 月';

  @override
  String get tasks_range3months => '3 月';

  @override
  String get tasks_range1year => '1 年';

  @override
  String get tasks_rangeCurrentYear => '當年';

  @override
  String tasks_rangeNdays(int count) {
    return '$count 天';
  }

  @override
  String get tasks_completedRangeOff => '不顯示';

  @override
  String tasks_remoteCreated(String time) {
    return '遠端創建 $time';
  }

  @override
  String tasks_remoteModified(String time) {
    return '遠端修改 $time';
  }

  @override
  String tasks_localModified(String time) {
    return '本地修改 $time';
  }

  @override
  String get tasks_pendingSync => '待同步';

  @override
  String get tasks_synced => '已同步';

  @override
  String tasks_priorityWithLabel(String priority) {
    return '優先級：$priority';
  }

  @override
  String tasks_deleteFailed(String error) {
    return '刪除失敗：$error';
  }

  @override
  String tasks_updateFailed(String error) {
    return '更新失敗：$error';
  }

  @override
  String get sync_title => '同步';

  @override
  String sync_withPending(int count) {
    return '同步（$count 項待同步）';
  }

  @override
  String sync_failed(String error) {
    return '同步失敗：$error';
  }

  @override
  String get sync_completedNoChange => '同步完成，無變更';

  @override
  String sync_completed(String details) {
    return '同步完成 $details';
  }

  @override
  String get pdf_noPrintableTasks => '沒有可列印的任務';

  @override
  String get pdf_generating => '正在生成 PDF...';

  @override
  String pdf_fileName(String date) {
    return '任務清單_$date.pdf';
  }

  @override
  String get pdf_saveDialogTitle => '儲存 PDF 檔案';

  @override
  String pdf_saved(String path) {
    return '已儲存：$path';
  }

  @override
  String get pdf_open => '開啟';

  @override
  String get pdf_export => '匯出 PDF 檔案';

  @override
  String pdf_generationFailed(String error) {
    return '生成 PDF 失敗：$error';
  }

  @override
  String get status_needsAction => '需要操作';

  @override
  String get status_inProcess => '進行中';

  @override
  String get status_completed => '已完成';

  @override
  String get status_cancelled => '已取消';

  @override
  String get priority_none => '無';

  @override
  String get priority_high => '高';

  @override
  String get priority_medium => '中';

  @override
  String get priority_low => '低';

  @override
  String get common_cancel => '取消';

  @override
  String get common_confirm => '確定';

  @override
  String get common_yes => '是';

  @override
  String get common_no => '否';

  @override
  String get taskDetail_deleteTitle => '刪除任務';

  @override
  String taskDetail_deleteConfirm(String summary) {
    return '確定要刪除「$summary」嗎？';
  }

  @override
  String get taskDetail_newTask => '新建任務';

  @override
  String get taskDetail_title => '任務詳情';

  @override
  String get taskDetail_notFound => '任務不存在';

  @override
  String get taskDetail_close => '關閉';

  @override
  String get taskDetail_titleLabel => '標題';

  @override
  String get taskDetail_priorityLabel => '優先級';

  @override
  String get taskDetail_statusLabel => '狀態';

  @override
  String get taskDetail_startLabel => '開始時間';

  @override
  String get taskDetail_dueLabel => '截止時間';

  @override
  String get taskDetail_completedLabel => '完成時間';

  @override
  String get taskDetail_calendarLabel => '所屬清單';

  @override
  String get taskDetail_notSet => '未設定';

  @override
  String get taskDetail_time => '時間';

  @override
  String get taskDetail_clear => '清除';

  @override
  String get taskDetail_progress => '完成進度';

  @override
  String get taskDetail_notStarted => '未開始';

  @override
  String get taskDetail_descriptionLabel => '描述';

  @override
  String get taskDetail_save => '儲存';

  @override
  String get taskDetail_addDescription => '點擊添加描述';

  @override
  String get taskDetail_tagHint => '輸入或選擇標籤';

  @override
  String get taskDetail_syncInfo => '同步資訊';

  @override
  String get taskDetail_createdLabel => '創建時間';

  @override
  String get taskDetail_modifiedLabel => '最後修改';

  @override
  String get taskDetail_pendingLabel => '待同步';

  @override
  String get taskDetail_enterTitle => '請輸入任務標題';

  @override
  String get taskDetail_configureAccount => '請先在設定中配置 CalDAV 帳戶';

  @override
  String get taskDetail_selectStatus => '選擇狀態';

  @override
  String get taskDetail_selectPriority => '選擇優先級';

  @override
  String get taskDetail_tagsLabel => '標籤（用逗號分隔）';

  @override
  String get taskDetail_createButton => '創建任務';

  @override
  String get taskDetail_invalidId => '無效的任務 ID';

  @override
  String get calendars_title => '日曆';

  @override
  String get calendars_refreshed => '已從遠端刷新日曆列表';

  @override
  String calendars_refreshFailed(String error) {
    return '刷新失敗：$error';
  }

  @override
  String calendars_loadFailed(String error) {
    return '載入失敗：$error';
  }

  @override
  String get calendars_emptyTitle => '尚未配置日曆';

  @override
  String get calendars_emptyMessage => '請先在「設定」中配置 CalDAV 帳戶';

  @override
  String calendars_taskCount(int count) {
    return '$count 任務';
  }

  @override
  String get calendars_setDefault => '設為預設';

  @override
  String get calendars_default => '預設';

  @override
  String calendars_setDefaultDone(String name) {
    return '已將「$name」設為預設日曆';
  }

  @override
  String get syncPage_accountSaved => '已儲存帳戶配置';

  @override
  String syncPage_saveFailed(String error) {
    return '儲存失敗：$error';
  }

  @override
  String get syncPage_log => '日誌';

  @override
  String get syncPage_caldavAccount => 'CalDAV 帳戶';

  @override
  String get syncPage_syncStatus => '同步狀態';

  @override
  String get syncPage_syncing => '同步中…';

  @override
  String get syncPage_syncReady => '同步就緒';

  @override
  String get syncPage_pendingUpload => '待上傳';

  @override
  String get syncPage_lastUpload => '上次上傳';

  @override
  String get syncPage_lastDownload => '上次下載';

  @override
  String get syncPage_lastDelete => '上次刪除';

  @override
  String syncPage_error(String error) {
    return '錯誤：$error';
  }

  @override
  String get syncPage_syncNow => '立即同步';

  @override
  String get syncPage_fullSync => '全量同步';

  @override
  String get syncPage_pushOnly => '僅上傳';

  @override
  String get syncPage_pullOnly => '僅下載';

  @override
  String get syncPage_connectionTest => '連線測試';

  @override
  String get syncPage_nextcloudTest => 'Nextcloud 連線測試';

  @override
  String get syncPage_testHint => '點擊下方按鈕測試與 Nextcloud 的連線。';

  @override
  String get syncPage_runTest => '執行測試';

  @override
  String get syncPage_syncSettings => '同步設定';

  @override
  String get syncPage_editAccount => '編輯帳戶';

  @override
  String get syncPage_serverUrl => '伺服器位址';

  @override
  String get syncPage_username => '使用者名稱';

  @override
  String get syncPage_appPassword => '應用密碼';

  @override
  String get syncPage_appPasswordHint => 'Nextcloud：在「安全」設定中生成應用密碼';

  @override
  String get syncPage_displayName => '顯示名稱（可選）';

  @override
  String get syncPage_trustSelfSigned => '信任自簽憑證';

  @override
  String get syncPage_trustSelfSignedDesc => '內網 / UOS 本地部署常用';

  @override
  String get syncPage_save => '儲存';

  @override
  String get syncPage_testStep1 => '1. 基礎連通 (GET /status.php)';

  @override
  String get syncPage_testStep2 => '2. 列出日曆 (PROPFIND)';

  @override
  String get syncPage_testStep3 => '3. 查詢 VTODO (REPORT)';

  @override
  String get syncPage_testPassed => '測試通過';

  @override
  String get syncPage_testFailed => '測試失敗';

  @override
  String syncPage_testStep1Ok(int statusCode) {
    return '成功（HTTP $statusCode）';
  }

  @override
  String syncPage_testStep2Ok(int count) {
    return '成功：共 $count 個日曆（含 VTODO 支援）';
  }

  @override
  String syncPage_testStep3Ok(int count) {
    return '成功：共 $count 個 VTODO';
  }

  @override
  String get syncPage_testStep3Skipped => '跳過（無支援 VTODO 的日曆）';

  @override
  String syncPage_testStepFail(String error) {
    return '失敗：$error';
  }

  @override
  String get syncPage_syncInterval => '同步檢查間隔';

  @override
  String get syncPage_interval5min => '5 分鐘';

  @override
  String get syncPage_interval10min => '10 分鐘';

  @override
  String get syncPage_interval15min => '15 分鐘';

  @override
  String get syncPage_interval30min => '30 分鐘';

  @override
  String get syncPage_intervalDesc =>
      'dirty 任務 10 秒後自動上傳；上傳後 5 分鐘未拉取則拉取；超過此處設定的間隔未拉取則強制拉取。';

  @override
  String syncPage_logCount(int count) {
    return '日誌 ($count)';
  }

  @override
  String get syncPage_close => '關閉';

  @override
  String get syncPage_autoScroll => '自動捲動';

  @override
  String get syncPage_clearLog => '清空日誌';

  @override
  String get syncPage_noLogs => '暫無日誌';

  @override
  String get syncPage_noAccount => '未配置帳戶，請先在「設定」中填寫並儲存。';

  @override
  String get syncPage_testConnection => '測試連接';

  @override
  String get syncPage_forgetAccount => '遺忘帳號';

  @override
  String get syncPage_forgetAccountConfirm =>
      '確定要清除所有帳號資訊和設定嗎？此操作不可復原，將恢復到初始狀態。';

  @override
  String get syncPage_forgetAccountDone => '已清除所有帳號資訊';

  @override
  String syncPage_forgetAccountFailed(String error) {
    return '清除失敗：$error';
  }

  @override
  String get pdf_currentList => '當前任務清單';

  @override
  String pdf_generatedAt(String time) {
    return '生成時間：$time';
  }

  @override
  String pdf_taskCount(int count) {
    return '任務總數：$count';
  }

  @override
  String pdf_headerTitle(String time) {
    return '當前任務清單  ·  $time';
  }
}
