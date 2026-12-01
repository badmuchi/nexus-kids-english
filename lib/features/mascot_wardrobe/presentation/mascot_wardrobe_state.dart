import 'package:equatable/equatable.dart';
import '../domain/entities/mascot_accessory_entity.dart';

sealed class MascotWardrobeState extends Equatable {
  const MascotWardrobeState();

  @override
  List<Object?> get props => [];
}

final class MascotWardrobeInitial extends MascotWardrobeState {
  const MascotWardrobeInitial();
}

final class MascotWardrobeLoading extends MascotWardrobeState {
  const MascotWardrobeLoading();
}

final class MascotWardrobeLoaded extends MascotWardrobeState {
  final List<MascotAccessoryEntity> accessories;
  final List<BadgeEntity> badges;
  final MascotAccessoryEntity? equippedItem;
  final String? feedbackMessage;
  final bool isErrorFeedback;

  const MascotWardrobeLoaded({
    required this.accessories,
    required this.badges,
    this.equippedItem,
    this.feedbackMessage,
    this.isErrorFeedback = false,
  });

  MascotWardrobeLoaded copyWith({
    List<MascotAccessoryEntity>? accessories,
    List<BadgeEntity>? badges,
    MascotAccessoryEntity? equippedItem,
    String? feedbackMessage,
    bool? isErrorFeedback,
  }) {
    return MascotWardrobeLoaded(
      accessories: accessories ?? this.accessories,
      badges: badges ?? this.badges,
      equippedItem: equippedItem ?? this.equippedItem,
      feedbackMessage: feedbackMessage,
      isErrorFeedback: isErrorFeedback ?? false,
    );
  }

  @override
  List<Object?> get props => [
        accessories,
        badges,
        equippedItem,
        feedbackMessage,
        isErrorFeedback,
      ];
}

final class MascotWardrobeErrorState extends MascotWardrobeState {
  final String message;
  const MascotWardrobeErrorState(this.message);

  @override
  List<Object?> get props => [message];
}
