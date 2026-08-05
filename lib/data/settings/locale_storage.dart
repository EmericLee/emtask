import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// 语言偏好枚举。
///
/// 用于设置页语言切换与 [LocaleStorage] 持久化。
enum LocalePreference {
  /// 跟随系统。
  system,
  /// 简体中文。
  zh,
  /// 繁体中文。
  zhTW,
  /// English。
  en;

  /// 解析为 [MaterialApp.locale] 参数；system 返回 null（跟随系统）。
  Locale? get locale => switch (this) {
        LocalePreference.system => null,
        LocalePreference.zh => const Locale('zh', 'CN'),
        LocalePreference.zhTW => const Locale('zh', 'TW'),
        LocalePreference.en => const Locale('en', 'US'),
      };

  /// 持久化字符串。
  String get value => switch (this) {
        LocalePreference.system => 'system',
        LocalePreference.zh => 'zh',
        LocalePreference.zhTW => 'zh_TW',
        LocalePreference.en => 'en',
      };

  /// 从持久化字符串解析，未知值回退到跟随系统。
  static LocalePreference fromValue(String? v) => switch (v) {
        'zh' => LocalePreference.zh,
        'zh_TW' => LocalePreference.zhTW,
        'en' => LocalePreference.en,
        _ => LocalePreference.system,
      };
}

/// 语言偏好持久化（基于 SharedPreferences）。
///
/// 存储：语言偏好（system/zh/zh_TW/en），默认跟随系统。
class LocaleStorage {
  LocaleStorage(this._prefs);

  static const _keyLocale = 'locale_preference';

  final SharedPreferences _prefs;

  /// 当前语言偏好（默认跟随系统）。
  LocalePreference get localePreference =>
      LocalePreference.fromValue(_prefs.getString(_keyLocale));

  Future<void> saveLocalePreference(LocalePreference preference) =>
      _prefs.setString(_keyLocale, preference.value);
}
