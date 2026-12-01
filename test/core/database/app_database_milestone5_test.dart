import 'package:drift/native.dart';
import 'package:english_for_children/core/database/app_database.dart';
import 'package:english_for_children/core/result/result.dart';
import 'package:english_for_children/features/ib_portfolio/data/repositories/drift_ib_portfolio_repository.dart';
import 'package:english_for_children/features/mascot_wardrobe/data/repositories/local_mascot_wardrobe_repository.dart';
import 'package:english_for_children/features/mistakes/data/repositories/drift_mistakes_repository.dart';
import 'package:english_for_children/features/sparky_progress/data/repositories/drift_sparky_progress_repository.dart';
import 'package:english_for_children/features/sparky_progress/domain/entities/sparky_progress_entity.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late AppDatabase db;
  late DriftSparkyProgressRepository sparkyRepo;
  late DriftMistakesRepository mistakesRepo;
  late DriftIbPortfolioRepository portfolioRepo;
  late LocalMascotWardrobeRepository wardrobeRepo;

  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
    sparkyRepo = DriftSparkyProgressRepository(db);
    mistakesRepo = DriftMistakesRepository(db);
    portfolioRepo = DriftIbPortfolioRepository(db);
    wardrobeRepo = LocalMascotWardrobeRepository(db);
  });

  tearDown(() async {
    await db.close();
  });

  group('Milestone 5 Drift Persistence Tests', () {
    test('Sparky XP, voice recordings, daily quests, and 7-day history persist in Drift', () async {
      final initialRes = await sparkyRepo.loadDashboardBundle();
      expect(initialRes, isA<Success<SparkyDashboardBundle>>());
      final initial = (initialRes as Success<SparkyDashboardBundle>).value;
      expect(initial.stats.xp, 180);
      expect(initial.dailyQuests.length, 4);
      expect(initial.weeklyHistory.length, 7);

      final recRes = await sparkyRepo.recordActivity(
        activityType: SparkyActivityType.voiceRecording,
        xpEarned: 25,
        studyMinutes: 2,
      );
      final afterRec = (recRes as Success<SparkyDashboardBundle>).value;
      expect(afterRec.stats.xp, 205);
      expect(afterRec.stats.voiceRecordingsCount, 1);
      expect(afterRec.weeklyHistory.last.xpEarned, 25);
      expect(afterRec.weeklyHistory.last.voiceRecordings, 1);

      final voiceQuest =
          afterRec.dailyQuests.firstWhere((q) => q.questType == 'voice');
      expect(voiceQuest.canClaim, isTrue);

      final claimedRes = await sparkyRepo.claimDailyQuest(voiceQuest.id);
      final afterClaim = (claimedRes as Success<SparkyDashboardBundle>).value;
      expect(afterClaim.stats.xp, 205 + voiceQuest.xpReward);
      expect(afterClaim.stats.questsCompletedCount, 1);
    });

    test('MascotWardrobe spends real XP in Drift and refuses insufficient XP', () async {
      // Initial XP is 180
      final tooExpensive = await wardrobeRepo.unlockAccessory('acc_crown'); // costs 500 XP
      expect(tooExpensive, isA<Failure<void>>());

      // Affordable accessory: acc_sunglasses costs 200 XP -> earn 30 XP first
      await sparkyRepo.recordActivity(
        activityType: SparkyActivityType.duelWon,
        xpEarned: 30,
      );
      final unlockOk = await wardrobeRepo.unlockAccessory('acc_sunglasses');
      expect(unlockOk, isA<Success<void>>());

      final bundle = (await sparkyRepo.loadDashboardBundle() as Success<SparkyDashboardBundle>).value;
      expect(bundle.stats.xp, 10); // 180 + 30 - 200
      expect(bundle.stats.equippedAccessoryId, 'acc_sunglasses');
      expect(bundle.stats.unlockedAccessoryIds, contains('acc_sunglasses'));
    });

    test('DriftMistakesRepository persists and resolves mistakes across queries', () async {
      await mistakesRepo.logMistake(
        id: 'mst_test_1',
        taskType: 'GRAMMAR',
        prompt: 'She [ GO ] home yesterday.',
        wrongAnswer: 'goed',
        correctAnswer: 'went',
        explanation: 'Irregular verb V2.',
      );

      for (int i = 0; i < 3; i++) {
        await mistakesRepo.recordPracticeAttempt(id: 'mst_test_1', isCorrect: true);
      }

      final all = (await mistakesRepo.getAllMistakes() as Success).value;
      final item = all.firstWhere((m) => m.id == 'mst_test_1');
      expect(item.masteryStreak, 3);
      expect(item.isResolved, isTrue);
    });

    test('DriftIbPortfolioRepository persists new portfolio entries and updates summary', () async {
      await portfolioRepo.addPortfolioItem(
        id: 'port_test_1',
        unitId: 'ib_unit_001',
        unitTitle: 'Digital Footprint',
        criterion: 'Criterion A',
        taskTitle: 'Listening Critique',
        content: 'Detailed analysis of speaker tone and purpose.',
        scoreOutOf8: 8,
      );

      final items = (await portfolioRepo.getAllPortfolioItems() as Success).value;
      expect(items.any((e) => e.id == 'port_test_1'), isTrue);

      final summary = (await portfolioRepo.getScoreSummary() as Success).value;
      expect(summary.criterionA, 8);
    });
  });
}
