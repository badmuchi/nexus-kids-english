import 'package:drift/drift.dart';
import '../../../../core/database/app_database.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/result/result.dart';
import '../../domain/entities/mistake_entity.dart';
import '../../domain/repositories/mistakes_repository.dart';

class DriftMistakesRepository implements MistakesRepository {
  final AppDatabase _db;

  DriftMistakesRepository(this._db);

  MistakeEntity _mapRow(StudyMistakeRow row) => MistakeEntity(
        id: row.id,
        taskType: row.taskType,
        prompt: row.prompt,
        wrongAnswer: row.wrongAnswer,
        correctAnswer: row.correctAnswer,
        explanation: row.explanation,
        masteryStreak: row.masteryStreak,
        isResolved: row.isResolved,
        lastAttemptAt: row.lastAttemptAt,
      );

  @override
  Future<Result<List<MistakeEntity>>> getAllMistakes() async {
    try {
      final rows = await _db.getAllStudyMistakes();
      return Result.success(rows.map(_mapRow).toList());
    } catch (e, st) {
      return Result.failure(DatabaseFailure('Не удалось загрузить ошибки: $e', st));
    }
  }

  @override
  Future<Result<List<MistakeEntity>>> getUnresolvedMistakes() async {
    try {
      final rows = await _db.getUnresolvedStudyMistakes();
      return Result.success(rows.map(_mapRow).toList());
    } catch (e, st) {
      return Result.failure(DatabaseFailure('Не удалось загрузить активные ошибки: $e', st));
    }
  }

  @override
  Future<Result<void>> logMistake({
    required String id,
    required String taskType,
    required String prompt,
    required String wrongAnswer,
    required String correctAnswer,
    required String explanation,
  }) async {
    try {
      await _db.upsertStudyMistake(
        StudyMistakesCompanion.insert(
          id: id,
          taskType: taskType,
          prompt: prompt,
          wrongAnswer: wrongAnswer,
          correctAnswer: correctAnswer,
          explanation: explanation,
          masteryStreak: const Value(0),
          isResolved: const Value(false),
          lastAttemptAt: DateTime.now(),
        ),
      );
      return const Result.success(null);
    } catch (e, st) {
      return Result.failure(DatabaseFailure('Не удалось сохранить ошибку: $e', st));
    }
  }

  @override
  Future<Result<void>> recordPracticeAttempt({
    required String id,
    required bool isCorrect,
  }) async {
    try {
      final current = await _db.getStudyMistakeById(id);
      if (current != null) {
        final newStreak = isCorrect ? current.masteryStreak + 1 : 0;
        await _db.upsertStudyMistake(
          StudyMistakesCompanion(
            id: Value(current.id),
            taskType: Value(current.taskType),
            prompt: Value(current.prompt),
            wrongAnswer: Value(current.wrongAnswer),
            correctAnswer: Value(current.correctAnswer),
            explanation: Value(current.explanation),
            masteryStreak: Value(newStreak),
            isResolved: Value(newStreak >= 3),
            lastAttemptAt: Value(DateTime.now()),
          ),
        );
      }
      return const Result.success(null);
    } catch (e, st) {
      return Result.failure(DatabaseFailure('Не удалось обновить ошибку: $e', st));
    }
  }
}
