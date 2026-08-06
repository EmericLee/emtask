import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/utils/app_logger.dart';
import '../../data/datasources/caldav/caldav_account.dart';
import '../../data/datasources/caldav/connection_test_result.dart';
import '../../data/providers.dart';
import '../../l10n/app_localizations.dart';
import '../diagnostics/diagnostics_providers.dart';
import '../tasks/task_providers.dart';
import 'sync_providers.dart';

class SyncPage extends ConsumerStatefulWidget {
  const SyncPage({super.key});

  @override
  ConsumerState<SyncPage> createState() => _SyncPageState();
}

class _SyncPageState extends ConsumerState<SyncPage> {
  final _urlCtrl = TextEditingController();
  final _userCtrl = TextEditingController();
  final _passCtrl = TextEditingController();
  final _nameCtrl = TextEditingController();
  bool _trustCert = false;
  bool _saving = false;
  bool _hasAccount = false;
  /// 存储中是否存在已保存的账号（用于"遗忘账号"按钮显示）。
  /// 与 [_hasAccount] 不同：编辑表单时 _hasAccount 为 false，但此标记仍为 true。
  bool _hasStoredAccount = false;

  /// 页面滚动控制器，用于点击"测试连接"时自动滚动到结果区块。
  final _scrollController = ScrollController();
  /// 连接测试区块的 key，用于定位滚动目标。
  final _testSectionKey = GlobalKey();

  @override
  void initState() {
    super.initState();
    _loadAccount();
  }

  Future<void> _loadAccount() async {
    final storage = await ref.read(accountStorageProvider.future);
    final acc = await storage.load();
    if (acc != null && mounted) {
      setState(() {
        _urlCtrl.text = acc.baseUrl;
        _userCtrl.text = acc.username;
        _passCtrl.text = acc.password;
        _nameCtrl.text = acc.displayName ?? '';
        _trustCert = acc.trustSelfSignedCert;
        _hasAccount = true;
        _hasStoredAccount = true;
      });
    }
  }

