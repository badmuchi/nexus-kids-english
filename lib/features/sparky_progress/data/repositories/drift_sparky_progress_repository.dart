import 'dart:convert';
import 'package:drift/drift.dart';
import '../../../../core/database/app_database.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/result/result.dart';
import '../../domain/entities/sparky_progress_entity.dart';
import '../../domain/repositories/sparky_progress_repository.dart';

class DriftSparkyProgressRepository implements SparkyProgressRepository {
  final AppDatabase _db;

  DriftSparkyProgressRepository(this._db);

  @override
  Future<Result<SparkyDashboardBundle>> loadDashboardBundle() async {
    try {
      final bundle = await _buildBundle();
      return Result.success(bundle);
    } catch (e, st) {
      return Result.failure(
        DatabaseFailure('Не удалось загрузить прогресс Спарки: $e', st),
      );
    }
  }

  @override
  Future<Result<SparkyDashboardBundle>> recordActivity({
    required SparkyActivityType activityType,
    required int xpEarned,
    int studyMinutes = 1,
  }) async {
    try {
      final now = DateTime.now();
      final dateKey = AppDatabase.formatDateKey(now);
      final profile = await _db.getOrCreateMascotProfile();
      final todayStat = await _db.getOrCreateDailyActivity(dateKey);

      final isDuel = activityType == SparkyActivityType.duelWon ||
          activityType == SparkyActivityType.duelPlayed;
      final isDuelWon = activityType == SparkyActivityType.duelWon;
      final isVoice = activityType == SparkyActivityType.voiceRecording;
      final isSrs = activityType == SparkyActivityType.srsReview;
      final isTask = activityType == SparkyActivityType.taskCompleted ||
          activityType == SparkyActivityType.mistakeResolved;

      final safeXp = xpEarned.clamp(0, 500);
      final newEnergy = (profile.energy + 5).clamp(0, 100);

      await _db.updateMascotProfile(
        MascotProfilesCompanion(
          xp: Value(profile.xp + safeXp),
          energy: Value(newEnergy),
          duelsPlayed: Value(profile.duelsPlayed + (isDuel ? 1 : 0)),
          duelsWon: Value(profile.duelsWon + (isDuelWon ? 1 : 0)),
          voiceRecordingsCount:
              Value(profile.voiceRecordingsCount + (isVoice ? 1 : 0)),
          updatedAt: Value(now),
        ),
      );

      await _db.upsertDailyActivity(
        DailyActivityStatsCompanion(
          dateKey: Value(dateKey),
          xpEarned: Value(todayStat.xpEarned + safeXp),
          tasksCompleted: Value(todayStat.tasksCompleted + (isTask ? 1 : 0)),
          voiceRecordings: Value(todayStat.voiceRecordings + (isVoice ? 1 : 0)),
          srsReviews: Value(todayStat.srsReviews + (isSrs ? 1 : 0)),
          duelsPlayed: Value(todayStat.duelsPlayed + (isDuel ? 1 : 0)),
          studyMinutes: Value(todayStat.studyMinutes + studyMinutes),
        ),
      );

      await _db.touchUserPracticeStreak();
      await _advanceMatchingQuests(dateKey, activityType);

      final bundle = await _buildBundle();
      return Result.success(bundle);
    } catch (e, st) {
      return Result.failure(
        DatabaseFailure('Не удалось сохранить активность Спарки: $e', st),
      );
    }
  }

  @override
  Future<Result<SparkyDashboardBundle>> claimDailyQuest(String questId) async {
    try {
      final dateKey = AppDatabase.formatDateKey(DateTime.now());
      final quests = await _db.getDailyQuestsForDate(dateKey);
      final target = quests.where((q) => q.id == questId).firstOrNull;
      if (target == null) {
        return Result.failure(DatabaseFailure('Квест $questId не найден'));
      }
      if (target.isClaimed || target.currentCount < target.targetCount) {
        return Result.success(await _buildBundle());
      }

      final now = DateTime.now();
      final profile = await _db.getOrCreateMascotProfile();
      final todayStat = await _db.getOrCreateDailyActivity(dateKey);

      await _db.updateDailyQuest(
        questId,
        const DailyQuestsCompanion(isClaimed: Value(true)),
      );
      await _db.updateMascotProfile(
        MascotProfilesCompanion(
          xp: Value(profile.xp + target.xpReward),
          energy: Value((profile.energy + 10).clamp(0, 100)),
          questsCompletedCount: Value(profile.questsCompletedCount + 1),
          updatedAt: Value(now),
        ),
      );
      await _db.upsertDailyActivity(
        DailyActivityStatsCompanion(
          dateKey: Value(dateKey),
          xpEarned: Value(todayStat.xpEarned + target.xpReward),
          tasksCompleted: Value(todayStat.tasksCompleted),
          voiceRecordings: Value(todayStat.voiceRecordings),
          srsReviews: Value(todayStat.srsReviews),
          duelsPlayed: Value(todayStat.duelsPlayed),
          studyMinutes: Value(todayStat.studyMinutes),
        ),
      );

      return Result.success(await _buildBundle());
    } catch (e, st) {
      return Result.failure(
        DatabaseFailure('Не удалось забрать награду за квест: $e', st),
      );
    }
  }

