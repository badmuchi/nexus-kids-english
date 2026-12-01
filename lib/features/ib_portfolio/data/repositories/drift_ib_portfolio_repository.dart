import '../../../../core/database/app_database.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/result/result.dart';
import '../../domain/entities/ib_portfolio_entity.dart';
import '../../domain/repositories/ib_portfolio_repository.dart';

class DriftIbPortfolioRepository implements IbPortfolioRepository {
  final AppDatabase _db;

  DriftIbPortfolioRepository(this._db);

  IbPortfolioEntity _mapRow(IbPortfolioEntryRow row) => IbPortfolioEntity(
        id: row.id,
        unitId: row.unitId,
        unitTitle: row.unitTitle,
        criterion: row.criterion,
        taskTitle: row.taskTitle,
        content: row.content,
        scoreOutOf8: row.scoreOutOf8,
        createdAt: row.createdAt,
      );

  @override
  Future<Result<List<IbPortfolioEntity>>> getAllPortfolioItems() async {
    try {
      final rows = await _db.getAllIbPortfolioEntries();
      return Result.success(rows.map(_mapRow).toList());
    } catch (e, st) {
      return Result.failure(DatabaseFailure('Не удалось загрузить портфолио IB: $e', st));
    }
  }

  @override
  Future<Result<void>> addPortfolioItem({
    required String id,
    required String unitId,
    required String unitTitle,
    required String criterion,
    required String taskTitle,
    required String content,
    required int scoreOutOf8,
  }) async {
    try {
      await _db.insertIbPortfolioEntry(
        IbPortfolioEntriesCompanion.insert(
          id: id,
          unitId: unitId,
          unitTitle: unitTitle,
          criterion: criterion,
          taskTitle: taskTitle,
          content: content,
          scoreOutOf8: scoreOutOf8,
          createdAt: DateTime.now(),
        ),
      );
      return const Result.success(null);
    } catch (e, st) {
      return Result.failure(DatabaseFailure('Не удалось сохранить работу в портфолио IB: $e', st));
    }
  }

  @override
  Future<Result<IbScoreSummary>> getScoreSummary() async {
    try {
      final rows = await _db.getAllIbPortfolioEntries();
      int a = 7, b = 6, c = 7, d = 7;
      for (final item in rows.reversed) {
        if (item.criterion == 'Criterion A') a = item.scoreOutOf8;
        if (item.criterion == 'Criterion B') b = item.scoreOutOf8;
        if (item.criterion == 'Criterion C') c = item.scoreOutOf8;
        if (item.criterion == 'Criterion D') d = item.scoreOutOf8;
      }

      return Result.success(
        IbScoreSummary(
          criterionA: a,
          criterionB: b,
          criterionC: c,
          criterionD: d,
        ),
      );
    } catch (e, st) {
      return Result.failure(DatabaseFailure('Не удалось рассчитать баллы IB: $e', st));
    }
  }
}