  Future<void> _saveAccount() async {
    setState(() => _saving = true);
    try {
      final account = CalDavAccount(
        baseUrl: _urlCtrl.text.trim().replaceAll(RegExp(r'/+$'), ''),
        username: _userCtrl.text.trim(),
        password: _passCtrl.text.trim(),
        displayName: _nameCtrl.text.trim().isEmpty
            ? null
            : _nameCtrl.text.trim(),
        trustSelfSignedCert: _trustCert,
      );
      final storage = await ref.read(accountStorageProvider.future);
      await storage.save(account);
      ref.invalidate(currentAccountProvider);
      if (mounted) {
        final l10n = AppLocalizations.of(context)!;
        setState(() {
          _hasAccount = true;
          _hasStoredAccount = true;
        });
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.syncPage_accountSaved)),
        );
      }
    } catch (e) {
      if (mounted) {
        final l10n = AppLocalizations.of(context)!;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.syncPage_saveFailed(e.toString()))),
        );
      }
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  /// 使用当前表单数据测试连接（无需先保存）。
  Future<void> _testConnectionFromForm() async {
    final l10n = AppLocalizations.of(context)!;
    if (_urlCtrl.text.trim().isEmpty || _userCtrl.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.syncPage_noAccount)),
      );
      return;
    }
    final account = CalDavAccount(
      baseUrl: _urlCtrl.text.trim().replaceAll(RegExp(r'/+$'), ''),
      username: _userCtrl.text.trim(),
      password: _passCtrl.text.trim(),
      displayName: _nameCtrl.text.trim().isEmpty
          ? null
          : _nameCtrl.text.trim(),
      trustSelfSignedCert: _trustCert,
    );
    ref.read(connectionTestProvider.notifier).runWithAccount(account);

    // 滚动到连接测试区块，让用户立即看到测试输出。
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _scrollToTestSection();
    });
  }

  /// 滚动到连接测试区块。
  void _scrollToTestSection() {
    final ctx = _testSectionKey.currentContext;
    if (ctx == null || !_scrollController.hasClients) return;
    Scrollable.ensureVisible(
      ctx,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeOutCubic,
      alignment: 0.0, // 顶部对齐
    );
  }

  /// 遗忘账号：清除所有账号信息和本地数据，恢复初始状态。
  Future<void> _forgetAccount() async {
    final l10n = AppLocalizations.of(context)!;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.syncPage_forgetAccount),
        content: Text(l10n.syncPage_forgetAccountConfirm),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(l10n.common_cancel),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            style: TextButton.styleFrom(
              foregroundColor: Theme.of(ctx).colorScheme.error,
            ),
            child: Text(l10n.common_delete),
          ),
        ],
      ),
    );
    if (confirmed != true) return;

    try {
      // 1. 清除账号配置
      final storage = await ref.read(accountStorageProvider.future);
      await storage.clear();

      // 2. 清除本地数据库（日历 + 任务）
      final db = ref.read(appDatabaseProvider);
      await db.clearAll();

      // 3. 失效所有相关 provider，触发重新加载
      ref.invalidate(currentAccountProvider);
      ref.invalidate(caldavClientProvider);
      ref.invalidate(calendarListProvider);
      ref.invalidate(taskListProvider);

      // 4. 重置表单和状态
      if (mounted) {
        setState(() {
          _urlCtrl.clear();
          _userCtrl.clear();
          _passCtrl.clear();
          _nameCtrl.clear();
          _trustCert = false;
          _hasAccount = false;
          _hasStoredAccount = false;
        });
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.syncPage_forgetAccountDone)),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.syncPage_forgetAccountFailed(e.toString()))),
        );
      }
    }
  }

  @override
  void dispose() {
    _urlCtrl.dispose();
    _userCtrl.dispose();
    _passCtrl.dispose();
    _nameCtrl.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(syncControllerProvider);
    final pending = ref.watch(pendingSyncCountProvider).valueOrNull ?? 0;
    final testState = ref.watch(connectionTestProvider);
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.sync_title),
        actions: [
          IconButton(
            icon: const Icon(Icons.terminal),
            tooltip: l10n.syncPage_log,
            onPressed: () => showDialog(
              context: context,
              builder: (_) => const _LogDialog(),
            ),
          ),
        ],
      ),
      body: ListView(
        controller: _scrollController,
        padding: const EdgeInsets.all(16),
        children: [
          _SectionTitle(title: l10n.syncPage_caldavAccount),
          const SizedBox(height: 8),
          if (_hasAccount)
            _buildAccountSummary(theme)
          else
            _buildAccountForm(),
          const SizedBox(height: 24),
          _SectionTitle(title: l10n.syncPage_syncStatus),
          const SizedBox(height: 8),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(
                        state.running
                            ? Icons.sync
                            : Icons.cloud_done_outlined,
                        color: theme.colorScheme.primary,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          state.running
                              ? l10n.syncPage_syncing
                              : l10n.syncPage_syncReady,
                          style: theme.textTheme.titleMedium,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  _StatRow(label: l10n.syncPage_pendingUpload, value: '$pending'),
                  if (state.lastResult != null) ...[
                    const Divider(),
                    _StatRow(
                        label: l10n.syncPage_lastUpload,
                        value: '${state.lastResult!.uploaded}'),
                    _StatRow(
                        label: l10n.syncPage_lastDownload,
                        value: '${state.lastResult!.downloaded}'),
                    _StatRow(
                        label: l10n.syncPage_lastDelete,
                        value: '${state.lastResult!.deleted}'),
                  ],
                  if (state.error != null) ...[
                    const Divider(),
                    Text(
                      l10n.syncPage_error(state.error.toString()),
                      style: TextStyle(color: theme.colorScheme.error),
                    ),
                  ],
                ],
              ),
            ),
          ),
          const SizedBox(height: 8),
          FilledButton.icon(
            onPressed: state.running
                ? null
                : () => ref.read(syncControllerProvider.notifier).sync(),
            icon: const Icon(Icons.sync),
            label: Text(l10n.syncPage_syncNow),
          ),
          const SizedBox(height: 8),
          OutlinedButton.icon(
            onPressed: state.running
                ? null
                : () => ref.read(syncControllerProvider.notifier).fullSync(),
            icon: const Icon(Icons.sync_problem),
            label: Text(l10n.syncPage_fullSync),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: state.running
                      ? null
                      : () => ref
                          .read(syncControllerProvider.notifier)
                          .pushOnly(),
                  icon: const Icon(Icons.upload),
                  label: Text(l10n.syncPage_pushOnly),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: state.running
                      ? null
                      : () => ref
                          .read(syncControllerProvider.notifier)
                          .pullOnly(),
                  icon: const Icon(Icons.download),
                  label: Text(l10n.syncPage_pullOnly),
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          _SectionTitle(
            key: _testSectionKey,
            title: l10n.syncPage_connectionTest,
          ),
          const SizedBox(height: 8),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.network_check, size: 20),
                      const SizedBox(width: 8),
                      Text(l10n.syncPage_nextcloudTest,
                          style: theme.textTheme.titleMedium),
                      const Spacer(),
                      if (testState.running)
                        const SizedBox(
                          width: 16,
                          height: 16,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  if (testState.result != null)
                    _ResultView(
                      result: testState.result!,
                      running: testState.running,
                    )
                  else if (testState.error != null)
                    Text(
                        testState.error == 'no_account'
                            ? l10n.syncPage_noAccount
                            : l10n.syncPage_error(testState.error.toString()),
                        style: const TextStyle(color: Colors.red))
                  else
                    Text(l10n.syncPage_testHint),
                  const SizedBox(height: 8),
                  FilledButton.tonalIcon(
                    onPressed: testState.running
                        ? null
                        : () => ref
                            .read(connectionTestProvider.notifier)
                            .run(),
                    icon: const Icon(Icons.play_arrow),
                    label: Text(l10n.syncPage_runTest),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 24),
          _SectionTitle(title: l10n.syncPage_syncSettings),
          const SizedBox(height: 8),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: _AutoSyncIntervalSelector(ref: ref),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAccountSummary(ThemeData theme) {
    final name = _nameCtrl.text.trim().isEmpty
        ? _userCtrl.text.trim()
        : _nameCtrl.text.trim();
    final url = _urlCtrl.text.trim();
    final displayUrl = url.length > 40 ? '${url.substring(0, 37)}...' : url;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            CircleAvatar(
              backgroundColor: theme.colorScheme.primaryContainer,
              child: Text(
                name.isNotEmpty ? name.substring(0, 1).toUpperCase() : '?',
                style: TextStyle(color: theme.colorScheme.onPrimaryContainer),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: theme.textTheme.titleSmall,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 2),
                  Text(
                    _userCtrl.text.trim(),
                    style: theme.textTheme.bodySmall,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 2),
                  Text(
                    displayUrl,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.outline,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            IconButton(
              icon: const Icon(Icons.edit_outlined),
              tooltip: AppLocalizations.of(context)!.syncPage_editAccount,
              onPressed: () => setState(() => _hasAccount = false),
            ),
            IconButton(
              icon: const Icon(Icons.delete_forever),
              tooltip: AppLocalizations.of(context)!.syncPage_forgetAccount,
              onPressed: _forgetAccount,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAccountForm() {
    final l10n = AppLocalizations.of(context)!;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            TextField(
              controller: _urlCtrl,
              decoration: InputDecoration(
                labelText: l10n.syncPage_serverUrl,
                hintText: 'https://cloud.example.com',
                border: const OutlineInputBorder(),
                isDense: true,
              ),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _userCtrl,
              decoration: InputDecoration(
                labelText: l10n.syncPage_username,
                border: const OutlineInputBorder(),
                isDense: true,
              ),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _passCtrl,
              decoration: InputDecoration(
                labelText: l10n.syncPage_appPassword,
                helperText: l10n.syncPage_appPasswordHint,
                border: const OutlineInputBorder(),
                isDense: true,
              ),
              obscureText: true,
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _nameCtrl,
              decoration: InputDecoration(
                labelText: l10n.syncPage_displayName,
                border: const OutlineInputBorder(),
                isDense: true,
              ),
            ),
            const SizedBox(height: 4),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              dense: true,
              title: Text(l10n.syncPage_trustSelfSigned),
              subtitle: Text(l10n.syncPage_trustSelfSignedDesc),
              value: _trustCert,
              onChanged: (v) => setState(() => _trustCert = v),
            ),
            const SizedBox(height: 4),
            // 按钮区：遗忘账号（如有已保存账号） | 测试连接 + 保存
            Wrap(
              alignment: WrapAlignment.spaceBetween,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (_hasStoredAccount) ...[
                      TextButton.icon(
                        onPressed: _saving ? null : _forgetAccount,
                        icon: const Icon(Icons.delete_forever, size: 18),
                        label: Text(l10n.syncPage_forgetAccount),
                        style: TextButton.styleFrom(
                          foregroundColor: Theme.of(context).colorScheme.error,
                        ),
                      ),
                      const SizedBox(width: 4),
                    ],
                  ],
                ),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (_hasStoredAccount)
                      TextButton.icon(
                        onPressed: () => setState(() => _hasAccount = true),
                        icon: const Icon(Icons.close, size: 18),
                        label: Text(l10n.common_cancel),
                      ),
                    OutlinedButton.icon(
                      onPressed: _saving ? null : _testConnectionFromForm,
                      icon: const Icon(Icons.network_check, size: 18),
                      label: Text(l10n.syncPage_testConnection),
                    ),
                    const SizedBox(width: 8),
                    FilledButton.icon(
                      onPressed: _saving ? null : _saveAccount,
                      icon: _saving
                          ? const SizedBox(
                              width: 16,
                              height: 16,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : const Icon(Icons.save),
                      label: Text(l10n.syncPage_save),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle({super.key, required this.title});
  final String title;

  @override
  Widget build(BuildContext context) {
    return Text(title, style: Theme.of(context).textTheme.titleMedium);
  }
}

class _StatRow extends StatelessWidget {
  const _StatRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: theme.textTheme.bodyMedium),
          Text(value,
              style: theme.textTheme.bodyMedium
                  ?.copyWith(fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }
}

class _ResultView extends StatelessWidget {
  const _ResultView({required this.result, this.running = false});
  final ConnectionTestResult result;
  /// 是否仍在测试中（running=true 时 pending 步骤显示 spinner）。
  final bool running;

  /// 是否有步骤仍在执行中。
  bool get _hasPending =>
      result.step1Status == StepStatus.pending ||
      result.step2Status == StepStatus.pending ||
      result.step3Status == StepStatus.pending;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final showSummary = !running || !_hasPending;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _step(
          l10n.syncPage_testStep1,
          _step1Content(l10n),
          result.step1Status,
        ),
        _step(
          l10n.syncPage_testStep2,
          _step2Content(l10n),
          result.step2Status,
        ),
        _step(
          l10n.syncPage_testStep3,
          _step3Content(l10n),
          result.step3Status,
        ),
        const SizedBox(height: 4),
        if (showSummary)
          Row(
            children: [
              Icon(
                result.success ? Icons.check_circle : Icons.cancel,
                color: result.success ? Colors.green : Colors.red,
                size: 18,
              ),
              const SizedBox(width: 6),
              Text(result.success ? l10n.syncPage_testPassed : l10n.syncPage_testFailed,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: result.success ? Colors.green : Colors.red,
                  )),
              if (result.elapsedMs > 0)
                Padding(
                  padding: const EdgeInsets.only(left: 12),
                  child: Text('${result.elapsedMs}ms',
                      style: const TextStyle(color: Colors.grey)),
                ),
            ],
          ),
      ],
    );
  }

  /// 构造步骤1的展示内容（本地化摘要 + 技术细节）。
  String? _step1Content(AppLocalizations l10n) {
    switch (result.step1Status) {
      case StepStatus.ok:
        final summary = l10n.syncPage_testStep1Ok(result.step1StatusCode);
        return result.step1Detail != null
            ? '$summary\n${result.step1Detail}'
            : summary;
      case StepStatus.fail:
        return l10n.syncPage_testStepFail(result.step1Error ?? '');
      case StepStatus.skipped:
      case StepStatus.pending:
        return null;
    }
  }

  /// 构造步骤2的展示内容。
  String? _step2Content(AppLocalizations l10n) {
    switch (result.step2Status) {
      case StepStatus.ok:
        final summary = l10n.syncPage_testStep2Ok(result.step2CalendarCount);
        return result.step2Detail != null
            ? '$summary\n${result.step2Detail}'
            : summary;
      case StepStatus.fail:
        return l10n.syncPage_testStepFail(result.step2Error ?? '');
      case StepStatus.skipped:
      case StepStatus.pending:
        return null;
    }
  }

  /// 构造步骤3的展示内容。
  String? _step3Content(AppLocalizations l10n) {
    switch (result.step3Status) {
      case StepStatus.ok:
        return l10n.syncPage_testStep3Ok(result.step3VTodoCount);
      case StepStatus.fail:
        return l10n.syncPage_testStepFail(result.step3Error ?? '');
      case StepStatus.skipped:
        return l10n.syncPage_testStep3Skipped;
      case StepStatus.pending:
        return null;
    }
  }

  Widget _step(String title, String? content, StepStatus status) {
    final showSpinner = running && status == StepStatus.pending;
    final iconData = switch (status) {
      StepStatus.ok => Icons.check,
      StepStatus.fail => Icons.close,
      StepStatus.skipped => Icons.remove,
      StepStatus.pending => Icons.remove,
    };
    final iconColor = switch (status) {
      StepStatus.ok => Colors.green,
      StepStatus.fail => Colors.red,
      StepStatus.skipped => Colors.grey,
      StepStatus.pending => Colors.grey,
    };
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // pending 且测试中：显示 spinner；否则显示状态图标
          if (showSpinner)
            const SizedBox(
              width: 16,
              height: 16,
              child: CircularProgressIndicator(strokeWidth: 2),
            )
          else
            Icon(iconData, size: 16, color: iconColor),
          const SizedBox(width: 6),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
                if (content != null)
                  Container(
                    margin: const EdgeInsets.only(top: 2),
                    padding: const EdgeInsets.all(6),
                    decoration: BoxDecoration(
                      color: Colors.black12,
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: SelectableText(
                      content,
                      style: const TextStyle(
                        fontFamily: 'monospace',
                        fontSize: 12,
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _AutoSyncIntervalSelector extends StatelessWidget {
  const _AutoSyncIntervalSelector({required this.ref});

  final WidgetRef ref;

  @override
  Widget build(BuildContext context) {
    final interval = ref.watch(autoSyncIntervalProvider);
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(l10n.syncPage_syncInterval, style: theme.textTheme.bodyMedium),
            ),
            DropdownButton<int>(
              value: interval,
              items: [
                DropdownMenuItem(value: 5, child: Text(l10n.syncPage_interval5min)),
                DropdownMenuItem(value: 10, child: Text(l10n.syncPage_interval10min)),
                DropdownMenuItem(value: 15, child: Text(l10n.syncPage_interval15min)),
                DropdownMenuItem(value: 30, child: Text(l10n.syncPage_interval30min)),
              ],
              onChanged: (v) {
                if (v != null) {
                  ref.read(autoSyncIntervalProvider.notifier).state = v;
                  ref.read(syncControllerProvider.notifier).restartAutoSyncTimer();
                }
              },
            ),
          ],
        ),
        const SizedBox(height: 4),
        Text(
          l10n.syncPage_intervalDesc,
          style: theme.textTheme.bodySmall?.copyWith(
            color: theme.colorScheme.outline,
          ),
        ),
      ],
    );
  }
}

// ════════════════════════════════════════════════════════════════
//  日志弹窗
// ════════════════════════════════════════════════════════════════

class _LogDialog extends StatefulWidget {
  const _LogDialog();

  @override
  State<_LogDialog> createState() => _LogDialogState();
}

class _LogDialogState extends State<_LogDialog> {
  StreamSubscription<LogEntry>? _sub;
  final List<LogEntry> _logs = [];
  bool _autoScroll = true;
  final _scrollCtrl = ScrollController();

  @override
  void initState() {
    super.initState();
    _logs.addAll(AppLogger.instance.entries);
    _sub = AppLogger.instance.stream.listen((e) {
      if (!mounted) return;
      setState(() => _logs.add(e));
      if (_autoScroll) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (_scrollCtrl.hasClients) {
            _scrollCtrl.jumpTo(_scrollCtrl.position.maxScrollExtent);
          }
        });
      }
    });
  }

  @override
  void dispose() {
    _sub?.cancel();
    _scrollCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;

    return Dialog(
      insetPadding: const EdgeInsets.all(24),
      child: SizedBox(
        width: double.maxFinite,
        height: MediaQuery.of(context).size.height * 0.7,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Row(
                children: [
                  Text(l10n.syncPage_logCount(_logs.length),
                      style: theme.textTheme.titleMedium),
                  const Spacer(),
                  IconButton(
                    icon: const Icon(Icons.close, size: 20),
                    tooltip: l10n.syncPage_close,
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                ],
              ),
            ),
            Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
              child: Row(
                children: [
                  Text(l10n.syncPage_autoScroll, style: theme.textTheme.bodySmall),
                  const Spacer(),
                  Switch(
                    value: _autoScroll,
                    onChanged: (v) => setState(() => _autoScroll = v),
                    materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),
                  const SizedBox(width: 12),
                  DropdownButton<LogLevel>(
                    value: AppLogger.instance.minLevel,
                    items: const [
                      DropdownMenuItem(
                        value: LogLevel.debug,
                        child: Text('DEBUG', style: TextStyle(fontSize: 12)),
                      ),
                      DropdownMenuItem(
                        value: LogLevel.info,
                        child: Text('INFO', style: TextStyle(fontSize: 12)),
                      ),
                      DropdownMenuItem(
                        value: LogLevel.warning,
                        child: Text('WARN', style: TextStyle(fontSize: 12)),
                      ),
                      DropdownMenuItem(
                        value: LogLevel.error,
                        child: Text('ERROR', style: TextStyle(fontSize: 12)),
                      ),
                    ],
                    onChanged: (v) {
                      if (v != null) {
                        AppLogger.instance.minLevel = v;
                      }
                    },
                    underline: const SizedBox(),
                  ),
                  const SizedBox(width: 8),
                  if (_logs.isNotEmpty)
                    IconButton(
                      icon: const Icon(Icons.cleaning_services_outlined,
                          size: 18),
                      tooltip: l10n.syncPage_clearLog,
                      onPressed: () => setState(() {
                        AppLogger.instance.clear();
                        _logs.clear();
                      }),
                      padding: const EdgeInsets.all(4),
                    ),
                ],
              ),
            ),
            const Divider(height: 1),
            Expanded(
              child: _logs.isEmpty
                  ? Center(
                      child: Text(l10n.syncPage_noLogs,
                          style: const TextStyle(color: Colors.grey)))
                  : SelectionArea(
                      child: ListView.builder(
                        controller: _scrollCtrl,
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 4),
                        itemCount: _logs.length,
                        itemBuilder: (context, i) =>
                            _LogTile(entry: _logs[i]),
                      ),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

class _LogTile extends StatelessWidget {
  const _LogTile({required this.entry});
  final LogEntry entry;

  Color _color() => switch (entry.level) {
        LogLevel.debug => Colors.grey,
        LogLevel.info => Colors.blue,
        LogLevel.warning => Colors.orange,
        LogLevel.error => Colors.red,
      };

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 1),
      child: Text.rich(
        TextSpan(
          style: const TextStyle(
            fontFamily: 'monospace',
            fontSize: 11,
            color: Colors.black87,
            height: 1.3,
          ),
          children: [
            TextSpan(
              text: '${entry.timestamp.toIso8601String().substring(11, 23)} ',
              style: TextStyle(color: _color(), fontWeight: FontWeight.bold),
            ),
            TextSpan(
              text: '${entry.level.label} ',
              style: TextStyle(color: _color(), fontWeight: FontWeight.bold),
            ),
            if (entry.tag != null)
              TextSpan(
                text: '[${entry.tag}] ',
                style: const TextStyle(color: Colors.purple),
              ),
            TextSpan(text: entry.message),
            if (entry.error != null)
              TextSpan(
                text: '\n  ↳ ${entry.error}',
                style: const TextStyle(color: Colors.redAccent),
              ),
          ],
        ),
      ),
    );
  }
}
