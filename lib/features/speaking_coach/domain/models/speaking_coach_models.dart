enum CefrSpeakingLevel { a2, b1, b2, c1 }

class CoachResponseOption {
  final String textEn;
  final String hintRu;
  final String feedbackEn;
  final String feedbackRu;
  final int xpReward;
  final List<String> keyExpressions;

  const CoachResponseOption({
    required this.textEn,
    required this.hintRu,
    required this.feedbackEn,
    required this.feedbackRu,
    required this.xpReward,
    required this.keyExpressions,
  });
}

class CoachDialogueTurn {
  final String speakerName;
  final String speakerRoleEn;
  final String speakerRoleRu;
  final String promptEn;
  final String promptRu;
  final List<CoachResponseOption> options;

  const CoachDialogueTurn({
    required this.speakerName,
    required this.speakerRoleEn,
    required this.speakerRoleRu,
    required this.promptEn,
    required this.promptRu,
    required this.options,
  });
}

class CoachDialogueScenario {
  final String id;
  final CefrSpeakingLevel level;
  final String accentCode;
  final String titleEn;
  final String titleRu;
  final String settingEn;
  final String settingRu;
  final List<CoachDialogueTurn> turns;

  const CoachDialogueScenario({
    required this.id,
    required this.level,
    required this.accentCode,
    required this.titleEn,
    required this.titleRu,
    required this.settingEn,
    required this.settingRu,
    required this.turns,
  });
}
