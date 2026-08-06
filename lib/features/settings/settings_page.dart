import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:package_info_plus/package_info_plus.dart';

import '../../core/locale/locale_controller.dart';
import '../../core/theme/app_theme.dart';
import '../../core/theme/theme_controller.dart';
import '../../core/utils/platform_info.dart';
import '../../l10n/app_localizations.dart';
import '../tasks/task_providers.dart';

/// 应用版本信息 Provider（仅读取一次）。
final appVersionProvider = FutureProvider<String>((ref) async {
  final info = await PackageInfo.fromPlatform();
  return '${info.version}+${info.buildNumber}';
});

/// 主题预设的本地化名称。
///
/// AppThemePreset.name 仅作非 UI 场景的回退；显示时通过此函数查表获取当前语言名称。
String _presetName(AppLocalizations l10n, AppThemePreset preset) {
  return switch (preset.id) {
    'sky' => l10n.theme_sky,
    'meadow' => l10n.theme_meadow,
    'blossom' => l10n.theme_blossom,
    'forest' => l10n.theme_forest,
    'ocean' => l10n.theme_ocean,
    'rose' => l10n.theme_rose,
    'slate' => l10n.theme_slate,
    'midnight' => l10n.theme_midnight,
    'cosmos' => l10n.theme_cosmos,
    'amethyst' => l10n.theme_amethyst,
    'obsidian' => l10n.theme_obsidian,
    _ => preset.name,
  };
}

/// 设置页：外观 + 任务列表显示 + 关于。
class SettingsPage extends ConsumerWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.settings_title)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // 主题选择
          Text(l10n.settings_appearance,
              style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 12),
          _ThemeSelector(ref: ref),
          const SizedBox(height: 24),
          // 语言选择
          Text(l10n.settings_language,
              style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          _LanguageSelector(ref: ref),
          const SizedBox(height: 24),
          // 任务列表显示设置
          Text(l10n.settings_taskList,
              style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          _OrphanModeSelector(ref: ref),
          const SizedBox(height: 12),
          // 日期字段是否显示时间
          SwitchListTile(
            title: Text(l10n.settings_showTimeInDate),
            subtitle: Text(l10n.settings_showTimeInDateDesc),
            value: ref.watch(showTimeInDateFieldProvider),
            onChanged: (v) =>
                ref.read(showTimeInDateFieldProvider.notifier).state = v,
          ),
          const SizedBox(height: 24),
          Card(
            child: ListTile(
              leading: const Icon(Icons.info_outline),
              title: Text(l10n.settings_about),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(l10n.settings_aboutPlatform(
                      PlatformInfo.platformName)),
                  Consumer(builder: (context, ref, _) {
                    final version = ref.watch(appVersionProvider);
                    return version.when(
                      data: (v) => Text(l10n.settings_version(v),
                          style: Theme.of(context).textTheme.bodySmall),
                      loading: () => const SizedBox.shrink(),
                      error: (_, _) => const SizedBox.shrink(),
                    );
                  }),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// 主题选择器：预设色块网格 + 明暗模式切换。
class _ThemeSelector extends StatelessWidget {
  const _ThemeSelector({required this.ref});

  final WidgetRef ref;

  @override
  Widget build(BuildContext context) {
    final themeState = ref.watch(themeControllerProvider);
    final controller = ref.read(themeControllerProvider.notifier);
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;

    final preset = themeState.preset;
    final forcedBrightness = preset.brightness; // null / light / dark

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // 明暗模式：浅色/深色类预设强制固定亮度，隐藏切换器并提示；中色类跟随全局模式
        if (forcedBrightness != null)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
            child: Row(
              children: [
                Text(l10n.settings_mode, style: theme.textTheme.labelLarge),
                const SizedBox(width: 12),
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 12, vertical: 10),
                    decoration: BoxDecoration(
                      color: theme.colorScheme.surfaceContainerHighest
                          .withValues(alpha: 0.4),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          preset.forceDark ? Icons.dark_mode : Icons.light_mode,
                          size: 18,
                          color: theme.colorScheme.outline,
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            preset.forceDark
                                ? l10n.settings_darkPresetFixed
                                : l10n.settings_lightPresetFixed,
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: theme.colorScheme.outline,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          )
        else
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
            child: Row(
              children: [
                Text(l10n.settings_mode, style: theme.textTheme.labelLarge),
                const SizedBox(width: 12),
                Expanded(
                  child: SegmentedButton<ThemeMode>(
                    segments: [
                      ButtonSegment(
                        value: ThemeMode.system,
                        icon: const Icon(Icons.brightness_auto, size: 18),
                        label: Text(l10n.common_followSystem),
                      ),
                      ButtonSegment(
                        value: ThemeMode.light,
                        icon: const Icon(Icons.light_mode, size: 18),
                        label: Text(l10n.settings_light),
                      ),
                      ButtonSegment(
                        value: ThemeMode.dark,
                        icon: const Icon(Icons.dark_mode, size: 18),
                        label: Text(l10n.settings_dark),
                      ),
                    ],
                    selected: {themeState.themeMode},
                    onSelectionChanged: (s) => controller.setThemeMode(s.first),
                  ),
                ),
              ],
            ),
          ),
        const SizedBox(height: 12),
        Text(l10n.settings_colorScheme, style: theme.textTheme.labelLarge),
        const SizedBox(height: 8),
        // 所有配色合在一起展示（浅色/中色/深色三类按列表顺序排列）
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            for (final p in AppTheme.presets)
              _ColorChip(
                preset: p,
                selected: p.id == themeState.presetId,
                onTap: () => controller.setPreset(p.id),
              ),
          ],
        ),
      ],
    );
  }
}

