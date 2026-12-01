import 'package:english_for_children/core/settings/app_settings_storage.dart';
import 'package:english_for_children/core/settings/immersion_mode_controller.dart';
import 'package:english_for_children/core/widgets/immersion_mode_toggle_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockAppSettingsStorage extends Mock implements AppSettingsStorage {}

void main() {
  late MockAppSettingsStorage mockStorage;

  setUp(() {
    mockStorage = MockAppSettingsStorage();
    when(() => mockStorage.writeEnglishOnly(any())).thenAnswer((_) async {});
  });

  group('ImmersionModeController & ToggleButton Tests', () {
    test('init loads stored EnglishOnly setting and tr() chooses text', () async {
      when(() => mockStorage.readEnglishOnly()).thenAnswer((_) async => true);

      await ImmersionModeController.instance.init(mockStorage);
      expect(ImmersionModeController.instance.isEnglishOnly, isTrue);
      expect(ImmersionModeController.instance.tr('Привет', 'Hello'), 'Hello');

      await ImmersionModeController.instance.toggle();
      expect(ImmersionModeController.instance.isEnglishOnly, isFalse);
      expect(ImmersionModeController.instance.tr('Привет', 'Hello'), 'Привет');
      verify(() => mockStorage.writeEnglishOnly(false)).called(1);
    });

    testWidgets('ImmersionModeToggleButton switches between RU/EN and EN Only', (tester) async {
      when(() => mockStorage.readEnglishOnly()).thenAnswer((_) async => false);
      await ImmersionModeController.instance.init(mockStorage);

      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: Center(child: ImmersionModeToggleButton()),
          ),
        ),
      );

      expect(find.text('RU/EN'), findsOneWidget);
      expect(find.text('EN Only'), findsNothing);

      await tester.tap(find.byType(ImmersionModeToggleButton));
      await tester.pumpAndSettle();

      expect(ImmersionModeController.instance.isEnglishOnly, isTrue);
      expect(find.text('EN Only'), findsOneWidget);
      verify(() => mockStorage.writeEnglishOnly(true)).called(1);
    });
  });
}
