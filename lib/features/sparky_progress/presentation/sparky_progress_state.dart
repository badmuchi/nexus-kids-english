import 'package:equatable/equatable.dart';
import '../domain/entities/sparky_progress_entity.dart';

sealed class SparkyProgressState extends Equatable {
  const SparkyProgressState();

  @override
  List<Object?> get props => [];
}

final class SparkyProgressInitial extends SparkyProgressState {
  const SparkyProgressInitial();
}

final class SparkyProgressLoading extends SparkyProgressState {
  const SparkyProgressLoading();
}

final class SparkyProgressLoaded extends SparkyProgressState {
  final SparkyDashboardBundle bundle;
  final int? lastXpDelta;
  final bool leveledUp;
  final String? toastMessage;

  const SparkyProgressLoaded({
    required this.bundle,
    this.lastXpDelta,
    this.leveledUp = false,
    this.toastMessage,
  });

  @override
  List<Object?> get props => [bundle, lastXpDelta, leveledUp, toastMessage];
}

final class SparkyProgressError extends SparkyProgressState {
  final String message;

  const SparkyProgressError(this.message);

  @override
  List<Object?> get props => [message];
}
