import 'package:flutter/foundation.dart';
import 'app_settings_storage.dart';

class ImmersionModeController extends ValueNotifier<bool> {
  ImmersionModeController._() : super(false);

  static final ImmersionModeController instance = ImmersionModeController._();
  AppSettingsStorage? _storage;

  bool get isEnglishOnly => value;

  String tr(String ru, String en) => value ? en : ru;

  Future<void> init([AppSettingsStorage? storage]) async {
    if (storage != null) {
      _storage = storage;
    }
    if (_storage != null) {
      value = await _storage!.readEnglishOnly();
    }
  }

  Future<void> toggle() async {
    await setEnglishOnly(!value);
  }

  Future<void> setEnglishOnly(bool enabled) async {
    if (value == enabled) return;
    value = enabled;
    await _storage?.writeEnglishOnly(enabled);
  }
}
