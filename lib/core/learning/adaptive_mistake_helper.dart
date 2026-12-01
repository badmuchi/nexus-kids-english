import 'package:drift/drift.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../features/mistakes/presentation/mistakes_bloc.dart';
import '../../features/mistakes/presentation/mistakes_event.dart';
import '../../features/srs/domain/entities/srs_card_entity.dart';
import '../../features/srs/domain/repositories/srs_repository.dart';
import '../../features/srs/presentation/srs_bloc.dart';
import '../../features/srs/presentation/srs_event.dart';
import '../database/app_database.dart';

/// Records a learner mistake into both MistakesNotebook and SRS flashcards
/// (using insert-if-absent so existing FSRS progress is preserved).
void recordLearningMistake(
  BuildContext context, {
  required String id,
  required String taskType,
  required String prompt,
  required String wrongAnswer,
  required String correctAnswer,
  required String explanation,
  String? srsFront,
  String? srsBack,
  String? srsExample,
  String cefrLevel = 'B1',
}) {
  try {
    context.read<MistakesBloc>().add(
          AddManualMistake(
            id: id,
            taskType: taskType,
            prompt: prompt,
            wrongAnswer: wrongAnswer.trim().isEmpty ? '(empty)' : wrongAnswer.trim(),
            correctAnswer: correctAnswer,
            explanation: explanation,
          ),
        );
  } catch (_) {}

  final front = (srsFront ?? correctAnswer).trim();
  final back = (srsBack ?? explanation).trim();
  if (front.isEmpty || back.isEmpty) return;

  final srsId = 'mst_srs_${id.replaceAll(RegExp(r'[^a-zA-Z0-9_]'), '_')}';
  try {
    final db = context.read<AppDatabase>();
    db.insertSrsCardIfAbsent(
      SrsCardsCompanion.insert(
        id: srsId,
        frontEnglish: front,
        backRussian: back,
        level: Value(cefrLevel),
        category: const Value('Mistake_Fix'),
        exampleSentence: Value(srsExample ?? prompt),
        exampleTranslation: Value(explanation),
        dueAt: DateTime.now(),
      ),
    );
  } catch (_) {
    try {
      context.read<SrsRepository>().addCard(
            SrsCardEntity(
              id: srsId,
              frontEnglish: front,
              backRussian: back,
              level: cefrLevel,
              category: 'Mistake_Fix',
              exampleSentence: srsExample ?? prompt,
              exampleTranslation: explanation,
              dueAt: DateTime.now(),
            ),
          );
    } catch (_) {}
  }

  try {
    context.read<SrsBloc>().add(const LoadDueCardsEvent());
  } catch (_) {}
}