/// 语言选择器：跟随系统 / 简体中文 / 繁體中文 / English。
///
/// 语言名称始终以母语显示（如 English 不翻译为"英文"），便于用户在任意
/// 当前语言下找到目标语言。ChoiceChip + Wrap 自适应窄屏换行。
class _LanguageSelector extends StatelessWidget {
  const _LanguageSelector({required this.ref});

  final WidgetRef ref;

  @override
  Widget build(BuildContext context) {
    final preference = ref.watch(localeControllerProvider);
    final controller = ref.read(localeControllerProvider.notifier);
    final l10n = AppLocalizations.of(context)!;

    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        ChoiceChip(
          label: Text(l10n.common_followSystem),
          selected: preference == LocalePreference.system,
          onSelected: (_) =>
              controller.setPreference(LocalePreference.system),
        ),
        ChoiceChip(
          label: const Text('简体中文'),
          selected: preference == LocalePreference.zh,
          onSelected: (_) => controller.setPreference(LocalePreference.zh),
        ),
        ChoiceChip(
          label: const Text('繁體中文'),
          selected: preference == LocalePreference.zhTW,
          onSelected: (_) => controller.setPreference(LocalePreference.zhTW),
        ),
        ChoiceChip(
          label: const Text('English'),
          selected: preference == LocalePreference.en,
          onSelected: (_) => controller.setPreference(LocalePreference.en),
        ),
      ],
    );
  }
}

/// 标签过滤后孤儿任务的显示模式选择器。
class _OrphanModeSelector extends StatelessWidget {
  const _OrphanModeSelector({required this.ref});

  final WidgetRef ref;

  @override
  Widget build(BuildContext context) {
    final mode = ref.watch(orphanDisplayModeProvider);
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
          child: Row(
            children: [
              Text(l10n.settings_filterOrphan, style: theme.textTheme.labelLarge),
              const SizedBox(width: 12),
              Expanded(
                child: SegmentedButton<OrphanDisplayMode>(
                  segments: [
                    ButtonSegment(
                      value: OrphanDisplayMode.tree,
                      icon: const Icon(Icons.account_tree_outlined, size: 18),
                      label: Text(l10n.settings_orphanTree),
                    ),
                    ButtonSegment(
                      value: OrphanDisplayMode.prefix,
                      icon: const Icon(Icons.label_outline, size: 18),
                      label: Text(l10n.settings_orphanPrefix),
                    ),
                  ],
                  selected: {mode},
                  onSelectionChanged: (s) =>
                      ref.read(orphanDisplayModeProvider.notifier).state = s.first,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 4),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4),
          child: Text(
            mode == OrphanDisplayMode.tree
                ? l10n.settings_orphanTreeDesc
                : l10n.settings_orphanPrefixDesc,
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.colorScheme.outline,
            ),
          ),
        ),
      ],
    );
  }
}

/// 单个配色色块：展示该种子色生成的真实色板（primary、primaryContainer、
/// secondary、tertiary），让不同配色的区别直观可见，而非仅显示种子色圆点。
class _ColorChip extends StatelessWidget {
  const _ColorChip({
    required this.preset,
    required this.selected,
    required this.onTap,
  });

  final AppThemePreset preset;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    // 预览亮度：浅色类强制 light，深色类强制 dark，中色类跟随当前主题。
    // 中色类通过 AppTheme.schemeFor 生成中灰调背景，预览与实际应用效果一致。
    final brightness =
        preset.brightness ?? Theme.of(context).brightness;
    final scheme = AppTheme.schemeFor(preset, brightness);
    final name = _presetName(l10n, preset);
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Tooltip(
        message: name,
        child: Container(
          width: 72,
          padding: const EdgeInsets.fromLTRB(8, 10, 8, 8),
          decoration: BoxDecoration(
            color: scheme.surfaceContainerHigh,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: selected ? scheme.primary : scheme.outlineVariant,
              width: selected ? 2 : 1,
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // 主色圆球（primary）
              Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  color: scheme.primary,
                  shape: BoxShape.circle,
                ),
                child: selected
                    ? const Icon(Icons.check, color: Colors.white, size: 20)
                    : null,
              ),
              const SizedBox(height: 8),
              // 色板条：primaryContainer / secondary / tertiary
              // 这三色在不同种子色之间差异明显，便于区分
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _swatch(scheme.primaryContainer),
                  const SizedBox(width: 4),
                  _swatch(scheme.secondary),
                  const SizedBox(width: 4),
                  _swatch(scheme.tertiary),
                ],
              ),
              const SizedBox(height: 6),
              Text(
                name,
                style: TextStyle(
                  fontSize: 11,
                  color: scheme.onSurface,
                  fontWeight: selected ? FontWeight.w600 : FontWeight.normal,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _swatch(Color c) {
    return Container(
      width: 14,
      height: 14,
      decoration: BoxDecoration(
        color: c,
        shape: BoxShape.circle,
      ),
    );
  }
}
