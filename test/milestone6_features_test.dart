import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:english_for_children/core/database/app_database.dart';
import 'package:english_for_children/core/navigation/app_shell_controller.dart';
import 'package:english_for_children/core/result/result.dart';
import 'package:english_for_children/core/settings/app_settings_storage.dart';
import 'package:english_for_children/core/settings/immersion_mode_controller.dart';
import 'package:english_for_children/core/update/web_update_checker.dart';
import 'package:english_for_children/features/ib_myp/domain/services/cohesive_devices_analyzer.dart';
import 'package:english_for_children/features/srs/domain/entities/srs_card_entity.dart';
import 'package:english_for_children/features/srs/domain/repositories/srs_repository.dart';
import 'package:english_for_children/features/srs/presentation/screens/vocab_import_screen.dart';
import 'package:english_for_children/features/srs/presentation/srs_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockDio extends Mock implements Dio {}

class MockSrsRepository extends Mock implements SrsRepository {}

class MockSettingsStorage extends Mock implements AppSettingsStorage {}

class FakeSrsCardEntity extends Fake implements SrsCardEntity {}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() {
    registerFallbackValue(FakeSrsCardEntity());
  });

  group('Milestone 6 Features Tests', () {
    test('Incremental Drift seeding adds new IDs without resetting SRS progress', () async {
      final db = AppDatabase(NativeDatabase.memory());
      addTearDown(db.close);

      await db.seedDatabaseIfEmpty();
      final before = await db.getAllSrsCards();
      expect(before, isNotEmpty);

      final first = before.first;
      final futureDue = DateTime.now().add(const Duration(days: 14));
      await db.updateSrsCard(
        SrsCardsCompanion(
          id: Value(first.id),
          frontEnglish: Value(first.frontEnglish),
          backRussian: Value(first.backRussian),
          dueAt: Value(futureDue),
          reps: const Value(5),
        ),
      );

      final extraSeed = jsonEncode([
        {
          'id': first.id,
          'frontEnglish': first.frontEnglish,
          'backRussian': first.backRussian,
          'level': 'B1',
          'category': 'OGE_Topic',
        },
        {
          'id': 'srs_w_ota_test_999',
          'frontEnglish': 'breakthrough',
          'backRussian': 'прорыв',
          'level': 'B2',
          'category': 'OTA_Pack',
        },
      ]);

      await db.syncTableSeedFromJson('assets/seed/srs_seed.json', extraSeed);
      final after = await db.getAllSrsCards();

      expect(after.any((c) => c.id == 'srs_w_ota_test_999'), isTrue);
      final preserved = after.firstWhere((c) => c.id == first.id);
      expect(preserved.reps, 5);
    });

    test('Drift caches OTA content packs and persists writing drafts', () async {
      final db = AppDatabase(NativeDatabase.memory());
      addTearDown(db.close);

      await db.upsertCachedContentPack(
        assetPath: 'assets/seed/srs_seed.json',
        contentHash: 'abc123',
        jsonPayload: '[]',
      );
      final cached = await db.getCachedContentPack('assets/seed/srs_seed.json');
      expect(cached?.contentHash, 'abc123');
      expect(cached?.jsonPayload, '[]');

      await db.upsertWritingDraft(
        WritingDraftsCompanion(
          id: const Value('oge_email_ben'),
          mode: const Value('OGE_EMAIL'),
          title: const Value('Email to Ben'),
          content: const Value('Dear Ben,\nThanks for your email!'),
          wordCount: const Value(6),
          updatedAt: Value(DateTime.now()),
        ),
      );
      final draft = await db.getWritingDraft('oge_email_ben');
      expect(draft?.content, contains('Dear Ben'));
      expect(draft?.wordCount, 6);
    });

    test('WebUpdateChecker detects new remote commit SHA', () async {
      final mockDio = MockDio();
      when(() => mockDio.get<dynamic>(any())).thenAnswer(
        (_) async => Response<dynamic>(
          requestOptions: RequestOptions(path: 'build_meta.json'),
          data: {'sha': 'newsha999'},
          statusCode: 200,
        ),
      );

      final checker = WebUpdateChecker.forTest(
        dio: mockDio,
        currentSha: 'oldsha111',
        isWeb: true,
      );
      final hasUpdate = await checker.checkForUpdates();
      expect(hasUpdate, isTrue);
      expect(checker.value.updateAvailable, isTrue);
      expect(checker.value.latestSha, 'newsha999');
    });

    test('CohesiveDevicesAnalyzer detects repeated words and OGE email structure', () {
      const analyzer = CohesiveDevicesAnalyzer();
      const sampleEmail = '''
Dear Ben,

Thanks for your email! It was awesome to hear from you.
My school club is awesome because the awesome students learn robotics.

Write back soon!
Best wishes,
Alex
''';

      final repeated = analyzer.findRepeatedWords(sampleEmail);
      expect(repeated['awesome'], 3);
      expect(repeated.containsKey('from'), isFalse);

      final structure = analyzer.evaluateOgeEmailStructure(sampleEmail);
      expect(structure.hasGreeting, isTrue);
      expect(structure.hasThanks, isTrue);
      expect(structure.hasFutureContact, isTrue);
      expect(structure.hasSignOff, isTrue);
      expect(structure.completedChecks, 4);
    });

    test('AppShellController switches tabs and exam filters cleanly', () {
      final shell = AppShellController.instance;
      shell.setTab(2, examsFilter: 3);
      expect(shell.currentTabIndex, 2);
      expect(shell.examsFilterIndex, 3);
      shell.setTab(0, examsFilter: 0);
      expect(shell.currentTabIndex, 0);
    });

    testWidgets('VocabImportScreen parses pasted lines and saves cards to repository',
        (tester) async {
      final mockStorage = MockSettingsStorage();
      when(() => mockStorage.readEnglishOnly()).thenAnswer((_) async => false);
      await ImmersionModeController.instance.init(mockStorage);

      final mockSrsRepo = MockSrsRepository();
      when(() => mockSrsRepo.getDueCards()).thenAnswer((_) async => const Result.success([]));
      when(() => mockSrsRepo.getAllCards()).thenAnswer((_) async => const Result.success([]));
      final addedCards = <SrsCardEntity>[];
      when(() => mockSrsRepo.addCard(any())).thenAnswer((inv) async {
        addedCards.add(inv.positionalArguments.first as SrsCardEntity);
        return const Result.success(null);
      });

      await tester.pumpWidget(
        RepositoryProvider<SrsRepository>.value(
          value: mockSrsRepo,
          child: BlocProvider<SrsBloc>(
            create: (_) => SrsBloc(repository: mockSrsRepo),
            child: const MaterialApp(home: VocabImportScreen()),
          ),
        ),
      );

      await tester.tap(find.text('Подставить пример'));
      await tester.pumpAndSettle();

      expect(find.textContaining('Предпросмотр (2)'), findsOneWidget);

      await tester.drag(find.byType(ListView), const Offset(0, -400));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Добавить 2 карт. в SRS'));
      await tester.pumpAndSettle();

      expect(addedCards.length, 2);
      expect(addedCards.first.frontEnglish, 'resilient');
    });
  });
}
