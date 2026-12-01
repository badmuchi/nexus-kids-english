import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/result/result.dart';
import '../domain/repositories/sparky_progress_repository.dart';
import 'sparky_progress_event.dart';
import 'sparky_progress_state.dart';

class SparkyProgressBloc extends Bloc<SparkyProgressEvent, SparkyProgressState> {
  final SparkyProgressRepository _repository;

  SparkyProgressBloc({required SparkyProgressRepository repository})
      : _repository = repository,
        super(const SparkyProgressInitial()) {
    on<LoadSparkyProgressEvent>(_onLoad);
    on<RecordSparkyActivityEvent>(_onRecordActivity);
    on<ClaimDailyQuestEvent>(_onClaimQuest);
    on<FeedSparkyEvent>(_onFeedSparky);
  }

  Future<void> _onLoad(
    LoadSparkyProgressEvent event,
    Emitter<SparkyProgressState> emit,
  ) async {
    if (state is SparkyProgressInitial) {
      emit(const SparkyProgressLoading());
    }
    final result = await _repository.loadDashboardBundle();
    switch (result) {
      case Success(value: final bundle):
        emit(SparkyProgressLoaded(bundle: bundle));
      case Failure(error: final err):
        emit(SparkyProgressError(err.toString()));
    }
  }

  Future<void> _onRecordActivity(
    RecordSparkyActivityEvent event,
    Emitter<SparkyProgressState> emit,
  ) async {
    final prevLevel = state is SparkyProgressLoaded
        ? (state as SparkyProgressLoaded).bundle.stats.level
        : null;
    final prevXp = state is SparkyProgressLoaded
        ? (state as SparkyProgressLoaded).bundle.stats.xp
        : null;

    final result = await _repository.recordActivity(
      activityType: event.activityType,
      xpEarned: event.xpEarned,
      studyMinutes: event.studyMinutes,
    );
    switch (result) {
      case Success(value: final bundle):
        final leveledUp = prevLevel != null && bundle.stats.level > prevLevel;
        final delta = prevXp != null ? bundle.stats.xp - prevXp : event.xpEarned;
        emit(SparkyProgressLoaded(
          bundle: bundle,
          lastXpDelta: delta,
          leveledUp: leveledUp,
          toastMessage: leveledUp
              ? 'Новый уровень Спарки: Lv.${bundle.stats.level} (${bundle.stats.rankTitle})!'
              : null,
        ));
      case Failure(error: final err):
        emit(SparkyProgressError(err.toString()));
    }
  }

  Future<void> _onClaimQuest(
    ClaimDailyQuestEvent event,
    Emitter<SparkyProgressState> emit,
  ) async {
    final prevLevel = state is SparkyProgressLoaded
        ? (state as SparkyProgressLoaded).bundle.stats.level
        : null;
    final prevXp = state is SparkyProgressLoaded
        ? (state as SparkyProgressLoaded).bundle.stats.xp
        : null;

    final result = await _repository.claimDailyQuest(event.questId);
    switch (result) {
      case Success(value: final bundle):
        final leveledUp = prevLevel != null && bundle.stats.level > prevLevel;
        final delta = prevXp != null ? bundle.stats.xp - prevXp : 0;
        emit(SparkyProgressLoaded(
          bundle: bundle,
          lastXpDelta: delta,
          leveledUp: leveledUp,
          toastMessage: 'Квест выполнен! +$delta XP для Спарки!',
        ));
      case Failure(error: final err):
        emit(SparkyProgressError(err.toString()));
    }
  }

  Future<void> _onFeedSparky(
    FeedSparkyEvent event,
    Emitter<SparkyProgressState> emit,
  ) async {
    final result = await _repository.feedSparky(energyBoost: event.energyBoost);
    switch (result) {
      case Success(value: final bundle):
        emit(SparkyProgressLoaded(
          bundle: bundle,
          toastMessage: 'Спарки счастлив! Энергия: ${bundle.stats.energy}%',
        ));
      case Failure(error: final err):
        emit(SparkyProgressError(err.toString()));
    }
  }
}
