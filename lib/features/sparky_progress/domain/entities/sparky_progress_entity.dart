import 'package:equatable/equatable.dart';

enum SparkyActivityType {
  taskCompleted,
  voiceRecording,
  srsReview,
  duelWon,
  duelPlayed,
  mistakeResolved,
}

class SparkyStatsEntity extends Equatable {
  final int xp;
  final int energy;
  final int streakDays;
  final int duelsPlayed;
  final int duelsWon;
  final int voiceRecordingsCount;
  final int questsCompletedCount;
  final String? equippedAccessoryId;
  final List<String> unlockedAccessoryIds;

  const SparkyStatsEntity({
    required this.xp,
    required this.energy,
    required this.streakDays,
    required this.duelsPlayed,
    required this.duelsWon,
    required this.voiceRecordingsCount,
    required this.questsCompletedCount,
    this.equippedAccessoryId,
    required this.unlockedAccessoryIds,
  });

  static const List<int> _levelThresholds = [0, 150, 350, 650, 1050, 1550, 2200];

  int get level {
    for (int i = _levelThresholds.length - 1; i >= 0; i--) {
      if (xp >= _levelThresholds[i]) {
        if (i == _levelThresholds.length - 1) {
          return 7 + ((xp - 2200) ~/ 700);
        }
        return i + 1;
      }
    }
    return 1;
  }

  int get currentLevelFloorXp {
    final lvl = level;
    if (lvl <= _levelThresholds.length) {
      return _levelThresholds[lvl - 1];
    }
    return 2200 + (lvl - 7) * 700;
  }

  int get nextLevelTargetXp {
    final lvl = level;
    if (lvl < _levelThresholds.length) {
      return _levelThresholds[lvl];
    }
    if (lvl == _levelThresholds.length) {
      return 2900;
    }
    return 2200 + (lvl - 6) * 700;
  }

  double get levelProgress {
    final floor = currentLevelFloorXp;
    final ceiling = nextLevelTargetXp;
    final span = ceiling - floor;
    if (span <= 0) return 1.0;
    return ((xp - floor) / span).clamp(0.0, 1.0);
  }

  String get rankTitle {
    return switch (level) {
      1 => 'Любопытный лисёнок',
      2 => 'Охотник за словами',
      3 => 'Ниндзя грамматики',
      4 => 'Исследователь IB',
      5 => 'Мастер ОГЭ',
      _ => 'Билингв-легенда',
    };
  }

  String get rankTitleEn {
    return switch (level) {
      1 => 'Curious Fox',
      2 => 'Word Hunter',
      3 => 'Grammar Ninja',
      4 => 'IB Explorer',
      5 => 'Exam Master',
      _ => 'Bilingual Legend',
    };
  }

  String get moodLabel {
    if (energy >= 80) return 'Полон энергии! 🔥';
    if (energy >= 50) return 'В отличном настроении 😊';
    if (energy >= 25) return 'Ждёт новую тренировку 🦊';
    return 'Заскучал — пора заниматься! 😴';
  }

  String get moodLabelEn {
    if (energy >= 80) return 'Full of energy! 🔥';
    if (energy >= 50) return 'Feeling great 😊';
    if (energy >= 25) return 'Ready to practice 🦊';
    return 'Sleepy — needs study fuel! 😴';
  }

  @override
  List<Object?> get props => [
        xp,
        energy,
        streakDays,
        duelsPlayed,
        duelsWon,
        voiceRecordingsCount,
        questsCompletedCount,
        equippedAccessoryId,
        unlockedAccessoryIds,
      ];
}

class DailyQuestEntity extends Equatable {
  final String id;
  final String dateKey;
  final String title;
  final String description;
  final String emoji;
  final String questType;
  final int targetCount;
  final int currentCount;
  final int xpReward;
  final bool isClaimed;

  const DailyQuestEntity({
    required this.id,
    required this.dateKey,
    required this.title,
    required this.description,
    required this.emoji,
    required this.questType,
    required this.targetCount,
    required this.currentCount,
    required this.xpReward,
    required this.isClaimed,
  });

  bool get isCompleted => currentCount >= targetCount;
  bool get canClaim => isCompleted && !isClaimed;
  double get progress =>
      targetCount <= 0 ? 1.0 : (currentCount / targetCount).clamp(0.0, 1.0);

  @override
  List<Object?> get props => [
        id,
        dateKey,
        title,
        description,
        emoji,
        questType,
        targetCount,
        currentCount,
        xpReward,
        isClaimed,
      ];
}

class DailyActivityStatEntity extends Equatable {
  final String dateKey;
  final int xpEarned;
  final int tasksCompleted;
  final int voiceRecordings;
  final int srsReviews;
  final int duelsPlayed;
  final int studyMinutes;

  const DailyActivityStatEntity({
    required this.dateKey,
    required this.xpEarned,
    required this.tasksCompleted,
    required this.voiceRecordings,
    required this.srsReviews,
    required this.duelsPlayed,
    required this.studyMinutes,
  });

  int get totalActions =>
      tasksCompleted + voiceRecordings + srsReviews + duelsPlayed;

  @override
  List<Object?> get props => [
        dateKey,
        xpEarned,
        tasksCompleted,
        voiceRecordings,
        srsReviews,
        duelsPlayed,
        studyMinutes,
      ];
}

class SparkyDashboardBundle extends Equatable {
  final SparkyStatsEntity stats;
  final List<DailyQuestEntity> dailyQuests;
  final List<DailyActivityStatEntity> weeklyHistory;

  const SparkyDashboardBundle({
    required this.stats,
    required this.dailyQuests,
    required this.weeklyHistory,
  });

  int get completedQuestsCount =>
      dailyQuests.where((q) => q.isCompleted).length;

  int get claimableQuestsCount =>
      dailyQuests.where((q) => q.canClaim).length;

  @override
  List<Object?> get props => [stats, dailyQuests, weeklyHistory];
}
