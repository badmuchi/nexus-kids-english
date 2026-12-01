import '../../../../core/result/result.dart';
import '../entities/sparky_progress_entity.dart';

abstract interface class SparkyProgressRepository {
  Future<Result<SparkyDashboardBundle>> loadDashboardBundle();

  Future<Result<SparkyDashboardBundle>> recordActivity({
    required SparkyActivityType activityType,
    required int xpEarned,
    int studyMinutes = 1,
  });

  Future<Result<SparkyDashboardBundle>> claimDailyQuest(String questId);

  Future<Result<SparkyDashboardBundle>> feedSparky({int energyBoost = 15});
}