  @override
  Future<Result<SparkyDashboardBundle>> feedSparky({int energyBoost = 15}) async {
    try {
      final now = DateTime.now();
      final profile = await _db.getOrCreateMascotProfile();
      final newEnergy = (profile.energy + energyBoost).clamp(0, 100);
      await _db.updateMascotProfile(
        MascotProfilesCompanion(
          energy: Value(newEnergy),
          lastFedAt: Value(now),
          updatedAt: Value(now),
        ),
      );
      return Result.success(await _buildBundle());
    } catch (e, st) {
      return Result.failure(
        DatabaseFailure('Не удалось покормить Спарки: $e', st),
      );
    }
  }

  Future<void> _advanceMatchingQuests(
    String dateKey,
    SparkyActivityType activityType,
  ) async {
    final questType = switch (activityType) {
      SparkyActivityType.voiceRecording => 'voice',
      SparkyActivityType.srsReview => 'srs',
      SparkyActivityType.duelWon || SparkyActivityType.duelPlayed => 'duel',
      SparkyActivityType.taskCompleted ||
      SparkyActivityType.mistakeResolved =>
        'tasks',
    };

    final quests = await _db.getDailyQuestsForDate(dateKey);
    for (final q in quests) {
      if (q.questType == questType && q.currentCount < q.targetCount) {
        await _db.updateDailyQuest(
          q.id,
          DailyQuestsCompanion(currentCount: Value(q.currentCount + 1)),
        );
      }
    }
  }

  Future<SparkyDashboardBundle> _buildBundle() async {
    final dateKey = AppDatabase.formatDateKey(DateTime.now());
    final profile = await _db.getOrCreateMascotProfile();
    final progress = await _db.getUserProgress();
    final questRows = await _db.getDailyQuestsForDate(dateKey);
    final historyRows = await _db.getRecentDailyActivity(days: 7);

    List<String> unlocked = const ['acc_headphones', 'acc_detective_hat'];
    try {
      unlocked =
          (jsonDecode(profile.unlockedAccessoryIdsJson) as List).cast<String>();
    } catch (_) {}

    final stats = SparkyStatsEntity(
      xp: profile.xp,
      energy: profile.energy,
      streakDays: progress.streakDays,
      duelsPlayed: profile.duelsPlayed,
      duelsWon: profile.duelsWon,
      voiceRecordingsCount: profile.voiceRecordingsCount,
      questsCompletedCount: profile.questsCompletedCount,
      equippedAccessoryId: profile.equippedAccessoryId,
      unlockedAccessoryIds: unlocked,
    );

    final dailyQuests = questRows
        .map(
          (r) => DailyQuestEntity(
            id: r.id,
            dateKey: r.dateKey,
            title: r.title,
            description: r.description,
            emoji: r.emoji,
            questType: r.questType,
            targetCount: r.targetCount,
            currentCount: r.currentCount,
            xpReward: r.xpReward,
            isClaimed: r.isClaimed,
          ),
        )
        .toList();

    final weeklyHistory = historyRows
        .map(
          (r) => DailyActivityStatEntity(
            dateKey: r.dateKey,
            xpEarned: r.xpEarned,
            tasksCompleted: r.tasksCompleted,
            voiceRecordings: r.voiceRecordings,
            srsReviews: r.srsReviews,
            duelsPlayed: r.duelsPlayed,
            studyMinutes: r.studyMinutes,
          ),
        )
        .toList();

    return SparkyDashboardBundle(
      stats: stats,
      dailyQuests: dailyQuests,
      weeklyHistory: weeklyHistory,
    );
  }
}
