import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../core/utils/platform_info.dart';
import '../data/providers.dart';
import '../features/calendars/calendars_page.dart';
import '../features/settings/settings_page.dart';
import '../features/sync/sync_page.dart';
import '../features/tasks/task_detail_page.dart';
import '../features/tasks/task_page.dart';
import '../l10n/app_localizations.dart';

/// 路由配置 Provider。
final appRouterProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: '/tasks',
    routes: <RouteBase>[
      ShellRoute(
        builder: (context, state, child) => _AppScaffold(
          location: state.uri.toString(),
          child: child,
        ),
        routes: [
          GoRoute(
            path: '/tasks',
            name: 'tasks',
            builder: (context, state) => const TaskPage(),
            routes: [
              GoRoute(
                path: ':id',
                name: 'taskDetail',
                builder: (context, state) =>
                    TaskDetailPage(taskId: state.pathParameters['id']!),
              ),
            ],
          ),
          GoRoute(
            path: '/calendars',
            name: 'calendars',
            builder: (context, state) => const CalendarsPage(),
          ),
          GoRoute(
            path: '/sync',
            name: 'sync',
            builder: (context, state) => const SyncPage(),
          ),
          GoRoute(
            path: '/settings',
            name: 'settings',
            builder: (context, state) => const SettingsPage(),
          ),
        ],
      ),
    ],
  );
});

/// 主框架：侧边导航栏 + 内容区。
class _AppScaffold extends ConsumerStatefulWidget {
  const _AppScaffold({required this.location, required this.child});

  final String location;
  final Widget child;

  @override
  ConsumerState<_AppScaffold> createState() => _AppScaffoldState();
}

class _AppScaffoldState extends ConsumerState<_AppScaffold>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<Offset> _slide;
  String? _lastTopRoute;

  /// 启动时的账号检查是否已完成（全局静态，确保仅执行一次）。
  static bool _initialAccountCheckDone = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 280),
      vsync: this,
    );
    _slide = Tween<Offset>(
      begin: const Offset(1.0, 0.0),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic));
    _controller.value = 1.0; // 首次显示无需动画
    _lastTopRoute = _topRoute(widget.location);

    // 启动时检查是否已配置账号，未配置则自动跳转到同步页
    if (!_initialAccountCheckDone) {
      _initialAccountCheckDone = true;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _checkAccountAndRedirect();
      });
    }
  }

  /// 检查账号配置状态，未配置则跳转到同步页。
  Future<void> _checkAccountAndRedirect() async {
    final storage = await ref.read(accountStorageProvider.future);
    final account = await storage.load();
    if (account == null && mounted) {
      context.go('/sync');
    }
  }

  @override
  void didUpdateWidget(_AppScaffold oldWidget) {
    super.didUpdateWidget(oldWidget);
    final current = _topRoute(widget.location);
    if (_lastTopRoute != current) {
      _controller.forward(from: 0.0);
    }
    _lastTopRoute = current;
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  /// 提取顶级路由路径（同功能区内的子路由切换不触发动画）。
  String _topRoute(String location) {
    final parts = location.split('/');
    if (parts.length >= 2) return '/${parts[1]}';
    return location;
  }

  @override
  Widget build(BuildContext context) {
    final index = _selectedIndex(widget.location);
    final isMobile = PlatformInfo.isMobile;
    final l10n = AppLocalizations.of(context)!;

    if (isMobile) {
      // 手机端：底端导航栏
      return Scaffold(
        body: SlideTransition(
          position: _slide,
          child: widget.child,
        ),
        bottomNavigationBar: NavigationBar(
          selectedIndex: index,
          onDestinationSelected: (i) => context.go(_pathForIndex(i)),
          destinations: [
            NavigationDestination(
              icon: const Icon(Icons.checklist_outlined),
              selectedIcon: const Icon(Icons.checklist),
              label: l10n.nav_tasks,
            ),
            NavigationDestination(
              icon: const Icon(Icons.calendar_month_outlined),
              selectedIcon: const Icon(Icons.calendar_month),
              label: l10n.nav_calendars,
            ),
            NavigationDestination(
              icon: const Icon(Icons.sync_outlined),
              selectedIcon: const Icon(Icons.sync),
              label: l10n.nav_sync,
            ),
            NavigationDestination(
              icon: const Icon(Icons.settings_outlined),
              selectedIcon: const Icon(Icons.settings),
              label: l10n.nav_settings,
            ),
          ],
        ),
      );
    }

    // 桌面端：侧边导航栏
    return Scaffold(
      body: Row(
        children: [
          // 收缩显示：仅图标，不显示标题，悬浮 Tooltip 提供说明
          NavigationRail(
            selectedIndex: index,
            onDestinationSelected: (i) => context.go(_pathForIndex(i)),
            extended: false,
            minWidth: 56,
            minExtendedWidth: 56,
            labelType: NavigationRailLabelType.none,
            destinations: [
              NavigationRailDestination(
                icon: Tooltip(
                  message: l10n.nav_tasks,
                  child: const Icon(Icons.checklist_outlined),
                ),
                selectedIcon: Tooltip(
                  message: l10n.nav_tasks,
                  child: const Icon(Icons.checklist),
                ),
                label: Text(l10n.nav_tasks),
              ),
              NavigationRailDestination(
                icon: Tooltip(
                  message: l10n.nav_calendars,
                  child: const Icon(Icons.calendar_month_outlined),
                ),
                selectedIcon: Tooltip(
                  message: l10n.nav_calendars,
                  child: const Icon(Icons.calendar_month),
                ),
                label: Text(l10n.nav_calendars),
              ),
              NavigationRailDestination(
                icon: Tooltip(
                  message: l10n.nav_sync,
                  child: const Icon(Icons.sync_outlined),
                ),
                selectedIcon: Tooltip(
                  message: l10n.nav_sync,
                  child: const Icon(Icons.sync),
                ),
                label: Text(l10n.nav_sync),
              ),
              NavigationRailDestination(
                icon: Tooltip(
                  message: l10n.nav_settings,
                  child: const Icon(Icons.settings_outlined),
                ),
                selectedIcon: Tooltip(
                  message: l10n.nav_settings,
                  child: const Icon(Icons.settings),
                ),
                label: Text(l10n.nav_settings),
              ),
            ],
          ),
          const VerticalDivider(width: 1),
          // 内容区：切换功能页时从右侧滑入
          Expanded(
            child: SlideTransition(
              position: _slide,
              child: widget.child,
            ),
          ),
        ],
      ),
    );
  }

  int _selectedIndex(String location) {
    if (location.startsWith('/tasks')) return 0;
    if (location.startsWith('/calendars')) return 1;
    if (location.startsWith('/sync')) return 2;
    if (location.startsWith('/settings')) return 3;
    return 0;
  }

  String _pathForIndex(int i) => switch (i) {
        0 => '/tasks',
        1 => '/calendars',
        2 => '/sync',
        3 => '/settings',
        _ => '/tasks',
      };
}
