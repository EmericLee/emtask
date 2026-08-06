// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'EM Task';

  @override
  String get common_followSystem => 'Follow System';

  @override
  String get nav_tasks => 'Tasks';

  @override
  String get nav_calendars => 'Calendars';

  @override
  String get nav_sync => 'Sync';

  @override
  String get nav_settings => 'Settings';

  @override
  String get theme_sky => 'Sky Blue';

  @override
  String get theme_meadow => 'Meadow Green';

  @override
  String get theme_blossom => 'Blossom Pink';

  @override
  String get theme_forest => 'Forest Green';

  @override
  String get theme_ocean => 'Ocean Blue';

  @override
  String get theme_rose => 'Rose';

  @override
  String get theme_slate => 'Slate Gray';

  @override
  String get theme_midnight => 'Midnight';

  @override
  String get theme_cosmos => 'Cosmos';

  @override
  String get theme_amethyst => 'Amethyst';

  @override
  String get theme_obsidian => 'Obsidian';

  @override
  String get settings_title => 'Settings';

  @override
  String get settings_appearance => 'Appearance';

  @override
  String get settings_mode => 'Mode';

  @override
  String get settings_darkPresetFixed => 'Dark preset, dark mode fixed';

  @override
  String get settings_lightPresetFixed => 'Light preset, light mode fixed';

  @override
  String get settings_light => 'Light';

  @override
  String get settings_dark => 'Dark';

  @override
  String get settings_colorScheme => 'Color';

  @override
  String get settings_language => 'Language';

  @override
  String get settings_taskList => 'Task List';

  @override
  String get settings_filterOrphan => 'Filter Orphan Tasks';

  @override
  String get settings_orphanTree => 'Tree';

  @override
  String get settings_orphanPrefix => 'Prefix';

  @override
  String get settings_orphanTreeDesc =>
      'Tree: Trace parent task chain upward, maintaining full tree structure.';

  @override
  String get settings_orphanPrefixDesc =>
      'Prefix: Orphan tasks promoted to root, parent path shown as title prefix.';

  @override
  String get settings_showTimeInDate => 'Show time in date fields';

  @override
  String get settings_showTimeInDateDesc =>
      'Off: date only. On: date picker includes hours and minutes.';

  @override
  String get settings_about => 'About';

  @override
  String settings_aboutPlatform(String platform) {
    return 'EM Task · Platform: $platform';
  }

  @override
  String settings_version(String version) {
    return 'Version: $version';
  }

  @override
  String get common_all => 'All';

  @override
  String get common_delete => 'Delete';

  @override
  String get common_loadFailed => 'Load failed';

  @override
  String get tasks_pageTitle => 'Tasks';

  @override
  String get tasks_emptyTitle => 'No tasks';

  @override
  String get tasks_emptyMessage => 'No to-do tasks yet';

  @override
  String get tasks_newTask => 'New Task';

  @override
  String get tasks_viewMode => 'View Mode';

  @override
  String get tasks_viewImportant => 'Important';

  @override
  String get tasks_viewCurrent => 'Current';

  @override
  String get tasks_viewAll => 'All';

  @override
  String get tasks_viewCompleted => 'Completed';

  @override
  String get tasks_sortMode => 'Sort By';

  @override
  String get tasks_sortManual => 'Manual';

  @override
  String get tasks_sortAlphabetical => 'Alphabetical';

  @override
  String get tasks_sortDueDate => 'Due Date';

  @override
  String get tasks_sortEdited => 'Edited Time';

  @override
  String get tasks_moreOptions => 'More Options';

  @override
  String get tasks_showExtendedAttr => 'Show Extended Attributes';

  @override
  String get tasks_currentViewRange => 'Current View Time Range…';

  @override
  String get tasks_showCompletedRange => 'Show Completed Tasks…';

  @override
  String get tasks_moreActions => 'More Actions';

  @override
  String get tasks_addSubtask => 'Add Subtask';

  @override
  String get tasks_expand => 'Expand';

  @override
  String get tasks_collapse => 'Collapse';

  @override
  String get tasks_createInCalendar => 'Create task in this calendar';

  @override
  String get tasks_setDefaultCalendarFirst =>
      'Please set a default calendar first';

  @override
  String get tasks_noAvailableCalendar => 'No calendar available';

  @override
  String tasks_quickAddHint(String calendar) {
    return 'Quick add task to \"$calendar\"…';
  }

  @override
  String get tasks_filterByCalendar => 'Filter by Calendar';

  @override
  String get tasks_calendarLabel => 'Calendar';

  @override
  String get tasks_allCalendars => 'All Calendars';

  @override
  String get tasks_filterByTag => 'Filter by Tag';

  @override
  String get tasks_tagLabel => 'Tag';

  @override
  String tasks_dueWithin(String range) {
    return 'Due within $range';
  }

  @override
  String get tasks_range1day => '1 day';

  @override
  String get tasks_range3days => '3 days';

  @override
  String get tasks_range7days => '7 days';

  @override
  String get tasks_range1week => '1 week';

  @override
  String get tasks_range1month => '1 month';

  @override
  String get tasks_range3months => '3 months';

  @override
  String get tasks_range1year => '1 year';

  @override
  String get tasks_rangeCurrentYear => 'This year';

  @override
  String tasks_rangeNdays(int count) {
    return '$count days';
  }

  @override
  String get tasks_completedRangeOff => 'Don\'t show';

  @override
  String tasks_remoteCreated(String time) {
    return 'Remote created $time';
  }

  @override
  String tasks_remoteModified(String time) {
    return 'Remote modified $time';
  }

  @override
  String tasks_localModified(String time) {
    return 'Local modified $time';
  }

  @override
  String get tasks_pendingSync => 'Pending sync';

  @override
  String get tasks_synced => 'Synced';

  @override
  String tasks_priorityWithLabel(String priority) {
    return 'Priority: $priority';
  }

  @override
  String tasks_deleteFailed(String error) {
    return 'Delete failed: $error';
  }

  @override
  String tasks_updateFailed(String error) {
    return 'Update failed: $error';
  }

  @override
  String get sync_title => 'Sync';

  @override
  String sync_withPending(int count) {
    return 'Sync ($count pending)';
  }

  @override
  String sync_failed(String error) {
    return 'Sync failed: $error';
  }

  @override
  String get sync_completedNoChange => 'Sync complete, no changes';

  @override
  String sync_completed(String details) {
    return 'Sync complete $details';
  }

  @override
  String get pdf_noPrintableTasks => 'No tasks to print';

  @override
  String get pdf_generating => 'Generating PDF...';

  @override
  String pdf_fileName(String date) {
    return 'Task_List_$date.pdf';
  }

  @override
  String get pdf_saveDialogTitle => 'Save PDF File';

  @override
  String pdf_saved(String path) {
    return 'Saved: $path';
  }

  @override
  String get pdf_open => 'Open';

  @override
  String get pdf_export => 'Export PDF';

  @override
  String pdf_generationFailed(String error) {
    return 'PDF generation failed: $error';
  }

  @override
  String get status_needsAction => 'Needs Action';

  @override
  String get status_inProcess => 'In Progress';

  @override
  String get status_completed => 'Completed';

  @override
  String get status_cancelled => 'Cancelled';

  @override
  String get priority_none => 'None';

  @override
  String get priority_high => 'High';

  @override
  String get priority_medium => 'Medium';

  @override
  String get priority_low => 'Low';

  @override
  String get common_cancel => 'Cancel';

  @override
  String get common_confirm => 'OK';

  @override
  String get common_yes => 'Yes';

  @override
  String get common_no => 'No';

  @override
  String get taskDetail_deleteTitle => 'Delete Task';

  @override
  String taskDetail_deleteConfirm(String summary) {
    return 'Delete \"$summary\"?';
  }

  @override
  String get taskDetail_newTask => 'New Task';

  @override
  String get taskDetail_title => 'Task Details';

  @override
  String get taskDetail_notFound => 'Task not found';

  @override
  String get taskDetail_close => 'Close';

  @override
  String get taskDetail_titleLabel => 'Title';

  @override
  String get taskDetail_priorityLabel => 'Priority';

  @override
  String get taskDetail_statusLabel => 'Status';

  @override
  String get taskDetail_startLabel => 'Start Time';

  @override
  String get taskDetail_dueLabel => 'Due Time';

  @override
  String get taskDetail_completedLabel => 'Completed Time';

  @override
  String get taskDetail_calendarLabel => 'Calendar';

  @override
  String get taskDetail_notSet => 'Not set';

  @override
  String get taskDetail_time => 'Time';

  @override
  String get taskDetail_clear => 'Clear';

  @override
  String get taskDetail_progress => 'Progress';

  @override
  String get taskDetail_notStarted => 'Not started';

  @override
  String get taskDetail_descriptionLabel => 'Description';

  @override
  String get taskDetail_save => 'Save';

  @override
  String get taskDetail_addDescription => 'Tap to add description';

  @override
  String get taskDetail_tagHint => 'Enter or select tags';

  @override
  String get taskDetail_syncInfo => 'Sync Info';

  @override
  String get taskDetail_createdLabel => 'Created';

  @override
  String get taskDetail_modifiedLabel => 'Last Modified';

  @override
  String get taskDetail_pendingLabel => 'Pending';

  @override
  String get taskDetail_enterTitle => 'Please enter a task title';

  @override
  String get taskDetail_configureAccount =>
      'Please configure a CalDAV account first';

  @override
  String get taskDetail_selectStatus => 'Select Status';

  @override
  String get taskDetail_selectPriority => 'Select Priority';

  @override
  String get taskDetail_tagsLabel => 'Tags (comma separated)';

  @override
  String get taskDetail_createButton => 'Create Task';

  @override
  String get taskDetail_invalidId => 'Invalid task ID';

  @override
  String get calendars_title => 'Calendars';

  @override
  String get calendars_refreshed => 'Calendar list refreshed from remote';

  @override
  String calendars_refreshFailed(String error) {
    return 'Refresh failed: $error';
  }

  @override
  String calendars_loadFailed(String error) {
    return 'Load failed: $error';
  }

  @override
  String get calendars_emptyTitle => 'No calendars configured';

  @override
  String get calendars_emptyMessage =>
      'Please configure a CalDAV account in Settings first';

  @override
  String calendars_taskCount(int count) {
    return '$count tasks';
  }

  @override
  String get calendars_setDefault => 'Set as Default';

  @override
  String get calendars_default => 'Default';

  @override
  String calendars_setDefaultDone(String name) {
    return 'Set \"$name\" as default calendar';
  }

  @override
  String get syncPage_accountSaved => 'Account configuration saved';

  @override
  String syncPage_saveFailed(String error) {
    return 'Save failed: $error';
  }

  @override
  String get syncPage_log => 'Logs';

  @override
  String get syncPage_caldavAccount => 'CalDAV Account';

  @override
  String get syncPage_syncStatus => 'Sync Status';

  @override
  String get syncPage_syncing => 'Syncing…';

  @override
  String get syncPage_syncReady => 'Sync Ready';

  @override
  String get syncPage_pendingUpload => 'Pending Upload';

  @override
  String get syncPage_lastUpload => 'Last Upload';

  @override
  String get syncPage_lastDownload => 'Last Download';

  @override
  String get syncPage_lastDelete => 'Last Delete';

  @override
  String syncPage_error(String error) {
    return 'Error: $error';
  }

  @override
  String get syncPage_syncNow => 'Sync Now';

  @override
  String get syncPage_fullSync => 'Full Sync';

  @override
  String get syncPage_pushOnly => 'Push Only';

  @override
  String get syncPage_pullOnly => 'Pull Only';

  @override
  String get syncPage_connectionTest => 'Connection Test';

  @override
  String get syncPage_nextcloudTest => 'Nextcloud Connection Test';

  @override
  String get syncPage_testHint =>
      'Click the button below to test the connection to Nextcloud.';

  @override
  String get syncPage_runTest => 'Run Test';

  @override
  String get syncPage_syncSettings => 'Sync Settings';

  @override
  String get syncPage_editAccount => 'Edit Account';

  @override
  String get syncPage_serverUrl => 'Server URL';

  @override
  String get syncPage_username => 'Username';

  @override
  String get syncPage_appPassword => 'App Password';

  @override
  String get syncPage_appPasswordHint =>
      'Nextcloud: Generate an app password in \"Security\" settings';

  @override
  String get syncPage_displayName => 'Display Name (optional)';

  @override
  String get syncPage_trustSelfSigned => 'Trust Self-Signed Certificates';

  @override
  String get syncPage_trustSelfSignedDesc =>
      'Common for intranet / UOS local deployments';

  @override
  String get syncPage_save => 'Save';

  @override
  String get syncPage_testStep1 => '1. Basic Connectivity (GET /status.php)';

  @override
  String get syncPage_testStep2 => '2. List Calendars (PROPFIND)';

  @override
  String get syncPage_testStep3 => '3. Query VTODO (REPORT)';

  @override
  String get syncPage_testPassed => 'Test Passed';

  @override
  String get syncPage_testFailed => 'Test Failed';

  @override
  String syncPage_testStep1Ok(int statusCode) {
    return 'Success (HTTP $statusCode)';
  }

  @override
  String syncPage_testStep2Ok(int count) {
    return 'Success: $count calendars (with VTODO support)';
  }

  @override
  String syncPage_testStep3Ok(int count) {
    return 'Success: $count VTODOs';
  }

  @override
  String get syncPage_testStep3Skipped =>
      'Skipped (no calendar with VTODO support)';

  @override
  String syncPage_testStepFail(String error) {
    return 'Failed: $error';
  }

  @override
  String get syncPage_syncInterval => 'Sync Check Interval';

  @override
  String get syncPage_interval5min => '5 min';

  @override
  String get syncPage_interval10min => '10 min';

  @override
  String get syncPage_interval15min => '15 min';

  @override
  String get syncPage_interval30min => '30 min';

  @override
  String get syncPage_intervalDesc =>
      'Dirty tasks auto-upload after 10s; pull if not pulled within 5 min after upload; force pull if exceeding the interval set here.';

  @override
  String syncPage_logCount(int count) {
    return 'Logs ($count)';
  }

  @override
  String get syncPage_close => 'Close';

  @override
  String get syncPage_autoScroll => 'Auto Scroll';

  @override
  String get syncPage_clearLog => 'Clear Logs';

  @override
  String get syncPage_noLogs => 'No logs';

  @override
  String get syncPage_noAccount =>
      'No account configured. Please configure one in Settings first.';

  @override
  String get syncPage_testConnection => 'Test Connection';

  @override
  String get syncPage_forgetAccount => 'Forget Account';

  @override
  String get syncPage_forgetAccountConfirm =>
      'Are you sure you want to clear all account info and configuration? This action cannot be undone and will restore the initial state.';

  @override
  String get syncPage_forgetAccountDone => 'All account info has been cleared';

  @override
  String syncPage_forgetAccountFailed(String error) {
    return 'Failed to clear: $error';
  }

  @override
  String get pdf_currentList => 'Current Task List';

  @override
  String pdf_generatedAt(String time) {
    return 'Generated: $time';
  }

  @override
  String pdf_taskCount(int count) {
    return 'Total tasks: $count';
  }

  @override
  String pdf_headerTitle(String time) {
    return 'Current Task List  ·  $time';
  }
}
