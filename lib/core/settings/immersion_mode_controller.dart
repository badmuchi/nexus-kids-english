import 'package:flutter/foundation.dart';

class ImmersionModeController extends ValueNotifier<bool> {
  ImmersionModeController._() : super(false);

  static final ImmersionModeController instance = ImmersionModeController._();

  bool get isEnglishOnly => value;

  String tr(String ru, String en) => value ? en : ru;

  Future<void> init() async {}

  Future<void> toggle() async {
    await setEnglishOnly(!value);
  }

  Future<void> setEnglishOnly(bool enabled) async {
    if (value == enabled) return;
    value = enabled;
  }
}
