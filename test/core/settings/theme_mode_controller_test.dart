import 'package:english_for_children/core/settings/app_settings_storage.dart';
import 'package:english_for_children/core/settings/theme_mode_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockAppSettingsStorage extends Mock implements AppSettingsStorage {}

void main() {
  late MockAppSettingsStorage mockStorage;

  setUpAll(() {
    registerFallbackValue(ThemeMode.system);
  });

  setUp(() {
    mockStorage = MockAppSettingsStorage();
    when(() => mockStorage.writeThemeMode(any())).thenAnswer((_) async {});
  });

  group('ThemeModeController Tests', () {
    test('init loads stored ThemeMode from AppSettingsStorage', () async {
      when(() => mockStorage.readThemeMode())
          .thenAnswer((_) async => ThemeMode.dark);

      await ThemeModeController.instance.init(mockStorage);
      expect(ThemeModeController.instance.value, ThemeMode.dark);
    });

    test('toggle switches from light to dark and persists', () async {
      when(() => mockStorage.readThemeMode())
          .thenAnswer((_) async => ThemeMode.light);
      await ThemeModeController.instance.init(mockStorage);

      await ThemeModeController.instance.toggle(Brightness.light);

      expect(ThemeModeController.instance.value, ThemeMode.dark);
      verify(() => mockStorage.writeThemeMode(ThemeMode.dark)).called(1);
    });

    test('toggle from system mode respects active platform brightness', () async {
      when(() => mockStorage.readThemeMode())
          .thenAnswer((_) async => ThemeMode.system);
      await ThemeModeController.instance.init(mockStorage);

      await ThemeModeController.instance.toggle(Brightness.dark);

      expect(ThemeModeController.instance.value, ThemeMode.light);
      verify(() => mockStorage.writeThemeMode(ThemeMode.light)).called(1);
    });
  });
}
