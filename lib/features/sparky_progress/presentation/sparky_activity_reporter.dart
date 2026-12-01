import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../domain/entities/sparky_progress_entity.dart';
import 'sparky_progress_bloc.dart';
import 'sparky_progress_event.dart';

/// Safely dispatches activity XP updates to [SparkyProgressBloc] if provided in [context].
void reportSparkyActivity(
  BuildContext context, {
  required SparkyActivityType activityType,
  required int xpEarned,
  int studyMinutes = 1,
}) {
  try {
    context.read<SparkyProgressBloc>().add(
          RecordSparkyActivityEvent(
            activityType: activityType,
            xpEarned: xpEarned,
            studyMinutes: studyMinutes,
          ),
        );
  } catch (_) {
    // Allow isolated widget tests without a global SparkyProgressBloc.
  }
}
