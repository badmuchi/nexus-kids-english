import 'package:flutter/material.dart';
import 'app_settings_storage.dart';

/// Manages Light/Dark/System theme mode and persists changes via [AppSettingsStorage].
class ThemeModeController extends ValueNotifier<ThemeMode> {
  ThemeModeController._() : super(ThemeMode.system);

  static final ThemeModeController instance = ThemeModeController._();
  AppSettingsStorage? _storage;

  Future<void> init([AppSettingsStorage? storage]) async {
    if (storage != null) {
      _storage = storage;
    }
    if (_storage != null) {
      value = await _storage!.readThemeMode();
    }
  }

  bool isDarkActive(Brightness platformBrightness) {
    return value == ThemeMode.dark ||
        (value == ThemeMode.system && platformBrightness == Brightness.dark);
  }

  Future<void> toggle(Brightness platformBrightness) async {
    final nextMode =
        isDarkActive(platformBrightness) ? ThemeMode.light : ThemeMode.dark;
    await setThemeMode(nextMode);
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    if (value == mode) return;
    value = mode;
    await _storage?.writeThemeMode(mode);
  }
}
