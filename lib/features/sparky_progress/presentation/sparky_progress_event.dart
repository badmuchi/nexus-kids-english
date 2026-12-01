import 'package:equatable/equatable.dart';
import '../domain/entities/sparky_progress_entity.dart';

sealed class SparkyProgressEvent extends Equatable {
  const SparkyProgressEvent();

  @override
  List<Object?> get props => [];
}

final class LoadSparkyProgressEvent extends SparkyProgressEvent {
  const LoadSparkyProgressEvent();
}

final class RecordSparkyActivityEvent extends SparkyProgressEvent {
  final SparkyActivityType activityType;
  final int xpEarned;
  final int studyMinutes;

  const RecordSparkyActivityEvent({
    required this.activityType,
    required this.xpEarned,
    this.studyMinutes = 1,
  });

  @override
  List<Object?> get props => [activityType, xpEarned, studyMinutes];
}

final class ClaimDailyQuestEvent extends SparkyProgressEvent {
  final String questId;

  const ClaimDailyQuestEvent(this.questId);

  @override
  List<Object?> get props => [questId];
}

final class FeedSparkyEvent extends SparkyProgressEvent {
  final int energyBoost;

  const FeedSparkyEvent({this.energyBoost = 15});

  @override
  List<Object?> get props => [energyBoost];
}
