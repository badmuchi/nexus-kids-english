import 'package:bloc_test/bloc_test.dart';
import 'package:english_for_children/core/result/result.dart';
import 'package:english_for_children/features/sparky_progress/domain/entities/sparky_progress_entity.dart';
import 'package:english_for_children/features/sparky_progress/domain/repositories/sparky_progress_repository.dart';
import 'package:english_for_children/features/sparky_progress/presentation/sparky_progress_bloc.dart';
import 'package:english_for_children/features/sparky_progress/presentation/sparky_progress_event.dart';
import 'package:english_for_children/features/sparky_progress/presentation/sparky_progress_state.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockSparkyProgressRepository extends Mock
    implements SparkyProgressRepository {}

void main() {
  late MockSparkyProgressRepository mockRepo;

  setUpAll(() {
    registerFallbackValue(SparkyActivityType.taskCompleted);
  });

  setUp(() {
    mockRepo = MockSparkyProgressRepository();
  });

  SparkyDashboardBundle makeBundle({
    int xp = 120,
    int energy = 80,
    int voiceCount = 0,
    bool questClaimed = false,
  }) {
    return SparkyDashboardBundle(
      stats: SparkyStatsEntity(
        xp: xp,
        energy: energy,
        streakDays: 5,
        duelsPlayed: 2,
        duelsWon: 1,
        voiceRecordingsCount: voiceCount,
        questsCompletedCount: questClaimed ? 1 : 0,
        equippedAccessoryId: 'acc_headphones',
        unlockedAccessoryIds: const ['acc_headphones'],
      ),
      dailyQuests: [
        DailyQuestEntity(
          id: '2026-12-01_voice',
          dateKey: '2026-12-01',
          title: 'Голос дня',
          description: 'Запиши 1 ответ в микрофон',
          emoji: '🎙️',
          questType: 'voice',
          targetCount: 1,
          currentCount: voiceCount,
          xpReward: 40,
          isClaimed: questClaimed,
        ),
      ],
      weeklyHistory: const [
        DailyActivityStatEntity(
          dateKey: '2026-12-01',
          xpEarned: 40,
          tasksCompleted: 2,
          voiceRecordings: 1,
          srsReviews: 3,
          duelsPlayed: 0,
          studyMinutes: 5,
        ),
      ],
    );
  }

  group('SparkyStatsEntity & SparkyProgressBloc Tests', () {
    test('SparkyStatsEntity computes level, rankTitle, and levelProgress accurately', () {
      const lv1 = SparkyStatsEntity(
        xp: 75,
        energy: 80,
        streakDays: 1,
        duelsPlayed: 0,
        duelsWon: 0,
        voiceRecordingsCount: 0,
        questsCompletedCount: 0,
        unlockedAccessoryIds: [],
      );
      expect(lv1.level, 1);
      expect(lv1.nextLevelTargetXp, 150);
      expect(lv1.levelProgress, closeTo(0.5, 0.001));

      const lv3 = SparkyStatsEntity(
        xp: 500,
        energy: 85,
        streakDays: 4,
        duelsPlayed: 3,
        duelsWon: 2,
        voiceRecordingsCount: 4,
        questsCompletedCount: 2,
        unlockedAccessoryIds: [],
      );
      expect(lv3.level, 3);
      expect(lv3.rankTitle, 'Ниндзя грамматики');
    });

    blocTest<SparkyProgressBloc, SparkyProgressState>(
      'emits [SparkyProgressLoading, SparkyProgressLoaded] on LoadSparkyProgressEvent',
      build: () {
        when(() => mockRepo.loadDashboardBundle())
            .thenAnswer((_) async => Result.success(makeBundle()));
        return SparkyProgressBloc(repository: mockRepo);
      },
      act: (bloc) => bloc.add(const LoadSparkyProgressEvent()),
      expect: () => [
        const SparkyProgressLoading(),
        SparkyProgressLoaded(bundle: makeBundle()),
      ],
    );

    blocTest<SparkyProgressBloc, SparkyProgressState>(
      'detects level up when RecordSparkyActivityEvent crosses threshold',
      build: () {
        when(
          () => mockRepo.recordActivity(
            activityType: SparkyActivityType.voiceRecording,
            xpEarned: 40,
            studyMinutes: 1,
          ),
        ).thenAnswer(
          (_) async => Result.success(makeBundle(xp: 160, voiceCount: 1)),
        );
        return SparkyProgressBloc(repository: mockRepo);
      },
      seed: () => SparkyProgressLoaded(bundle: makeBundle(xp: 120)),
      act: (bloc) => bloc.add(
        const RecordSparkyActivityEvent(
          activityType: SparkyActivityType.voiceRecording,
          xpEarned: 40,
        ),
      ),
      expect: () => [
        isA<SparkyProgressLoaded>()
            .having((s) => s.bundle.stats.xp, 'xp', 160)
            .having((s) => s.leveledUp, 'leveledUp', isTrue)
            .having((s) => s.lastXpDelta, 'lastXpDelta', 40)
            .having((s) => s.toastMessage, 'toastMessage', contains('Lv.2')),
      ],
    );

    blocTest<SparkyProgressBloc, SparkyProgressState>(
      'claims daily quest and boosts Sparky XP',
      build: () {
        when(() => mockRepo.claimDailyQuest('2026-12-01_voice')).thenAnswer(
          (_) async => Result.success(makeBundle(xp: 160, voiceCount: 1, questClaimed: true)),
        );
        return SparkyProgressBloc(repository: mockRepo);
      },
      seed: () => SparkyProgressLoaded(bundle: makeBundle(xp: 120, voiceCount: 1)),
      act: (bloc) => bloc.add(const ClaimDailyQuestEvent('2026-12-01_voice')),
      expect: () => [
        isA<SparkyProgressLoaded>()
            .having((s) => s.bundle.dailyQuests.first.isClaimed, 'isClaimed', isTrue)
            .having((s) => s.lastXpDelta, 'lastXpDelta', 40),
      ],
    );
  });
}
