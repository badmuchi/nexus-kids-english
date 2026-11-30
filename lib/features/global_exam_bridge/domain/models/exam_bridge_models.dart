enum InternationalExamTrack { toefl, ielts }

class BridgeVocabItem {
  final String id;
  final String english;
  final String russian;
  final String exampleSentence;

  const BridgeVocabItem({
    required this.id,
    required this.english,
    required this.russian,
    required this.exampleSentence,
  });
}

class BridgeReadingQuestion {
  final String prompt;
  final InternationalExamTrack format;
  final List<String> options;
  final int correctIndex;
  final String explanation;
  final String explanationEn;

  const BridgeReadingQuestion({
    required this.prompt,
    required this.format,
    required this.options,
    required this.correctIndex,
    required this.explanation,
    required this.explanationEn,
  });
}

class BridgeReadingPassage {
  final String id;
  final String title;
  final String topicTag;
  final String text;
  final List<BridgeVocabItem> keyVocabulary;
  final List<BridgeReadingQuestion> questions;

  const BridgeReadingPassage({
    required this.id,
    required this.title,
    required this.topicTag,
    required this.text,
    required this.keyVocabulary,
    required this.questions,
  });
}

class BridgeListeningTask {
  final String id;
  final String title;
  final InternationalExamTrack examType;
  final String accentCode;
  final String transcript;
  final String question;
  final List<String> options;
  final int correctIndex;
  final String rationale;
  final String rationaleEn;

  const BridgeListeningTask({
    required this.id,
    required this.title,
    required this.examType,
    required this.accentCode,
    required this.transcript,
    required this.question,
    required this.options,
    required this.correctIndex,
    required this.rationale,
    required this.rationaleEn,
  });
}

class BridgeSpeakingPrompt {
  final String id;
  final InternationalExamTrack examType;
  final String topic;
  final String prompt;
  final List<String> bulletPoints;
  final int prepSeconds;
  final int speakSeconds;
  final List<String> usefulPhrases;

  const BridgeSpeakingPrompt({
    required this.id,
    required this.examType,
    required this.topic,
    required this.prompt,
    required this.bulletPoints,
    required this.prepSeconds,
    required this.speakSeconds,
    required this.usefulPhrases,
  });
}

class BridgeWritingPrompt {
  final String id;
  final InternationalExamTrack examType;
  final String title;
  final String scenario;
  final int targetWords;
  final int timerMinutes;
  final List<String> starterFrames;
  final String modelAnswer;

  const BridgeWritingPrompt({
    required this.id,
    required this.examType,
    required this.title,
    required this.scenario,
    required this.targetWords,
    required this.timerMinutes,
    required this.starterFrames,
    required this.modelAnswer,
  });
}
