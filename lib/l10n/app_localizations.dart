import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_zh.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('zh'),
    Locale('zh', 'TW'),
  ];

  /// 应用标题
  ///
  /// In zh, this message translates to:
  /// **'EM Task'**
  String get appTitle;

  /// No description provided for @common_followSystem.
  ///
  /// In zh, this message translates to:
  /// **'跟随系统'**
  String get common_followSystem;

  /// No description provided for @nav_tasks.
  ///
  /// In zh, this message translates to:
  /// **'任务'**
  String get nav_tasks;

  /// No description provided for @nav_calendars.
  ///
  /// In zh, this message translates to:
  /// **'日历'**
  String get nav_calendars;

  /// No description provided for @nav_sync.
  ///
  /// In zh, this message translates to:
  /// **'同步'**
  String get nav_sync;

  /// No description provided for @nav_settings.
  ///
  /// In zh, this message translates to:
  /// **'设置'**
  String get nav_settings;

  /// No description provided for @theme_sky.
  ///
  /// In zh, this message translates to:
  /// **'天空蓝'**
  String get theme_sky;

  /// No description provided for @theme_meadow.
  ///
  /// In zh, this message translates to:
  /// **'草地绿'**
  String get theme_meadow;

  /// No description provided for @theme_blossom.
  ///
  /// In zh, this message translates to:
  /// **'桃花粉'**
  String get theme_blossom;

  /// No description provided for @theme_forest.
  ///
  /// In zh, this message translates to:
  /// **'森林绿'**
  String get theme_forest;

  /// No description provided for @theme_ocean.
  ///
  /// In zh, this message translates to:
  /// **'海洋蓝'**
  String get theme_ocean;

  /// No description provided for @theme_rose.
  ///
  /// In zh, this message translates to:
  /// **'玫红'**
  String get theme_rose;

  /// No description provided for @theme_slate.
  ///
  /// In zh, this message translates to:
  /// **'石板灰'**
  String get theme_slate;

  /// No description provided for @theme_midnight.
  ///
  /// In zh, this message translates to:
  /// **'夜色'**
  String get theme_midnight;

  /// No description provided for @theme_cosmos.
  ///
  /// In zh, this message translates to:
  /// **'深空'**
  String get theme_cosmos;

  /// No description provided for @theme_amethyst.
  ///
  /// In zh, this message translates to:
  /// **'暗夜紫'**
  String get theme_amethyst;

  /// No description provided for @theme_obsidian.
  ///
  /// In zh, this message translates to:
  /// **'黑曜'**
  String get theme_obsidian;

  /// No description provided for @settings_title.
  ///
  /// In zh, this message translates to:
  /// **'设置'**
  String get settings_title;

  /// No description provided for @settings_appearance.
  ///
  /// In zh, this message translates to:
  /// **'外观'**
  String get settings_appearance;

  /// No description provided for @settings_mode.
  ///
  /// In zh, this message translates to:
  /// **'模式'**
  String get settings_mode;

  /// No description provided for @settings_darkPresetFixed.
  ///
  /// In zh, this message translates to:
  /// **'当前为深色风格配色，固定深色模式'**
  String get settings_darkPresetFixed;

  /// No description provided for @settings_lightPresetFixed.
  ///
  /// In zh, this message translates to:
  /// **'当前为浅色风格配色，固定浅色模式'**
  String get settings_lightPresetFixed;

  /// No description provided for @settings_light.
  ///
  /// In zh, this message translates to:
  /// **'浅色'**
  String get settings_light;

  /// No description provided for @settings_dark.
  ///
  /// In zh, this message translates to:
  /// **'深色'**
  String get settings_dark;

  /// No description provided for @settings_colorScheme.
  ///
  /// In zh, this message translates to:
  /// **'配色'**
  String get settings_colorScheme;

  /// No description provided for @settings_language.
  ///
  /// In zh, this message translates to:
  /// **'语言'**
  String get settings_language;

  /// No description provided for @settings_taskList.
  ///
  /// In zh, this message translates to:
  /// **'任务列表'**
  String get settings_taskList;

  /// No description provided for @settings_filterOrphan.
  ///
  /// In zh, this message translates to:
  /// **'过滤孤儿任务'**
  String get settings_filterOrphan;

  /// No description provided for @settings_orphanTree.
  ///
  /// In zh, this message translates to:
  /// **'树状'**
  String get settings_orphanTree;

  /// No description provided for @settings_orphanPrefix.
  ///
  /// In zh, this message translates to:
  /// **'前缀'**
  String get settings_orphanPrefix;

  /// No description provided for @settings_orphanTreeDesc.
  ///
  /// In zh, this message translates to:
  /// **'树状：向上追溯父任务链，保持完整树状结构。'**
  String get settings_orphanTreeDesc;

  /// No description provided for @settings_orphanPrefixDesc.
  ///
  /// In zh, this message translates to:
  /// **'前缀：孤儿任务提升为根，标题前显示父路径前缀。'**
  String get settings_orphanPrefixDesc;

  /// No description provided for @settings_showTimeInDate.
  ///
  /// In zh, this message translates to:
  /// **'日期字段显示时间'**
  String get settings_showTimeInDate;

  /// No description provided for @settings_showTimeInDateDesc.
  ///
  /// In zh, this message translates to:
  /// **'关闭时仅显示日期，开启后日期选择器可设置时分'**
  String get settings_showTimeInDateDesc;

  /// No description provided for @settings_about.
  ///
  /// In zh, this message translates to:
  /// **'关于'**
  String get settings_about;

  /// No description provided for @settings_aboutPlatform.
  ///
  /// In zh, this message translates to:
  /// **'EM Task · 平台：{platform}'**
  String settings_aboutPlatform(String platform);

  /// No description provided for @settings_version.
  ///
  /// In zh, this message translates to:
  /// **'版本：{version}'**
  String settings_version(String version);

  /// No description provided for @common_all.
  ///
  /// In zh, this message translates to:
  /// **'全部'**
  String get common_all;

  /// No description provided for @common_delete.
  ///
  /// In zh, this message translates to:
  /// **'删除'**
  String get common_delete;

  /// No description provided for @common_loadFailed.
  ///
  /// In zh, this message translates to:
  /// **'加载失败'**
  String get common_loadFailed;

  /// No description provided for @tasks_pageTitle.
  ///
  /// In zh, this message translates to:
  /// **'任务'**
  String get tasks_pageTitle;

  /// No description provided for @tasks_emptyTitle.
  ///
  /// In zh, this message translates to:
  /// **'暂无任务'**
  String get tasks_emptyTitle;

  /// No description provided for @tasks_emptyMessage.
  ///
  /// In zh, this message translates to:
  /// **'暂没有待办任务'**
  String get tasks_emptyMessage;

  /// No description provided for @tasks_newTask.
  ///
  /// In zh, this message translates to:
  /// **'新任务'**
  String get tasks_newTask;

  /// No description provided for @tasks_viewMode.
  ///
  /// In zh, this message translates to:
  /// **'视图模式'**
  String get tasks_viewMode;

  /// No description provided for @tasks_viewImportant.
  ///
  /// In zh, this message translates to:
  /// **'重要'**
  String get tasks_viewImportant;

  /// No description provided for @tasks_viewCurrent.
  ///
  /// In zh, this message translates to:
  /// **'当前'**
  String get tasks_viewCurrent;

  /// No description provided for @tasks_viewAll.
  ///
  /// In zh, this message translates to:
  /// **'全部'**
  String get tasks_viewAll;

  /// No description provided for @tasks_viewCompleted.
  ///
  /// In zh, this message translates to:
  /// **'完成'**
  String get tasks_viewCompleted;

  /// No description provided for @tasks_sortMode.
  ///
  /// In zh, this message translates to:
  /// **'排序方式'**
  String get tasks_sortMode;

  /// No description provided for @tasks_sortManual.
  ///
  /// In zh, this message translates to:
  /// **'手动'**
  String get tasks_sortManual;

  /// No description provided for @tasks_sortAlphabetical.
  ///
  /// In zh, this message translates to:
  /// **'字母'**
  String get tasks_sortAlphabetical;

  /// No description provided for @tasks_sortDueDate.
  ///
  /// In zh, this message translates to:
  /// **'截止时间'**
  String get tasks_sortDueDate;

  /// No description provided for @tasks_sortEdited.
  ///
  /// In zh, this message translates to:
  /// **'编辑时间'**
  String get tasks_sortEdited;

  /// No description provided for @tasks_moreOptions.
  ///
  /// In zh, this message translates to:
  /// **'更多选项'**
  String get tasks_moreOptions;

  /// No description provided for @tasks_showExtendedAttr.
  ///
  /// In zh, this message translates to:
  /// **'显示扩展属性'**
  String get tasks_showExtendedAttr;

  /// No description provided for @tasks_currentViewRange.
  ///
  /// In zh, this message translates to:
  /// **'当前视图时间范围…'**
  String get tasks_currentViewRange;

  /// No description provided for @tasks_showCompletedRange.
  ///
  /// In zh, this message translates to:
  /// **'显示完成的任务…'**
  String get tasks_showCompletedRange;

  /// No description provided for @tasks_moreActions.
  ///
  /// In zh, this message translates to:
  /// **'更多操作'**
  String get tasks_moreActions;

  /// No description provided for @tasks_addSubtask.
  ///
  /// In zh, this message translates to:
  /// **'添加子任务'**
  String get tasks_addSubtask;

  /// No description provided for @tasks_expand.
  ///
  /// In zh, this message translates to:
  /// **'展开'**
  String get tasks_expand;

  /// No description provided for @tasks_collapse.
  ///
  /// In zh, this message translates to:
  /// **'折叠'**
  String get tasks_collapse;

  /// No description provided for @tasks_createInCalendar.
  ///
  /// In zh, this message translates to:
  /// **'在此清单创建任务'**
  String get tasks_createInCalendar;

  /// No description provided for @tasks_setDefaultCalendarFirst.
  ///
  /// In zh, this message translates to:
  /// **'请先在日历页面设置默认日历'**
  String get tasks_setDefaultCalendarFirst;

  /// No description provided for @tasks_noAvailableCalendar.
  ///
  /// In zh, this message translates to:
  /// **'无可用日历'**
  String get tasks_noAvailableCalendar;

  /// No description provided for @tasks_quickAddHint.
  ///
  /// In zh, this message translates to:
  /// **'快速添加任务到「{calendar}」…'**
  String tasks_quickAddHint(String calendar);

  /// No description provided for @tasks_filterByCalendar.
  ///
  /// In zh, this message translates to:
  /// **'按清单过滤'**
  String get tasks_filterByCalendar;

  /// No description provided for @tasks_calendarLabel.
  ///
  /// In zh, this message translates to:
  /// **'清单'**
  String get tasks_calendarLabel;

  /// No description provided for @tasks_allCalendars.
  ///
  /// In zh, this message translates to:
  /// **'全部清单'**
  String get tasks_allCalendars;

  /// No description provided for @tasks_filterByTag.
  ///
  /// In zh, this message translates to:
  /// **'按标签过滤'**
  String get tasks_filterByTag;

  /// No description provided for @tasks_tagLabel.
  ///
  /// In zh, this message translates to:
  /// **'标签'**
  String get tasks_tagLabel;

  /// No description provided for @tasks_dueWithin.
  ///
  /// In zh, this message translates to:
  /// **'截止 {range} 内'**
  String tasks_dueWithin(String range);

  /// No description provided for @tasks_range1day.
  ///
  /// In zh, this message translates to:
  /// **'1 天'**
  String get tasks_range1day;

  /// No description provided for @tasks_range3days.
  ///
  /// In zh, this message translates to:
  /// **'3 天'**
  String get tasks_range3days;

  /// No description provided for @tasks_range7days.
  ///
  /// In zh, this message translates to:
  /// **'7 天'**
  String get tasks_range7days;

  /// No description provided for @tasks_range1week.
  ///
  /// In zh, this message translates to:
  /// **'1 周'**
  String get tasks_range1week;

  /// No description provided for @tasks_range1month.
  ///
  /// In zh, this message translates to:
  /// **'1 月'**
  String get tasks_range1month;

  /// No description provided for @tasks_range3months.
  ///
  /// In zh, this message translates to:
  /// **'3 月'**
  String get tasks_range3months;

  /// No description provided for @tasks_range1year.
  ///
  /// In zh, this message translates to:
  /// **'1 年'**
  String get tasks_range1year;

  /// No description provided for @tasks_rangeCurrentYear.
  ///
  /// In zh, this message translates to:
  /// **'当年'**
  String get tasks_rangeCurrentYear;

  /// No description provided for @tasks_rangeNdays.
  ///
  /// In zh, this message translates to:
  /// **'{count} 天'**
  String tasks_rangeNdays(int count);

  /// No description provided for @tasks_completedRangeOff.
  ///
  /// In zh, this message translates to:
  /// **'不显示'**
  String get tasks_completedRangeOff;

  /// No description provided for @tasks_remoteCreated.
  ///
  /// In zh, this message translates to:
  /// **'远端创建 {time}'**
  String tasks_remoteCreated(String time);

  /// No description provided for @tasks_remoteModified.
  ///
  /// In zh, this message translates to:
  /// **'远端修改 {time}'**
  String tasks_remoteModified(String time);

  /// No description provided for @tasks_localModified.
  ///
  /// In zh, this message translates to:
  /// **'本地修改 {time}'**
  String tasks_localModified(String time);

  /// No description provided for @tasks_pendingSync.
  ///
  /// In zh, this message translates to:
  /// **'待同步'**
  String get tasks_pendingSync;

  /// No description provided for @tasks_synced.
  ///
  /// In zh, this message translates to:
  /// **'已同步'**
  String get tasks_synced;

  /// No description provided for @tasks_priorityWithLabel.
  ///
  /// In zh, this message translates to:
  /// **'优先级：{priority}'**
  String tasks_priorityWithLabel(String priority);

  /// No description provided for @tasks_deleteFailed.
  ///
  /// In zh, this message translates to:
  /// **'删除失败：{error}'**
  String tasks_deleteFailed(String error);

  /// No description provided for @tasks_updateFailed.
  ///
  /// In zh, this message translates to:
  /// **'更新失败：{error}'**
  String tasks_updateFailed(String error);

  /// No description provided for @sync_title.
  ///
  /// In zh, this message translates to:
  /// **'同步'**
  String get sync_title;

  /// No description provided for @sync_withPending.
  ///
  /// In zh, this message translates to:
  /// **'同步（{count} 项待同步）'**
  String sync_withPending(int count);

  /// No description provided for @sync_failed.
  ///
  /// In zh, this message translates to:
  /// **'同步失败：{error}'**
  String sync_failed(String error);

  /// No description provided for @sync_completedNoChange.
  ///
  /// In zh, this message translates to:
  /// **'同步完成，无变更'**
  String get sync_completedNoChange;

  /// No description provided for @sync_completed.
  ///
  /// In zh, this message translates to:
  /// **'同步完成 {details}'**
  String sync_completed(String details);

  /// No description provided for @pdf_noPrintableTasks.
  ///
  /// In zh, this message translates to:
  /// **'没有可打印的任务'**
  String get pdf_noPrintableTasks;

  /// No description provided for @pdf_generating.
  ///
  /// In zh, this message translates to:
  /// **'正在生成 PDF...'**
  String get pdf_generating;

  /// No description provided for @pdf_fileName.
  ///
  /// In zh, this message translates to:
  /// **'任务清单_{date}.pdf'**
  String pdf_fileName(String date);

  /// No description provided for @pdf_saveDialogTitle.
  ///
  /// In zh, this message translates to:
  /// **'保存 PDF 文件'**
  String get pdf_saveDialogTitle;

  /// No description provided for @pdf_saved.
  ///
  /// In zh, this message translates to:
  /// **'已保存：{path}'**
  String pdf_saved(String path);

  /// No description provided for @pdf_open.
  ///
  /// In zh, this message translates to:
  /// **'打开'**
  String get pdf_open;

  /// No description provided for @pdf_export.
  ///
  /// In zh, this message translates to:
  /// **'导出 PDF 文件'**
  String get pdf_export;

  /// No description provided for @pdf_generationFailed.
  ///
  /// In zh, this message translates to:
  /// **'生成 PDF 失败：{error}'**
  String pdf_generationFailed(String error);

  /// No description provided for @status_needsAction.
  ///
  /// In zh, this message translates to:
  /// **'需要操作'**
  String get status_needsAction;

  /// No description provided for @status_inProcess.
  ///
  /// In zh, this message translates to:
  /// **'进行中'**
  String get status_inProcess;

  /// No description provided for @status_completed.
  ///
  /// In zh, this message translates to:
  /// **'已完成'**
  String get status_completed;

  /// No description provided for @status_cancelled.
  ///
  /// In zh, this message translates to:
  /// **'已取消'**
  String get status_cancelled;

  /// No description provided for @priority_none.
  ///
  /// In zh, this message translates to:
  /// **'无'**
  String get priority_none;

  /// No description provided for @priority_high.
  ///
  /// In zh, this message translates to:
  /// **'高'**
  String get priority_high;

  /// No description provided for @priority_medium.
  ///
  /// In zh, this message translates to:
  /// **'中'**
  String get priority_medium;

  /// No description provided for @priority_low.
  ///
  /// In zh, this message translates to:
  /// **'低'**
  String get priority_low;

  /// No description provided for @common_cancel.
  ///
  /// In zh, this message translates to:
  /// **'取消'**
  String get common_cancel;

  /// No description provided for @common_confirm.
  ///
  /// In zh, this message translates to:
  /// **'确定'**
  String get common_confirm;

  /// No description provided for @common_yes.
  ///
  /// In zh, this message translates to:
  /// **'是'**
  String get common_yes;

  /// No description provided for @common_no.
  ///
  /// In zh, this message translates to:
  /// **'否'**
  String get common_no;

  /// No description provided for @taskDetail_deleteTitle.
  ///
  /// In zh, this message translates to:
  /// **'删除任务'**
  String get taskDetail_deleteTitle;

  /// No description provided for @taskDetail_deleteConfirm.
  ///
  /// In zh, this message translates to:
  /// **'确定要删除「{summary}」吗？'**
  String taskDetail_deleteConfirm(String summary);

  /// No description provided for @taskDetail_newTask.
  ///
  /// In zh, this message translates to:
  /// **'新建任务'**
  String get taskDetail_newTask;

  /// No description provided for @taskDetail_title.
  ///
  /// In zh, this message translates to:
  /// **'任务详情'**
  String get taskDetail_title;

  /// No description provided for @taskDetail_notFound.
  ///
  /// In zh, this message translates to:
  /// **'任务不存在'**
  String get taskDetail_notFound;

  /// No description provided for @taskDetail_close.
  ///
  /// In zh, this message translates to:
  /// **'关闭'**
  String get taskDetail_close;

  /// No description provided for @taskDetail_titleLabel.
  ///
  /// In zh, this message translates to:
  /// **'标题'**
  String get taskDetail_titleLabel;

  /// No description provided for @taskDetail_priorityLabel.
  ///
  /// In zh, this message translates to:
  /// **'优先级'**
  String get taskDetail_priorityLabel;

  /// No description provided for @taskDetail_statusLabel.
  ///
  /// In zh, this message translates to:
  /// **'状态'**
  String get taskDetail_statusLabel;

  /// No description provided for @taskDetail_startLabel.
  ///
  /// In zh, this message translates to:
  /// **'开始时间'**
  String get taskDetail_startLabel;

  /// No description provided for @taskDetail_dueLabel.
  ///
  /// In zh, this message translates to:
  /// **'截止时间'**
  String get taskDetail_dueLabel;

  /// No description provided for @taskDetail_completedLabel.
  ///
  /// In zh, this message translates to:
  /// **'完成时间'**
  String get taskDetail_completedLabel;

  /// No description provided for @taskDetail_calendarLabel.
  ///
  /// In zh, this message translates to:
  /// **'所属清单'**
  String get taskDetail_calendarLabel;

  /// No description provided for @taskDetail_notSet.
  ///
  /// In zh, this message translates to:
  /// **'未设置'**
  String get taskDetail_notSet;

  /// No description provided for @taskDetail_time.
  ///
  /// In zh, this message translates to:
  /// **'时间'**
  String get taskDetail_time;

  /// No description provided for @taskDetail_clear.
  ///
  /// In zh, this message translates to:
  /// **'清除'**
  String get taskDetail_clear;

  /// No description provided for @taskDetail_progress.
  ///
  /// In zh, this message translates to:
  /// **'完成进度'**
  String get taskDetail_progress;

  /// No description provided for @taskDetail_notStarted.
  ///
  /// In zh, this message translates to:
  /// **'未开始'**
  String get taskDetail_notStarted;

  /// No description provided for @taskDetail_descriptionLabel.
  ///
  /// In zh, this message translates to:
  /// **'描述'**
  String get taskDetail_descriptionLabel;

  /// No description provided for @taskDetail_save.
  ///
  /// In zh, this message translates to:
  /// **'保存'**
  String get taskDetail_save;

  /// No description provided for @taskDetail_addDescription.
  ///
  /// In zh, this message translates to:
  /// **'点击添加描述'**
  String get taskDetail_addDescription;

  /// No description provided for @taskDetail_tagHint.
  ///
  /// In zh, this message translates to:
  /// **'输入或选择标签'**
  String get taskDetail_tagHint;

  /// No description provided for @taskDetail_syncInfo.
  ///
  /// In zh, this message translates to:
  /// **'同步信息'**
  String get taskDetail_syncInfo;

  /// No description provided for @taskDetail_createdLabel.
  ///
  /// In zh, this message translates to:
  /// **'创建时间'**
  String get taskDetail_createdLabel;

  /// No description provided for @taskDetail_modifiedLabel.
  ///
  /// In zh, this message translates to:
  /// **'最后修改'**
  String get taskDetail_modifiedLabel;

  /// No description provided for @taskDetail_pendingLabel.
  ///
  /// In zh, this message translates to:
  /// **'待同步'**
  String get taskDetail_pendingLabel;

  /// No description provided for @taskDetail_enterTitle.
  ///
  /// In zh, this message translates to:
  /// **'请输入任务标题'**
  String get taskDetail_enterTitle;

  /// No description provided for @taskDetail_configureAccount.
  ///
  /// In zh, this message translates to:
  /// **'请先在设置中配置 CalDAV 账户'**
  String get taskDetail_configureAccount;

  /// No description provided for @taskDetail_selectStatus.
  ///
  /// In zh, this message translates to:
  /// **'选择状态'**
  String get taskDetail_selectStatus;

  /// No description provided for @taskDetail_selectPriority.
  ///
  /// In zh, this message translates to:
  /// **'选择优先级'**
  String get taskDetail_selectPriority;

  /// No description provided for @taskDetail_tagsLabel.
  ///
  /// In zh, this message translates to:
  /// **'标签（用逗号分隔）'**
  String get taskDetail_tagsLabel;

  /// No description provided for @taskDetail_createButton.
  ///
  /// In zh, this message translates to:
  /// **'创建任务'**
  String get taskDetail_createButton;

  /// No description provided for @taskDetail_invalidId.
  ///
  /// In zh, this message translates to:
  /// **'无效的任务 ID'**
  String get taskDetail_invalidId;

  /// No description provided for @calendars_title.
  ///
  /// In zh, this message translates to:
  /// **'日历'**
  String get calendars_title;

  /// No description provided for @calendars_refreshed.
  ///
  /// In zh, this message translates to:
  /// **'已从远端刷新日历列表'**
  String get calendars_refreshed;

  /// No description provided for @calendars_refreshFailed.
  ///
  /// In zh, this message translates to:
  /// **'刷新失败：{error}'**
  String calendars_refreshFailed(String error);

  /// No description provided for @calendars_loadFailed.
  ///
  /// In zh, this message translates to:
  /// **'加载失败：{error}'**
  String calendars_loadFailed(String error);

  /// No description provided for @calendars_emptyTitle.
  ///
  /// In zh, this message translates to:
  /// **'尚未配置日历'**
  String get calendars_emptyTitle;

  /// No description provided for @calendars_emptyMessage.
  ///
  /// In zh, this message translates to:
  /// **'请先在「设置」中配置 CalDAV 账户'**
  String get calendars_emptyMessage;

  /// No description provided for @calendars_taskCount.
  ///
  /// In zh, this message translates to:
  /// **'{count} 任务'**
  String calendars_taskCount(int count);

  /// No description provided for @calendars_setDefault.
  ///
  /// In zh, this message translates to:
  /// **'设为默认'**
  String get calendars_setDefault;

  /// No description provided for @calendars_default.
  ///
  /// In zh, this message translates to:
  /// **'默认'**
  String get calendars_default;

  /// No description provided for @calendars_setDefaultDone.
  ///
  /// In zh, this message translates to:
  /// **'已将「{name}」设为默认日历'**
  String calendars_setDefaultDone(String name);

  /// No description provided for @syncPage_accountSaved.
  ///
  /// In zh, this message translates to:
  /// **'已保存账户配置'**
  String get syncPage_accountSaved;

  /// No description provided for @syncPage_saveFailed.
  ///
  /// In zh, this message translates to:
  /// **'保存失败：{error}'**
  String syncPage_saveFailed(String error);

  /// No description provided for @syncPage_log.
  ///
  /// In zh, this message translates to:
  /// **'日志'**
  String get syncPage_log;

  /// No description provided for @syncPage_caldavAccount.
  ///
  /// In zh, this message translates to:
  /// **'CalDAV 账户'**
  String get syncPage_caldavAccount;

  /// No description provided for @syncPage_syncStatus.
  ///
  /// In zh, this message translates to:
  /// **'同步状态'**
  String get syncPage_syncStatus;

  /// No description provided for @syncPage_syncing.
  ///
  /// In zh, this message translates to:
  /// **'同步中…'**
  String get syncPage_syncing;

  /// No description provided for @syncPage_syncReady.
  ///
  /// In zh, this message translates to:
  /// **'同步就绪'**
  String get syncPage_syncReady;

  /// No description provided for @syncPage_pendingUpload.
  ///
  /// In zh, this message translates to:
  /// **'待上传'**
  String get syncPage_pendingUpload;

  /// No description provided for @syncPage_lastUpload.
  ///
  /// In zh, this message translates to:
  /// **'上次上传'**
  String get syncPage_lastUpload;

  /// No description provided for @syncPage_lastDownload.
  ///
  /// In zh, this message translates to:
  /// **'上次下载'**
  String get syncPage_lastDownload;

  /// No description provided for @syncPage_lastDelete.
  ///
  /// In zh, this message translates to:
  /// **'上次删除'**
  String get syncPage_lastDelete;

  /// No description provided for @syncPage_error.
  ///
  /// In zh, this message translates to:
  /// **'错误：{error}'**
  String syncPage_error(String error);

  /// No description provided for @syncPage_syncNow.
  ///
  /// In zh, this message translates to:
  /// **'立即同步'**
  String get syncPage_syncNow;

  /// No description provided for @syncPage_fullSync.
  ///
  /// In zh, this message translates to:
  /// **'全量同步'**
  String get syncPage_fullSync;

  /// No description provided for @syncPage_pushOnly.
  ///
  /// In zh, this message translates to:
  /// **'仅上传'**
  String get syncPage_pushOnly;

  /// No description provided for @syncPage_pullOnly.
  ///
  /// In zh, this message translates to:
  /// **'仅下载'**
  String get syncPage_pullOnly;

  /// No description provided for @syncPage_connectionTest.
  ///
  /// In zh, this message translates to:
  /// **'连接测试'**
  String get syncPage_connectionTest;

  /// No description provided for @syncPage_nextcloudTest.
  ///
  /// In zh, this message translates to:
  /// **'Nextcloud 连接测试'**
  String get syncPage_nextcloudTest;

  /// No description provided for @syncPage_testHint.
  ///
  /// In zh, this message translates to:
  /// **'点击下方按钮测试与 Nextcloud 的连接。'**
  String get syncPage_testHint;

  /// No description provided for @syncPage_runTest.
  ///
  /// In zh, this message translates to:
  /// **'运行测试'**
  String get syncPage_runTest;

  /// No description provided for @syncPage_syncSettings.
  ///
  /// In zh, this message translates to:
  /// **'同步设置'**
  String get syncPage_syncSettings;

  /// No description provided for @syncPage_editAccount.
  ///
  /// In zh, this message translates to:
  /// **'编辑账户'**
  String get syncPage_editAccount;

  /// No description provided for @syncPage_serverUrl.
  ///
  /// In zh, this message translates to:
  /// **'服务器地址'**
  String get syncPage_serverUrl;

  /// No description provided for @syncPage_username.
  ///
  /// In zh, this message translates to:
  /// **'用户名'**
  String get syncPage_username;

  /// No description provided for @syncPage_appPassword.
  ///
  /// In zh, this message translates to:
  /// **'应用密码'**
  String get syncPage_appPassword;

  /// No description provided for @syncPage_appPasswordHint.
  ///
  /// In zh, this message translates to:
  /// **'Nextcloud：在「安全」设置中生成应用密码'**
  String get syncPage_appPasswordHint;

  /// No description provided for @syncPage_displayName.
  ///
  /// In zh, this message translates to:
  /// **'显示名称（可选）'**
  String get syncPage_displayName;

  /// No description provided for @syncPage_trustSelfSigned.
  ///
  /// In zh, this message translates to:
  /// **'信任自签名证书'**
  String get syncPage_trustSelfSigned;

  /// No description provided for @syncPage_trustSelfSignedDesc.
  ///
  /// In zh, this message translates to:
  /// **'内网 / UOS 本地部署常用'**
  String get syncPage_trustSelfSignedDesc;

  /// No description provided for @syncPage_save.
  ///
  /// In zh, this message translates to:
  /// **'保存'**
  String get syncPage_save;

  /// No description provided for @syncPage_testStep1.
  ///
  /// In zh, this message translates to:
  /// **'1. 基础连通 (GET /status.php)'**
  String get syncPage_testStep1;

  /// No description provided for @syncPage_testStep2.
  ///
  /// In zh, this message translates to:
  /// **'2. 列出日历 (PROPFIND)'**
  String get syncPage_testStep2;

  /// No description provided for @syncPage_testStep3.
  ///
  /// In zh, this message translates to:
  /// **'3. 查询 VTODO (REPORT)'**
  String get syncPage_testStep3;

  /// No description provided for @syncPage_testPassed.
  ///
  /// In zh, this message translates to:
  /// **'测试通过'**
  String get syncPage_testPassed;

  /// No description provided for @syncPage_testFailed.
  ///
  /// In zh, this message translates to:
  /// **'测试失败'**
  String get syncPage_testFailed;

  /// No description provided for @syncPage_testStep1Ok.
  ///
  /// In zh, this message translates to:
  /// **'成功（HTTP {statusCode}）'**
  String syncPage_testStep1Ok(int statusCode);

  /// No description provided for @syncPage_testStep2Ok.
  ///
  /// In zh, this message translates to:
  /// **'成功：共 {count} 个日历（含 VTODO 支持）'**
  String syncPage_testStep2Ok(int count);

  /// No description provided for @syncPage_testStep3Ok.
  ///
  /// In zh, this message translates to:
  /// **'成功：共 {count} 个 VTODO'**
  String syncPage_testStep3Ok(int count);

  /// No description provided for @syncPage_testStep3Skipped.
  ///
  /// In zh, this message translates to:
  /// **'跳过（无支持 VTODO 的日历）'**
  String get syncPage_testStep3Skipped;

  /// No description provided for @syncPage_testStepFail.
  ///
  /// In zh, this message translates to:
  /// **'失败：{error}'**
  String syncPage_testStepFail(String error);

  /// No description provided for @syncPage_syncInterval.
  ///
  /// In zh, this message translates to:
  /// **'同步检查间隔'**
  String get syncPage_syncInterval;

  /// No description provided for @syncPage_interval5min.
  ///
  /// In zh, this message translates to:
  /// **'5 分钟'**
  String get syncPage_interval5min;

  /// No description provided for @syncPage_interval10min.
  ///
  /// In zh, this message translates to:
  /// **'10 分钟'**
  String get syncPage_interval10min;

  /// No description provided for @syncPage_interval15min.
  ///
  /// In zh, this message translates to:
  /// **'15 分钟'**
  String get syncPage_interval15min;

  /// No description provided for @syncPage_interval30min.
  ///
  /// In zh, this message translates to:
  /// **'30 分钟'**
  String get syncPage_interval30min;

  /// No description provided for @syncPage_intervalDesc.
  ///
  /// In zh, this message translates to:
  /// **'dirty 任务 10 秒后自动上传；上传后 5 分钟未拉取则拉取；超过此处设置的间隔未拉取则强制拉取。'**
  String get syncPage_intervalDesc;

  /// No description provided for @syncPage_logCount.
  ///
  /// In zh, this message translates to:
  /// **'日志 ({count})'**
  String syncPage_logCount(int count);

  /// No description provided for @syncPage_close.
  ///
  /// In zh, this message translates to:
  /// **'关闭'**
  String get syncPage_close;

  /// No description provided for @syncPage_autoScroll.
  ///
  /// In zh, this message translates to:
  /// **'自动滚动'**
  String get syncPage_autoScroll;

  /// No description provided for @syncPage_clearLog.
  ///
  /// In zh, this message translates to:
  /// **'清空日志'**
  String get syncPage_clearLog;

  /// No description provided for @syncPage_noLogs.
  ///
  /// In zh, this message translates to:
  /// **'暂无日志'**
  String get syncPage_noLogs;

  /// No description provided for @syncPage_noAccount.
  ///
  /// In zh, this message translates to:
  /// **'未配置账户，请先在「设置」中填写并保存。'**
  String get syncPage_noAccount;

  /// No description provided for @syncPage_testConnection.
  ///
  /// In zh, this message translates to:
  /// **'测试连接'**
  String get syncPage_testConnection;

  /// No description provided for @syncPage_forgetAccount.
  ///
  /// In zh, this message translates to:
  /// **'遗忘账号'**
  String get syncPage_forgetAccount;

  /// No description provided for @syncPage_forgetAccountConfirm.
  ///
  /// In zh, this message translates to:
  /// **'确定要清除所有账号信息和配置吗？此操作不可恢复，将恢复到初始状态。'**
  String get syncPage_forgetAccountConfirm;

  /// No description provided for @syncPage_forgetAccountDone.
  ///
  /// In zh, this message translates to:
  /// **'已清除所有账号信息'**
  String get syncPage_forgetAccountDone;

  /// No description provided for @syncPage_forgetAccountFailed.
  ///
  /// In zh, this message translates to:
  /// **'清除失败：{error}'**
  String syncPage_forgetAccountFailed(String error);

  /// No description provided for @pdf_currentList.
  ///
  /// In zh, this message translates to:
  /// **'当前任务清单'**
  String get pdf_currentList;

  /// No description provided for @pdf_generatedAt.
  ///
  /// In zh, this message translates to:
  /// **'生成时间：{time}'**
  String pdf_generatedAt(String time);

  /// No description provided for @pdf_taskCount.
  ///
  /// In zh, this message translates to:
  /// **'任务总数：{count}'**
  String pdf_taskCount(int count);

  /// No description provided for @pdf_headerTitle.
  ///
  /// In zh, this message translates to:
  /// **'当前任务清单  ·  {time}'**
  String pdf_headerTitle(String time);
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'zh'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when language+country codes are specified.
  switch (locale.languageCode) {
    case 'zh':
      {
        switch (locale.countryCode) {
          case 'TW':
            return AppLocalizationsZhTw();
        }
        break;
      }
  }

  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'zh':
      return AppLocalizationsZh();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
