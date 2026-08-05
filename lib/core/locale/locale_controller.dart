import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/providers.dart';
import '../../data/settings/locale_storage.dart';

// 重新导出 LocalePreference，使消费者仅导入本文件即可获取全部语言相关类型。
export '../../data/settings/locale_storage.dart' show LocalePreference;

/// 语言偏好存储 Provider。
final localeStorageProvider = FutureProvider<LocaleStorage>((ref) async {
  final prefs = await ref.watch(sharedPreferencesProvider.future);
  return LocaleStorage(prefs);
});

/// 语言控制器：读取/修改语言偏好，并持久化。
///
/// [storage] 为 null 时仅维护内存状态（用于初始化阶段）。
class LocaleController extends StateNotifier<LocalePreference> {
  LocaleController({LocaleStorage? storage})
      : _storage = storage,
        super(storage?.localePreference ?? LocalePreference.system);

  final LocaleStorage? _storage;

  Future<void> setPreference(LocalePreference preference) async {
    state = preference;
    await _storage?.saveLocalePreference(preference);
  }
}

/// 语言控制器 Provider。
///
/// 注：当 [localeStorageProvider] 尚未加载完成时返回默认状态（跟随系统）；
/// 加载完成后会自动重建以读取持久化值。
final localeControllerProvider =
    StateNotifierProvider<LocaleController, LocalePreference>((ref) {
  final storage = ref.watch(localeStorageProvider).valueOrNull;
  return LocaleController(storage: storage);
});
