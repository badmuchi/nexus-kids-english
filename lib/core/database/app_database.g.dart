// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $OgeGrammarTasksTable extends OgeGrammarTasks
    with TableInfo<$OgeGrammarTasksTable, OgeGrammarTaskRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $OgeGrammarTasksTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _baseWordMeta =
      const VerificationMeta('baseWord');
  @override
  late final GeneratedColumn<String> baseWord = GeneratedColumn<String>(
      'base_word', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _sentenceBeforeMeta =
      const VerificationMeta('sentenceBefore');
  @override
  late final GeneratedColumn<String> sentenceBefore = GeneratedColumn<String>(
      'sentence_before', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _sentenceAfterMeta =
      const VerificationMeta('sentenceAfter');
  @override
  late final GeneratedColumn<String> sentenceAfter = GeneratedColumn<String>(
      'sentence_after', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _correctAnswerMeta =
      const VerificationMeta('correctAnswer');
  @override
  late final GeneratedColumn<String> correctAnswer = GeneratedColumn<String>(
      'correct_answer', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _acceptableAnswersJsonMeta =
      const VerificationMeta('acceptableAnswersJson');
  @override
  late final GeneratedColumn<String> acceptableAnswersJson =
      GeneratedColumn<String>('acceptable_answers_json', aliasedName, false,
          type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _ruleCategoryMeta =
      const VerificationMeta('ruleCategory');
  @override
  late final GeneratedColumn<String> ruleCategory = GeneratedColumn<String>(
      'rule_category', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _ruleExplanationMeta =
      const VerificationMeta('ruleExplanation');
  @override
  late final GeneratedColumn<String> ruleExplanation = GeneratedColumn<String>(
      'rule_explanation', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _cefrLevelMeta =
      const VerificationMeta('cefrLevel');
  @override
  late final GeneratedColumn<String> cefrLevel = GeneratedColumn<String>(
      'cefr_level', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('A2'));
  static const VerificationMeta _isCompletedMeta =
      const VerificationMeta('isCompleted');
  @override
  late final GeneratedColumn<bool> isCompleted = GeneratedColumn<bool>(
      'is_completed', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("is_completed" IN (0, 1))'),
      defaultValue: const Constant(false));
  @override
  List<GeneratedColumn> get $columns => [
        id,
        baseWord,
        sentenceBefore,
        sentenceAfter,
        correctAnswer,
        acceptableAnswersJson,
        ruleCategory,
        ruleExplanation,
        cefrLevel,
        isCompleted
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'oge_grammar_tasks';
  @override
  VerificationContext validateIntegrity(Insertable<OgeGrammarTaskRow> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('base_word')) {
      context.handle(_baseWordMeta,
          baseWord.isAcceptableOrUnknown(data['base_word']!, _baseWordMeta));
    } else if (isInserting) {
      context.missing(_baseWordMeta);
    }
    if (data.containsKey('sentence_before')) {
      context.handle(
          _sentenceBeforeMeta,
          sentenceBefore.isAcceptableOrUnknown(
              data['sentence_before']!, _sentenceBeforeMeta));
    } else if (isInserting) {
      context.missing(_sentenceBeforeMeta);
    }
    if (data.containsKey('sentence_after')) {
      context.handle(
          _sentenceAfterMeta,
          sentenceAfter.isAcceptableOrUnknown(
              data['sentence_after']!, _sentenceAfterMeta));
    } else if (isInserting) {
      context.missing(_sentenceAfterMeta);
    }
    if (data.containsKey('correct_answer')) {
      context.handle(
          _correctAnswerMeta,
          correctAnswer.isAcceptableOrUnknown(
              data['correct_answer']!, _correctAnswerMeta));
    } else if (isInserting) {
      context.missing(_correctAnswerMeta);
    }
    if (data.containsKey('acceptable_answers_json')) {
      context.handle(
          _acceptableAnswersJsonMeta,
          acceptableAnswersJson.isAcceptableOrUnknown(
              data['acceptable_answers_json']!, _acceptableAnswersJsonMeta));
    } else if (isInserting) {
      context.missing(_acceptableAnswersJsonMeta);
    }
    if (data.containsKey('rule_category')) {
      context.handle(
          _ruleCategoryMeta,
          ruleCategory.isAcceptableOrUnknown(
              data['rule_category']!, _ruleCategoryMeta));
    } else if (isInserting) {
      context.missing(_ruleCategoryMeta);
    }
    if (data.containsKey('rule_explanation')) {
      context.handle(
          _ruleExplanationMeta,
          ruleExplanation.isAcceptableOrUnknown(
              data['rule_explanation']!, _ruleExplanationMeta));
    } else if (isInserting) {
      context.missing(_ruleExplanationMeta);
    }
    if (data.containsKey('cefr_level')) {
      context.handle(_cefrLevelMeta,
          cefrLevel.isAcceptableOrUnknown(data['cefr_level']!, _cefrLevelMeta));
    }
    if (data.containsKey('is_completed')) {
      context.handle(
          _isCompletedMeta,
          isCompleted.isAcceptableOrUnknown(
              data['is_completed']!, _isCompletedMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  OgeGrammarTaskRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return OgeGrammarTaskRow(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      baseWord: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}base_word'])!,
      sentenceBefore: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}sentence_before'])!,
      sentenceAfter: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}sentence_after'])!,
      correctAnswer: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}correct_answer'])!,
      acceptableAnswersJson: attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}acceptable_answers_json'])!,
      ruleCategory: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}rule_category'])!,
      ruleExplanation: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}rule_explanation'])!,
      cefrLevel: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}cefr_level'])!,
      isCompleted: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_completed'])!,
    );
  }

  @override
  $OgeGrammarTasksTable createAlias(String alias) {
    return $OgeGrammarTasksTable(attachedDatabase, alias);
  }
}

class OgeGrammarTaskRow extends DataClass
    implements Insertable<OgeGrammarTaskRow> {
  final String id;
  final String baseWord;
  final String sentenceBefore;
  final String sentenceAfter;
  final String correctAnswer;
  final String acceptableAnswersJson;
  final String ruleCategory;
  final String ruleExplanation;
  final String cefrLevel;
  final bool isCompleted;
  const OgeGrammarTaskRow(
      {required this.id,
      required this.baseWord,
      required this.sentenceBefore,
      required this.sentenceAfter,
      required this.correctAnswer,
      required this.acceptableAnswersJson,
      required this.ruleCategory,
      required this.ruleExplanation,
      required this.cefrLevel,
      required this.isCompleted});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['base_word'] = Variable<String>(baseWord);
    map['sentence_before'] = Variable<String>(sentenceBefore);
    map['sentence_after'] = Variable<String>(sentenceAfter);
    map['correct_answer'] = Variable<String>(correctAnswer);
    map['acceptable_answers_json'] = Variable<String>(acceptableAnswersJson);
    map['rule_category'] = Variable<String>(ruleCategory);
    map['rule_explanation'] = Variable<String>(ruleExplanation);
    map['cefr_level'] = Variable<String>(cefrLevel);
    map['is_completed'] = Variable<bool>(isCompleted);
    return map;
  }

  OgeGrammarTasksCompanion toCompanion(bool nullToAbsent) {
    return OgeGrammarTasksCompanion(
      id: Value(id),
      baseWord: Value(baseWord),
      sentenceBefore: Value(sentenceBefore),
      sentenceAfter: Value(sentenceAfter),
      correctAnswer: Value(correctAnswer),
      acceptableAnswersJson: Value(acceptableAnswersJson),
      ruleCategory: Value(ruleCategory),
      ruleExplanation: Value(ruleExplanation),
      cefrLevel: Value(cefrLevel),
      isCompleted: Value(isCompleted),
    );
  }

  factory OgeGrammarTaskRow.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return OgeGrammarTaskRow(
      id: serializer.fromJson<String>(json['id']),
      baseWord: serializer.fromJson<String>(json['baseWord']),
      sentenceBefore: serializer.fromJson<String>(json['sentenceBefore']),
      sentenceAfter: serializer.fromJson<String>(json['sentenceAfter']),
      correctAnswer: serializer.fromJson<String>(json['correctAnswer']),
      acceptableAnswersJson:
          serializer.fromJson<String>(json['acceptableAnswersJson']),
      ruleCategory: serializer.fromJson<String>(json['ruleCategory']),
      ruleExplanation: serializer.fromJson<String>(json['ruleExplanation']),
      cefrLevel: serializer.fromJson<String>(json['cefrLevel']),
      isCompleted: serializer.fromJson<bool>(json['isCompleted']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'baseWord': serializer.toJson<String>(baseWord),
      'sentenceBefore': serializer.toJson<String>(sentenceBefore),
      'sentenceAfter': serializer.toJson<String>(sentenceAfter),
      'correctAnswer': serializer.toJson<String>(correctAnswer),
      'acceptableAnswersJson': serializer.toJson<String>(acceptableAnswersJson),
      'ruleCategory': serializer.toJson<String>(ruleCategory),
      'ruleExplanation': serializer.toJson<String>(ruleExplanation),
      'cefrLevel': serializer.toJson<String>(cefrLevel),
      'isCompleted': serializer.toJson<bool>(isCompleted),
    };
  }

  OgeGrammarTaskRow copyWith(
          {String? id,
          String? baseWord,
          String? sentenceBefore,
          String? sentenceAfter,
          String? correctAnswer,
          String? acceptableAnswersJson,
          String? ruleCategory,
          String? ruleExplanation,
          String? cefrLevel,
          bool? isCompleted}) =>
      OgeGrammarTaskRow(
        id: id ?? this.id,
        baseWord: baseWord ?? this.baseWord,
        sentenceBefore: sentenceBefore ?? this.sentenceBefore,
        sentenceAfter: sentenceAfter ?? this.sentenceAfter,
        correctAnswer: correctAnswer ?? this.correctAnswer,
        acceptableAnswersJson:
            acceptableAnswersJson ?? this.acceptableAnswersJson,
        ruleCategory: ruleCategory ?? this.ruleCategory,
        ruleExplanation: ruleExplanation ?? this.ruleExplanation,
        cefrLevel: cefrLevel ?? this.cefrLevel,
        isCompleted: isCompleted ?? this.isCompleted,
      );
  OgeGrammarTaskRow copyWithCompanion(OgeGrammarTasksCompanion data) {
    return OgeGrammarTaskRow(
      id: data.id.present ? data.id.value : this.id,
      baseWord: data.baseWord.present ? data.baseWord.value : this.baseWord,
      sentenceBefore: data.sentenceBefore.present
          ? data.sentenceBefore.value
          : this.sentenceBefore,
      sentenceAfter: data.sentenceAfter.present
          ? data.sentenceAfter.value
          : this.sentenceAfter,
      correctAnswer: data.correctAnswer.present
          ? data.correctAnswer.value
          : this.correctAnswer,
      acceptableAnswersJson: data.acceptableAnswersJson.present
          ? data.acceptableAnswersJson.value
          : this.acceptableAnswersJson,
      ruleCategory: data.ruleCategory.present
          ? data.ruleCategory.value
          : this.ruleCategory,
      ruleExplanation: data.ruleExplanation.present
          ? data.ruleExplanation.value
          : this.ruleExplanation,
      cefrLevel: data.cefrLevel.present ? data.cefrLevel.value : this.cefrLevel,
      isCompleted:
          data.isCompleted.present ? data.isCompleted.value : this.isCompleted,
    );
  }

  @override
  String toString() {
    return (StringBuffer('OgeGrammarTaskRow(')
          ..write('id: $id, ')
          ..write('baseWord: $baseWord, ')
          ..write('sentenceBefore: $sentenceBefore, ')
          ..write('sentenceAfter: $sentenceAfter, ')
          ..write('correctAnswer: $correctAnswer, ')
          ..write('acceptableAnswersJson: $acceptableAnswersJson, ')
          ..write('ruleCategory: $ruleCategory, ')
          ..write('ruleExplanation: $ruleExplanation, ')
          ..write('cefrLevel: $cefrLevel, ')
          ..write('isCompleted: $isCompleted')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      baseWord,
      sentenceBefore,
      sentenceAfter,
      correctAnswer,
      acceptableAnswersJson,
      ruleCategory,
      ruleExplanation,
      cefrLevel,
      isCompleted);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is OgeGrammarTaskRow &&
          other.id == this.id &&
          other.baseWord == this.baseWord &&
          other.sentenceBefore == this.sentenceBefore &&
          other.sentenceAfter == this.sentenceAfter &&
          other.correctAnswer == this.correctAnswer &&
          other.acceptableAnswersJson == this.acceptableAnswersJson &&
          other.ruleCategory == this.ruleCategory &&
          other.ruleExplanation == this.ruleExplanation &&
          other.cefrLevel == this.cefrLevel &&
          other.isCompleted == this.isCompleted);
}

class OgeGrammarTasksCompanion extends UpdateCompanion<OgeGrammarTaskRow> {
  final Value<String> id;
  final Value<String> baseWord;
  final Value<String> sentenceBefore;
  final Value<String> sentenceAfter;
  final Value<String> correctAnswer;
  final Value<String> acceptableAnswersJson;
  final Value<String> ruleCategory;
  final Value<String> ruleExplanation;
  final Value<String> cefrLevel;
  final Value<bool> isCompleted;
  final Value<int> rowid;
  const OgeGrammarTasksCompanion({
    this.id = const Value.absent(),
    this.baseWord = const Value.absent(),
    this.sentenceBefore = const Value.absent(),
    this.sentenceAfter = const Value.absent(),
    this.correctAnswer = const Value.absent(),
    this.acceptableAnswersJson = const Value.absent(),
    this.ruleCategory = const Value.absent(),
    this.ruleExplanation = const Value.absent(),
    this.cefrLevel = const Value.absent(),
    this.isCompleted = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  OgeGrammarTasksCompanion.insert({
    required String id,
    required String baseWord,
    required String sentenceBefore,
    required String sentenceAfter,
    required String correctAnswer,
    required String acceptableAnswersJson,
    required String ruleCategory,
    required String ruleExplanation,
    this.cefrLevel = const Value.absent(),
    this.isCompleted = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        baseWord = Value(baseWord),
        sentenceBefore = Value(sentenceBefore),
        sentenceAfter = Value(sentenceAfter),
        correctAnswer = Value(correctAnswer),
        acceptableAnswersJson = Value(acceptableAnswersJson),
        ruleCategory = Value(ruleCategory),
        ruleExplanation = Value(ruleExplanation);
  static Insertable<OgeGrammarTaskRow> custom({
    Expression<String>? id,
    Expression<String>? baseWord,
    Expression<String>? sentenceBefore,
    Expression<String>? sentenceAfter,
    Expression<String>? correctAnswer,
    Expression<String>? acceptableAnswersJson,
    Expression<String>? ruleCategory,
    Expression<String>? ruleExplanation,
    Expression<String>? cefrLevel,
    Expression<bool>? isCompleted,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (baseWord != null) 'base_word': baseWord,
      if (sentenceBefore != null) 'sentence_before': sentenceBefore,
      if (sentenceAfter != null) 'sentence_after': sentenceAfter,
      if (correctAnswer != null) 'correct_answer': correctAnswer,
      if (acceptableAnswersJson != null)
        'acceptable_answers_json': acceptableAnswersJson,
      if (ruleCategory != null) 'rule_category': ruleCategory,
      if (ruleExplanation != null) 'rule_explanation': ruleExplanation,
      if (cefrLevel != null) 'cefr_level': cefrLevel,
      if (isCompleted != null) 'is_completed': isCompleted,
      if (rowid != null) 'rowid': rowid,
    });
  }

  OgeGrammarTasksCompanion copyWith(
      {Value<String>? id,
      Value<String>? baseWord,
      Value<String>? sentenceBefore,
      Value<String>? sentenceAfter,
      Value<String>? correctAnswer,
      Value<String>? acceptableAnswersJson,
      Value<String>? ruleCategory,
      Value<String>? ruleExplanation,
      Value<String>? cefrLevel,
      Value<bool>? isCompleted,
      Value<int>? rowid}) {
    return OgeGrammarTasksCompanion(
      id: id ?? this.id,
      baseWord: baseWord ?? this.baseWord,
      sentenceBefore: sentenceBefore ?? this.sentenceBefore,
      sentenceAfter: sentenceAfter ?? this.sentenceAfter,
      correctAnswer: correctAnswer ?? this.correctAnswer,
      acceptableAnswersJson:
          acceptableAnswersJson ?? this.acceptableAnswersJson,
      ruleCategory: ruleCategory ?? this.ruleCategory,
      ruleExplanation: ruleExplanation ?? this.ruleExplanation,
      cefrLevel: cefrLevel ?? this.cefrLevel,
      isCompleted: isCompleted ?? this.isCompleted,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (baseWord.present) {
      map['base_word'] = Variable<String>(baseWord.value);
    }
    if (sentenceBefore.present) {
      map['sentence_before'] = Variable<String>(sentenceBefore.value);
    }
    if (sentenceAfter.present) {
      map['sentence_after'] = Variable<String>(sentenceAfter.value);
    }
    if (correctAnswer.present) {
      map['correct_answer'] = Variable<String>(correctAnswer.value);
    }
    if (acceptableAnswersJson.present) {
      map['acceptable_answers_json'] =
          Variable<String>(acceptableAnswersJson.value);
    }
    if (ruleCategory.present) {
      map['rule_category'] = Variable<String>(ruleCategory.value);
    }
    if (ruleExplanation.present) {
      map['rule_explanation'] = Variable<String>(ruleExplanation.value);
    }
    if (cefrLevel.present) {
      map['cefr_level'] = Variable<String>(cefrLevel.value);
    }
    if (isCompleted.present) {
      map['is_completed'] = Variable<bool>(isCompleted.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('OgeGrammarTasksCompanion(')
          ..write('id: $id, ')
          ..write('baseWord: $baseWord, ')
          ..write('sentenceBefore: $sentenceBefore, ')
          ..write('sentenceAfter: $sentenceAfter, ')
          ..write('correctAnswer: $correctAnswer, ')
          ..write('acceptableAnswersJson: $acceptableAnswersJson, ')
          ..write('ruleCategory: $ruleCategory, ')
          ..write('ruleExplanation: $ruleExplanation, ')
          ..write('cefrLevel: $cefrLevel, ')
          ..write('isCompleted: $isCompleted, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $OgeWordFormationTasksTable extends OgeWordFormationTasks
    with TableInfo<$OgeWordFormationTasksTable, OgeWordFormationTaskRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $OgeWordFormationTasksTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _baseWordMeta =
      const VerificationMeta('baseWord');
  @override
  late final GeneratedColumn<String> baseWord = GeneratedColumn<String>(
      'base_word', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _sentenceBeforeMeta =
      const VerificationMeta('sentenceBefore');
  @override
  late final GeneratedColumn<String> sentenceBefore = GeneratedColumn<String>(
      'sentence_before', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _sentenceAfterMeta =
      const VerificationMeta('sentenceAfter');
  @override
  late final GeneratedColumn<String> sentenceAfter = GeneratedColumn<String>(
      'sentence_after', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _correctAnswerMeta =
      const VerificationMeta('correctAnswer');
  @override
  late final GeneratedColumn<String> correctAnswer = GeneratedColumn<String>(
      'correct_answer', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _acceptableAnswersJsonMeta =
      const VerificationMeta('acceptableAnswersJson');
  @override
  late final GeneratedColumn<String> acceptableAnswersJson =
      GeneratedColumn<String>('acceptable_answers_json', aliasedName, false,
          type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _partOfSpeechMeta =
      const VerificationMeta('partOfSpeech');
  @override
  late final GeneratedColumn<String> partOfSpeech = GeneratedColumn<String>(
      'part_of_speech', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _affixMeta = const VerificationMeta('affix');
  @override
  late final GeneratedColumn<String> affix = GeneratedColumn<String>(
      'affix', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _explanationMeta =
      const VerificationMeta('explanation');
  @override
  late final GeneratedColumn<String> explanation = GeneratedColumn<String>(
      'explanation', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _cefrLevelMeta =
      const VerificationMeta('cefrLevel');
  @override
  late final GeneratedColumn<String> cefrLevel = GeneratedColumn<String>(
      'cefr_level', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('A2'));
  static const VerificationMeta _isCompletedMeta =
      const VerificationMeta('isCompleted');
  @override
  late final GeneratedColumn<bool> isCompleted = GeneratedColumn<bool>(
      'is_completed', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("is_completed" IN (0, 1))'),
      defaultValue: const Constant(false));
  @override
  List<GeneratedColumn> get $columns => [
        id,
        baseWord,
        sentenceBefore,
        sentenceAfter,
        correctAnswer,
        acceptableAnswersJson,
        partOfSpeech,
        affix,
        explanation,
        cefrLevel,
        isCompleted
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'oge_word_formation_tasks';
  @override
  VerificationContext validateIntegrity(
      Insertable<OgeWordFormationTaskRow> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('base_word')) {
      context.handle(_baseWordMeta,
          baseWord.isAcceptableOrUnknown(data['base_word']!, _baseWordMeta));
    } else if (isInserting) {
      context.missing(_baseWordMeta);
    }
    if (data.containsKey('sentence_before')) {
      context.handle(
          _sentenceBeforeMeta,
          sentenceBefore.isAcceptableOrUnknown(
              data['sentence_before']!, _sentenceBeforeMeta));
    } else if (isInserting) {
      context.missing(_sentenceBeforeMeta);
    }
    if (data.containsKey('sentence_after')) {
      context.handle(
          _sentenceAfterMeta,
          sentenceAfter.isAcceptableOrUnknown(
              data['sentence_after']!, _sentenceAfterMeta));
    } else if (isInserting) {
      context.missing(_sentenceAfterMeta);
    }
    if (data.containsKey('correct_answer')) {
      context.handle(
          _correctAnswerMeta,
          correctAnswer.isAcceptableOrUnknown(
              data['correct_answer']!, _correctAnswerMeta));
    } else if (isInserting) {
      context.missing(_correctAnswerMeta);
    }
    if (data.containsKey('acceptable_answers_json')) {
      context.handle(
          _acceptableAnswersJsonMeta,
          acceptableAnswersJson.isAcceptableOrUnknown(
              data['acceptable_answers_json']!, _acceptableAnswersJsonMeta));
    } else if (isInserting) {
      context.missing(_acceptableAnswersJsonMeta);
    }
    if (data.containsKey('part_of_speech')) {
      context.handle(
          _partOfSpeechMeta,
          partOfSpeech.isAcceptableOrUnknown(
              data['part_of_speech']!, _partOfSpeechMeta));
    } else if (isInserting) {
      context.missing(_partOfSpeechMeta);
    }
    if (data.containsKey('affix')) {
      context.handle(
          _affixMeta, affix.isAcceptableOrUnknown(data['affix']!, _affixMeta));
    } else if (isInserting) {
      context.missing(_affixMeta);
    }
    if (data.containsKey('explanation')) {
      context.handle(
          _explanationMeta,
          explanation.isAcceptableOrUnknown(
              data['explanation']!, _explanationMeta));
    } else if (isInserting) {
      context.missing(_explanationMeta);
    }
    if (data.containsKey('cefr_level')) {
      context.handle(_cefrLevelMeta,
          cefrLevel.isAcceptableOrUnknown(data['cefr_level']!, _cefrLevelMeta));
    }
    if (data.containsKey('is_completed')) {
      context.handle(
          _isCompletedMeta,
          isCompleted.isAcceptableOrUnknown(
              data['is_completed']!, _isCompletedMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  OgeWordFormationTaskRow map(Map<String, dynamic> data,
      {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return OgeWordFormationTaskRow(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      baseWord: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}base_word'])!,
      sentenceBefore: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}sentence_before'])!,
      sentenceAfter: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}sentence_after'])!,
      correctAnswer: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}correct_answer'])!,
      acceptableAnswersJson: attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}acceptable_answers_json'])!,
      partOfSpeech: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}part_of_speech'])!,
      affix: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}affix'])!,
      explanation: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}explanation'])!,
      cefrLevel: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}cefr_level'])!,
      isCompleted: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_completed'])!,
    );
  }

  @override
  $OgeWordFormationTasksTable createAlias(String alias) {
    return $OgeWordFormationTasksTable(attachedDatabase, alias);
  }
}

class OgeWordFormationTaskRow extends DataClass
    implements Insertable<OgeWordFormationTaskRow> {
  final String id;
  final String baseWord;
  final String sentenceBefore;
  final String sentenceAfter;
  final String correctAnswer;
  final String acceptableAnswersJson;
  final String partOfSpeech;
  final String affix;
  final String explanation;
  final String cefrLevel;
  final bool isCompleted;
  const OgeWordFormationTaskRow(
      {required this.id,
      required this.baseWord,
      required this.sentenceBefore,
      required this.sentenceAfter,
      required this.correctAnswer,
      required this.acceptableAnswersJson,
      required this.partOfSpeech,
      required this.affix,
      required this.explanation,
      required this.cefrLevel,
      required this.isCompleted});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['base_word'] = Variable<String>(baseWord);
    map['sentence_before'] = Variable<String>(sentenceBefore);
    map['sentence_after'] = Variable<String>(sentenceAfter);
    map['correct_answer'] = Variable<String>(correctAnswer);
    map['acceptable_answers_json'] = Variable<String>(acceptableAnswersJson);
    map['part_of_speech'] = Variable<String>(partOfSpeech);
    map['affix'] = Variable<String>(affix);
    map['explanation'] = Variable<String>(explanation);
    map['cefr_level'] = Variable<String>(cefrLevel);
    map['is_completed'] = Variable<bool>(isCompleted);
    return map;
  }

  OgeWordFormationTasksCompanion toCompanion(bool nullToAbsent) {
    return OgeWordFormationTasksCompanion(
      id: Value(id),
      baseWord: Value(baseWord),
      sentenceBefore: Value(sentenceBefore),
      sentenceAfter: Value(sentenceAfter),
      correctAnswer: Value(correctAnswer),
      acceptableAnswersJson: Value(acceptableAnswersJson),
      partOfSpeech: Value(partOfSpeech),
      affix: Value(affix),
      explanation: Value(explanation),
      cefrLevel: Value(cefrLevel),
      isCompleted: Value(isCompleted),
    );
  }

  factory OgeWordFormationTaskRow.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return OgeWordFormationTaskRow(
      id: serializer.fromJson<String>(json['id']),
      baseWord: serializer.fromJson<String>(json['baseWord']),
      sentenceBefore: serializer.fromJson<String>(json['sentenceBefore']),
      sentenceAfter: serializer.fromJson<String>(json['sentenceAfter']),
      correctAnswer: serializer.fromJson<String>(json['correctAnswer']),
      acceptableAnswersJson:
          serializer.fromJson<String>(json['acceptableAnswersJson']),
      partOfSpeech: serializer.fromJson<String>(json['partOfSpeech']),
      affix: serializer.fromJson<String>(json['affix']),
      explanation: serializer.fromJson<String>(json['explanation']),
      cefrLevel: serializer.fromJson<String>(json['cefrLevel']),
      isCompleted: serializer.fromJson<bool>(json['isCompleted']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'baseWord': serializer.toJson<String>(baseWord),
      'sentenceBefore': serializer.toJson<String>(sentenceBefore),
      'sentenceAfter': serializer.toJson<String>(sentenceAfter),
      'correctAnswer': serializer.toJson<String>(correctAnswer),
      'acceptableAnswersJson': serializer.toJson<String>(acceptableAnswersJson),
      'partOfSpeech': serializer.toJson<String>(partOfSpeech),
      'affix': serializer.toJson<String>(affix),
      'explanation': serializer.toJson<String>(explanation),
      'cefrLevel': serializer.toJson<String>(cefrLevel),
      'isCompleted': serializer.toJson<bool>(isCompleted),
    };
  }

  OgeWordFormationTaskRow copyWith(
          {String? id,
          String? baseWord,
          String? sentenceBefore,
          String? sentenceAfter,
          String? correctAnswer,
          String? acceptableAnswersJson,
          String? partOfSpeech,
          String? affix,
          String? explanation,
          String? cefrLevel,
          bool? isCompleted}) =>
      OgeWordFormationTaskRow(
        id: id ?? this.id,
        baseWord: baseWord ?? this.baseWord,
        sentenceBefore: sentenceBefore ?? this.sentenceBefore,
        sentenceAfter: sentenceAfter ?? this.sentenceAfter,
        correctAnswer: correctAnswer ?? this.correctAnswer,
        acceptableAnswersJson:
            acceptableAnswersJson ?? this.acceptableAnswersJson,
        partOfSpeech: partOfSpeech ?? this.partOfSpeech,
        affix: affix ?? this.affix,
        explanation: explanation ?? this.explanation,
        cefrLevel: cefrLevel ?? this.cefrLevel,
        isCompleted: isCompleted ?? this.isCompleted,
      );
  OgeWordFormationTaskRow copyWithCompanion(
      OgeWordFormationTasksCompanion data) {
    return OgeWordFormationTaskRow(
      id: data.id.present ? data.id.value : this.id,
      baseWord: data.baseWord.present ? data.baseWord.value : this.baseWord,
      sentenceBefore: data.sentenceBefore.present
          ? data.sentenceBefore.value
          : this.sentenceBefore,
      sentenceAfter: data.sentenceAfter.present
          ? data.sentenceAfter.value
          : this.sentenceAfter,
      correctAnswer: data.correctAnswer.present
          ? data.correctAnswer.value
          : this.correctAnswer,
      acceptableAnswersJson: data.acceptableAnswersJson.present
          ? data.acceptableAnswersJson.value
          : this.acceptableAnswersJson,
      partOfSpeech: data.partOfSpeech.present
          ? data.partOfSpeech.value
          : this.partOfSpeech,
      affix: data.affix.present ? data.affix.value : this.affix,
      explanation:
          data.explanation.present ? data.explanation.value : this.explanation,
      cefrLevel: data.cefrLevel.present ? data.cefrLevel.value : this.cefrLevel,
      isCompleted:
          data.isCompleted.present ? data.isCompleted.value : this.isCompleted,
    );
  }

  @override
  String toString() {
    return (StringBuffer('OgeWordFormationTaskRow(')
          ..write('id: $id, ')
          ..write('baseWord: $baseWord, ')
          ..write('sentenceBefore: $sentenceBefore, ')
          ..write('sentenceAfter: $sentenceAfter, ')
          ..write('correctAnswer: $correctAnswer, ')
          ..write('acceptableAnswersJson: $acceptableAnswersJson, ')
          ..write('partOfSpeech: $partOfSpeech, ')
          ..write('affix: $affix, ')
          ..write('explanation: $explanation, ')
          ..write('cefrLevel: $cefrLevel, ')
          ..write('isCompleted: $isCompleted')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      baseWord,
      sentenceBefore,
      sentenceAfter,
      correctAnswer,
      acceptableAnswersJson,
      partOfSpeech,
      affix,
      explanation,
      cefrLevel,
      isCompleted);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is OgeWordFormationTaskRow &&
          other.id == this.id &&
          other.baseWord == this.baseWord &&
          other.sentenceBefore == this.sentenceBefore &&
          other.sentenceAfter == this.sentenceAfter &&
          other.correctAnswer == this.correctAnswer &&
          other.acceptableAnswersJson == this.acceptableAnswersJson &&
          other.partOfSpeech == this.partOfSpeech &&
          other.affix == this.affix &&
          other.explanation == this.explanation &&
          other.cefrLevel == this.cefrLevel &&
          other.isCompleted == this.isCompleted);
}

class OgeWordFormationTasksCompanion
    extends UpdateCompanion<OgeWordFormationTaskRow> {
  final Value<String> id;
  final Value<String> baseWord;
  final Value<String> sentenceBefore;
  final Value<String> sentenceAfter;
  final Value<String> correctAnswer;
  final Value<String> acceptableAnswersJson;
  final Value<String> partOfSpeech;
  final Value<String> affix;
  final Value<String> explanation;
  final Value<String> cefrLevel;
  final Value<bool> isCompleted;
  final Value<int> rowid;
  const OgeWordFormationTasksCompanion({
    this.id = const Value.absent(),
    this.baseWord = const Value.absent(),
    this.sentenceBefore = const Value.absent(),
    this.sentenceAfter = const Value.absent(),
    this.correctAnswer = const Value.absent(),
    this.acceptableAnswersJson = const Value.absent(),
    this.partOfSpeech = const Value.absent(),
    this.affix = const Value.absent(),
    this.explanation = const Value.absent(),
    this.cefrLevel = const Value.absent(),
    this.isCompleted = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  OgeWordFormationTasksCompanion.insert({
    required String id,
    required String baseWord,
    required String sentenceBefore,
    required String sentenceAfter,
    required String correctAnswer,
    required String acceptableAnswersJson,
    required String partOfSpeech,
    required String affix,
    required String explanation,
    this.cefrLevel = const Value.absent(),
    this.isCompleted = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        baseWord = Value(baseWord),
        sentenceBefore = Value(sentenceBefore),
        sentenceAfter = Value(sentenceAfter),
        correctAnswer = Value(correctAnswer),
        acceptableAnswersJson = Value(acceptableAnswersJson),
        partOfSpeech = Value(partOfSpeech),
        affix = Value(affix),
        explanation = Value(explanation);
  static Insertable<OgeWordFormationTaskRow> custom({
    Expression<String>? id,
    Expression<String>? baseWord,
    Expression<String>? sentenceBefore,
    Expression<String>? sentenceAfter,
    Expression<String>? correctAnswer,
    Expression<String>? acceptableAnswersJson,
    Expression<String>? partOfSpeech,
    Expression<String>? affix,
    Expression<String>? explanation,
    Expression<String>? cefrLevel,
    Expression<bool>? isCompleted,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (baseWord != null) 'base_word': baseWord,
      if (sentenceBefore != null) 'sentence_before': sentenceBefore,
      if (sentenceAfter != null) 'sentence_after': sentenceAfter,
      if (correctAnswer != null) 'correct_answer': correctAnswer,
      if (acceptableAnswersJson != null)
        'acceptable_answers_json': acceptableAnswersJson,
      if (partOfSpeech != null) 'part_of_speech': partOfSpeech,
      if (affix != null) 'affix': affix,
      if (explanation != null) 'explanation': explanation,
      if (cefrLevel != null) 'cefr_level': cefrLevel,
      if (isCompleted != null) 'is_completed': isCompleted,
      if (rowid != null) 'rowid': rowid,
    });
  }

  OgeWordFormationTasksCompanion copyWith(
      {Value<String>? id,
      Value<String>? baseWord,
      Value<String>? sentenceBefore,
      Value<String>? sentenceAfter,
      Value<String>? correctAnswer,
      Value<String>? acceptableAnswersJson,
      Value<String>? partOfSpeech,
      Value<String>? affix,
      Value<String>? explanation,
      Value<String>? cefrLevel,
      Value<bool>? isCompleted,
      Value<int>? rowid}) {
    return OgeWordFormationTasksCompanion(
      id: id ?? this.id,
      baseWord: baseWord ?? this.baseWord,
      sentenceBefore: sentenceBefore ?? this.sentenceBefore,
      sentenceAfter: sentenceAfter ?? this.sentenceAfter,
      correctAnswer: correctAnswer ?? this.correctAnswer,
      acceptableAnswersJson:
          acceptableAnswersJson ?? this.acceptableAnswersJson,
      partOfSpeech: partOfSpeech ?? this.partOfSpeech,
      affix: affix ?? this.affix,
      explanation: explanation ?? this.explanation,
      cefrLevel: cefrLevel ?? this.cefrLevel,
      isCompleted: isCompleted ?? this.isCompleted,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (baseWord.present) {
      map['base_word'] = Variable<String>(baseWord.value);
    }
    if (sentenceBefore.present) {
      map['sentence_before'] = Variable<String>(sentenceBefore.value);
    }
    if (sentenceAfter.present) {
      map['sentence_after'] = Variable<String>(sentenceAfter.value);
    }
    if (correctAnswer.present) {
      map['correct_answer'] = Variable<String>(correctAnswer.value);
    }
    if (acceptableAnswersJson.present) {
      map['acceptable_answers_json'] =
          Variable<String>(acceptableAnswersJson.value);
    }
    if (partOfSpeech.present) {
      map['part_of_speech'] = Variable<String>(partOfSpeech.value);
    }
    if (affix.present) {
      map['affix'] = Variable<String>(affix.value);
    }
    if (explanation.present) {
      map['explanation'] = Variable<String>(explanation.value);
    }
    if (cefrLevel.present) {
      map['cefr_level'] = Variable<String>(cefrLevel.value);
    }
    if (isCompleted.present) {
      map['is_completed'] = Variable<bool>(isCompleted.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('OgeWordFormationTasksCompanion(')
          ..write('id: $id, ')
          ..write('baseWord: $baseWord, ')
          ..write('sentenceBefore: $sentenceBefore, ')
          ..write('sentenceAfter: $sentenceAfter, ')
          ..write('correctAnswer: $correctAnswer, ')
          ..write('acceptableAnswersJson: $acceptableAnswersJson, ')
          ..write('partOfSpeech: $partOfSpeech, ')
          ..write('affix: $affix, ')
          ..write('explanation: $explanation, ')
          ..write('cefrLevel: $cefrLevel, ')
          ..write('isCompleted: $isCompleted, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $IbInquiryUnitsTable extends IbInquiryUnits
    with TableInfo<$IbInquiryUnitsTable, IbInquiryUnitRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $IbInquiryUnitsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
      'title', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _phaseMeta = const VerificationMeta('phase');
  @override
  late final GeneratedColumn<String> phase = GeneratedColumn<String>(
      'phase', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _globalContextMeta =
      const VerificationMeta('globalContext');
  @override
  late final GeneratedColumn<String> globalContext = GeneratedColumn<String>(
      'global_context', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _keyConceptMeta =
      const VerificationMeta('keyConcept');
  @override
  late final GeneratedColumn<String> keyConcept = GeneratedColumn<String>(
      'key_concept', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _relatedConceptsJsonMeta =
      const VerificationMeta('relatedConceptsJson');
  @override
  late final GeneratedColumn<String> relatedConceptsJson =
      GeneratedColumn<String>('related_concepts_json', aliasedName, false,
          type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _statementOfInquiryMeta =
      const VerificationMeta('statementOfInquiry');
  @override
  late final GeneratedColumn<String> statementOfInquiry =
      GeneratedColumn<String>('statement_of_inquiry', aliasedName, false,
          type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _inquiryQuestionsJsonMeta =
      const VerificationMeta('inquiryQuestionsJson');
  @override
  late final GeneratedColumn<String> inquiryQuestionsJson =
      GeneratedColumn<String>('inquiry_questions_json', aliasedName, false,
          type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _criteriaTasksJsonMeta =
      const VerificationMeta('criteriaTasksJson');
  @override
  late final GeneratedColumn<String> criteriaTasksJson =
      GeneratedColumn<String>('criteria_tasks_json', aliasedName, false,
          type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _completedTasksCountMeta =
      const VerificationMeta('completedTasksCount');
  @override
  late final GeneratedColumn<int> completedTasksCount = GeneratedColumn<int>(
      'completed_tasks_count', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  @override
  List<GeneratedColumn> get $columns => [
        id,
        title,
        phase,
        globalContext,
        keyConcept,
        relatedConceptsJson,
        statementOfInquiry,
        inquiryQuestionsJson,
        criteriaTasksJson,
        completedTasksCount
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'ib_inquiry_units';
  @override
  VerificationContext validateIntegrity(Insertable<IbInquiryUnitRow> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
          _titleMeta, title.isAcceptableOrUnknown(data['title']!, _titleMeta));
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('phase')) {
      context.handle(
          _phaseMeta, phase.isAcceptableOrUnknown(data['phase']!, _phaseMeta));
    } else if (isInserting) {
      context.missing(_phaseMeta);
    }
    if (data.containsKey('global_context')) {
      context.handle(
          _globalContextMeta,
          globalContext.isAcceptableOrUnknown(
              data['global_context']!, _globalContextMeta));
    } else if (isInserting) {
      context.missing(_globalContextMeta);
    }
    if (data.containsKey('key_concept')) {
      context.handle(
          _keyConceptMeta,
          keyConcept.isAcceptableOrUnknown(
              data['key_concept']!, _keyConceptMeta));
    } else if (isInserting) {
      context.missing(_keyConceptMeta);
    }
    if (data.containsKey('related_concepts_json')) {
      context.handle(
          _relatedConceptsJsonMeta,
          relatedConceptsJson.isAcceptableOrUnknown(
              data['related_concepts_json']!, _relatedConceptsJsonMeta));
    } else if (isInserting) {
      context.missing(_relatedConceptsJsonMeta);
    }
    if (data.containsKey('statement_of_inquiry')) {
      context.handle(
          _statementOfInquiryMeta,
          statementOfInquiry.isAcceptableOrUnknown(
              data['statement_of_inquiry']!, _statementOfInquiryMeta));
    } else if (isInserting) {
      context.missing(_statementOfInquiryMeta);
    }
    if (data.containsKey('inquiry_questions_json')) {
      context.handle(
          _inquiryQuestionsJsonMeta,
          inquiryQuestionsJson.isAcceptableOrUnknown(
              data['inquiry_questions_json']!, _inquiryQuestionsJsonMeta));
    } else if (isInserting) {
      context.missing(_inquiryQuestionsJsonMeta);
    }
    if (data.containsKey('criteria_tasks_json')) {
      context.handle(
          _criteriaTasksJsonMeta,
          criteriaTasksJson.isAcceptableOrUnknown(
              data['criteria_tasks_json']!, _criteriaTasksJsonMeta));
    } else if (isInserting) {
      context.missing(_criteriaTasksJsonMeta);
    }
    if (data.containsKey('completed_tasks_count')) {
      context.handle(
          _completedTasksCountMeta,
          completedTasksCount.isAcceptableOrUnknown(
              data['completed_tasks_count']!, _completedTasksCountMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  IbInquiryUnitRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return IbInquiryUnitRow(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      title: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}title'])!,
      phase: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}phase'])!,
      globalContext: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}global_context'])!,
      keyConcept: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}key_concept'])!,
      relatedConceptsJson: attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}related_concepts_json'])!,
      statementOfInquiry: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}statement_of_inquiry'])!,
      inquiryQuestionsJson: attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}inquiry_questions_json'])!,
      criteriaTasksJson: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}criteria_tasks_json'])!,
      completedTasksCount: attachedDatabase.typeMapping.read(
          DriftSqlType.int, data['${effectivePrefix}completed_tasks_count'])!,
    );
  }

  @override
  $IbInquiryUnitsTable createAlias(String alias) {
    return $IbInquiryUnitsTable(attachedDatabase, alias);
  }
}

class IbInquiryUnitRow extends DataClass
    implements Insertable<IbInquiryUnitRow> {
  final String id;
  final String title;
  final String phase;
  final String globalContext;
  final String keyConcept;
  final String relatedConceptsJson;
  final String statementOfInquiry;
  final String inquiryQuestionsJson;
  final String criteriaTasksJson;
  final int completedTasksCount;
  const IbInquiryUnitRow(
      {required this.id,
      required this.title,
      required this.phase,
      required this.globalContext,
      required this.keyConcept,
      required this.relatedConceptsJson,
      required this.statementOfInquiry,
      required this.inquiryQuestionsJson,
      required this.criteriaTasksJson,
      required this.completedTasksCount});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['title'] = Variable<String>(title);
    map['phase'] = Variable<String>(phase);
    map['global_context'] = Variable<String>(globalContext);
    map['key_concept'] = Variable<String>(keyConcept);
    map['related_concepts_json'] = Variable<String>(relatedConceptsJson);
    map['statement_of_inquiry'] = Variable<String>(statementOfInquiry);
    map['inquiry_questions_json'] = Variable<String>(inquiryQuestionsJson);
    map['criteria_tasks_json'] = Variable<String>(criteriaTasksJson);
    map['completed_tasks_count'] = Variable<int>(completedTasksCount);
    return map;
  }

  IbInquiryUnitsCompanion toCompanion(bool nullToAbsent) {
    return IbInquiryUnitsCompanion(
      id: Value(id),
      title: Value(title),
      phase: Value(phase),
      globalContext: Value(globalContext),
      keyConcept: Value(keyConcept),
      relatedConceptsJson: Value(relatedConceptsJson),
      statementOfInquiry: Value(statementOfInquiry),
      inquiryQuestionsJson: Value(inquiryQuestionsJson),
      criteriaTasksJson: Value(criteriaTasksJson),
      completedTasksCount: Value(completedTasksCount),
    );
  }

  factory IbInquiryUnitRow.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return IbInquiryUnitRow(
      id: serializer.fromJson<String>(json['id']),
      title: serializer.fromJson<String>(json['title']),
      phase: serializer.fromJson<String>(json['phase']),
      globalContext: serializer.fromJson<String>(json['globalContext']),
      keyConcept: serializer.fromJson<String>(json['keyConcept']),
      relatedConceptsJson:
          serializer.fromJson<String>(json['relatedConceptsJson']),
      statementOfInquiry:
          serializer.fromJson<String>(json['statementOfInquiry']),
      inquiryQuestionsJson:
          serializer.fromJson<String>(json['inquiryQuestionsJson']),
      criteriaTasksJson: serializer.fromJson<String>(json['criteriaTasksJson']),
      completedTasksCount:
          serializer.fromJson<int>(json['completedTasksCount']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'title': serializer.toJson<String>(title),
      'phase': serializer.toJson<String>(phase),
      'globalContext': serializer.toJson<String>(globalContext),
      'keyConcept': serializer.toJson<String>(keyConcept),
      'relatedConceptsJson': serializer.toJson<String>(relatedConceptsJson),
      'statementOfInquiry': serializer.toJson<String>(statementOfInquiry),
      'inquiryQuestionsJson': serializer.toJson<String>(inquiryQuestionsJson),
      'criteriaTasksJson': serializer.toJson<String>(criteriaTasksJson),
      'completedTasksCount': serializer.toJson<int>(completedTasksCount),
    };
  }

  IbInquiryUnitRow copyWith(
          {String? id,
          String? title,
          String? phase,
          String? globalContext,
          String? keyConcept,
          String? relatedConceptsJson,
          String? statementOfInquiry,
          String? inquiryQuestionsJson,
          String? criteriaTasksJson,
          int? completedTasksCount}) =>
      IbInquiryUnitRow(
        id: id ?? this.id,
        title: title ?? this.title,
        phase: phase ?? this.phase,
        globalContext: globalContext ?? this.globalContext,
        keyConcept: keyConcept ?? this.keyConcept,
        relatedConceptsJson: relatedConceptsJson ?? this.relatedConceptsJson,
        statementOfInquiry: statementOfInquiry ?? this.statementOfInquiry,
        inquiryQuestionsJson: inquiryQuestionsJson ?? this.inquiryQuestionsJson,
        criteriaTasksJson: criteriaTasksJson ?? this.criteriaTasksJson,
        completedTasksCount: completedTasksCount ?? this.completedTasksCount,
      );
  IbInquiryUnitRow copyWithCompanion(IbInquiryUnitsCompanion data) {
    return IbInquiryUnitRow(
      id: data.id.present ? data.id.value : this.id,
      title: data.title.present ? data.title.value : this.title,
      phase: data.phase.present ? data.phase.value : this.phase,
      globalContext: data.globalContext.present
          ? data.globalContext.value
          : this.globalContext,
      keyConcept:
          data.keyConcept.present ? data.keyConcept.value : this.keyConcept,
      relatedConceptsJson: data.relatedConceptsJson.present
          ? data.relatedConceptsJson.value
          : this.relatedConceptsJson,
      statementOfInquiry: data.statementOfInquiry.present
          ? data.statementOfInquiry.value
          : this.statementOfInquiry,
      inquiryQuestionsJson: data.inquiryQuestionsJson.present
          ? data.inquiryQuestionsJson.value
          : this.inquiryQuestionsJson,
      criteriaTasksJson: data.criteriaTasksJson.present
          ? data.criteriaTasksJson.value
          : this.criteriaTasksJson,
      completedTasksCount: data.completedTasksCount.present
          ? data.completedTasksCount.value
          : this.completedTasksCount,
    );
  }

  @override
  String toString() {
    return (StringBuffer('IbInquiryUnitRow(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('phase: $phase, ')
          ..write('globalContext: $globalContext, ')
          ..write('keyConcept: $keyConcept, ')
          ..write('relatedConceptsJson: $relatedConceptsJson, ')
          ..write('statementOfInquiry: $statementOfInquiry, ')
          ..write('inquiryQuestionsJson: $inquiryQuestionsJson, ')
          ..write('criteriaTasksJson: $criteriaTasksJson, ')
          ..write('completedTasksCount: $completedTasksCount')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      title,
      phase,
      globalContext,
      keyConcept,
      relatedConceptsJson,
      statementOfInquiry,
      inquiryQuestionsJson,
      criteriaTasksJson,
      completedTasksCount);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is IbInquiryUnitRow &&
          other.id == this.id &&
          other.title == this.title &&
          other.phase == this.phase &&
          other.globalContext == this.globalContext &&
          other.keyConcept == this.keyConcept &&
          other.relatedConceptsJson == this.relatedConceptsJson &&
          other.statementOfInquiry == this.statementOfInquiry &&
          other.inquiryQuestionsJson == this.inquiryQuestionsJson &&
          other.criteriaTasksJson == this.criteriaTasksJson &&
          other.completedTasksCount == this.completedTasksCount);
}

class IbInquiryUnitsCompanion extends UpdateCompanion<IbInquiryUnitRow> {
  final Value<String> id;
  final Value<String> title;
  final Value<String> phase;
  final Value<String> globalContext;
  final Value<String> keyConcept;
  final Value<String> relatedConceptsJson;
  final Value<String> statementOfInquiry;
  final Value<String> inquiryQuestionsJson;
  final Value<String> criteriaTasksJson;
  final Value<int> completedTasksCount;
  final Value<int> rowid;
  const IbInquiryUnitsCompanion({
    this.id = const Value.absent(),
    this.title = const Value.absent(),
    this.phase = const Value.absent(),
    this.globalContext = const Value.absent(),
    this.keyConcept = const Value.absent(),
    this.relatedConceptsJson = const Value.absent(),
    this.statementOfInquiry = const Value.absent(),
    this.inquiryQuestionsJson = const Value.absent(),
    this.criteriaTasksJson = const Value.absent(),
    this.completedTasksCount = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  IbInquiryUnitsCompanion.insert({
    required String id,
    required String title,
    required String phase,
    required String globalContext,
    required String keyConcept,
    required String relatedConceptsJson,
    required String statementOfInquiry,
    required String inquiryQuestionsJson,
    required String criteriaTasksJson,
    this.completedTasksCount = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        title = Value(title),
        phase = Value(phase),
        globalContext = Value(globalContext),
        keyConcept = Value(keyConcept),
        relatedConceptsJson = Value(relatedConceptsJson),
        statementOfInquiry = Value(statementOfInquiry),
        inquiryQuestionsJson = Value(inquiryQuestionsJson),
        criteriaTasksJson = Value(criteriaTasksJson);
  static Insertable<IbInquiryUnitRow> custom({
    Expression<String>? id,
    Expression<String>? title,
    Expression<String>? phase,
    Expression<String>? globalContext,
    Expression<String>? keyConcept,
    Expression<String>? relatedConceptsJson,
    Expression<String>? statementOfInquiry,
    Expression<String>? inquiryQuestionsJson,
    Expression<String>? criteriaTasksJson,
    Expression<int>? completedTasksCount,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (title != null) 'title': title,
      if (phase != null) 'phase': phase,
      if (globalContext != null) 'global_context': globalContext,
      if (keyConcept != null) 'key_concept': keyConcept,
      if (relatedConceptsJson != null)
        'related_concepts_json': relatedConceptsJson,
      if (statementOfInquiry != null)
        'statement_of_inquiry': statementOfInquiry,
      if (inquiryQuestionsJson != null)
        'inquiry_questions_json': inquiryQuestionsJson,
      if (criteriaTasksJson != null) 'criteria_tasks_json': criteriaTasksJson,
      if (completedTasksCount != null)
        'completed_tasks_count': completedTasksCount,
      if (rowid != null) 'rowid': rowid,
    });
  }

  IbInquiryUnitsCompanion copyWith(
      {Value<String>? id,
      Value<String>? title,
      Value<String>? phase,
      Value<String>? globalContext,
      Value<String>? keyConcept,
      Value<String>? relatedConceptsJson,
      Value<String>? statementOfInquiry,
      Value<String>? inquiryQuestionsJson,
      Value<String>? criteriaTasksJson,
      Value<int>? completedTasksCount,
      Value<int>? rowid}) {
    return IbInquiryUnitsCompanion(
      id: id ?? this.id,
      title: title ?? this.title,
      phase: phase ?? this.phase,
      globalContext: globalContext ?? this.globalContext,
      keyConcept: keyConcept ?? this.keyConcept,
      relatedConceptsJson: relatedConceptsJson ?? this.relatedConceptsJson,
      statementOfInquiry: statementOfInquiry ?? this.statementOfInquiry,
      inquiryQuestionsJson: inquiryQuestionsJson ?? this.inquiryQuestionsJson,
      criteriaTasksJson: criteriaTasksJson ?? this.criteriaTasksJson,
      completedTasksCount: completedTasksCount ?? this.completedTasksCount,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (phase.present) {
      map['phase'] = Variable<String>(phase.value);
    }
    if (globalContext.present) {
      map['global_context'] = Variable<String>(globalContext.value);
    }
    if (keyConcept.present) {
      map['key_concept'] = Variable<String>(keyConcept.value);
    }
    if (relatedConceptsJson.present) {
      map['related_concepts_json'] =
          Variable<String>(relatedConceptsJson.value);
    }
    if (statementOfInquiry.present) {
      map['statement_of_inquiry'] = Variable<String>(statementOfInquiry.value);
    }
    if (inquiryQuestionsJson.present) {
      map['inquiry_questions_json'] =
          Variable<String>(inquiryQuestionsJson.value);
    }
    if (criteriaTasksJson.present) {
      map['criteria_tasks_json'] = Variable<String>(criteriaTasksJson.value);
    }
    if (completedTasksCount.present) {
      map['completed_tasks_count'] = Variable<int>(completedTasksCount.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('IbInquiryUnitsCompanion(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('phase: $phase, ')
          ..write('globalContext: $globalContext, ')
          ..write('keyConcept: $keyConcept, ')
          ..write('relatedConceptsJson: $relatedConceptsJson, ')
          ..write('statementOfInquiry: $statementOfInquiry, ')
          ..write('inquiryQuestionsJson: $inquiryQuestionsJson, ')
          ..write('criteriaTasksJson: $criteriaTasksJson, ')
          ..write('completedTasksCount: $completedTasksCount, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SrsCardsTable extends SrsCards
    with TableInfo<$SrsCardsTable, SrsCardRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SrsCardsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _frontEnglishMeta =
      const VerificationMeta('frontEnglish');
  @override
  late final GeneratedColumn<String> frontEnglish = GeneratedColumn<String>(
      'front_english', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _backRussianMeta =
      const VerificationMeta('backRussian');
  @override
  late final GeneratedColumn<String> backRussian = GeneratedColumn<String>(
      'back_russian', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _transcriptionIpaMeta =
      const VerificationMeta('transcriptionIpa');
  @override
  late final GeneratedColumn<String> transcriptionIpa = GeneratedColumn<String>(
      'transcription_ipa', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _levelMeta = const VerificationMeta('level');
  @override
  late final GeneratedColumn<String> level = GeneratedColumn<String>(
      'level', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('B1'));
  static const VerificationMeta _categoryMeta =
      const VerificationMeta('category');
  @override
  late final GeneratedColumn<String> category = GeneratedColumn<String>(
      'category', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('OGE_Topic'));
  static const VerificationMeta _exampleSentenceMeta =
      const VerificationMeta('exampleSentence');
  @override
  late final GeneratedColumn<String> exampleSentence = GeneratedColumn<String>(
      'example_sentence', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _exampleTranslationMeta =
      const VerificationMeta('exampleTranslation');
  @override
  late final GeneratedColumn<String> exampleTranslation =
      GeneratedColumn<String>('example_translation', aliasedName, true,
          type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _fsrsStateMeta =
      const VerificationMeta('fsrsState');
  @override
  late final GeneratedColumn<String> fsrsState = GeneratedColumn<String>(
      'fsrs_state', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('newCard'));
  static const VerificationMeta _stabilityMeta =
      const VerificationMeta('stability');
  @override
  late final GeneratedColumn<double> stability = GeneratedColumn<double>(
      'stability', aliasedName, false,
      type: DriftSqlType.double,
      requiredDuringInsert: false,
      defaultValue: const Constant(0.0));
  static const VerificationMeta _difficultyMeta =
      const VerificationMeta('difficulty');
  @override
  late final GeneratedColumn<double> difficulty = GeneratedColumn<double>(
      'difficulty', aliasedName, false,
      type: DriftSqlType.double,
      requiredDuringInsert: false,
      defaultValue: const Constant(0.0));
  static const VerificationMeta _repsMeta = const VerificationMeta('reps');
  @override
  late final GeneratedColumn<int> reps = GeneratedColumn<int>(
      'reps', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _lapsesMeta = const VerificationMeta('lapses');
  @override
  late final GeneratedColumn<int> lapses = GeneratedColumn<int>(
      'lapses', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _dueAtMeta = const VerificationMeta('dueAt');
  @override
  late final GeneratedColumn<DateTime> dueAt = GeneratedColumn<DateTime>(
      'due_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _lastReviewedAtMeta =
      const VerificationMeta('lastReviewedAt');
  @override
  late final GeneratedColumn<DateTime> lastReviewedAt =
      GeneratedColumn<DateTime>('last_reviewed_at', aliasedName, true,
          type: DriftSqlType.dateTime, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        frontEnglish,
        backRussian,
        transcriptionIpa,
        level,
        category,
        exampleSentence,
        exampleTranslation,
        fsrsState,
        stability,
        difficulty,
        reps,
        lapses,
        dueAt,
        lastReviewedAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'srs_cards';
  @override
  VerificationContext validateIntegrity(Insertable<SrsCardRow> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('front_english')) {
      context.handle(
          _frontEnglishMeta,
          frontEnglish.isAcceptableOrUnknown(
              data['front_english']!, _frontEnglishMeta));
    } else if (isInserting) {
      context.missing(_frontEnglishMeta);
    }
    if (data.containsKey('back_russian')) {
      context.handle(
          _backRussianMeta,
          backRussian.isAcceptableOrUnknown(
              data['back_russian']!, _backRussianMeta));
    } else if (isInserting) {
      context.missing(_backRussianMeta);
    }
    if (data.containsKey('transcription_ipa')) {
      context.handle(
          _transcriptionIpaMeta,
          transcriptionIpa.isAcceptableOrUnknown(
              data['transcription_ipa']!, _transcriptionIpaMeta));
    }
    if (data.containsKey('level')) {
      context.handle(
          _levelMeta, level.isAcceptableOrUnknown(data['level']!, _levelMeta));
    }
    if (data.containsKey('category')) {
      context.handle(_categoryMeta,
          category.isAcceptableOrUnknown(data['category']!, _categoryMeta));
    }
    if (data.containsKey('example_sentence')) {
      context.handle(
          _exampleSentenceMeta,
          exampleSentence.isAcceptableOrUnknown(
              data['example_sentence']!, _exampleSentenceMeta));
    }
    if (data.containsKey('example_translation')) {
      context.handle(
          _exampleTranslationMeta,
          exampleTranslation.isAcceptableOrUnknown(
              data['example_translation']!, _exampleTranslationMeta));
    }
    if (data.containsKey('fsrs_state')) {
      context.handle(_fsrsStateMeta,
          fsrsState.isAcceptableOrUnknown(data['fsrs_state']!, _fsrsStateMeta));
    }
    if (data.containsKey('stability')) {
      context.handle(_stabilityMeta,
          stability.isAcceptableOrUnknown(data['stability']!, _stabilityMeta));
    }
    if (data.containsKey('difficulty')) {
      context.handle(
          _difficultyMeta,
          difficulty.isAcceptableOrUnknown(
              data['difficulty']!, _difficultyMeta));
    }
    if (data.containsKey('reps')) {
      context.handle(
          _repsMeta, reps.isAcceptableOrUnknown(data['reps']!, _repsMeta));
    }
    if (data.containsKey('lapses')) {
      context.handle(_lapsesMeta,
          lapses.isAcceptableOrUnknown(data['lapses']!, _lapsesMeta));
    }
    if (data.containsKey('due_at')) {
      context.handle(
          _dueAtMeta, dueAt.isAcceptableOrUnknown(data['due_at']!, _dueAtMeta));
    } else if (isInserting) {
      context.missing(_dueAtMeta);
    }
    if (data.containsKey('last_reviewed_at')) {
      context.handle(
          _lastReviewedAtMeta,
          lastReviewedAt.isAcceptableOrUnknown(
              data['last_reviewed_at']!, _lastReviewedAtMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SrsCardRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SrsCardRow(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      frontEnglish: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}front_english'])!,
      backRussian: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}back_russian'])!,
      transcriptionIpa: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}transcription_ipa']),
      level: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}level'])!,
      category: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}category'])!,
      exampleSentence: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}example_sentence']),
      exampleTranslation: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}example_translation']),
      fsrsState: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}fsrs_state'])!,
      stability: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}stability'])!,
      difficulty: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}difficulty'])!,
      reps: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}reps'])!,
      lapses: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}lapses'])!,
      dueAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}due_at'])!,
      lastReviewedAt: attachedDatabase.typeMapping.read(
          DriftSqlType.dateTime, data['${effectivePrefix}last_reviewed_at']),
    );
  }

  @override
  $SrsCardsTable createAlias(String alias) {
    return $SrsCardsTable(attachedDatabase, alias);
  }
}

class SrsCardRow extends DataClass implements Insertable<SrsCardRow> {
  final String id;
  final String frontEnglish;
  final String backRussian;
  final String? transcriptionIpa;
  final String level;
  final String category;
  final String? exampleSentence;
  final String? exampleTranslation;
  final String fsrsState;
  final double stability;
  final double difficulty;
  final int reps;
  final int lapses;
  final DateTime dueAt;
  final DateTime? lastReviewedAt;
  const SrsCardRow(
      {required this.id,
      required this.frontEnglish,
      required this.backRussian,
      this.transcriptionIpa,
      required this.level,
      required this.category,
      this.exampleSentence,
      this.exampleTranslation,
      required this.fsrsState,
      required this.stability,
      required this.difficulty,
      required this.reps,
      required this.lapses,
      required this.dueAt,
      this.lastReviewedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['front_english'] = Variable<String>(frontEnglish);
    map['back_russian'] = Variable<String>(backRussian);
    if (!nullToAbsent || transcriptionIpa != null) {
      map['transcription_ipa'] = Variable<String>(transcriptionIpa);
    }
    map['level'] = Variable<String>(level);
    map['category'] = Variable<String>(category);
    if (!nullToAbsent || exampleSentence != null) {
      map['example_sentence'] = Variable<String>(exampleSentence);
    }
    if (!nullToAbsent || exampleTranslation != null) {
      map['example_translation'] = Variable<String>(exampleTranslation);
    }
    map['fsrs_state'] = Variable<String>(fsrsState);
    map['stability'] = Variable<double>(stability);
    map['difficulty'] = Variable<double>(difficulty);
    map['reps'] = Variable<int>(reps);
    map['lapses'] = Variable<int>(lapses);
    map['due_at'] = Variable<DateTime>(dueAt);
    if (!nullToAbsent || lastReviewedAt != null) {
      map['last_reviewed_at'] = Variable<DateTime>(lastReviewedAt);
    }
    return map;
  }

  SrsCardsCompanion toCompanion(bool nullToAbsent) {
    return SrsCardsCompanion(
      id: Value(id),
      frontEnglish: Value(frontEnglish),
      backRussian: Value(backRussian),
      transcriptionIpa: transcriptionIpa == null && nullToAbsent
          ? const Value.absent()
          : Value(transcriptionIpa),
      level: Value(level),
      category: Value(category),
      exampleSentence: exampleSentence == null && nullToAbsent
          ? const Value.absent()
          : Value(exampleSentence),
      exampleTranslation: exampleTranslation == null && nullToAbsent
          ? const Value.absent()
          : Value(exampleTranslation),
      fsrsState: Value(fsrsState),
      stability: Value(stability),
      difficulty: Value(difficulty),
      reps: Value(reps),
      lapses: Value(lapses),
      dueAt: Value(dueAt),
      lastReviewedAt: lastReviewedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(lastReviewedAt),
    );
  }

  factory SrsCardRow.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SrsCardRow(
      id: serializer.fromJson<String>(json['id']),
      frontEnglish: serializer.fromJson<String>(json['frontEnglish']),
      backRussian: serializer.fromJson<String>(json['backRussian']),
      transcriptionIpa: serializer.fromJson<String?>(json['transcriptionIpa']),
      level: serializer.fromJson<String>(json['level']),
      category: serializer.fromJson<String>(json['category']),
      exampleSentence: serializer.fromJson<String?>(json['exampleSentence']),
      exampleTranslation:
          serializer.fromJson<String?>(json['exampleTranslation']),
      fsrsState: serializer.fromJson<String>(json['fsrsState']),
      stability: serializer.fromJson<double>(json['stability']),
      difficulty: serializer.fromJson<double>(json['difficulty']),
      reps: serializer.fromJson<int>(json['reps']),
      lapses: serializer.fromJson<int>(json['lapses']),
      dueAt: serializer.fromJson<DateTime>(json['dueAt']),
      lastReviewedAt: serializer.fromJson<DateTime?>(json['lastReviewedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'frontEnglish': serializer.toJson<String>(frontEnglish),
      'backRussian': serializer.toJson<String>(backRussian),
      'transcriptionIpa': serializer.toJson<String?>(transcriptionIpa),
      'level': serializer.toJson<String>(level),
      'category': serializer.toJson<String>(category),
      'exampleSentence': serializer.toJson<String?>(exampleSentence),
      'exampleTranslation': serializer.toJson<String?>(exampleTranslation),
      'fsrsState': serializer.toJson<String>(fsrsState),
      'stability': serializer.toJson<double>(stability),
      'difficulty': serializer.toJson<double>(difficulty),
      'reps': serializer.toJson<int>(reps),
      'lapses': serializer.toJson<int>(lapses),
      'dueAt': serializer.toJson<DateTime>(dueAt),
      'lastReviewedAt': serializer.toJson<DateTime?>(lastReviewedAt),
    };
  }

  SrsCardRow copyWith(
          {String? id,
          String? frontEnglish,
          String? backRussian,
          Value<String?> transcriptionIpa = const Value.absent(),
          String? level,
          String? category,
          Value<String?> exampleSentence = const Value.absent(),
          Value<String?> exampleTranslation = const Value.absent(),
          String? fsrsState,
          double? stability,
          double? difficulty,
          int? reps,
          int? lapses,
          DateTime? dueAt,
          Value<DateTime?> lastReviewedAt = const Value.absent()}) =>
      SrsCardRow(
        id: id ?? this.id,
        frontEnglish: frontEnglish ?? this.frontEnglish,
        backRussian: backRussian ?? this.backRussian,
        transcriptionIpa: transcriptionIpa.present
            ? transcriptionIpa.value
            : this.transcriptionIpa,
        level: level ?? this.level,
        category: category ?? this.category,
        exampleSentence: exampleSentence.present
            ? exampleSentence.value
            : this.exampleSentence,
        exampleTranslation: exampleTranslation.present
            ? exampleTranslation.value
            : this.exampleTranslation,
        fsrsState: fsrsState ?? this.fsrsState,
        stability: stability ?? this.stability,
        difficulty: difficulty ?? this.difficulty,
        reps: reps ?? this.reps,
        lapses: lapses ?? this.lapses,
        dueAt: dueAt ?? this.dueAt,
        lastReviewedAt:
            lastReviewedAt.present ? lastReviewedAt.value : this.lastReviewedAt,
      );
  SrsCardRow copyWithCompanion(SrsCardsCompanion data) {
    return SrsCardRow(
      id: data.id.present ? data.id.value : this.id,
      frontEnglish: data.frontEnglish.present
          ? data.frontEnglish.value
          : this.frontEnglish,
      backRussian:
          data.backRussian.present ? data.backRussian.value : this.backRussian,
      transcriptionIpa: data.transcriptionIpa.present
          ? data.transcriptionIpa.value
          : this.transcriptionIpa,
      level: data.level.present ? data.level.value : this.level,
      category: data.category.present ? data.category.value : this.category,
      exampleSentence: data.exampleSentence.present
          ? data.exampleSentence.value
          : this.exampleSentence,
      exampleTranslation: data.exampleTranslation.present
          ? data.exampleTranslation.value
          : this.exampleTranslation,
      fsrsState: data.fsrsState.present ? data.fsrsState.value : this.fsrsState,
      stability: data.stability.present ? data.stability.value : this.stability,
      difficulty:
          data.difficulty.present ? data.difficulty.value : this.difficulty,
      reps: data.reps.present ? data.reps.value : this.reps,
      lapses: data.lapses.present ? data.lapses.value : this.lapses,
      dueAt: data.dueAt.present ? data.dueAt.value : this.dueAt,
      lastReviewedAt: data.lastReviewedAt.present
          ? data.lastReviewedAt.value
          : this.lastReviewedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SrsCardRow(')
          ..write('id: $id, ')
          ..write('frontEnglish: $frontEnglish, ')
          ..write('backRussian: $backRussian, ')
          ..write('transcriptionIpa: $transcriptionIpa, ')
          ..write('level: $level, ')
          ..write('category: $category, ')
          ..write('exampleSentence: $exampleSentence, ')
          ..write('exampleTranslation: $exampleTranslation, ')
          ..write('fsrsState: $fsrsState, ')
          ..write('stability: $stability, ')
          ..write('difficulty: $difficulty, ')
          ..write('reps: $reps, ')
          ..write('lapses: $lapses, ')
          ..write('dueAt: $dueAt, ')
          ..write('lastReviewedAt: $lastReviewedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      frontEnglish,
      backRussian,
      transcriptionIpa,
      level,
      category,
      exampleSentence,
      exampleTranslation,
      fsrsState,
      stability,
      difficulty,
      reps,
      lapses,
      dueAt,
      lastReviewedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SrsCardRow &&
          other.id == this.id &&
          other.frontEnglish == this.frontEnglish &&
          other.backRussian == this.backRussian &&
          other.transcriptionIpa == this.transcriptionIpa &&
          other.level == this.level &&
          other.category == this.category &&
          other.exampleSentence == this.exampleSentence &&
          other.exampleTranslation == this.exampleTranslation &&
          other.fsrsState == this.fsrsState &&
          other.stability == this.stability &&
          other.difficulty == this.difficulty &&
          other.reps == this.reps &&
          other.lapses == this.lapses &&
          other.dueAt == this.dueAt &&
          other.lastReviewedAt == this.lastReviewedAt);
}

class SrsCardsCompanion extends UpdateCompanion<SrsCardRow> {
  final Value<String> id;
  final Value<String> frontEnglish;
  final Value<String> backRussian;
  final Value<String?> transcriptionIpa;
  final Value<String> level;
  final Value<String> category;
  final Value<String?> exampleSentence;
  final Value<String?> exampleTranslation;
  final Value<String> fsrsState;
  final Value<double> stability;
  final Value<double> difficulty;
  final Value<int> reps;
  final Value<int> lapses;
  final Value<DateTime> dueAt;
  final Value<DateTime?> lastReviewedAt;
  final Value<int> rowid;
  const SrsCardsCompanion({
    this.id = const Value.absent(),
    this.frontEnglish = const Value.absent(),
    this.backRussian = const Value.absent(),
    this.transcriptionIpa = const Value.absent(),
    this.level = const Value.absent(),
    this.category = const Value.absent(),
    this.exampleSentence = const Value.absent(),
    this.exampleTranslation = const Value.absent(),
    this.fsrsState = const Value.absent(),
    this.stability = const Value.absent(),
    this.difficulty = const Value.absent(),
    this.reps = const Value.absent(),
    this.lapses = const Value.absent(),
    this.dueAt = const Value.absent(),
    this.lastReviewedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SrsCardsCompanion.insert({
    required String id,
    required String frontEnglish,
    required String backRussian,
    this.transcriptionIpa = const Value.absent(),
    this.level = const Value.absent(),
    this.category = const Value.absent(),
    this.exampleSentence = const Value.absent(),
    this.exampleTranslation = const Value.absent(),
    this.fsrsState = const Value.absent(),
    this.stability = const Value.absent(),
    this.difficulty = const Value.absent(),
    this.reps = const Value.absent(),
    this.lapses = const Value.absent(),
    required DateTime dueAt,
    this.lastReviewedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        frontEnglish = Value(frontEnglish),
        backRussian = Value(backRussian),
        dueAt = Value(dueAt);
  static Insertable<SrsCardRow> custom({
    Expression<String>? id,
    Expression<String>? frontEnglish,
    Expression<String>? backRussian,
    Expression<String>? transcriptionIpa,
    Expression<String>? level,
    Expression<String>? category,
    Expression<String>? exampleSentence,
    Expression<String>? exampleTranslation,
    Expression<String>? fsrsState,
    Expression<double>? stability,
    Expression<double>? difficulty,
    Expression<int>? reps,
    Expression<int>? lapses,
    Expression<DateTime>? dueAt,
    Expression<DateTime>? lastReviewedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (frontEnglish != null) 'front_english': frontEnglish,
      if (backRussian != null) 'back_russian': backRussian,
      if (transcriptionIpa != null) 'transcription_ipa': transcriptionIpa,
      if (level != null) 'level': level,
      if (category != null) 'category': category,
      if (exampleSentence != null) 'example_sentence': exampleSentence,
      if (exampleTranslation != null) 'example_translation': exampleTranslation,
      if (fsrsState != null) 'fsrs_state': fsrsState,
      if (stability != null) 'stability': stability,
      if (difficulty != null) 'difficulty': difficulty,
      if (reps != null) 'reps': reps,
      if (lapses != null) 'lapses': lapses,
      if (dueAt != null) 'due_at': dueAt,
      if (lastReviewedAt != null) 'last_reviewed_at': lastReviewedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SrsCardsCompanion copyWith(
      {Value<String>? id,
      Value<String>? frontEnglish,
      Value<String>? backRussian,
      Value<String?>? transcriptionIpa,
      Value<String>? level,
      Value<String>? category,
      Value<String?>? exampleSentence,
      Value<String?>? exampleTranslation,
      Value<String>? fsrsState,
      Value<double>? stability,
      Value<double>? difficulty,
      Value<int>? reps,
      Value<int>? lapses,
      Value<DateTime>? dueAt,
      Value<DateTime?>? lastReviewedAt,
      Value<int>? rowid}) {
    return SrsCardsCompanion(
      id: id ?? this.id,
      frontEnglish: frontEnglish ?? this.frontEnglish,
      backRussian: backRussian ?? this.backRussian,
      transcriptionIpa: transcriptionIpa ?? this.transcriptionIpa,
      level: level ?? this.level,
      category: category ?? this.category,
      exampleSentence: exampleSentence ?? this.exampleSentence,
      exampleTranslation: exampleTranslation ?? this.exampleTranslation,
      fsrsState: fsrsState ?? this.fsrsState,
      stability: stability ?? this.stability,
      difficulty: difficulty ?? this.difficulty,
      reps: reps ?? this.reps,
      lapses: lapses ?? this.lapses,
      dueAt: dueAt ?? this.dueAt,
      lastReviewedAt: lastReviewedAt ?? this.lastReviewedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (frontEnglish.present) {
      map['front_english'] = Variable<String>(frontEnglish.value);
    }
    if (backRussian.present) {
      map['back_russian'] = Variable<String>(backRussian.value);
    }
    if (transcriptionIpa.present) {
      map['transcription_ipa'] = Variable<String>(transcriptionIpa.value);
    }
    if (level.present) {
      map['level'] = Variable<String>(level.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(category.value);
    }
    if (exampleSentence.present) {
      map['example_sentence'] = Variable<String>(exampleSentence.value);
    }
    if (exampleTranslation.present) {
      map['example_translation'] = Variable<String>(exampleTranslation.value);
    }
    if (fsrsState.present) {
      map['fsrs_state'] = Variable<String>(fsrsState.value);
    }
    if (stability.present) {
      map['stability'] = Variable<double>(stability.value);
    }
    if (difficulty.present) {
      map['difficulty'] = Variable<double>(difficulty.value);
    }
    if (reps.present) {
      map['reps'] = Variable<int>(reps.value);
    }
    if (lapses.present) {
      map['lapses'] = Variable<int>(lapses.value);
    }
    if (dueAt.present) {
      map['due_at'] = Variable<DateTime>(dueAt.value);
    }
    if (lastReviewedAt.present) {
      map['last_reviewed_at'] = Variable<DateTime>(lastReviewedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SrsCardsCompanion(')
          ..write('id: $id, ')
          ..write('frontEnglish: $frontEnglish, ')
          ..write('backRussian: $backRussian, ')
          ..write('transcriptionIpa: $transcriptionIpa, ')
          ..write('level: $level, ')
          ..write('category: $category, ')
          ..write('exampleSentence: $exampleSentence, ')
          ..write('exampleTranslation: $exampleTranslation, ')
          ..write('fsrsState: $fsrsState, ')
          ..write('stability: $stability, ')
          ..write('difficulty: $difficulty, ')
          ..write('reps: $reps, ')
          ..write('lapses: $lapses, ')
          ..write('dueAt: $dueAt, ')
          ..write('lastReviewedAt: $lastReviewedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $StudyGoalsTable extends StudyGoals
    with TableInfo<$StudyGoalsTable, StudyGoalRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $StudyGoalsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
      'title', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _descriptionMeta =
      const VerificationMeta('description');
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
      'description', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _categoryMeta =
      const VerificationMeta('category');
  @override
  late final GeneratedColumn<String> category = GeneratedColumn<String>(
      'category', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _targetValueMeta =
      const VerificationMeta('targetValue');
  @override
  late final GeneratedColumn<int> targetValue = GeneratedColumn<int>(
      'target_value', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _currentValueMeta =
      const VerificationMeta('currentValue');
  @override
  late final GeneratedColumn<int> currentValue = GeneratedColumn<int>(
      'current_value', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _unitMeta = const VerificationMeta('unit');
  @override
  late final GeneratedColumn<String> unit = GeneratedColumn<String>(
      'unit', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _deadlineDaysMeta =
      const VerificationMeta('deadlineDays');
  @override
  late final GeneratedColumn<int> deadlineDays = GeneratedColumn<int>(
      'deadline_days', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _isPrimaryMeta =
      const VerificationMeta('isPrimary');
  @override
  late final GeneratedColumn<bool> isPrimary = GeneratedColumn<bool>(
      'is_primary', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("is_primary" IN (0, 1))'),
      defaultValue: const Constant(false));
  @override
  List<GeneratedColumn> get $columns => [
        id,
        title,
        description,
        category,
        targetValue,
        currentValue,
        unit,
        deadlineDays,
        isPrimary
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'study_goals';
  @override
  VerificationContext validateIntegrity(Insertable<StudyGoalRow> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
          _titleMeta, title.isAcceptableOrUnknown(data['title']!, _titleMeta));
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('description')) {
      context.handle(
          _descriptionMeta,
          description.isAcceptableOrUnknown(
              data['description']!, _descriptionMeta));
    } else if (isInserting) {
      context.missing(_descriptionMeta);
    }
    if (data.containsKey('category')) {
      context.handle(_categoryMeta,
          category.isAcceptableOrUnknown(data['category']!, _categoryMeta));
    } else if (isInserting) {
      context.missing(_categoryMeta);
    }
    if (data.containsKey('target_value')) {
      context.handle(
          _targetValueMeta,
          targetValue.isAcceptableOrUnknown(
              data['target_value']!, _targetValueMeta));
    } else if (isInserting) {
      context.missing(_targetValueMeta);
    }
    if (data.containsKey('current_value')) {
      context.handle(
          _currentValueMeta,
          currentValue.isAcceptableOrUnknown(
              data['current_value']!, _currentValueMeta));
    } else if (isInserting) {
      context.missing(_currentValueMeta);
    }
    if (data.containsKey('unit')) {
      context.handle(
          _unitMeta, unit.isAcceptableOrUnknown(data['unit']!, _unitMeta));
    } else if (isInserting) {
      context.missing(_unitMeta);
    }
    if (data.containsKey('deadline_days')) {
      context.handle(
          _deadlineDaysMeta,
          deadlineDays.isAcceptableOrUnknown(
              data['deadline_days']!, _deadlineDaysMeta));
    } else if (isInserting) {
      context.missing(_deadlineDaysMeta);
    }
    if (data.containsKey('is_primary')) {
      context.handle(_isPrimaryMeta,
          isPrimary.isAcceptableOrUnknown(data['is_primary']!, _isPrimaryMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  StudyGoalRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return StudyGoalRow(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      title: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}title'])!,
      description: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}description'])!,
      category: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}category'])!,
      targetValue: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}target_value'])!,
      currentValue: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}current_value'])!,
      unit: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}unit'])!,
      deadlineDays: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}deadline_days'])!,
      isPrimary: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_primary'])!,
    );
  }

  @override
  $StudyGoalsTable createAlias(String alias) {
    return $StudyGoalsTable(attachedDatabase, alias);
  }
}

class StudyGoalRow extends DataClass implements Insertable<StudyGoalRow> {
  final String id;
  final String title;
  final String description;
  final String category;
  final int targetValue;
  final int currentValue;
  final String unit;
  final int deadlineDays;
  final bool isPrimary;
  const StudyGoalRow(
      {required this.id,
      required this.title,
      required this.description,
      required this.category,
      required this.targetValue,
      required this.currentValue,
      required this.unit,
      required this.deadlineDays,
      required this.isPrimary});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['title'] = Variable<String>(title);
    map['description'] = Variable<String>(description);
    map['category'] = Variable<String>(category);
    map['target_value'] = Variable<int>(targetValue);
    map['current_value'] = Variable<int>(currentValue);
    map['unit'] = Variable<String>(unit);
    map['deadline_days'] = Variable<int>(deadlineDays);
    map['is_primary'] = Variable<bool>(isPrimary);
    return map;
  }

  StudyGoalsCompanion toCompanion(bool nullToAbsent) {
    return StudyGoalsCompanion(
      id: Value(id),
      title: Value(title),
      description: Value(description),
      category: Value(category),
      targetValue: Value(targetValue),
      currentValue: Value(currentValue),
      unit: Value(unit),
      deadlineDays: Value(deadlineDays),
      isPrimary: Value(isPrimary),
    );
  }

  factory StudyGoalRow.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return StudyGoalRow(
      id: serializer.fromJson<String>(json['id']),
      title: serializer.fromJson<String>(json['title']),
      description: serializer.fromJson<String>(json['description']),
      category: serializer.fromJson<String>(json['category']),
      targetValue: serializer.fromJson<int>(json['targetValue']),
      currentValue: serializer.fromJson<int>(json['currentValue']),
      unit: serializer.fromJson<String>(json['unit']),
      deadlineDays: serializer.fromJson<int>(json['deadlineDays']),
      isPrimary: serializer.fromJson<bool>(json['isPrimary']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'title': serializer.toJson<String>(title),
      'description': serializer.toJson<String>(description),
      'category': serializer.toJson<String>(category),
      'targetValue': serializer.toJson<int>(targetValue),
      'currentValue': serializer.toJson<int>(currentValue),
      'unit': serializer.toJson<String>(unit),
      'deadlineDays': serializer.toJson<int>(deadlineDays),
      'isPrimary': serializer.toJson<bool>(isPrimary),
    };
  }

  StudyGoalRow copyWith(
          {String? id,
          String? title,
          String? description,
          String? category,
          int? targetValue,
          int? currentValue,
          String? unit,
          int? deadlineDays,
          bool? isPrimary}) =>
      StudyGoalRow(
        id: id ?? this.id,
        title: title ?? this.title,
        description: description ?? this.description,
        category: category ?? this.category,
        targetValue: targetValue ?? this.targetValue,
        currentValue: currentValue ?? this.currentValue,
        unit: unit ?? this.unit,
        deadlineDays: deadlineDays ?? this.deadlineDays,
        isPrimary: isPrimary ?? this.isPrimary,
      );
  StudyGoalRow copyWithCompanion(StudyGoalsCompanion data) {
    return StudyGoalRow(
      id: data.id.present ? data.id.value : this.id,
      title: data.title.present ? data.title.value : this.title,
      description:
          data.description.present ? data.description.value : this.description,
      category: data.category.present ? data.category.value : this.category,
      targetValue:
          data.targetValue.present ? data.targetValue.value : this.targetValue,
      currentValue: data.currentValue.present
          ? data.currentValue.value
          : this.currentValue,
      unit: data.unit.present ? data.unit.value : this.unit,
      deadlineDays: data.deadlineDays.present
          ? data.deadlineDays.value
          : this.deadlineDays,
      isPrimary: data.isPrimary.present ? data.isPrimary.value : this.isPrimary,
    );
  }

  @override
  String toString() {
    return (StringBuffer('StudyGoalRow(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('description: $description, ')
          ..write('category: $category, ')
          ..write('targetValue: $targetValue, ')
          ..write('currentValue: $currentValue, ')
          ..write('unit: $unit, ')
          ..write('deadlineDays: $deadlineDays, ')
          ..write('isPrimary: $isPrimary')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, title, description, category, targetValue,
      currentValue, unit, deadlineDays, isPrimary);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is StudyGoalRow &&
          other.id == this.id &&
          other.title == this.title &&
          other.description == this.description &&
          other.category == this.category &&
          other.targetValue == this.targetValue &&
          other.currentValue == this.currentValue &&
          other.unit == this.unit &&
          other.deadlineDays == this.deadlineDays &&
          other.isPrimary == this.isPrimary);
}

class StudyGoalsCompanion extends UpdateCompanion<StudyGoalRow> {
  final Value<String> id;
  final Value<String> title;
  final Value<String> description;
  final Value<String> category;
  final Value<int> targetValue;
  final Value<int> currentValue;
  final Value<String> unit;
  final Value<int> deadlineDays;
  final Value<bool> isPrimary;
  final Value<int> rowid;
  const StudyGoalsCompanion({
    this.id = const Value.absent(),
    this.title = const Value.absent(),
    this.description = const Value.absent(),
    this.category = const Value.absent(),
    this.targetValue = const Value.absent(),
    this.currentValue = const Value.absent(),
    this.unit = const Value.absent(),
    this.deadlineDays = const Value.absent(),
    this.isPrimary = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  StudyGoalsCompanion.insert({
    required String id,
    required String title,
    required String description,
    required String category,
    required int targetValue,
    required int currentValue,
    required String unit,
    required int deadlineDays,
    this.isPrimary = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        title = Value(title),
        description = Value(description),
        category = Value(category),
        targetValue = Value(targetValue),
        currentValue = Value(currentValue),
        unit = Value(unit),
        deadlineDays = Value(deadlineDays);
  static Insertable<StudyGoalRow> custom({
    Expression<String>? id,
    Expression<String>? title,
    Expression<String>? description,
    Expression<String>? category,
    Expression<int>? targetValue,
    Expression<int>? currentValue,
    Expression<String>? unit,
    Expression<int>? deadlineDays,
    Expression<bool>? isPrimary,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (title != null) 'title': title,
      if (description != null) 'description': description,
      if (category != null) 'category': category,
      if (targetValue != null) 'target_value': targetValue,
      if (currentValue != null) 'current_value': currentValue,
      if (unit != null) 'unit': unit,
      if (deadlineDays != null) 'deadline_days': deadlineDays,
      if (isPrimary != null) 'is_primary': isPrimary,
      if (rowid != null) 'rowid': rowid,
    });
  }

  StudyGoalsCompanion copyWith(
      {Value<String>? id,
      Value<String>? title,
      Value<String>? description,
      Value<String>? category,
      Value<int>? targetValue,
      Value<int>? currentValue,
      Value<String>? unit,
      Value<int>? deadlineDays,
      Value<bool>? isPrimary,
      Value<int>? rowid}) {
    return StudyGoalsCompanion(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      category: category ?? this.category,
      targetValue: targetValue ?? this.targetValue,
      currentValue: currentValue ?? this.currentValue,
      unit: unit ?? this.unit,
      deadlineDays: deadlineDays ?? this.deadlineDays,
      isPrimary: isPrimary ?? this.isPrimary,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(category.value);
    }
    if (targetValue.present) {
      map['target_value'] = Variable<int>(targetValue.value);
    }
    if (currentValue.present) {
      map['current_value'] = Variable<int>(currentValue.value);
    }
    if (unit.present) {
      map['unit'] = Variable<String>(unit.value);
    }
    if (deadlineDays.present) {
      map['deadline_days'] = Variable<int>(deadlineDays.value);
    }
    if (isPrimary.present) {
      map['is_primary'] = Variable<bool>(isPrimary.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('StudyGoalsCompanion(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('description: $description, ')
          ..write('category: $category, ')
          ..write('targetValue: $targetValue, ')
          ..write('currentValue: $currentValue, ')
          ..write('unit: $unit, ')
          ..write('deadlineDays: $deadlineDays, ')
          ..write('isPrimary: $isPrimary, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $UserProgressTableTable extends UserProgressTable
    with TableInfo<$UserProgressTableTable, UserProgressRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $UserProgressTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _ogeScoreMeta =
      const VerificationMeta('ogeScore');
  @override
  late final GeneratedColumn<int> ogeScore = GeneratedColumn<int>(
      'oge_score', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _grammarCompletedCountMeta =
      const VerificationMeta('grammarCompletedCount');
  @override
  late final GeneratedColumn<int> grammarCompletedCount = GeneratedColumn<int>(
      'grammar_completed_count', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _wordFormationCompletedCountMeta =
      const VerificationMeta('wordFormationCompletedCount');
  @override
  late final GeneratedColumn<int> wordFormationCompletedCount =
      GeneratedColumn<int>('word_formation_completed_count', aliasedName, false,
          type: DriftSqlType.int,
          requiredDuringInsert: false,
          defaultValue: const Constant(0));
  static const VerificationMeta _ibCompletedTasksCountMeta =
      const VerificationMeta('ibCompletedTasksCount');
  @override
  late final GeneratedColumn<int> ibCompletedTasksCount = GeneratedColumn<int>(
      'ib_completed_tasks_count', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _srsMasteredCountMeta =
      const VerificationMeta('srsMasteredCount');
  @override
  late final GeneratedColumn<int> srsMasteredCount = GeneratedColumn<int>(
      'srs_mastered_count', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _streakDaysMeta =
      const VerificationMeta('streakDays');
  @override
  late final GeneratedColumn<int> streakDays = GeneratedColumn<int>(
      'streak_days', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(1));
  static const VerificationMeta _lastPracticeAtMeta =
      const VerificationMeta('lastPracticeAt');
  @override
  late final GeneratedColumn<DateTime> lastPracticeAt =
      GeneratedColumn<DateTime>('last_practice_at', aliasedName, true,
          type: DriftSqlType.dateTime, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        ogeScore,
        grammarCompletedCount,
        wordFormationCompletedCount,
        ibCompletedTasksCount,
        srsMasteredCount,
        streakDays,
        lastPracticeAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'user_progress_table';
  @override
  VerificationContext validateIntegrity(Insertable<UserProgressRow> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('oge_score')) {
      context.handle(_ogeScoreMeta,
          ogeScore.isAcceptableOrUnknown(data['oge_score']!, _ogeScoreMeta));
    }
    if (data.containsKey('grammar_completed_count')) {
      context.handle(
          _grammarCompletedCountMeta,
          grammarCompletedCount.isAcceptableOrUnknown(
              data['grammar_completed_count']!, _grammarCompletedCountMeta));
    }
    if (data.containsKey('word_formation_completed_count')) {
      context.handle(
          _wordFormationCompletedCountMeta,
          wordFormationCompletedCount.isAcceptableOrUnknown(
              data['word_formation_completed_count']!,
              _wordFormationCompletedCountMeta));
    }
    if (data.containsKey('ib_completed_tasks_count')) {
      context.handle(
          _ibCompletedTasksCountMeta,
          ibCompletedTasksCount.isAcceptableOrUnknown(
              data['ib_completed_tasks_count']!, _ibCompletedTasksCountMeta));
    }
    if (data.containsKey('srs_mastered_count')) {
      context.handle(
          _srsMasteredCountMeta,
          srsMasteredCount.isAcceptableOrUnknown(
              data['srs_mastered_count']!, _srsMasteredCountMeta));
    }
    if (data.containsKey('streak_days')) {
      context.handle(
          _streakDaysMeta,
          streakDays.isAcceptableOrUnknown(
              data['streak_days']!, _streakDaysMeta));
    }
    if (data.containsKey('last_practice_at')) {
      context.handle(
          _lastPracticeAtMeta,
          lastPracticeAt.isAcceptableOrUnknown(
              data['last_practice_at']!, _lastPracticeAtMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  UserProgressRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return UserProgressRow(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      ogeScore: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}oge_score'])!,
      grammarCompletedCount: attachedDatabase.typeMapping.read(
          DriftSqlType.int, data['${effectivePrefix}grammar_completed_count'])!,
      wordFormationCompletedCount: attachedDatabase.typeMapping.read(
          DriftSqlType.int,
          data['${effectivePrefix}word_formation_completed_count'])!,
      ibCompletedTasksCount: attachedDatabase.typeMapping.read(DriftSqlType.int,
          data['${effectivePrefix}ib_completed_tasks_count'])!,
      srsMasteredCount: attachedDatabase.typeMapping.read(
          DriftSqlType.int, data['${effectivePrefix}srs_mastered_count'])!,
      streakDays: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}streak_days'])!,
      lastPracticeAt: attachedDatabase.typeMapping.read(
          DriftSqlType.dateTime, data['${effectivePrefix}last_practice_at']),
    );
  }

  @override
  $UserProgressTableTable createAlias(String alias) {
    return $UserProgressTableTable(attachedDatabase, alias);
  }
}

class UserProgressRow extends DataClass implements Insertable<UserProgressRow> {
  final String id;
  final int ogeScore;
  final int grammarCompletedCount;
  final int wordFormationCompletedCount;
  final int ibCompletedTasksCount;
  final int srsMasteredCount;
  final int streakDays;
  final DateTime? lastPracticeAt;
  const UserProgressRow(
      {required this.id,
      required this.ogeScore,
      required this.grammarCompletedCount,
      required this.wordFormationCompletedCount,
      required this.ibCompletedTasksCount,
      required this.srsMasteredCount,
      required this.streakDays,
      this.lastPracticeAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['oge_score'] = Variable<int>(ogeScore);
    map['grammar_completed_count'] = Variable<int>(grammarCompletedCount);
    map['word_formation_completed_count'] =
        Variable<int>(wordFormationCompletedCount);
    map['ib_completed_tasks_count'] = Variable<int>(ibCompletedTasksCount);
    map['srs_mastered_count'] = Variable<int>(srsMasteredCount);
    map['streak_days'] = Variable<int>(streakDays);
    if (!nullToAbsent || lastPracticeAt != null) {
      map['last_practice_at'] = Variable<DateTime>(lastPracticeAt);
    }
    return map;
  }

  UserProgressTableCompanion toCompanion(bool nullToAbsent) {
    return UserProgressTableCompanion(
      id: Value(id),
      ogeScore: Value(ogeScore),
      grammarCompletedCount: Value(grammarCompletedCount),
      wordFormationCompletedCount: Value(wordFormationCompletedCount),
      ibCompletedTasksCount: Value(ibCompletedTasksCount),
      srsMasteredCount: Value(srsMasteredCount),
      streakDays: Value(streakDays),
      lastPracticeAt: lastPracticeAt == null && nullToAbsent
          ? const Value.absent()
          : Value(lastPracticeAt),
    );
  }

  factory UserProgressRow.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return UserProgressRow(
      id: serializer.fromJson<String>(json['id']),
      ogeScore: serializer.fromJson<int>(json['ogeScore']),
      grammarCompletedCount:
          serializer.fromJson<int>(json['grammarCompletedCount']),
      wordFormationCompletedCount:
          serializer.fromJson<int>(json['wordFormationCompletedCount']),
      ibCompletedTasksCount:
          serializer.fromJson<int>(json['ibCompletedTasksCount']),
      srsMasteredCount: serializer.fromJson<int>(json['srsMasteredCount']),
      streakDays: serializer.fromJson<int>(json['streakDays']),
      lastPracticeAt: serializer.fromJson<DateTime?>(json['lastPracticeAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'ogeScore': serializer.toJson<int>(ogeScore),
      'grammarCompletedCount': serializer.toJson<int>(grammarCompletedCount),
      'wordFormationCompletedCount':
          serializer.toJson<int>(wordFormationCompletedCount),
      'ibCompletedTasksCount': serializer.toJson<int>(ibCompletedTasksCount),
      'srsMasteredCount': serializer.toJson<int>(srsMasteredCount),
      'streakDays': serializer.toJson<int>(streakDays),
      'lastPracticeAt': serializer.toJson<DateTime?>(lastPracticeAt),
    };
  }

  UserProgressRow copyWith(
          {String? id,
          int? ogeScore,
          int? grammarCompletedCount,
          int? wordFormationCompletedCount,
          int? ibCompletedTasksCount,
          int? srsMasteredCount,
          int? streakDays,
          Value<DateTime?> lastPracticeAt = const Value.absent()}) =>
      UserProgressRow(
        id: id ?? this.id,
        ogeScore: ogeScore ?? this.ogeScore,
        grammarCompletedCount:
            grammarCompletedCount ?? this.grammarCompletedCount,
        wordFormationCompletedCount:
            wordFormationCompletedCount ?? this.wordFormationCompletedCount,
        ibCompletedTasksCount:
            ibCompletedTasksCount ?? this.ibCompletedTasksCount,
        srsMasteredCount: srsMasteredCount ?? this.srsMasteredCount,
        streakDays: streakDays ?? this.streakDays,
        lastPracticeAt:
            lastPracticeAt.present ? lastPracticeAt.value : this.lastPracticeAt,
      );
  UserProgressRow copyWithCompanion(UserProgressTableCompanion data) {
    return UserProgressRow(
      id: data.id.present ? data.id.value : this.id,
      ogeScore: data.ogeScore.present ? data.ogeScore.value : this.ogeScore,
      grammarCompletedCount: data.grammarCompletedCount.present
          ? data.grammarCompletedCount.value
          : this.grammarCompletedCount,
      wordFormationCompletedCount: data.wordFormationCompletedCount.present
          ? data.wordFormationCompletedCount.value
          : this.wordFormationCompletedCount,
      ibCompletedTasksCount: data.ibCompletedTasksCount.present
          ? data.ibCompletedTasksCount.value
          : this.ibCompletedTasksCount,
      srsMasteredCount: data.srsMasteredCount.present
          ? data.srsMasteredCount.value
          : this.srsMasteredCount,
      streakDays:
          data.streakDays.present ? data.streakDays.value : this.streakDays,
      lastPracticeAt: data.lastPracticeAt.present
          ? data.lastPracticeAt.value
          : this.lastPracticeAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('UserProgressRow(')
          ..write('id: $id, ')
          ..write('ogeScore: $ogeScore, ')
          ..write('grammarCompletedCount: $grammarCompletedCount, ')
          ..write('wordFormationCompletedCount: $wordFormationCompletedCount, ')
          ..write('ibCompletedTasksCount: $ibCompletedTasksCount, ')
          ..write('srsMasteredCount: $srsMasteredCount, ')
          ..write('streakDays: $streakDays, ')
          ..write('lastPracticeAt: $lastPracticeAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      ogeScore,
      grammarCompletedCount,
      wordFormationCompletedCount,
      ibCompletedTasksCount,
      srsMasteredCount,
      streakDays,
      lastPracticeAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is UserProgressRow &&
          other.id == this.id &&
          other.ogeScore == this.ogeScore &&
          other.grammarCompletedCount == this.grammarCompletedCount &&
          other.wordFormationCompletedCount ==
              this.wordFormationCompletedCount &&
          other.ibCompletedTasksCount == this.ibCompletedTasksCount &&
          other.srsMasteredCount == this.srsMasteredCount &&
          other.streakDays == this.streakDays &&
          other.lastPracticeAt == this.lastPracticeAt);
}

class UserProgressTableCompanion extends UpdateCompanion<UserProgressRow> {
  final Value<String> id;
  final Value<int> ogeScore;
  final Value<int> grammarCompletedCount;
  final Value<int> wordFormationCompletedCount;
  final Value<int> ibCompletedTasksCount;
  final Value<int> srsMasteredCount;
  final Value<int> streakDays;
  final Value<DateTime?> lastPracticeAt;
  final Value<int> rowid;
  const UserProgressTableCompanion({
    this.id = const Value.absent(),
    this.ogeScore = const Value.absent(),
    this.grammarCompletedCount = const Value.absent(),
    this.wordFormationCompletedCount = const Value.absent(),
    this.ibCompletedTasksCount = const Value.absent(),
    this.srsMasteredCount = const Value.absent(),
    this.streakDays = const Value.absent(),
    this.lastPracticeAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  UserProgressTableCompanion.insert({
    required String id,
    this.ogeScore = const Value.absent(),
    this.grammarCompletedCount = const Value.absent(),
    this.wordFormationCompletedCount = const Value.absent(),
    this.ibCompletedTasksCount = const Value.absent(),
    this.srsMasteredCount = const Value.absent(),
    this.streakDays = const Value.absent(),
    this.lastPracticeAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id);
  static Insertable<UserProgressRow> custom({
    Expression<String>? id,
    Expression<int>? ogeScore,
    Expression<int>? grammarCompletedCount,
    Expression<int>? wordFormationCompletedCount,
    Expression<int>? ibCompletedTasksCount,
    Expression<int>? srsMasteredCount,
    Expression<int>? streakDays,
    Expression<DateTime>? lastPracticeAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (ogeScore != null) 'oge_score': ogeScore,
      if (grammarCompletedCount != null)
        'grammar_completed_count': grammarCompletedCount,
      if (wordFormationCompletedCount != null)
        'word_formation_completed_count': wordFormationCompletedCount,
      if (ibCompletedTasksCount != null)
        'ib_completed_tasks_count': ibCompletedTasksCount,
      if (srsMasteredCount != null) 'srs_mastered_count': srsMasteredCount,
      if (streakDays != null) 'streak_days': streakDays,
      if (lastPracticeAt != null) 'last_practice_at': lastPracticeAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  UserProgressTableCompanion copyWith(
      {Value<String>? id,
      Value<int>? ogeScore,
      Value<int>? grammarCompletedCount,
      Value<int>? wordFormationCompletedCount,
      Value<int>? ibCompletedTasksCount,
      Value<int>? srsMasteredCount,
      Value<int>? streakDays,
      Value<DateTime?>? lastPracticeAt,
      Value<int>? rowid}) {
    return UserProgressTableCompanion(
      id: id ?? this.id,
      ogeScore: ogeScore ?? this.ogeScore,
      grammarCompletedCount:
          grammarCompletedCount ?? this.grammarCompletedCount,
      wordFormationCompletedCount:
          wordFormationCompletedCount ?? this.wordFormationCompletedCount,
      ibCompletedTasksCount:
          ibCompletedTasksCount ?? this.ibCompletedTasksCount,
      srsMasteredCount: srsMasteredCount ?? this.srsMasteredCount,
      streakDays: streakDays ?? this.streakDays,
      lastPracticeAt: lastPracticeAt ?? this.lastPracticeAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (ogeScore.present) {
      map['oge_score'] = Variable<int>(ogeScore.value);
    }
    if (grammarCompletedCount.present) {
      map['grammar_completed_count'] =
          Variable<int>(grammarCompletedCount.value);
    }
    if (wordFormationCompletedCount.present) {
      map['word_formation_completed_count'] =
          Variable<int>(wordFormationCompletedCount.value);
    }
    if (ibCompletedTasksCount.present) {
      map['ib_completed_tasks_count'] =
          Variable<int>(ibCompletedTasksCount.value);
    }
    if (srsMasteredCount.present) {
      map['srs_mastered_count'] = Variable<int>(srsMasteredCount.value);
    }
    if (streakDays.present) {
      map['streak_days'] = Variable<int>(streakDays.value);
    }
    if (lastPracticeAt.present) {
      map['last_practice_at'] = Variable<DateTime>(lastPracticeAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('UserProgressTableCompanion(')
          ..write('id: $id, ')
          ..write('ogeScore: $ogeScore, ')
          ..write('grammarCompletedCount: $grammarCompletedCount, ')
          ..write('wordFormationCompletedCount: $wordFormationCompletedCount, ')
          ..write('ibCompletedTasksCount: $ibCompletedTasksCount, ')
          ..write('srsMasteredCount: $srsMasteredCount, ')
          ..write('streakDays: $streakDays, ')
          ..write('lastPracticeAt: $lastPracticeAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $UserBadgesTable extends UserBadges
    with TableInfo<$UserBadgesTable, UserBadgeRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $UserBadgesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
      'title', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _descriptionMeta =
      const VerificationMeta('description');
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
      'description', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _iconMeta = const VerificationMeta('icon');
  @override
  late final GeneratedColumn<String> icon = GeneratedColumn<String>(
      'icon', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _categoryMeta =
      const VerificationMeta('category');
  @override
  late final GeneratedColumn<String> category = GeneratedColumn<String>(
      'category', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _isUnlockedMeta =
      const VerificationMeta('isUnlocked');
  @override
  late final GeneratedColumn<bool> isUnlocked = GeneratedColumn<bool>(
      'is_unlocked', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("is_unlocked" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _unlockedAtMeta =
      const VerificationMeta('unlockedAt');
  @override
  late final GeneratedColumn<DateTime> unlockedAt = GeneratedColumn<DateTime>(
      'unlocked_at', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns =>
      [id, title, description, icon, category, isUnlocked, unlockedAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'user_badges';
  @override
  VerificationContext validateIntegrity(Insertable<UserBadgeRow> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
          _titleMeta, title.isAcceptableOrUnknown(data['title']!, _titleMeta));
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('description')) {
      context.handle(
          _descriptionMeta,
          description.isAcceptableOrUnknown(
              data['description']!, _descriptionMeta));
    } else if (isInserting) {
      context.missing(_descriptionMeta);
    }
    if (data.containsKey('icon')) {
      context.handle(
          _iconMeta, icon.isAcceptableOrUnknown(data['icon']!, _iconMeta));
    } else if (isInserting) {
      context.missing(_iconMeta);
    }
    if (data.containsKey('category')) {
      context.handle(_categoryMeta,
          category.isAcceptableOrUnknown(data['category']!, _categoryMeta));
    } else if (isInserting) {
      context.missing(_categoryMeta);
    }
    if (data.containsKey('is_unlocked')) {
      context.handle(
          _isUnlockedMeta,
          isUnlocked.isAcceptableOrUnknown(
              data['is_unlocked']!, _isUnlockedMeta));
    }
    if (data.containsKey('unlocked_at')) {
      context.handle(
          _unlockedAtMeta,
          unlockedAt.isAcceptableOrUnknown(
              data['unlocked_at']!, _unlockedAtMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  UserBadgeRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return UserBadgeRow(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      title: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}title'])!,
      description: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}description'])!,
      icon: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}icon'])!,
      category: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}category'])!,
      isUnlocked: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_unlocked'])!,
      unlockedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}unlocked_at']),
    );
  }

  @override
  $UserBadgesTable createAlias(String alias) {
    return $UserBadgesTable(attachedDatabase, alias);
  }
}

class UserBadgeRow extends DataClass implements Insertable<UserBadgeRow> {
  final String id;
  final String title;
  final String description;
  final String icon;
  final String category;
  final bool isUnlocked;
  final DateTime? unlockedAt;
  const UserBadgeRow(
      {required this.id,
      required this.title,
      required this.description,
      required this.icon,
      required this.category,
      required this.isUnlocked,
      this.unlockedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['title'] = Variable<String>(title);
    map['description'] = Variable<String>(description);
    map['icon'] = Variable<String>(icon);
    map['category'] = Variable<String>(category);
    map['is_unlocked'] = Variable<bool>(isUnlocked);
    if (!nullToAbsent || unlockedAt != null) {
      map['unlocked_at'] = Variable<DateTime>(unlockedAt);
    }
    return map;
  }

  UserBadgesCompanion toCompanion(bool nullToAbsent) {
    return UserBadgesCompanion(
      id: Value(id),
      title: Value(title),
      description: Value(description),
      icon: Value(icon),
      category: Value(category),
      isUnlocked: Value(isUnlocked),
      unlockedAt: unlockedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(unlockedAt),
    );
  }

  factory UserBadgeRow.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return UserBadgeRow(
      id: serializer.fromJson<String>(json['id']),
      title: serializer.fromJson<String>(json['title']),
      description: serializer.fromJson<String>(json['description']),
      icon: serializer.fromJson<String>(json['icon']),
      category: serializer.fromJson<String>(json['category']),
      isUnlocked: serializer.fromJson<bool>(json['isUnlocked']),
      unlockedAt: serializer.fromJson<DateTime?>(json['unlockedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'title': serializer.toJson<String>(title),
      'description': serializer.toJson<String>(description),
      'icon': serializer.toJson<String>(icon),
      'category': serializer.toJson<String>(category),
      'isUnlocked': serializer.toJson<bool>(isUnlocked),
      'unlockedAt': serializer.toJson<DateTime?>(unlockedAt),
    };
  }

  UserBadgeRow copyWith(
          {String? id,
          String? title,
          String? description,
          String? icon,
          String? category,
          bool? isUnlocked,
          Value<DateTime?> unlockedAt = const Value.absent()}) =>
      UserBadgeRow(
        id: id ?? this.id,
        title: title ?? this.title,
        description: description ?? this.description,
        icon: icon ?? this.icon,
        category: category ?? this.category,
        isUnlocked: isUnlocked ?? this.isUnlocked,
        unlockedAt: unlockedAt.present ? unlockedAt.value : this.unlockedAt,
      );
  UserBadgeRow copyWithCompanion(UserBadgesCompanion data) {
    return UserBadgeRow(
      id: data.id.present ? data.id.value : this.id,
      title: data.title.present ? data.title.value : this.title,
      description:
          data.description.present ? data.description.value : this.description,
      icon: data.icon.present ? data.icon.value : this.icon,
      category: data.category.present ? data.category.value : this.category,
      isUnlocked:
          data.isUnlocked.present ? data.isUnlocked.value : this.isUnlocked,
      unlockedAt:
          data.unlockedAt.present ? data.unlockedAt.value : this.unlockedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('UserBadgeRow(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('description: $description, ')
          ..write('icon: $icon, ')
          ..write('category: $category, ')
          ..write('isUnlocked: $isUnlocked, ')
          ..write('unlockedAt: $unlockedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id, title, description, icon, category, isUnlocked, unlockedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is UserBadgeRow &&
          other.id == this.id &&
          other.title == this.title &&
          other.description == this.description &&
          other.icon == this.icon &&
          other.category == this.category &&
          other.isUnlocked == this.isUnlocked &&
          other.unlockedAt == this.unlockedAt);
}

class UserBadgesCompanion extends UpdateCompanion<UserBadgeRow> {
  final Value<String> id;
  final Value<String> title;
  final Value<String> description;
  final Value<String> icon;
  final Value<String> category;
  final Value<bool> isUnlocked;
  final Value<DateTime?> unlockedAt;
  final Value<int> rowid;
  const UserBadgesCompanion({
    this.id = const Value.absent(),
    this.title = const Value.absent(),
    this.description = const Value.absent(),
    this.icon = const Value.absent(),
    this.category = const Value.absent(),
    this.isUnlocked = const Value.absent(),
    this.unlockedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  UserBadgesCompanion.insert({
    required String id,
    required String title,
    required String description,
    required String icon,
    required String category,
    this.isUnlocked = const Value.absent(),
    this.unlockedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        title = Value(title),
        description = Value(description),
        icon = Value(icon),
        category = Value(category);
  static Insertable<UserBadgeRow> custom({
    Expression<String>? id,
    Expression<String>? title,
    Expression<String>? description,
    Expression<String>? icon,
    Expression<String>? category,
    Expression<bool>? isUnlocked,
    Expression<DateTime>? unlockedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (title != null) 'title': title,
      if (description != null) 'description': description,
      if (icon != null) 'icon': icon,
      if (category != null) 'category': category,
      if (isUnlocked != null) 'is_unlocked': isUnlocked,
      if (unlockedAt != null) 'unlocked_at': unlockedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  UserBadgesCompanion copyWith(
      {Value<String>? id,
      Value<String>? title,
      Value<String>? description,
      Value<String>? icon,
      Value<String>? category,
      Value<bool>? isUnlocked,
      Value<DateTime?>? unlockedAt,
      Value<int>? rowid}) {
    return UserBadgesCompanion(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      icon: icon ?? this.icon,
      category: category ?? this.category,
      isUnlocked: isUnlocked ?? this.isUnlocked,
      unlockedAt: unlockedAt ?? this.unlockedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (icon.present) {
      map['icon'] = Variable<String>(icon.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(category.value);
    }
    if (isUnlocked.present) {
      map['is_unlocked'] = Variable<bool>(isUnlocked.value);
    }
    if (unlockedAt.present) {
      map['unlocked_at'] = Variable<DateTime>(unlockedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('UserBadgesCompanion(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('description: $description, ')
          ..write('icon: $icon, ')
          ..write('category: $category, ')
          ..write('isUnlocked: $isUnlocked, ')
          ..write('unlockedAt: $unlockedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ExamAttemptsTable extends ExamAttempts
    with TableInfo<$ExamAttemptsTable, ExamAttemptRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ExamAttemptsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _scoreOutOf68Meta =
      const VerificationMeta('scoreOutOf68');
  @override
  late final GeneratedColumn<int> scoreOutOf68 = GeneratedColumn<int>(
      'score_out_of68', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _gradeMarkMeta =
      const VerificationMeta('gradeMark');
  @override
  late final GeneratedColumn<int> gradeMark = GeneratedColumn<int>(
      'grade_mark', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _durationSecondsMeta =
      const VerificationMeta('durationSeconds');
  @override
  late final GeneratedColumn<int> durationSeconds = GeneratedColumn<int>(
      'duration_seconds', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _completedAtMeta =
      const VerificationMeta('completedAt');
  @override
  late final GeneratedColumn<DateTime> completedAt = GeneratedColumn<DateTime>(
      'completed_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns =>
      [id, scoreOutOf68, gradeMark, durationSeconds, completedAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'exam_attempts';
  @override
  VerificationContext validateIntegrity(Insertable<ExamAttemptRow> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('score_out_of68')) {
      context.handle(
          _scoreOutOf68Meta,
          scoreOutOf68.isAcceptableOrUnknown(
              data['score_out_of68']!, _scoreOutOf68Meta));
    } else if (isInserting) {
      context.missing(_scoreOutOf68Meta);
    }
    if (data.containsKey('grade_mark')) {
      context.handle(_gradeMarkMeta,
          gradeMark.isAcceptableOrUnknown(data['grade_mark']!, _gradeMarkMeta));
    } else if (isInserting) {
      context.missing(_gradeMarkMeta);
    }
    if (data.containsKey('duration_seconds')) {
      context.handle(
          _durationSecondsMeta,
          durationSeconds.isAcceptableOrUnknown(
              data['duration_seconds']!, _durationSecondsMeta));
    } else if (isInserting) {
      context.missing(_durationSecondsMeta);
    }
    if (data.containsKey('completed_at')) {
      context.handle(
          _completedAtMeta,
          completedAt.isAcceptableOrUnknown(
              data['completed_at']!, _completedAtMeta));
    } else if (isInserting) {
      context.missing(_completedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ExamAttemptRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ExamAttemptRow(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      scoreOutOf68: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}score_out_of68'])!,
      gradeMark: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}grade_mark'])!,
      durationSeconds: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}duration_seconds'])!,
      completedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}completed_at'])!,
    );
  }

  @override
  $ExamAttemptsTable createAlias(String alias) {
    return $ExamAttemptsTable(attachedDatabase, alias);
  }
}

class ExamAttemptRow extends DataClass implements Insertable<ExamAttemptRow> {
  final String id;
  final int scoreOutOf68;
  final int gradeMark;
  final int durationSeconds;
  final DateTime completedAt;
  const ExamAttemptRow(
      {required this.id,
      required this.scoreOutOf68,
      required this.gradeMark,
      required this.durationSeconds,
      required this.completedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['score_out_of68'] = Variable<int>(scoreOutOf68);
    map['grade_mark'] = Variable<int>(gradeMark);
    map['duration_seconds'] = Variable<int>(durationSeconds);
    map['completed_at'] = Variable<DateTime>(completedAt);
    return map;
  }

  ExamAttemptsCompanion toCompanion(bool nullToAbsent) {
    return ExamAttemptsCompanion(
      id: Value(id),
      scoreOutOf68: Value(scoreOutOf68),
      gradeMark: Value(gradeMark),
      durationSeconds: Value(durationSeconds),
      completedAt: Value(completedAt),
    );
  }

  factory ExamAttemptRow.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ExamAttemptRow(
      id: serializer.fromJson<String>(json['id']),
      scoreOutOf68: serializer.fromJson<int>(json['scoreOutOf68']),
      gradeMark: serializer.fromJson<int>(json['gradeMark']),
      durationSeconds: serializer.fromJson<int>(json['durationSeconds']),
      completedAt: serializer.fromJson<DateTime>(json['completedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'scoreOutOf68': serializer.toJson<int>(scoreOutOf68),
      'gradeMark': serializer.toJson<int>(gradeMark),
      'durationSeconds': serializer.toJson<int>(durationSeconds),
      'completedAt': serializer.toJson<DateTime>(completedAt),
    };
  }

  ExamAttemptRow copyWith(
          {String? id,
          int? scoreOutOf68,
          int? gradeMark,
          int? durationSeconds,
          DateTime? completedAt}) =>
      ExamAttemptRow(
        id: id ?? this.id,
        scoreOutOf68: scoreOutOf68 ?? this.scoreOutOf68,
        gradeMark: gradeMark ?? this.gradeMark,
        durationSeconds: durationSeconds ?? this.durationSeconds,
        completedAt: completedAt ?? this.completedAt,
      );
  ExamAttemptRow copyWithCompanion(ExamAttemptsCompanion data) {
    return ExamAttemptRow(
      id: data.id.present ? data.id.value : this.id,
      scoreOutOf68: data.scoreOutOf68.present
          ? data.scoreOutOf68.value
          : this.scoreOutOf68,
      gradeMark: data.gradeMark.present ? data.gradeMark.value : this.gradeMark,
      durationSeconds: data.durationSeconds.present
          ? data.durationSeconds.value
          : this.durationSeconds,
      completedAt:
          data.completedAt.present ? data.completedAt.value : this.completedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ExamAttemptRow(')
          ..write('id: $id, ')
          ..write('scoreOutOf68: $scoreOutOf68, ')
          ..write('gradeMark: $gradeMark, ')
          ..write('durationSeconds: $durationSeconds, ')
          ..write('completedAt: $completedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, scoreOutOf68, gradeMark, durationSeconds, completedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ExamAttemptRow &&
          other.id == this.id &&
          other.scoreOutOf68 == this.scoreOutOf68 &&
          other.gradeMark == this.gradeMark &&
          other.durationSeconds == this.durationSeconds &&
          other.completedAt == this.completedAt);
}

class ExamAttemptsCompanion extends UpdateCompanion<ExamAttemptRow> {
  final Value<String> id;
  final Value<int> scoreOutOf68;
  final Value<int> gradeMark;
  final Value<int> durationSeconds;
  final Value<DateTime> completedAt;
  final Value<int> rowid;
  const ExamAttemptsCompanion({
    this.id = const Value.absent(),
    this.scoreOutOf68 = const Value.absent(),
    this.gradeMark = const Value.absent(),
    this.durationSeconds = const Value.absent(),
    this.completedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ExamAttemptsCompanion.insert({
    required String id,
    required int scoreOutOf68,
    required int gradeMark,
    required int durationSeconds,
    required DateTime completedAt,
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        scoreOutOf68 = Value(scoreOutOf68),
        gradeMark = Value(gradeMark),
        durationSeconds = Value(durationSeconds),
        completedAt = Value(completedAt);
  static Insertable<ExamAttemptRow> custom({
    Expression<String>? id,
    Expression<int>? scoreOutOf68,
    Expression<int>? gradeMark,
    Expression<int>? durationSeconds,
    Expression<DateTime>? completedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (scoreOutOf68 != null) 'score_out_of68': scoreOutOf68,
      if (gradeMark != null) 'grade_mark': gradeMark,
      if (durationSeconds != null) 'duration_seconds': durationSeconds,
      if (completedAt != null) 'completed_at': completedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ExamAttemptsCompanion copyWith(
      {Value<String>? id,
      Value<int>? scoreOutOf68,
      Value<int>? gradeMark,
      Value<int>? durationSeconds,
      Value<DateTime>? completedAt,
      Value<int>? rowid}) {
    return ExamAttemptsCompanion(
      id: id ?? this.id,
      scoreOutOf68: scoreOutOf68 ?? this.scoreOutOf68,
      gradeMark: gradeMark ?? this.gradeMark,
      durationSeconds: durationSeconds ?? this.durationSeconds,
      completedAt: completedAt ?? this.completedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (scoreOutOf68.present) {
      map['score_out_of68'] = Variable<int>(scoreOutOf68.value);
    }
    if (gradeMark.present) {
      map['grade_mark'] = Variable<int>(gradeMark.value);
    }
    if (durationSeconds.present) {
      map['duration_seconds'] = Variable<int>(durationSeconds.value);
    }
    if (completedAt.present) {
      map['completed_at'] = Variable<DateTime>(completedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ExamAttemptsCompanion(')
          ..write('id: $id, ')
          ..write('scoreOutOf68: $scoreOutOf68, ')
          ..write('gradeMark: $gradeMark, ')
          ..write('durationSeconds: $durationSeconds, ')
          ..write('completedAt: $completedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $MascotProfilesTable extends MascotProfiles
    with TableInfo<$MascotProfilesTable, MascotProfileRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MascotProfilesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _xpMeta = const VerificationMeta('xp');
  @override
  late final GeneratedColumn<int> xp = GeneratedColumn<int>(
      'xp', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(180));
  static const VerificationMeta _energyMeta = const VerificationMeta('energy');
  @override
  late final GeneratedColumn<int> energy = GeneratedColumn<int>(
      'energy', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(80));
  static const VerificationMeta _equippedAccessoryIdMeta =
      const VerificationMeta('equippedAccessoryId');
  @override
  late final GeneratedColumn<String> equippedAccessoryId =
      GeneratedColumn<String>('equipped_accessory_id', aliasedName, true,
          type: DriftSqlType.string,
          requiredDuringInsert: false,
          defaultValue: const Constant('acc_headphones'));
  static const VerificationMeta _unlockedAccessoryIdsJsonMeta =
      const VerificationMeta('unlockedAccessoryIdsJson');
  @override
  late final GeneratedColumn<String> unlockedAccessoryIdsJson =
      GeneratedColumn<String>('unlocked_accessory_ids_json', aliasedName, false,
          type: DriftSqlType.string,
          requiredDuringInsert: false,
          defaultValue:
              const Constant('["acc_headphones","acc_detective_hat"]'));
  static const VerificationMeta _duelsPlayedMeta =
      const VerificationMeta('duelsPlayed');
  @override
  late final GeneratedColumn<int> duelsPlayed = GeneratedColumn<int>(
      'duels_played', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _duelsWonMeta =
      const VerificationMeta('duelsWon');
  @override
  late final GeneratedColumn<int> duelsWon = GeneratedColumn<int>(
      'duels_won', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _voiceRecordingsCountMeta =
      const VerificationMeta('voiceRecordingsCount');
  @override
  late final GeneratedColumn<int> voiceRecordingsCount = GeneratedColumn<int>(
      'voice_recordings_count', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _questsCompletedCountMeta =
      const VerificationMeta('questsCompletedCount');
  @override
  late final GeneratedColumn<int> questsCompletedCount = GeneratedColumn<int>(
      'quests_completed_count', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _lastFedAtMeta =
      const VerificationMeta('lastFedAt');
  @override
  late final GeneratedColumn<DateTime> lastFedAt = GeneratedColumn<DateTime>(
      'last_fed_at', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _updatedAtMeta =
      const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
      'updated_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        xp,
        energy,
        equippedAccessoryId,
        unlockedAccessoryIdsJson,
        duelsPlayed,
        duelsWon,
        voiceRecordingsCount,
        questsCompletedCount,
        lastFedAt,
        updatedAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'mascot_profiles';
  @override
  VerificationContext validateIntegrity(Insertable<MascotProfileRow> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('xp')) {
      context.handle(_xpMeta, xp.isAcceptableOrUnknown(data['xp']!, _xpMeta));
    }
    if (data.containsKey('energy')) {
      context.handle(_energyMeta,
          energy.isAcceptableOrUnknown(data['energy']!, _energyMeta));
    }
    if (data.containsKey('equipped_accessory_id')) {
      context.handle(
          _equippedAccessoryIdMeta,
          equippedAccessoryId.isAcceptableOrUnknown(
              data['equipped_accessory_id']!, _equippedAccessoryIdMeta));
    }
    if (data.containsKey('unlocked_accessory_ids_json')) {
      context.handle(
          _unlockedAccessoryIdsJsonMeta,
          unlockedAccessoryIdsJson.isAcceptableOrUnknown(
              data['unlocked_accessory_ids_json']!,
              _unlockedAccessoryIdsJsonMeta));
    }
    if (data.containsKey('duels_played')) {
      context.handle(
          _duelsPlayedMeta,
          duelsPlayed.isAcceptableOrUnknown(
              data['duels_played']!, _duelsPlayedMeta));
    }
    if (data.containsKey('duels_won')) {
      context.handle(_duelsWonMeta,
          duelsWon.isAcceptableOrUnknown(data['duels_won']!, _duelsWonMeta));
    }
    if (data.containsKey('voice_recordings_count')) {
      context.handle(
          _voiceRecordingsCountMeta,
          voiceRecordingsCount.isAcceptableOrUnknown(
              data['voice_recordings_count']!, _voiceRecordingsCountMeta));
    }
    if (data.containsKey('quests_completed_count')) {
      context.handle(
          _questsCompletedCountMeta,
          questsCompletedCount.isAcceptableOrUnknown(
              data['quests_completed_count']!, _questsCompletedCountMeta));
    }
    if (data.containsKey('last_fed_at')) {
      context.handle(
          _lastFedAtMeta,
          lastFedAt.isAcceptableOrUnknown(
              data['last_fed_at']!, _lastFedAtMeta));
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta,
          updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  MascotProfileRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MascotProfileRow(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      xp: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}xp'])!,
      energy: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}energy'])!,
      equippedAccessoryId: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}equipped_accessory_id']),
      unlockedAccessoryIdsJson: attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}unlocked_accessory_ids_json'])!,
      duelsPlayed: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}duels_played'])!,
      duelsWon: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}duels_won'])!,
      voiceRecordingsCount: attachedDatabase.typeMapping.read(
          DriftSqlType.int, data['${effectivePrefix}voice_recordings_count'])!,
      questsCompletedCount: attachedDatabase.typeMapping.read(
          DriftSqlType.int, data['${effectivePrefix}quests_completed_count'])!,
      lastFedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}last_fed_at']),
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}updated_at'])!,
    );
  }

  @override
  $MascotProfilesTable createAlias(String alias) {
    return $MascotProfilesTable(attachedDatabase, alias);
  }
}

class MascotProfileRow extends DataClass
    implements Insertable<MascotProfileRow> {
  final String id;
  final int xp;
  final int energy;
  final String? equippedAccessoryId;
  final String unlockedAccessoryIdsJson;
  final int duelsPlayed;
  final int duelsWon;
  final int voiceRecordingsCount;
  final int questsCompletedCount;
  final DateTime? lastFedAt;
  final DateTime updatedAt;
  const MascotProfileRow(
      {required this.id,
      required this.xp,
      required this.energy,
      this.equippedAccessoryId,
      required this.unlockedAccessoryIdsJson,
      required this.duelsPlayed,
      required this.duelsWon,
      required this.voiceRecordingsCount,
      required this.questsCompletedCount,
      this.lastFedAt,
      required this.updatedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['xp'] = Variable<int>(xp);
    map['energy'] = Variable<int>(energy);
    if (!nullToAbsent || equippedAccessoryId != null) {
      map['equipped_accessory_id'] = Variable<String>(equippedAccessoryId);
    }
    map['unlocked_accessory_ids_json'] =
        Variable<String>(unlockedAccessoryIdsJson);
    map['duels_played'] = Variable<int>(duelsPlayed);
    map['duels_won'] = Variable<int>(duelsWon);
    map['voice_recordings_count'] = Variable<int>(voiceRecordingsCount);
    map['quests_completed_count'] = Variable<int>(questsCompletedCount);
    if (!nullToAbsent || lastFedAt != null) {
      map['last_fed_at'] = Variable<DateTime>(lastFedAt);
    }
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  MascotProfilesCompanion toCompanion(bool nullToAbsent) {
    return MascotProfilesCompanion(
      id: Value(id),
      xp: Value(xp),
      energy: Value(energy),
      equippedAccessoryId: equippedAccessoryId == null && nullToAbsent
          ? const Value.absent()
          : Value(equippedAccessoryId),
      unlockedAccessoryIdsJson: Value(unlockedAccessoryIdsJson),
      duelsPlayed: Value(duelsPlayed),
      duelsWon: Value(duelsWon),
      voiceRecordingsCount: Value(voiceRecordingsCount),
      questsCompletedCount: Value(questsCompletedCount),
      lastFedAt: lastFedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(lastFedAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory MascotProfileRow.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MascotProfileRow(
      id: serializer.fromJson<String>(json['id']),
      xp: serializer.fromJson<int>(json['xp']),
      energy: serializer.fromJson<int>(json['energy']),
      equippedAccessoryId:
          serializer.fromJson<String?>(json['equippedAccessoryId']),
      unlockedAccessoryIdsJson:
          serializer.fromJson<String>(json['unlockedAccessoryIdsJson']),
      duelsPlayed: serializer.fromJson<int>(json['duelsPlayed']),
      duelsWon: serializer.fromJson<int>(json['duelsWon']),
      voiceRecordingsCount:
          serializer.fromJson<int>(json['voiceRecordingsCount']),
      questsCompletedCount:
          serializer.fromJson<int>(json['questsCompletedCount']),
      lastFedAt: serializer.fromJson<DateTime?>(json['lastFedAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'xp': serializer.toJson<int>(xp),
      'energy': serializer.toJson<int>(energy),
      'equippedAccessoryId': serializer.toJson<String?>(equippedAccessoryId),
      'unlockedAccessoryIdsJson':
          serializer.toJson<String>(unlockedAccessoryIdsJson),
      'duelsPlayed': serializer.toJson<int>(duelsPlayed),
      'duelsWon': serializer.toJson<int>(duelsWon),
      'voiceRecordingsCount': serializer.toJson<int>(voiceRecordingsCount),
      'questsCompletedCount': serializer.toJson<int>(questsCompletedCount),
      'lastFedAt': serializer.toJson<DateTime?>(lastFedAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  MascotProfileRow copyWith(
          {String? id,
          int? xp,
          int? energy,
          Value<String?> equippedAccessoryId = const Value.absent(),
          String? unlockedAccessoryIdsJson,
          int? duelsPlayed,
          int? duelsWon,
          int? voiceRecordingsCount,
          int? questsCompletedCount,
          Value<DateTime?> lastFedAt = const Value.absent(),
          DateTime? updatedAt}) =>
      MascotProfileRow(
        id: id ?? this.id,
        xp: xp ?? this.xp,
        energy: energy ?? this.energy,
        equippedAccessoryId: equippedAccessoryId.present
            ? equippedAccessoryId.value
            : this.equippedAccessoryId,
        unlockedAccessoryIdsJson:
            unlockedAccessoryIdsJson ?? this.unlockedAccessoryIdsJson,
        duelsPlayed: duelsPlayed ?? this.duelsPlayed,
        duelsWon: duelsWon ?? this.duelsWon,
        voiceRecordingsCount: voiceRecordingsCount ?? this.voiceRecordingsCount,
        questsCompletedCount: questsCompletedCount ?? this.questsCompletedCount,
        lastFedAt: lastFedAt.present ? lastFedAt.value : this.lastFedAt,
        updatedAt: updatedAt ?? this.updatedAt,
      );
  MascotProfileRow copyWithCompanion(MascotProfilesCompanion data) {
    return MascotProfileRow(
      id: data.id.present ? data.id.value : this.id,
      xp: data.xp.present ? data.xp.value : this.xp,
      energy: data.energy.present ? data.energy.value : this.energy,
      equippedAccessoryId: data.equippedAccessoryId.present
          ? data.equippedAccessoryId.value
          : this.equippedAccessoryId,
      unlockedAccessoryIdsJson: data.unlockedAccessoryIdsJson.present
          ? data.unlockedAccessoryIdsJson.value
          : this.unlockedAccessoryIdsJson,
      duelsPlayed:
          data.duelsPlayed.present ? data.duelsPlayed.value : this.duelsPlayed,
      duelsWon: data.duelsWon.present ? data.duelsWon.value : this.duelsWon,
      voiceRecordingsCount: data.voiceRecordingsCount.present
          ? data.voiceRecordingsCount.value
          : this.voiceRecordingsCount,
      questsCompletedCount: data.questsCompletedCount.present
          ? data.questsCompletedCount.value
          : this.questsCompletedCount,
      lastFedAt: data.lastFedAt.present ? data.lastFedAt.value : this.lastFedAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MascotProfileRow(')
          ..write('id: $id, ')
          ..write('xp: $xp, ')
          ..write('energy: $energy, ')
          ..write('equippedAccessoryId: $equippedAccessoryId, ')
          ..write('unlockedAccessoryIdsJson: $unlockedAccessoryIdsJson, ')
          ..write('duelsPlayed: $duelsPlayed, ')
          ..write('duelsWon: $duelsWon, ')
          ..write('voiceRecordingsCount: $voiceRecordingsCount, ')
          ..write('questsCompletedCount: $questsCompletedCount, ')
          ..write('lastFedAt: $lastFedAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      xp,
      energy,
      equippedAccessoryId,
      unlockedAccessoryIdsJson,
      duelsPlayed,
      duelsWon,
      voiceRecordingsCount,
      questsCompletedCount,
      lastFedAt,
      updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MascotProfileRow &&
          other.id == this.id &&
          other.xp == this.xp &&
          other.energy == this.energy &&
          other.equippedAccessoryId == this.equippedAccessoryId &&
          other.unlockedAccessoryIdsJson == this.unlockedAccessoryIdsJson &&
          other.duelsPlayed == this.duelsPlayed &&
          other.duelsWon == this.duelsWon &&
          other.voiceRecordingsCount == this.voiceRecordingsCount &&
          other.questsCompletedCount == this.questsCompletedCount &&
          other.lastFedAt == this.lastFedAt &&
          other.updatedAt == this.updatedAt);
}

class MascotProfilesCompanion extends UpdateCompanion<MascotProfileRow> {
  final Value<String> id;
  final Value<int> xp;
  final Value<int> energy;
  final Value<String?> equippedAccessoryId;
  final Value<String> unlockedAccessoryIdsJson;
  final Value<int> duelsPlayed;
  final Value<int> duelsWon;
  final Value<int> voiceRecordingsCount;
  final Value<int> questsCompletedCount;
  final Value<DateTime?> lastFedAt;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const MascotProfilesCompanion({
    this.id = const Value.absent(),
    this.xp = const Value.absent(),
    this.energy = const Value.absent(),
    this.equippedAccessoryId = const Value.absent(),
    this.unlockedAccessoryIdsJson = const Value.absent(),
    this.duelsPlayed = const Value.absent(),
    this.duelsWon = const Value.absent(),
    this.voiceRecordingsCount = const Value.absent(),
    this.questsCompletedCount = const Value.absent(),
    this.lastFedAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  MascotProfilesCompanion.insert({
    required String id,
    this.xp = const Value.absent(),
    this.energy = const Value.absent(),
    this.equippedAccessoryId = const Value.absent(),
    this.unlockedAccessoryIdsJson = const Value.absent(),
    this.duelsPlayed = const Value.absent(),
    this.duelsWon = const Value.absent(),
    this.voiceRecordingsCount = const Value.absent(),
    this.questsCompletedCount = const Value.absent(),
    this.lastFedAt = const Value.absent(),
    required DateTime updatedAt,
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        updatedAt = Value(updatedAt);
  static Insertable<MascotProfileRow> custom({
    Expression<String>? id,
    Expression<int>? xp,
    Expression<int>? energy,
    Expression<String>? equippedAccessoryId,
    Expression<String>? unlockedAccessoryIdsJson,
    Expression<int>? duelsPlayed,
    Expression<int>? duelsWon,
    Expression<int>? voiceRecordingsCount,
    Expression<int>? questsCompletedCount,
    Expression<DateTime>? lastFedAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (xp != null) 'xp': xp,
      if (energy != null) 'energy': energy,
      if (equippedAccessoryId != null)
        'equipped_accessory_id': equippedAccessoryId,
      if (unlockedAccessoryIdsJson != null)
        'unlocked_accessory_ids_json': unlockedAccessoryIdsJson,
      if (duelsPlayed != null) 'duels_played': duelsPlayed,
      if (duelsWon != null) 'duels_won': duelsWon,
      if (voiceRecordingsCount != null)
        'voice_recordings_count': voiceRecordingsCount,
      if (questsCompletedCount != null)
        'quests_completed_count': questsCompletedCount,
      if (lastFedAt != null) 'last_fed_at': lastFedAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  MascotProfilesCompanion copyWith(
      {Value<String>? id,
      Value<int>? xp,
      Value<int>? energy,
      Value<String?>? equippedAccessoryId,
      Value<String>? unlockedAccessoryIdsJson,
      Value<int>? duelsPlayed,
      Value<int>? duelsWon,
      Value<int>? voiceRecordingsCount,
      Value<int>? questsCompletedCount,
      Value<DateTime?>? lastFedAt,
      Value<DateTime>? updatedAt,
      Value<int>? rowid}) {
    return MascotProfilesCompanion(
      id: id ?? this.id,
      xp: xp ?? this.xp,
      energy: energy ?? this.energy,
      equippedAccessoryId: equippedAccessoryId ?? this.equippedAccessoryId,
      unlockedAccessoryIdsJson:
          unlockedAccessoryIdsJson ?? this.unlockedAccessoryIdsJson,
      duelsPlayed: duelsPlayed ?? this.duelsPlayed,
      duelsWon: duelsWon ?? this.duelsWon,
      voiceRecordingsCount: voiceRecordingsCount ?? this.voiceRecordingsCount,
      questsCompletedCount: questsCompletedCount ?? this.questsCompletedCount,
      lastFedAt: lastFedAt ?? this.lastFedAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (xp.present) {
      map['xp'] = Variable<int>(xp.value);
    }
    if (energy.present) {
      map['energy'] = Variable<int>(energy.value);
    }
    if (equippedAccessoryId.present) {
      map['equipped_accessory_id'] =
          Variable<String>(equippedAccessoryId.value);
    }
    if (unlockedAccessoryIdsJson.present) {
      map['unlocked_accessory_ids_json'] =
          Variable<String>(unlockedAccessoryIdsJson.value);
    }
    if (duelsPlayed.present) {
      map['duels_played'] = Variable<int>(duelsPlayed.value);
    }
    if (duelsWon.present) {
      map['duels_won'] = Variable<int>(duelsWon.value);
    }
    if (voiceRecordingsCount.present) {
      map['voice_recordings_count'] = Variable<int>(voiceRecordingsCount.value);
    }
    if (questsCompletedCount.present) {
      map['quests_completed_count'] = Variable<int>(questsCompletedCount.value);
    }
    if (lastFedAt.present) {
      map['last_fed_at'] = Variable<DateTime>(lastFedAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MascotProfilesCompanion(')
          ..write('id: $id, ')
          ..write('xp: $xp, ')
          ..write('energy: $energy, ')
          ..write('equippedAccessoryId: $equippedAccessoryId, ')
          ..write('unlockedAccessoryIdsJson: $unlockedAccessoryIdsJson, ')
          ..write('duelsPlayed: $duelsPlayed, ')
          ..write('duelsWon: $duelsWon, ')
          ..write('voiceRecordingsCount: $voiceRecordingsCount, ')
          ..write('questsCompletedCount: $questsCompletedCount, ')
          ..write('lastFedAt: $lastFedAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $DailyActivityStatsTable extends DailyActivityStats
    with TableInfo<$DailyActivityStatsTable, DailyActivityStatRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DailyActivityStatsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _dateKeyMeta =
      const VerificationMeta('dateKey');
  @override
  late final GeneratedColumn<String> dateKey = GeneratedColumn<String>(
      'date_key', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _xpEarnedMeta =
      const VerificationMeta('xpEarned');
  @override
  late final GeneratedColumn<int> xpEarned = GeneratedColumn<int>(
      'xp_earned', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _tasksCompletedMeta =
      const VerificationMeta('tasksCompleted');
  @override
  late final GeneratedColumn<int> tasksCompleted = GeneratedColumn<int>(
      'tasks_completed', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _voiceRecordingsMeta =
      const VerificationMeta('voiceRecordings');
  @override
  late final GeneratedColumn<int> voiceRecordings = GeneratedColumn<int>(
      'voice_recordings', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _srsReviewsMeta =
      const VerificationMeta('srsReviews');
  @override
  late final GeneratedColumn<int> srsReviews = GeneratedColumn<int>(
      'srs_reviews', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _duelsPlayedMeta =
      const VerificationMeta('duelsPlayed');
  @override
  late final GeneratedColumn<int> duelsPlayed = GeneratedColumn<int>(
      'duels_played', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _studyMinutesMeta =
      const VerificationMeta('studyMinutes');
  @override
  late final GeneratedColumn<int> studyMinutes = GeneratedColumn<int>(
      'study_minutes', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  @override
  List<GeneratedColumn> get $columns => [
        dateKey,
        xpEarned,
        tasksCompleted,
        voiceRecordings,
        srsReviews,
        duelsPlayed,
        studyMinutes
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'daily_activity_stats';
  @override
  VerificationContext validateIntegrity(
      Insertable<DailyActivityStatRow> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('date_key')) {
      context.handle(_dateKeyMeta,
          dateKey.isAcceptableOrUnknown(data['date_key']!, _dateKeyMeta));
    } else if (isInserting) {
      context.missing(_dateKeyMeta);
    }
    if (data.containsKey('xp_earned')) {
      context.handle(_xpEarnedMeta,
          xpEarned.isAcceptableOrUnknown(data['xp_earned']!, _xpEarnedMeta));
    }
    if (data.containsKey('tasks_completed')) {
      context.handle(
          _tasksCompletedMeta,
          tasksCompleted.isAcceptableOrUnknown(
              data['tasks_completed']!, _tasksCompletedMeta));
    }
    if (data.containsKey('voice_recordings')) {
      context.handle(
          _voiceRecordingsMeta,
          voiceRecordings.isAcceptableOrUnknown(
              data['voice_recordings']!, _voiceRecordingsMeta));
    }
    if (data.containsKey('srs_reviews')) {
      context.handle(
          _srsReviewsMeta,
          srsReviews.isAcceptableOrUnknown(
              data['srs_reviews']!, _srsReviewsMeta));
    }
    if (data.containsKey('duels_played')) {
      context.handle(
          _duelsPlayedMeta,
          duelsPlayed.isAcceptableOrUnknown(
              data['duels_played']!, _duelsPlayedMeta));
    }
    if (data.containsKey('study_minutes')) {
      context.handle(
          _studyMinutesMeta,
          studyMinutes.isAcceptableOrUnknown(
              data['study_minutes']!, _studyMinutesMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {dateKey};
  @override
  DailyActivityStatRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DailyActivityStatRow(
      dateKey: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}date_key'])!,
      xpEarned: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}xp_earned'])!,
      tasksCompleted: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}tasks_completed'])!,
      voiceRecordings: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}voice_recordings'])!,
      srsReviews: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}srs_reviews'])!,
      duelsPlayed: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}duels_played'])!,
      studyMinutes: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}study_minutes'])!,
    );
  }

  @override
  $DailyActivityStatsTable createAlias(String alias) {
    return $DailyActivityStatsTable(attachedDatabase, alias);
  }
}

class DailyActivityStatRow extends DataClass
    implements Insertable<DailyActivityStatRow> {
  final String dateKey;
  final int xpEarned;
  final int tasksCompleted;
  final int voiceRecordings;
  final int srsReviews;
  final int duelsPlayed;
  final int studyMinutes;
  const DailyActivityStatRow(
      {required this.dateKey,
      required this.xpEarned,
      required this.tasksCompleted,
      required this.voiceRecordings,
      required this.srsReviews,
      required this.duelsPlayed,
      required this.studyMinutes});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['date_key'] = Variable<String>(dateKey);
    map['xp_earned'] = Variable<int>(xpEarned);
    map['tasks_completed'] = Variable<int>(tasksCompleted);
    map['voice_recordings'] = Variable<int>(voiceRecordings);
    map['srs_reviews'] = Variable<int>(srsReviews);
    map['duels_played'] = Variable<int>(duelsPlayed);
    map['study_minutes'] = Variable<int>(studyMinutes);
    return map;
  }

  DailyActivityStatsCompanion toCompanion(bool nullToAbsent) {
    return DailyActivityStatsCompanion(
      dateKey: Value(dateKey),
      xpEarned: Value(xpEarned),
      tasksCompleted: Value(tasksCompleted),
      voiceRecordings: Value(voiceRecordings),
      srsReviews: Value(srsReviews),
      duelsPlayed: Value(duelsPlayed),
      studyMinutes: Value(studyMinutes),
    );
  }

  factory DailyActivityStatRow.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DailyActivityStatRow(
      dateKey: serializer.fromJson<String>(json['dateKey']),
      xpEarned: serializer.fromJson<int>(json['xpEarned']),
      tasksCompleted: serializer.fromJson<int>(json['tasksCompleted']),
      voiceRecordings: serializer.fromJson<int>(json['voiceRecordings']),
      srsReviews: serializer.fromJson<int>(json['srsReviews']),
      duelsPlayed: serializer.fromJson<int>(json['duelsPlayed']),
      studyMinutes: serializer.fromJson<int>(json['studyMinutes']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'dateKey': serializer.toJson<String>(dateKey),
      'xpEarned': serializer.toJson<int>(xpEarned),
      'tasksCompleted': serializer.toJson<int>(tasksCompleted),
      'voiceRecordings': serializer.toJson<int>(voiceRecordings),
      'srsReviews': serializer.toJson<int>(srsReviews),
      'duelsPlayed': serializer.toJson<int>(duelsPlayed),
      'studyMinutes': serializer.toJson<int>(studyMinutes),
    };
  }

  DailyActivityStatRow copyWith(
          {String? dateKey,
          int? xpEarned,
          int? tasksCompleted,
          int? voiceRecordings,
          int? srsReviews,
          int? duelsPlayed,
          int? studyMinutes}) =>
      DailyActivityStatRow(
        dateKey: dateKey ?? this.dateKey,
        xpEarned: xpEarned ?? this.xpEarned,
        tasksCompleted: tasksCompleted ?? this.tasksCompleted,
        voiceRecordings: voiceRecordings ?? this.voiceRecordings,
        srsReviews: srsReviews ?? this.srsReviews,
        duelsPlayed: duelsPlayed ?? this.duelsPlayed,
        studyMinutes: studyMinutes ?? this.studyMinutes,
      );
  DailyActivityStatRow copyWithCompanion(DailyActivityStatsCompanion data) {
    return DailyActivityStatRow(
      dateKey: data.dateKey.present ? data.dateKey.value : this.dateKey,
      xpEarned: data.xpEarned.present ? data.xpEarned.value : this.xpEarned,
      tasksCompleted: data.tasksCompleted.present
          ? data.tasksCompleted.value
          : this.tasksCompleted,
      voiceRecordings: data.voiceRecordings.present
          ? data.voiceRecordings.value
          : this.voiceRecordings,
      srsReviews:
          data.srsReviews.present ? data.srsReviews.value : this.srsReviews,
      duelsPlayed:
          data.duelsPlayed.present ? data.duelsPlayed.value : this.duelsPlayed,
      studyMinutes: data.studyMinutes.present
          ? data.studyMinutes.value
          : this.studyMinutes,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DailyActivityStatRow(')
          ..write('dateKey: $dateKey, ')
          ..write('xpEarned: $xpEarned, ')
          ..write('tasksCompleted: $tasksCompleted, ')
          ..write('voiceRecordings: $voiceRecordings, ')
          ..write('srsReviews: $srsReviews, ')
          ..write('duelsPlayed: $duelsPlayed, ')
          ..write('studyMinutes: $studyMinutes')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(dateKey, xpEarned, tasksCompleted,
      voiceRecordings, srsReviews, duelsPlayed, studyMinutes);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DailyActivityStatRow &&
          other.dateKey == this.dateKey &&
          other.xpEarned == this.xpEarned &&
          other.tasksCompleted == this.tasksCompleted &&
          other.voiceRecordings == this.voiceRecordings &&
          other.srsReviews == this.srsReviews &&
          other.duelsPlayed == this.duelsPlayed &&
          other.studyMinutes == this.studyMinutes);
}

class DailyActivityStatsCompanion
    extends UpdateCompanion<DailyActivityStatRow> {
  final Value<String> dateKey;
  final Value<int> xpEarned;
  final Value<int> tasksCompleted;
  final Value<int> voiceRecordings;
  final Value<int> srsReviews;
  final Value<int> duelsPlayed;
  final Value<int> studyMinutes;
  final Value<int> rowid;
  const DailyActivityStatsCompanion({
    this.dateKey = const Value.absent(),
    this.xpEarned = const Value.absent(),
    this.tasksCompleted = const Value.absent(),
    this.voiceRecordings = const Value.absent(),
    this.srsReviews = const Value.absent(),
    this.duelsPlayed = const Value.absent(),
    this.studyMinutes = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  DailyActivityStatsCompanion.insert({
    required String dateKey,
    this.xpEarned = const Value.absent(),
    this.tasksCompleted = const Value.absent(),
    this.voiceRecordings = const Value.absent(),
    this.srsReviews = const Value.absent(),
    this.duelsPlayed = const Value.absent(),
    this.studyMinutes = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : dateKey = Value(dateKey);
  static Insertable<DailyActivityStatRow> custom({
    Expression<String>? dateKey,
    Expression<int>? xpEarned,
    Expression<int>? tasksCompleted,
    Expression<int>? voiceRecordings,
    Expression<int>? srsReviews,
    Expression<int>? duelsPlayed,
    Expression<int>? studyMinutes,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (dateKey != null) 'date_key': dateKey,
      if (xpEarned != null) 'xp_earned': xpEarned,
      if (tasksCompleted != null) 'tasks_completed': tasksCompleted,
      if (voiceRecordings != null) 'voice_recordings': voiceRecordings,
      if (srsReviews != null) 'srs_reviews': srsReviews,
      if (duelsPlayed != null) 'duels_played': duelsPlayed,
      if (studyMinutes != null) 'study_minutes': studyMinutes,
      if (rowid != null) 'rowid': rowid,
    });
  }

  DailyActivityStatsCompanion copyWith(
      {Value<String>? dateKey,
      Value<int>? xpEarned,
      Value<int>? tasksCompleted,
      Value<int>? voiceRecordings,
      Value<int>? srsReviews,
      Value<int>? duelsPlayed,
      Value<int>? studyMinutes,
      Value<int>? rowid}) {
    return DailyActivityStatsCompanion(
      dateKey: dateKey ?? this.dateKey,
      xpEarned: xpEarned ?? this.xpEarned,
      tasksCompleted: tasksCompleted ?? this.tasksCompleted,
      voiceRecordings: voiceRecordings ?? this.voiceRecordings,
      srsReviews: srsReviews ?? this.srsReviews,
      duelsPlayed: duelsPlayed ?? this.duelsPlayed,
      studyMinutes: studyMinutes ?? this.studyMinutes,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (dateKey.present) {
      map['date_key'] = Variable<String>(dateKey.value);
    }
    if (xpEarned.present) {
      map['xp_earned'] = Variable<int>(xpEarned.value);
    }
    if (tasksCompleted.present) {
      map['tasks_completed'] = Variable<int>(tasksCompleted.value);
    }
    if (voiceRecordings.present) {
      map['voice_recordings'] = Variable<int>(voiceRecordings.value);
    }
    if (srsReviews.present) {
      map['srs_reviews'] = Variable<int>(srsReviews.value);
    }
    if (duelsPlayed.present) {
      map['duels_played'] = Variable<int>(duelsPlayed.value);
    }
    if (studyMinutes.present) {
      map['study_minutes'] = Variable<int>(studyMinutes.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DailyActivityStatsCompanion(')
          ..write('dateKey: $dateKey, ')
          ..write('xpEarned: $xpEarned, ')
          ..write('tasksCompleted: $tasksCompleted, ')
          ..write('voiceRecordings: $voiceRecordings, ')
          ..write('srsReviews: $srsReviews, ')
          ..write('duelsPlayed: $duelsPlayed, ')
          ..write('studyMinutes: $studyMinutes, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $DailyQuestsTable extends DailyQuests
    with TableInfo<$DailyQuestsTable, DailyQuestRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DailyQuestsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _dateKeyMeta =
      const VerificationMeta('dateKey');
  @override
  late final GeneratedColumn<String> dateKey = GeneratedColumn<String>(
      'date_key', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
      'title', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _descriptionMeta =
      const VerificationMeta('description');
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
      'description', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _emojiMeta = const VerificationMeta('emoji');
  @override
  late final GeneratedColumn<String> emoji = GeneratedColumn<String>(
      'emoji', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _questTypeMeta =
      const VerificationMeta('questType');
  @override
  late final GeneratedColumn<String> questType = GeneratedColumn<String>(
      'quest_type', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _targetCountMeta =
      const VerificationMeta('targetCount');
  @override
  late final GeneratedColumn<int> targetCount = GeneratedColumn<int>(
      'target_count', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _currentCountMeta =
      const VerificationMeta('currentCount');
  @override
  late final GeneratedColumn<int> currentCount = GeneratedColumn<int>(
      'current_count', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _xpRewardMeta =
      const VerificationMeta('xpReward');
  @override
  late final GeneratedColumn<int> xpReward = GeneratedColumn<int>(
      'xp_reward', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _isClaimedMeta =
      const VerificationMeta('isClaimed');
  @override
  late final GeneratedColumn<bool> isClaimed = GeneratedColumn<bool>(
      'is_claimed', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("is_claimed" IN (0, 1))'),
      defaultValue: const Constant(false));
  @override
  List<GeneratedColumn> get $columns => [
        id,
        dateKey,
        title,
        description,
        emoji,
        questType,
        targetCount,
        currentCount,
        xpReward,
        isClaimed
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'daily_quests';
  @override
  VerificationContext validateIntegrity(Insertable<DailyQuestRow> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('date_key')) {
      context.handle(_dateKeyMeta,
          dateKey.isAcceptableOrUnknown(data['date_key']!, _dateKeyMeta));
    } else if (isInserting) {
      context.missing(_dateKeyMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
          _titleMeta, title.isAcceptableOrUnknown(data['title']!, _titleMeta));
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('description')) {
      context.handle(
          _descriptionMeta,
          description.isAcceptableOrUnknown(
              data['description']!, _descriptionMeta));
    } else if (isInserting) {
      context.missing(_descriptionMeta);
    }
    if (data.containsKey('emoji')) {
      context.handle(
          _emojiMeta, emoji.isAcceptableOrUnknown(data['emoji']!, _emojiMeta));
    } else if (isInserting) {
      context.missing(_emojiMeta);
    }
    if (data.containsKey('quest_type')) {
      context.handle(_questTypeMeta,
          questType.isAcceptableOrUnknown(data['quest_type']!, _questTypeMeta));
    } else if (isInserting) {
      context.missing(_questTypeMeta);
    }
    if (data.containsKey('target_count')) {
      context.handle(
          _targetCountMeta,
          targetCount.isAcceptableOrUnknown(
              data['target_count']!, _targetCountMeta));
    } else if (isInserting) {
      context.missing(_targetCountMeta);
    }
    if (data.containsKey('current_count')) {
      context.handle(
          _currentCountMeta,
          currentCount.isAcceptableOrUnknown(
              data['current_count']!, _currentCountMeta));
    }
    if (data.containsKey('xp_reward')) {
      context.handle(_xpRewardMeta,
          xpReward.isAcceptableOrUnknown(data['xp_reward']!, _xpRewardMeta));
    } else if (isInserting) {
      context.missing(_xpRewardMeta);
    }
    if (data.containsKey('is_claimed')) {
      context.handle(_isClaimedMeta,
          isClaimed.isAcceptableOrUnknown(data['is_claimed']!, _isClaimedMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  DailyQuestRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DailyQuestRow(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      dateKey: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}date_key'])!,
      title: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}title'])!,
      description: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}description'])!,
      emoji: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}emoji'])!,
      questType: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}quest_type'])!,
      targetCount: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}target_count'])!,
      currentCount: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}current_count'])!,
      xpReward: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}xp_reward'])!,
      isClaimed: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_claimed'])!,
    );
  }

  @override
  $DailyQuestsTable createAlias(String alias) {
    return $DailyQuestsTable(attachedDatabase, alias);
  }
}

class DailyQuestRow extends DataClass implements Insertable<DailyQuestRow> {
  final String id;
  final String dateKey;
  final String title;
  final String description;
  final String emoji;
  final String questType;
  final int targetCount;
  final int currentCount;
  final int xpReward;
  final bool isClaimed;
  const DailyQuestRow(
      {required this.id,
      required this.dateKey,
      required this.title,
      required this.description,
      required this.emoji,
      required this.questType,
      required this.targetCount,
      required this.currentCount,
      required this.xpReward,
      required this.isClaimed});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['date_key'] = Variable<String>(dateKey);
    map['title'] = Variable<String>(title);
    map['description'] = Variable<String>(description);
    map['emoji'] = Variable<String>(emoji);
    map['quest_type'] = Variable<String>(questType);
    map['target_count'] = Variable<int>(targetCount);
    map['current_count'] = Variable<int>(currentCount);
    map['xp_reward'] = Variable<int>(xpReward);
    map['is_claimed'] = Variable<bool>(isClaimed);
    return map;
  }

  DailyQuestsCompanion toCompanion(bool nullToAbsent) {
    return DailyQuestsCompanion(
      id: Value(id),
      dateKey: Value(dateKey),
      title: Value(title),
      description: Value(description),
      emoji: Value(emoji),
      questType: Value(questType),
      targetCount: Value(targetCount),
      currentCount: Value(currentCount),
      xpReward: Value(xpReward),
      isClaimed: Value(isClaimed),
    );
  }

  factory DailyQuestRow.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DailyQuestRow(
      id: serializer.fromJson<String>(json['id']),
      dateKey: serializer.fromJson<String>(json['dateKey']),
      title: serializer.fromJson<String>(json['title']),
      description: serializer.fromJson<String>(json['description']),
      emoji: serializer.fromJson<String>(json['emoji']),
      questType: serializer.fromJson<String>(json['questType']),
      targetCount: serializer.fromJson<int>(json['targetCount']),
      currentCount: serializer.fromJson<int>(json['currentCount']),
      xpReward: serializer.fromJson<int>(json['xpReward']),
      isClaimed: serializer.fromJson<bool>(json['isClaimed']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'dateKey': serializer.toJson<String>(dateKey),
      'title': serializer.toJson<String>(title),
      'description': serializer.toJson<String>(description),
      'emoji': serializer.toJson<String>(emoji),
      'questType': serializer.toJson<String>(questType),
      'targetCount': serializer.toJson<int>(targetCount),
      'currentCount': serializer.toJson<int>(currentCount),
      'xpReward': serializer.toJson<int>(xpReward),
      'isClaimed': serializer.toJson<bool>(isClaimed),
    };
  }

  DailyQuestRow copyWith(
          {String? id,
          String? dateKey,
          String? title,
          String? description,
          String? emoji,
          String? questType,
          int? targetCount,
          int? currentCount,
          int? xpReward,
          bool? isClaimed}) =>
      DailyQuestRow(
        id: id ?? this.id,
        dateKey: dateKey ?? this.dateKey,
        title: title ?? this.title,
        description: description ?? this.description,
        emoji: emoji ?? this.emoji,
        questType: questType ?? this.questType,
        targetCount: targetCount ?? this.targetCount,
        currentCount: currentCount ?? this.currentCount,
        xpReward: xpReward ?? this.xpReward,
        isClaimed: isClaimed ?? this.isClaimed,
      );
  DailyQuestRow copyWithCompanion(DailyQuestsCompanion data) {
    return DailyQuestRow(
      id: data.id.present ? data.id.value : this.id,
      dateKey: data.dateKey.present ? data.dateKey.value : this.dateKey,
      title: data.title.present ? data.title.value : this.title,
      description:
          data.description.present ? data.description.value : this.description,
      emoji: data.emoji.present ? data.emoji.value : this.emoji,
      questType: data.questType.present ? data.questType.value : this.questType,
      targetCount:
          data.targetCount.present ? data.targetCount.value : this.targetCount,
      currentCount: data.currentCount.present
          ? data.currentCount.value
          : this.currentCount,
      xpReward: data.xpReward.present ? data.xpReward.value : this.xpReward,
      isClaimed: data.isClaimed.present ? data.isClaimed.value : this.isClaimed,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DailyQuestRow(')
          ..write('id: $id, ')
          ..write('dateKey: $dateKey, ')
          ..write('title: $title, ')
          ..write('description: $description, ')
          ..write('emoji: $emoji, ')
          ..write('questType: $questType, ')
          ..write('targetCount: $targetCount, ')
          ..write('currentCount: $currentCount, ')
          ..write('xpReward: $xpReward, ')
          ..write('isClaimed: $isClaimed')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, dateKey, title, description, emoji,
      questType, targetCount, currentCount, xpReward, isClaimed);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DailyQuestRow &&
          other.id == this.id &&
          other.dateKey == this.dateKey &&
          other.title == this.title &&
          other.description == this.description &&
          other.emoji == this.emoji &&
          other.questType == this.questType &&
          other.targetCount == this.targetCount &&
          other.currentCount == this.currentCount &&
          other.xpReward == this.xpReward &&
          other.isClaimed == this.isClaimed);
}

class DailyQuestsCompanion extends UpdateCompanion<DailyQuestRow> {
  final Value<String> id;
  final Value<String> dateKey;
  final Value<String> title;
  final Value<String> description;
  final Value<String> emoji;
  final Value<String> questType;
  final Value<int> targetCount;
  final Value<int> currentCount;
  final Value<int> xpReward;
  final Value<bool> isClaimed;
  final Value<int> rowid;
  const DailyQuestsCompanion({
    this.id = const Value.absent(),
    this.dateKey = const Value.absent(),
    this.title = const Value.absent(),
    this.description = const Value.absent(),
    this.emoji = const Value.absent(),
    this.questType = const Value.absent(),
    this.targetCount = const Value.absent(),
    this.currentCount = const Value.absent(),
    this.xpReward = const Value.absent(),
    this.isClaimed = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  DailyQuestsCompanion.insert({
    required String id,
    required String dateKey,
    required String title,
    required String description,
    required String emoji,
    required String questType,
    required int targetCount,
    this.currentCount = const Value.absent(),
    required int xpReward,
    this.isClaimed = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        dateKey = Value(dateKey),
        title = Value(title),
        description = Value(description),
        emoji = Value(emoji),
        questType = Value(questType),
        targetCount = Value(targetCount),
        xpReward = Value(xpReward);
  static Insertable<DailyQuestRow> custom({
    Expression<String>? id,
    Expression<String>? dateKey,
    Expression<String>? title,
    Expression<String>? description,
    Expression<String>? emoji,
    Expression<String>? questType,
    Expression<int>? targetCount,
    Expression<int>? currentCount,
    Expression<int>? xpReward,
    Expression<bool>? isClaimed,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (dateKey != null) 'date_key': dateKey,
      if (title != null) 'title': title,
      if (description != null) 'description': description,
      if (emoji != null) 'emoji': emoji,
      if (questType != null) 'quest_type': questType,
      if (targetCount != null) 'target_count': targetCount,
      if (currentCount != null) 'current_count': currentCount,
      if (xpReward != null) 'xp_reward': xpReward,
      if (isClaimed != null) 'is_claimed': isClaimed,
      if (rowid != null) 'rowid': rowid,
    });
  }

  DailyQuestsCompanion copyWith(
      {Value<String>? id,
      Value<String>? dateKey,
      Value<String>? title,
      Value<String>? description,
      Value<String>? emoji,
      Value<String>? questType,
      Value<int>? targetCount,
      Value<int>? currentCount,
      Value<int>? xpReward,
      Value<bool>? isClaimed,
      Value<int>? rowid}) {
    return DailyQuestsCompanion(
      id: id ?? this.id,
      dateKey: dateKey ?? this.dateKey,
      title: title ?? this.title,
      description: description ?? this.description,
      emoji: emoji ?? this.emoji,
      questType: questType ?? this.questType,
      targetCount: targetCount ?? this.targetCount,
      currentCount: currentCount ?? this.currentCount,
      xpReward: xpReward ?? this.xpReward,
      isClaimed: isClaimed ?? this.isClaimed,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (dateKey.present) {
      map['date_key'] = Variable<String>(dateKey.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (emoji.present) {
      map['emoji'] = Variable<String>(emoji.value);
    }
    if (questType.present) {
      map['quest_type'] = Variable<String>(questType.value);
    }
    if (targetCount.present) {
      map['target_count'] = Variable<int>(targetCount.value);
    }
    if (currentCount.present) {
      map['current_count'] = Variable<int>(currentCount.value);
    }
    if (xpReward.present) {
      map['xp_reward'] = Variable<int>(xpReward.value);
    }
    if (isClaimed.present) {
      map['is_claimed'] = Variable<bool>(isClaimed.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DailyQuestsCompanion(')
          ..write('id: $id, ')
          ..write('dateKey: $dateKey, ')
          ..write('title: $title, ')
          ..write('description: $description, ')
          ..write('emoji: $emoji, ')
          ..write('questType: $questType, ')
          ..write('targetCount: $targetCount, ')
          ..write('currentCount: $currentCount, ')
          ..write('xpReward: $xpReward, ')
          ..write('isClaimed: $isClaimed, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $StudyMistakesTable extends StudyMistakes
    with TableInfo<$StudyMistakesTable, StudyMistakeRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $StudyMistakesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _taskTypeMeta =
      const VerificationMeta('taskType');
  @override
  late final GeneratedColumn<String> taskType = GeneratedColumn<String>(
      'task_type', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _promptMeta = const VerificationMeta('prompt');
  @override
  late final GeneratedColumn<String> prompt = GeneratedColumn<String>(
      'prompt', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _wrongAnswerMeta =
      const VerificationMeta('wrongAnswer');
  @override
  late final GeneratedColumn<String> wrongAnswer = GeneratedColumn<String>(
      'wrong_answer', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _correctAnswerMeta =
      const VerificationMeta('correctAnswer');
  @override
  late final GeneratedColumn<String> correctAnswer = GeneratedColumn<String>(
      'correct_answer', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _explanationMeta =
      const VerificationMeta('explanation');
  @override
  late final GeneratedColumn<String> explanation = GeneratedColumn<String>(
      'explanation', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _masteryStreakMeta =
      const VerificationMeta('masteryStreak');
  @override
  late final GeneratedColumn<int> masteryStreak = GeneratedColumn<int>(
      'mastery_streak', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _isResolvedMeta =
      const VerificationMeta('isResolved');
  @override
  late final GeneratedColumn<bool> isResolved = GeneratedColumn<bool>(
      'is_resolved', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("is_resolved" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _lastAttemptAtMeta =
      const VerificationMeta('lastAttemptAt');
  @override
  late final GeneratedColumn<DateTime> lastAttemptAt =
      GeneratedColumn<DateTime>('last_attempt_at', aliasedName, false,
          type: DriftSqlType.dateTime, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        taskType,
        prompt,
        wrongAnswer,
        correctAnswer,
        explanation,
        masteryStreak,
        isResolved,
        lastAttemptAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'study_mistakes';
  @override
  VerificationContext validateIntegrity(Insertable<StudyMistakeRow> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('task_type')) {
      context.handle(_taskTypeMeta,
          taskType.isAcceptableOrUnknown(data['task_type']!, _taskTypeMeta));
    } else if (isInserting) {
      context.missing(_taskTypeMeta);
    }
    if (data.containsKey('prompt')) {
      context.handle(_promptMeta,
          prompt.isAcceptableOrUnknown(data['prompt']!, _promptMeta));
    } else if (isInserting) {
      context.missing(_promptMeta);
    }
    if (data.containsKey('wrong_answer')) {
      context.handle(
          _wrongAnswerMeta,
          wrongAnswer.isAcceptableOrUnknown(
              data['wrong_answer']!, _wrongAnswerMeta));
    } else if (isInserting) {
      context.missing(_wrongAnswerMeta);
    }
    if (data.containsKey('correct_answer')) {
      context.handle(
          _correctAnswerMeta,
          correctAnswer.isAcceptableOrUnknown(
              data['correct_answer']!, _correctAnswerMeta));
    } else if (isInserting) {
      context.missing(_correctAnswerMeta);
    }
    if (data.containsKey('explanation')) {
      context.handle(
          _explanationMeta,
          explanation.isAcceptableOrUnknown(
              data['explanation']!, _explanationMeta));
    } else if (isInserting) {
      context.missing(_explanationMeta);
    }
    if (data.containsKey('mastery_streak')) {
      context.handle(
          _masteryStreakMeta,
          masteryStreak.isAcceptableOrUnknown(
              data['mastery_streak']!, _masteryStreakMeta));
    }
    if (data.containsKey('is_resolved')) {
      context.handle(
          _isResolvedMeta,
          isResolved.isAcceptableOrUnknown(
              data['is_resolved']!, _isResolvedMeta));
    }
    if (data.containsKey('last_attempt_at')) {
      context.handle(
          _lastAttemptAtMeta,
          lastAttemptAt.isAcceptableOrUnknown(
              data['last_attempt_at']!, _lastAttemptAtMeta));
    } else if (isInserting) {
      context.missing(_lastAttemptAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  StudyMistakeRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return StudyMistakeRow(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      taskType: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}task_type'])!,
      prompt: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}prompt'])!,
      wrongAnswer: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}wrong_answer'])!,
      correctAnswer: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}correct_answer'])!,
      explanation: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}explanation'])!,
      masteryStreak: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}mastery_streak'])!,
      isResolved: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_resolved'])!,
      lastAttemptAt: attachedDatabase.typeMapping.read(
          DriftSqlType.dateTime, data['${effectivePrefix}last_attempt_at'])!,
    );
  }

  @override
  $StudyMistakesTable createAlias(String alias) {
    return $StudyMistakesTable(attachedDatabase, alias);
  }
}

class StudyMistakeRow extends DataClass implements Insertable<StudyMistakeRow> {
  final String id;
  final String taskType;
  final String prompt;
  final String wrongAnswer;
  final String correctAnswer;
  final String explanation;
  final int masteryStreak;
  final bool isResolved;
  final DateTime lastAttemptAt;
  const StudyMistakeRow(
      {required this.id,
      required this.taskType,
      required this.prompt,
      required this.wrongAnswer,
      required this.correctAnswer,
      required this.explanation,
      required this.masteryStreak,
      required this.isResolved,
      required this.lastAttemptAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['task_type'] = Variable<String>(taskType);
    map['prompt'] = Variable<String>(prompt);
    map['wrong_answer'] = Variable<String>(wrongAnswer);
    map['correct_answer'] = Variable<String>(correctAnswer);
    map['explanation'] = Variable<String>(explanation);
    map['mastery_streak'] = Variable<int>(masteryStreak);
    map['is_resolved'] = Variable<bool>(isResolved);
    map['last_attempt_at'] = Variable<DateTime>(lastAttemptAt);
    return map;
  }

  StudyMistakesCompanion toCompanion(bool nullToAbsent) {
    return StudyMistakesCompanion(
      id: Value(id),
      taskType: Value(taskType),
      prompt: Value(prompt),
      wrongAnswer: Value(wrongAnswer),
      correctAnswer: Value(correctAnswer),
      explanation: Value(explanation),
      masteryStreak: Value(masteryStreak),
      isResolved: Value(isResolved),
      lastAttemptAt: Value(lastAttemptAt),
    );
  }

  factory StudyMistakeRow.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return StudyMistakeRow(
      id: serializer.fromJson<String>(json['id']),
      taskType: serializer.fromJson<String>(json['taskType']),
      prompt: serializer.fromJson<String>(json['prompt']),
      wrongAnswer: serializer.fromJson<String>(json['wrongAnswer']),
      correctAnswer: serializer.fromJson<String>(json['correctAnswer']),
      explanation: serializer.fromJson<String>(json['explanation']),
      masteryStreak: serializer.fromJson<int>(json['masteryStreak']),
      isResolved: serializer.fromJson<bool>(json['isResolved']),
      lastAttemptAt: serializer.fromJson<DateTime>(json['lastAttemptAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'taskType': serializer.toJson<String>(taskType),
      'prompt': serializer.toJson<String>(prompt),
      'wrongAnswer': serializer.toJson<String>(wrongAnswer),
      'correctAnswer': serializer.toJson<String>(correctAnswer),
      'explanation': serializer.toJson<String>(explanation),
      'masteryStreak': serializer.toJson<int>(masteryStreak),
      'isResolved': serializer.toJson<bool>(isResolved),
      'lastAttemptAt': serializer.toJson<DateTime>(lastAttemptAt),
    };
  }

  StudyMistakeRow copyWith(
          {String? id,
          String? taskType,
          String? prompt,
          String? wrongAnswer,
          String? correctAnswer,
          String? explanation,
          int? masteryStreak,
          bool? isResolved,
          DateTime? lastAttemptAt}) =>
      StudyMistakeRow(
        id: id ?? this.id,
        taskType: taskType ?? this.taskType,
        prompt: prompt ?? this.prompt,
        wrongAnswer: wrongAnswer ?? this.wrongAnswer,
        correctAnswer: correctAnswer ?? this.correctAnswer,
        explanation: explanation ?? this.explanation,
        masteryStreak: masteryStreak ?? this.masteryStreak,
        isResolved: isResolved ?? this.isResolved,
        lastAttemptAt: lastAttemptAt ?? this.lastAttemptAt,
      );
  StudyMistakeRow copyWithCompanion(StudyMistakesCompanion data) {
    return StudyMistakeRow(
      id: data.id.present ? data.id.value : this.id,
      taskType: data.taskType.present ? data.taskType.value : this.taskType,
      prompt: data.prompt.present ? data.prompt.value : this.prompt,
      wrongAnswer:
          data.wrongAnswer.present ? data.wrongAnswer.value : this.wrongAnswer,
      correctAnswer: data.correctAnswer.present
          ? data.correctAnswer.value
          : this.correctAnswer,
      explanation:
          data.explanation.present ? data.explanation.value : this.explanation,
      masteryStreak: data.masteryStreak.present
          ? data.masteryStreak.value
          : this.masteryStreak,
      isResolved:
          data.isResolved.present ? data.isResolved.value : this.isResolved,
      lastAttemptAt: data.lastAttemptAt.present
          ? data.lastAttemptAt.value
          : this.lastAttemptAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('StudyMistakeRow(')
          ..write('id: $id, ')
          ..write('taskType: $taskType, ')
          ..write('prompt: $prompt, ')
          ..write('wrongAnswer: $wrongAnswer, ')
          ..write('correctAnswer: $correctAnswer, ')
          ..write('explanation: $explanation, ')
          ..write('masteryStreak: $masteryStreak, ')
          ..write('isResolved: $isResolved, ')
          ..write('lastAttemptAt: $lastAttemptAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, taskType, prompt, wrongAnswer,
      correctAnswer, explanation, masteryStreak, isResolved, lastAttemptAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is StudyMistakeRow &&
          other.id == this.id &&
          other.taskType == this.taskType &&
          other.prompt == this.prompt &&
          other.wrongAnswer == this.wrongAnswer &&
          other.correctAnswer == this.correctAnswer &&
          other.explanation == this.explanation &&
          other.masteryStreak == this.masteryStreak &&
          other.isResolved == this.isResolved &&
          other.lastAttemptAt == this.lastAttemptAt);
}

class StudyMistakesCompanion extends UpdateCompanion<StudyMistakeRow> {
  final Value<String> id;
  final Value<String> taskType;
  final Value<String> prompt;
  final Value<String> wrongAnswer;
  final Value<String> correctAnswer;
  final Value<String> explanation;
  final Value<int> masteryStreak;
  final Value<bool> isResolved;
  final Value<DateTime> lastAttemptAt;
  final Value<int> rowid;
  const StudyMistakesCompanion({
    this.id = const Value.absent(),
    this.taskType = const Value.absent(),
    this.prompt = const Value.absent(),
    this.wrongAnswer = const Value.absent(),
    this.correctAnswer = const Value.absent(),
    this.explanation = const Value.absent(),
    this.masteryStreak = const Value.absent(),
    this.isResolved = const Value.absent(),
    this.lastAttemptAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  StudyMistakesCompanion.insert({
    required String id,
    required String taskType,
    required String prompt,
    required String wrongAnswer,
    required String correctAnswer,
    required String explanation,
    this.masteryStreak = const Value.absent(),
    this.isResolved = const Value.absent(),
    required DateTime lastAttemptAt,
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        taskType = Value(taskType),
        prompt = Value(prompt),
        wrongAnswer = Value(wrongAnswer),
        correctAnswer = Value(correctAnswer),
        explanation = Value(explanation),
        lastAttemptAt = Value(lastAttemptAt);
  static Insertable<StudyMistakeRow> custom({
    Expression<String>? id,
    Expression<String>? taskType,
    Expression<String>? prompt,
    Expression<String>? wrongAnswer,
    Expression<String>? correctAnswer,
    Expression<String>? explanation,
    Expression<int>? masteryStreak,
    Expression<bool>? isResolved,
    Expression<DateTime>? lastAttemptAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (taskType != null) 'task_type': taskType,
      if (prompt != null) 'prompt': prompt,
      if (wrongAnswer != null) 'wrong_answer': wrongAnswer,
      if (correctAnswer != null) 'correct_answer': correctAnswer,
      if (explanation != null) 'explanation': explanation,
      if (masteryStreak != null) 'mastery_streak': masteryStreak,
      if (isResolved != null) 'is_resolved': isResolved,
      if (lastAttemptAt != null) 'last_attempt_at': lastAttemptAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  StudyMistakesCompanion copyWith(
      {Value<String>? id,
      Value<String>? taskType,
      Value<String>? prompt,
      Value<String>? wrongAnswer,
      Value<String>? correctAnswer,
      Value<String>? explanation,
      Value<int>? masteryStreak,
      Value<bool>? isResolved,
      Value<DateTime>? lastAttemptAt,
      Value<int>? rowid}) {
    return StudyMistakesCompanion(
      id: id ?? this.id,
      taskType: taskType ?? this.taskType,
      prompt: prompt ?? this.prompt,
      wrongAnswer: wrongAnswer ?? this.wrongAnswer,
      correctAnswer: correctAnswer ?? this.correctAnswer,
      explanation: explanation ?? this.explanation,
      masteryStreak: masteryStreak ?? this.masteryStreak,
      isResolved: isResolved ?? this.isResolved,
      lastAttemptAt: lastAttemptAt ?? this.lastAttemptAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (taskType.present) {
      map['task_type'] = Variable<String>(taskType.value);
    }
    if (prompt.present) {
      map['prompt'] = Variable<String>(prompt.value);
    }
    if (wrongAnswer.present) {
      map['wrong_answer'] = Variable<String>(wrongAnswer.value);
    }
    if (correctAnswer.present) {
      map['correct_answer'] = Variable<String>(correctAnswer.value);
    }
    if (explanation.present) {
      map['explanation'] = Variable<String>(explanation.value);
    }
    if (masteryStreak.present) {
      map['mastery_streak'] = Variable<int>(masteryStreak.value);
    }
    if (isResolved.present) {
      map['is_resolved'] = Variable<bool>(isResolved.value);
    }
    if (lastAttemptAt.present) {
      map['last_attempt_at'] = Variable<DateTime>(lastAttemptAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('StudyMistakesCompanion(')
          ..write('id: $id, ')
          ..write('taskType: $taskType, ')
          ..write('prompt: $prompt, ')
          ..write('wrongAnswer: $wrongAnswer, ')
          ..write('correctAnswer: $correctAnswer, ')
          ..write('explanation: $explanation, ')
          ..write('masteryStreak: $masteryStreak, ')
          ..write('isResolved: $isResolved, ')
          ..write('lastAttemptAt: $lastAttemptAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $IbPortfolioEntriesTable extends IbPortfolioEntries
    with TableInfo<$IbPortfolioEntriesTable, IbPortfolioEntryRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $IbPortfolioEntriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _unitIdMeta = const VerificationMeta('unitId');
  @override
  late final GeneratedColumn<String> unitId = GeneratedColumn<String>(
      'unit_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _unitTitleMeta =
      const VerificationMeta('unitTitle');
  @override
  late final GeneratedColumn<String> unitTitle = GeneratedColumn<String>(
      'unit_title', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _criterionMeta =
      const VerificationMeta('criterion');
  @override
  late final GeneratedColumn<String> criterion = GeneratedColumn<String>(
      'criterion', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _taskTitleMeta =
      const VerificationMeta('taskTitle');
  @override
  late final GeneratedColumn<String> taskTitle = GeneratedColumn<String>(
      'task_title', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _contentMeta =
      const VerificationMeta('content');
  @override
  late final GeneratedColumn<String> content = GeneratedColumn<String>(
      'content', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _scoreOutOf8Meta =
      const VerificationMeta('scoreOutOf8');
  @override
  late final GeneratedColumn<int> scoreOutOf8 = GeneratedColumn<int>(
      'score_out_of8', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        unitId,
        unitTitle,
        criterion,
        taskTitle,
        content,
        scoreOutOf8,
        createdAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'ib_portfolio_entries';
  @override
  VerificationContext validateIntegrity(
      Insertable<IbPortfolioEntryRow> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('unit_id')) {
      context.handle(_unitIdMeta,
          unitId.isAcceptableOrUnknown(data['unit_id']!, _unitIdMeta));
    } else if (isInserting) {
      context.missing(_unitIdMeta);
    }
    if (data.containsKey('unit_title')) {
      context.handle(_unitTitleMeta,
          unitTitle.isAcceptableOrUnknown(data['unit_title']!, _unitTitleMeta));
    } else if (isInserting) {
      context.missing(_unitTitleMeta);
    }
    if (data.containsKey('criterion')) {
      context.handle(_criterionMeta,
          criterion.isAcceptableOrUnknown(data['criterion']!, _criterionMeta));
    } else if (isInserting) {
      context.missing(_criterionMeta);
    }
    if (data.containsKey('task_title')) {
      context.handle(_taskTitleMeta,
          taskTitle.isAcceptableOrUnknown(data['task_title']!, _taskTitleMeta));
    } else if (isInserting) {
      context.missing(_taskTitleMeta);
    }
    if (data.containsKey('content')) {
      context.handle(_contentMeta,
          content.isAcceptableOrUnknown(data['content']!, _contentMeta));
    } else if (isInserting) {
      context.missing(_contentMeta);
    }
    if (data.containsKey('score_out_of8')) {
      context.handle(
          _scoreOutOf8Meta,
          scoreOutOf8.isAcceptableOrUnknown(
              data['score_out_of8']!, _scoreOutOf8Meta));
    } else if (isInserting) {
      context.missing(_scoreOutOf8Meta);
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  IbPortfolioEntryRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return IbPortfolioEntryRow(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      unitId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}unit_id'])!,
      unitTitle: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}unit_title'])!,
      criterion: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}criterion'])!,
      taskTitle: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}task_title'])!,
      content: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}content'])!,
      scoreOutOf8: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}score_out_of8'])!,
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
    );
  }

  @override
  $IbPortfolioEntriesTable createAlias(String alias) {
    return $IbPortfolioEntriesTable(attachedDatabase, alias);
  }
}

class IbPortfolioEntryRow extends DataClass
    implements Insertable<IbPortfolioEntryRow> {
  final String id;
  final String unitId;
  final String unitTitle;
  final String criterion;
  final String taskTitle;
  final String content;
  final int scoreOutOf8;
  final DateTime createdAt;
  const IbPortfolioEntryRow(
      {required this.id,
      required this.unitId,
      required this.unitTitle,
      required this.criterion,
      required this.taskTitle,
      required this.content,
      required this.scoreOutOf8,
      required this.createdAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['unit_id'] = Variable<String>(unitId);
    map['unit_title'] = Variable<String>(unitTitle);
    map['criterion'] = Variable<String>(criterion);
    map['task_title'] = Variable<String>(taskTitle);
    map['content'] = Variable<String>(content);
    map['score_out_of8'] = Variable<int>(scoreOutOf8);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  IbPortfolioEntriesCompanion toCompanion(bool nullToAbsent) {
    return IbPortfolioEntriesCompanion(
      id: Value(id),
      unitId: Value(unitId),
      unitTitle: Value(unitTitle),
      criterion: Value(criterion),
      taskTitle: Value(taskTitle),
      content: Value(content),
      scoreOutOf8: Value(scoreOutOf8),
      createdAt: Value(createdAt),
    );
  }

  factory IbPortfolioEntryRow.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return IbPortfolioEntryRow(
      id: serializer.fromJson<String>(json['id']),
      unitId: serializer.fromJson<String>(json['unitId']),
      unitTitle: serializer.fromJson<String>(json['unitTitle']),
      criterion: serializer.fromJson<String>(json['criterion']),
      taskTitle: serializer.fromJson<String>(json['taskTitle']),
      content: serializer.fromJson<String>(json['content']),
      scoreOutOf8: serializer.fromJson<int>(json['scoreOutOf8']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'unitId': serializer.toJson<String>(unitId),
      'unitTitle': serializer.toJson<String>(unitTitle),
      'criterion': serializer.toJson<String>(criterion),
      'taskTitle': serializer.toJson<String>(taskTitle),
      'content': serializer.toJson<String>(content),
      'scoreOutOf8': serializer.toJson<int>(scoreOutOf8),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  IbPortfolioEntryRow copyWith(
          {String? id,
          String? unitId,
          String? unitTitle,
          String? criterion,
          String? taskTitle,
          String? content,
          int? scoreOutOf8,
          DateTime? createdAt}) =>
      IbPortfolioEntryRow(
        id: id ?? this.id,
        unitId: unitId ?? this.unitId,
        unitTitle: unitTitle ?? this.unitTitle,
        criterion: criterion ?? this.criterion,
        taskTitle: taskTitle ?? this.taskTitle,
        content: content ?? this.content,
        scoreOutOf8: scoreOutOf8 ?? this.scoreOutOf8,
        createdAt: createdAt ?? this.createdAt,
      );
  IbPortfolioEntryRow copyWithCompanion(IbPortfolioEntriesCompanion data) {
    return IbPortfolioEntryRow(
      id: data.id.present ? data.id.value : this.id,
      unitId: data.unitId.present ? data.unitId.value : this.unitId,
      unitTitle: data.unitTitle.present ? data.unitTitle.value : this.unitTitle,
      criterion: data.criterion.present ? data.criterion.value : this.criterion,
      taskTitle: data.taskTitle.present ? data.taskTitle.value : this.taskTitle,
      content: data.content.present ? data.content.value : this.content,
      scoreOutOf8:
          data.scoreOutOf8.present ? data.scoreOutOf8.value : this.scoreOutOf8,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('IbPortfolioEntryRow(')
          ..write('id: $id, ')
          ..write('unitId: $unitId, ')
          ..write('unitTitle: $unitTitle, ')
          ..write('criterion: $criterion, ')
          ..write('taskTitle: $taskTitle, ')
          ..write('content: $content, ')
          ..write('scoreOutOf8: $scoreOutOf8, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, unitId, unitTitle, criterion, taskTitle,
      content, scoreOutOf8, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is IbPortfolioEntryRow &&
          other.id == this.id &&
          other.unitId == this.unitId &&
          other.unitTitle == this.unitTitle &&
          other.criterion == this.criterion &&
          other.taskTitle == this.taskTitle &&
          other.content == this.content &&
          other.scoreOutOf8 == this.scoreOutOf8 &&
          other.createdAt == this.createdAt);
}

class IbPortfolioEntriesCompanion extends UpdateCompanion<IbPortfolioEntryRow> {
  final Value<String> id;
  final Value<String> unitId;
  final Value<String> unitTitle;
  final Value<String> criterion;
  final Value<String> taskTitle;
  final Value<String> content;
  final Value<int> scoreOutOf8;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const IbPortfolioEntriesCompanion({
    this.id = const Value.absent(),
    this.unitId = const Value.absent(),
    this.unitTitle = const Value.absent(),
    this.criterion = const Value.absent(),
    this.taskTitle = const Value.absent(),
    this.content = const Value.absent(),
    this.scoreOutOf8 = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  IbPortfolioEntriesCompanion.insert({
    required String id,
    required String unitId,
    required String unitTitle,
    required String criterion,
    required String taskTitle,
    required String content,
    required int scoreOutOf8,
    required DateTime createdAt,
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        unitId = Value(unitId),
        unitTitle = Value(unitTitle),
        criterion = Value(criterion),
        taskTitle = Value(taskTitle),
        content = Value(content),
        scoreOutOf8 = Value(scoreOutOf8),
        createdAt = Value(createdAt);
  static Insertable<IbPortfolioEntryRow> custom({
    Expression<String>? id,
    Expression<String>? unitId,
    Expression<String>? unitTitle,
    Expression<String>? criterion,
    Expression<String>? taskTitle,
    Expression<String>? content,
    Expression<int>? scoreOutOf8,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (unitId != null) 'unit_id': unitId,
      if (unitTitle != null) 'unit_title': unitTitle,
      if (criterion != null) 'criterion': criterion,
      if (taskTitle != null) 'task_title': taskTitle,
      if (content != null) 'content': content,
      if (scoreOutOf8 != null) 'score_out_of8': scoreOutOf8,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  IbPortfolioEntriesCompanion copyWith(
      {Value<String>? id,
      Value<String>? unitId,
      Value<String>? unitTitle,
      Value<String>? criterion,
      Value<String>? taskTitle,
      Value<String>? content,
      Value<int>? scoreOutOf8,
      Value<DateTime>? createdAt,
      Value<int>? rowid}) {
    return IbPortfolioEntriesCompanion(
      id: id ?? this.id,
      unitId: unitId ?? this.unitId,
      unitTitle: unitTitle ?? this.unitTitle,
      criterion: criterion ?? this.criterion,
      taskTitle: taskTitle ?? this.taskTitle,
      content: content ?? this.content,
      scoreOutOf8: scoreOutOf8 ?? this.scoreOutOf8,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (unitId.present) {
      map['unit_id'] = Variable<String>(unitId.value);
    }
    if (unitTitle.present) {
      map['unit_title'] = Variable<String>(unitTitle.value);
    }
    if (criterion.present) {
      map['criterion'] = Variable<String>(criterion.value);
    }
    if (taskTitle.present) {
      map['task_title'] = Variable<String>(taskTitle.value);
    }
    if (content.present) {
      map['content'] = Variable<String>(content.value);
    }
    if (scoreOutOf8.present) {
      map['score_out_of8'] = Variable<int>(scoreOutOf8.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('IbPortfolioEntriesCompanion(')
          ..write('id: $id, ')
          ..write('unitId: $unitId, ')
          ..write('unitTitle: $unitTitle, ')
          ..write('criterion: $criterion, ')
          ..write('taskTitle: $taskTitle, ')
          ..write('content: $content, ')
          ..write('scoreOutOf8: $scoreOutOf8, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $CachedContentPacksTable extends CachedContentPacks
    with TableInfo<$CachedContentPacksTable, CachedContentPackRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CachedContentPacksTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _assetPathMeta =
      const VerificationMeta('assetPath');
  @override
  late final GeneratedColumn<String> assetPath = GeneratedColumn<String>(
      'asset_path', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _contentHashMeta =
      const VerificationMeta('contentHash');
  @override
  late final GeneratedColumn<String> contentHash = GeneratedColumn<String>(
      'content_hash', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _jsonPayloadMeta =
      const VerificationMeta('jsonPayload');
  @override
  late final GeneratedColumn<String> jsonPayload = GeneratedColumn<String>(
      'json_payload', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _updatedAtMeta =
      const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
      'updated_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns =>
      [assetPath, contentHash, jsonPayload, updatedAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'cached_content_packs';
  @override
  VerificationContext validateIntegrity(
      Insertable<CachedContentPackRow> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('asset_path')) {
      context.handle(_assetPathMeta,
          assetPath.isAcceptableOrUnknown(data['asset_path']!, _assetPathMeta));
    } else if (isInserting) {
      context.missing(_assetPathMeta);
    }
    if (data.containsKey('content_hash')) {
      context.handle(
          _contentHashMeta,
          contentHash.isAcceptableOrUnknown(
              data['content_hash']!, _contentHashMeta));
    } else if (isInserting) {
      context.missing(_contentHashMeta);
    }
    if (data.containsKey('json_payload')) {
      context.handle(
          _jsonPayloadMeta,
          jsonPayload.isAcceptableOrUnknown(
              data['json_payload']!, _jsonPayloadMeta));
    } else if (isInserting) {
      context.missing(_jsonPayloadMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta,
          updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {assetPath};
  @override
  CachedContentPackRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CachedContentPackRow(
      assetPath: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}asset_path'])!,
      contentHash: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}content_hash'])!,
      jsonPayload: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}json_payload'])!,
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}updated_at'])!,
    );
  }

  @override
  $CachedContentPacksTable createAlias(String alias) {
    return $CachedContentPacksTable(attachedDatabase, alias);
  }
}

class CachedContentPackRow extends DataClass
    implements Insertable<CachedContentPackRow> {
  final String assetPath;
  final String contentHash;
  final String jsonPayload;
  final DateTime updatedAt;
  const CachedContentPackRow(
      {required this.assetPath,
      required this.contentHash,
      required this.jsonPayload,
      required this.updatedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['asset_path'] = Variable<String>(assetPath);
    map['content_hash'] = Variable<String>(contentHash);
    map['json_payload'] = Variable<String>(jsonPayload);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  CachedContentPacksCompanion toCompanion(bool nullToAbsent) {
    return CachedContentPacksCompanion(
      assetPath: Value(assetPath),
      contentHash: Value(contentHash),
      jsonPayload: Value(jsonPayload),
      updatedAt: Value(updatedAt),
    );
  }

  factory CachedContentPackRow.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CachedContentPackRow(
      assetPath: serializer.fromJson<String>(json['assetPath']),
      contentHash: serializer.fromJson<String>(json['contentHash']),
      jsonPayload: serializer.fromJson<String>(json['jsonPayload']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'assetPath': serializer.toJson<String>(assetPath),
      'contentHash': serializer.toJson<String>(contentHash),
      'jsonPayload': serializer.toJson<String>(jsonPayload),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  CachedContentPackRow copyWith(
          {String? assetPath,
          String? contentHash,
          String? jsonPayload,
          DateTime? updatedAt}) =>
      CachedContentPackRow(
        assetPath: assetPath ?? this.assetPath,
        contentHash: contentHash ?? this.contentHash,
        jsonPayload: jsonPayload ?? this.jsonPayload,
        updatedAt: updatedAt ?? this.updatedAt,
      );
  CachedContentPackRow copyWithCompanion(CachedContentPacksCompanion data) {
    return CachedContentPackRow(
      assetPath: data.assetPath.present ? data.assetPath.value : this.assetPath,
      contentHash:
          data.contentHash.present ? data.contentHash.value : this.contentHash,
      jsonPayload:
          data.jsonPayload.present ? data.jsonPayload.value : this.jsonPayload,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CachedContentPackRow(')
          ..write('assetPath: $assetPath, ')
          ..write('contentHash: $contentHash, ')
          ..write('jsonPayload: $jsonPayload, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(assetPath, contentHash, jsonPayload, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CachedContentPackRow &&
          other.assetPath == this.assetPath &&
          other.contentHash == this.contentHash &&
          other.jsonPayload == this.jsonPayload &&
          other.updatedAt == this.updatedAt);
}

class CachedContentPacksCompanion
    extends UpdateCompanion<CachedContentPackRow> {
  final Value<String> assetPath;
  final Value<String> contentHash;
  final Value<String> jsonPayload;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const CachedContentPacksCompanion({
    this.assetPath = const Value.absent(),
    this.contentHash = const Value.absent(),
    this.jsonPayload = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CachedContentPacksCompanion.insert({
    required String assetPath,
    required String contentHash,
    required String jsonPayload,
    required DateTime updatedAt,
    this.rowid = const Value.absent(),
  })  : assetPath = Value(assetPath),
        contentHash = Value(contentHash),
        jsonPayload = Value(jsonPayload),
        updatedAt = Value(updatedAt);
  static Insertable<CachedContentPackRow> custom({
    Expression<String>? assetPath,
    Expression<String>? contentHash,
    Expression<String>? jsonPayload,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (assetPath != null) 'asset_path': assetPath,
      if (contentHash != null) 'content_hash': contentHash,
      if (jsonPayload != null) 'json_payload': jsonPayload,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CachedContentPacksCompanion copyWith(
      {Value<String>? assetPath,
      Value<String>? contentHash,
      Value<String>? jsonPayload,
      Value<DateTime>? updatedAt,
      Value<int>? rowid}) {
    return CachedContentPacksCompanion(
      assetPath: assetPath ?? this.assetPath,
      contentHash: contentHash ?? this.contentHash,
      jsonPayload: jsonPayload ?? this.jsonPayload,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (assetPath.present) {
      map['asset_path'] = Variable<String>(assetPath.value);
    }
    if (contentHash.present) {
      map['content_hash'] = Variable<String>(contentHash.value);
    }
    if (jsonPayload.present) {
      map['json_payload'] = Variable<String>(jsonPayload.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CachedContentPacksCompanion(')
          ..write('assetPath: $assetPath, ')
          ..write('contentHash: $contentHash, ')
          ..write('jsonPayload: $jsonPayload, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $WritingDraftsTable extends WritingDrafts
    with TableInfo<$WritingDraftsTable, WritingDraftRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $WritingDraftsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _modeMeta = const VerificationMeta('mode');
  @override
  late final GeneratedColumn<String> mode = GeneratedColumn<String>(
      'mode', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
      'title', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _contentMeta =
      const VerificationMeta('content');
  @override
  late final GeneratedColumn<String> content = GeneratedColumn<String>(
      'content', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _wordCountMeta =
      const VerificationMeta('wordCount');
  @override
  late final GeneratedColumn<int> wordCount = GeneratedColumn<int>(
      'word_count', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _updatedAtMeta =
      const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
      'updated_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns =>
      [id, mode, title, content, wordCount, updatedAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'writing_drafts';
  @override
  VerificationContext validateIntegrity(Insertable<WritingDraftRow> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('mode')) {
      context.handle(
          _modeMeta, mode.isAcceptableOrUnknown(data['mode']!, _modeMeta));
    } else if (isInserting) {
      context.missing(_modeMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
          _titleMeta, title.isAcceptableOrUnknown(data['title']!, _titleMeta));
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('content')) {
      context.handle(_contentMeta,
          content.isAcceptableOrUnknown(data['content']!, _contentMeta));
    } else if (isInserting) {
      context.missing(_contentMeta);
    }
    if (data.containsKey('word_count')) {
      context.handle(_wordCountMeta,
          wordCount.isAcceptableOrUnknown(data['word_count']!, _wordCountMeta));
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta,
          updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  WritingDraftRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return WritingDraftRow(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      mode: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}mode'])!,
      title: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}title'])!,
      content: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}content'])!,
      wordCount: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}word_count'])!,
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}updated_at'])!,
    );
  }

  @override
  $WritingDraftsTable createAlias(String alias) {
    return $WritingDraftsTable(attachedDatabase, alias);
  }
}

class WritingDraftRow extends DataClass implements Insertable<WritingDraftRow> {
  final String id;
  final String mode;
  final String title;
  final String content;
  final int wordCount;
  final DateTime updatedAt;
  const WritingDraftRow(
      {required this.id,
      required this.mode,
      required this.title,
      required this.content,
      required this.wordCount,
      required this.updatedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['mode'] = Variable<String>(mode);
    map['title'] = Variable<String>(title);
    map['content'] = Variable<String>(content);
    map['word_count'] = Variable<int>(wordCount);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  WritingDraftsCompanion toCompanion(bool nullToAbsent) {
    return WritingDraftsCompanion(
      id: Value(id),
      mode: Value(mode),
      title: Value(title),
      content: Value(content),
      wordCount: Value(wordCount),
      updatedAt: Value(updatedAt),
    );
  }

  factory WritingDraftRow.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return WritingDraftRow(
      id: serializer.fromJson<String>(json['id']),
      mode: serializer.fromJson<String>(json['mode']),
      title: serializer.fromJson<String>(json['title']),
      content: serializer.fromJson<String>(json['content']),
      wordCount: serializer.fromJson<int>(json['wordCount']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'mode': serializer.toJson<String>(mode),
      'title': serializer.toJson<String>(title),
      'content': serializer.toJson<String>(content),
      'wordCount': serializer.toJson<int>(wordCount),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  WritingDraftRow copyWith(
          {String? id,
          String? mode,
          String? title,
          String? content,
          int? wordCount,
          DateTime? updatedAt}) =>
      WritingDraftRow(
        id: id ?? this.id,
        mode: mode ?? this.mode,
        title: title ?? this.title,
        content: content ?? this.content,
        wordCount: wordCount ?? this.wordCount,
        updatedAt: updatedAt ?? this.updatedAt,
      );
  WritingDraftRow copyWithCompanion(WritingDraftsCompanion data) {
    return WritingDraftRow(
      id: data.id.present ? data.id.value : this.id,
      mode: data.mode.present ? data.mode.value : this.mode,
      title: data.title.present ? data.title.value : this.title,
      content: data.content.present ? data.content.value : this.content,
      wordCount: data.wordCount.present ? data.wordCount.value : this.wordCount,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('WritingDraftRow(')
          ..write('id: $id, ')
          ..write('mode: $mode, ')
          ..write('title: $title, ')
          ..write('content: $content, ')
          ..write('wordCount: $wordCount, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, mode, title, content, wordCount, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is WritingDraftRow &&
          other.id == this.id &&
          other.mode == this.mode &&
          other.title == this.title &&
          other.content == this.content &&
          other.wordCount == this.wordCount &&
          other.updatedAt == this.updatedAt);
}

class WritingDraftsCompanion extends UpdateCompanion<WritingDraftRow> {
  final Value<String> id;
  final Value<String> mode;
  final Value<String> title;
  final Value<String> content;
  final Value<int> wordCount;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const WritingDraftsCompanion({
    this.id = const Value.absent(),
    this.mode = const Value.absent(),
    this.title = const Value.absent(),
    this.content = const Value.absent(),
    this.wordCount = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  WritingDraftsCompanion.insert({
    required String id,
    required String mode,
    required String title,
    required String content,
    this.wordCount = const Value.absent(),
    required DateTime updatedAt,
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        mode = Value(mode),
        title = Value(title),
        content = Value(content),
        updatedAt = Value(updatedAt);
  static Insertable<WritingDraftRow> custom({
    Expression<String>? id,
    Expression<String>? mode,
    Expression<String>? title,
    Expression<String>? content,
    Expression<int>? wordCount,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (mode != null) 'mode': mode,
      if (title != null) 'title': title,
      if (content != null) 'content': content,
      if (wordCount != null) 'word_count': wordCount,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  WritingDraftsCompanion copyWith(
      {Value<String>? id,
      Value<String>? mode,
      Value<String>? title,
      Value<String>? content,
      Value<int>? wordCount,
      Value<DateTime>? updatedAt,
      Value<int>? rowid}) {
    return WritingDraftsCompanion(
      id: id ?? this.id,
      mode: mode ?? this.mode,
      title: title ?? this.title,
      content: content ?? this.content,
      wordCount: wordCount ?? this.wordCount,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (mode.present) {
      map['mode'] = Variable<String>(mode.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (content.present) {
      map['content'] = Variable<String>(content.value);
    }
    if (wordCount.present) {
      map['word_count'] = Variable<int>(wordCount.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('WritingDraftsCompanion(')
          ..write('id: $id, ')
          ..write('mode: $mode, ')
          ..write('title: $title, ')
          ..write('content: $content, ')
          ..write('wordCount: $wordCount, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $OgeGrammarTasksTable ogeGrammarTasks =
      $OgeGrammarTasksTable(this);
  late final $OgeWordFormationTasksTable ogeWordFormationTasks =
      $OgeWordFormationTasksTable(this);
  late final $IbInquiryUnitsTable ibInquiryUnits = $IbInquiryUnitsTable(this);
  late final $SrsCardsTable srsCards = $SrsCardsTable(this);
  late final $StudyGoalsTable studyGoals = $StudyGoalsTable(this);
  late final $UserProgressTableTable userProgressTable =
      $UserProgressTableTable(this);
  late final $UserBadgesTable userBadges = $UserBadgesTable(this);
  late final $ExamAttemptsTable examAttempts = $ExamAttemptsTable(this);
  late final $MascotProfilesTable mascotProfiles = $MascotProfilesTable(this);
  late final $DailyActivityStatsTable dailyActivityStats =
      $DailyActivityStatsTable(this);
  late final $DailyQuestsTable dailyQuests = $DailyQuestsTable(this);
  late final $StudyMistakesTable studyMistakes = $StudyMistakesTable(this);
  late final $IbPortfolioEntriesTable ibPortfolioEntries =
      $IbPortfolioEntriesTable(this);
  late final $CachedContentPacksTable cachedContentPacks =
      $CachedContentPacksTable(this);
  late final $WritingDraftsTable writingDrafts = $WritingDraftsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
        ogeGrammarTasks,
        ogeWordFormationTasks,
        ibInquiryUnits,
        srsCards,
        studyGoals,
        userProgressTable,
        userBadges,
        examAttempts,
        mascotProfiles,
        dailyActivityStats,
        dailyQuests,
        studyMistakes,
        ibPortfolioEntries,
        cachedContentPacks,
        writingDrafts
      ];
}

typedef $$OgeGrammarTasksTableCreateCompanionBuilder = OgeGrammarTasksCompanion
    Function({
  required String id,
  required String baseWord,
  required String sentenceBefore,
  required String sentenceAfter,
  required String correctAnswer,
  required String acceptableAnswersJson,
  required String ruleCategory,
  required String ruleExplanation,
  Value<String> cefrLevel,
  Value<bool> isCompleted,
  Value<int> rowid,
});
typedef $$OgeGrammarTasksTableUpdateCompanionBuilder = OgeGrammarTasksCompanion
    Function({
  Value<String> id,
  Value<String> baseWord,
  Value<String> sentenceBefore,
  Value<String> sentenceAfter,
  Value<String> correctAnswer,
  Value<String> acceptableAnswersJson,
  Value<String> ruleCategory,
  Value<String> ruleExplanation,
  Value<String> cefrLevel,
  Value<bool> isCompleted,
  Value<int> rowid,
});

class $$OgeGrammarTasksTableFilterComposer
    extends Composer<_$AppDatabase, $OgeGrammarTasksTable> {
  $$OgeGrammarTasksTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get baseWord => $composableBuilder(
      column: $table.baseWord, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get sentenceBefore => $composableBuilder(
      column: $table.sentenceBefore,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get sentenceAfter => $composableBuilder(
      column: $table.sentenceAfter, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get correctAnswer => $composableBuilder(
      column: $table.correctAnswer, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get acceptableAnswersJson => $composableBuilder(
      column: $table.acceptableAnswersJson,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get ruleCategory => $composableBuilder(
      column: $table.ruleCategory, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get ruleExplanation => $composableBuilder(
      column: $table.ruleExplanation,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get cefrLevel => $composableBuilder(
      column: $table.cefrLevel, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isCompleted => $composableBuilder(
      column: $table.isCompleted, builder: (column) => ColumnFilters(column));
}

class $$OgeGrammarTasksTableOrderingComposer
    extends Composer<_$AppDatabase, $OgeGrammarTasksTable> {
  $$OgeGrammarTasksTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get baseWord => $composableBuilder(
      column: $table.baseWord, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get sentenceBefore => $composableBuilder(
      column: $table.sentenceBefore,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get sentenceAfter => $composableBuilder(
      column: $table.sentenceAfter,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get correctAnswer => $composableBuilder(
      column: $table.correctAnswer,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get acceptableAnswersJson => $composableBuilder(
      column: $table.acceptableAnswersJson,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get ruleCategory => $composableBuilder(
      column: $table.ruleCategory,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get ruleExplanation => $composableBuilder(
      column: $table.ruleExplanation,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get cefrLevel => $composableBuilder(
      column: $table.cefrLevel, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isCompleted => $composableBuilder(
      column: $table.isCompleted, builder: (column) => ColumnOrderings(column));
}

class $$OgeGrammarTasksTableAnnotationComposer
    extends Composer<_$AppDatabase, $OgeGrammarTasksTable> {
  $$OgeGrammarTasksTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get baseWord =>
      $composableBuilder(column: $table.baseWord, builder: (column) => column);

  GeneratedColumn<String> get sentenceBefore => $composableBuilder(
      column: $table.sentenceBefore, builder: (column) => column);

  GeneratedColumn<String> get sentenceAfter => $composableBuilder(
      column: $table.sentenceAfter, builder: (column) => column);

  GeneratedColumn<String> get correctAnswer => $composableBuilder(
      column: $table.correctAnswer, builder: (column) => column);

  GeneratedColumn<String> get acceptableAnswersJson => $composableBuilder(
      column: $table.acceptableAnswersJson, builder: (column) => column);

  GeneratedColumn<String> get ruleCategory => $composableBuilder(
      column: $table.ruleCategory, builder: (column) => column);

  GeneratedColumn<String> get ruleExplanation => $composableBuilder(
      column: $table.ruleExplanation, builder: (column) => column);

  GeneratedColumn<String> get cefrLevel =>
      $composableBuilder(column: $table.cefrLevel, builder: (column) => column);

  GeneratedColumn<bool> get isCompleted => $composableBuilder(
      column: $table.isCompleted, builder: (column) => column);
}

class $$OgeGrammarTasksTableTableManager extends RootTableManager<
    _$AppDatabase,
    $OgeGrammarTasksTable,
    OgeGrammarTaskRow,
    $$OgeGrammarTasksTableFilterComposer,
    $$OgeGrammarTasksTableOrderingComposer,
    $$OgeGrammarTasksTableAnnotationComposer,
    $$OgeGrammarTasksTableCreateCompanionBuilder,
    $$OgeGrammarTasksTableUpdateCompanionBuilder,
    (
      OgeGrammarTaskRow,
      BaseReferences<_$AppDatabase, $OgeGrammarTasksTable, OgeGrammarTaskRow>
    ),
    OgeGrammarTaskRow,
    PrefetchHooks Function()> {
  $$OgeGrammarTasksTableTableManager(
      _$AppDatabase db, $OgeGrammarTasksTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$OgeGrammarTasksTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$OgeGrammarTasksTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$OgeGrammarTasksTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> baseWord = const Value.absent(),
            Value<String> sentenceBefore = const Value.absent(),
            Value<String> sentenceAfter = const Value.absent(),
            Value<String> correctAnswer = const Value.absent(),
            Value<String> acceptableAnswersJson = const Value.absent(),
            Value<String> ruleCategory = const Value.absent(),
            Value<String> ruleExplanation = const Value.absent(),
            Value<String> cefrLevel = const Value.absent(),
            Value<bool> isCompleted = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              OgeGrammarTasksCompanion(
            id: id,
            baseWord: baseWord,
            sentenceBefore: sentenceBefore,
            sentenceAfter: sentenceAfter,
            correctAnswer: correctAnswer,
            acceptableAnswersJson: acceptableAnswersJson,
            ruleCategory: ruleCategory,
            ruleExplanation: ruleExplanation,
            cefrLevel: cefrLevel,
            isCompleted: isCompleted,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String baseWord,
            required String sentenceBefore,
            required String sentenceAfter,
            required String correctAnswer,
            required String acceptableAnswersJson,
            required String ruleCategory,
            required String ruleExplanation,
            Value<String> cefrLevel = const Value.absent(),
            Value<bool> isCompleted = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              OgeGrammarTasksCompanion.insert(
            id: id,
            baseWord: baseWord,
            sentenceBefore: sentenceBefore,
            sentenceAfter: sentenceAfter,
            correctAnswer: correctAnswer,
            acceptableAnswersJson: acceptableAnswersJson,
            ruleCategory: ruleCategory,
            ruleExplanation: ruleExplanation,
            cefrLevel: cefrLevel,
            isCompleted: isCompleted,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable<$OgeGrammarTasksTable, OgeGrammarTaskRow>(
                        table),
                    BaseReferences<_$AppDatabase, $OgeGrammarTasksTable,
                        OgeGrammarTaskRow>(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$OgeGrammarTasksTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $OgeGrammarTasksTable,
    OgeGrammarTaskRow,
    $$OgeGrammarTasksTableFilterComposer,
    $$OgeGrammarTasksTableOrderingComposer,
    $$OgeGrammarTasksTableAnnotationComposer,
    $$OgeGrammarTasksTableCreateCompanionBuilder,
    $$OgeGrammarTasksTableUpdateCompanionBuilder,
    (
      OgeGrammarTaskRow,
      BaseReferences<_$AppDatabase, $OgeGrammarTasksTable, OgeGrammarTaskRow>
    ),
    OgeGrammarTaskRow,
    PrefetchHooks Function()>;
typedef $$OgeWordFormationTasksTableCreateCompanionBuilder
    = OgeWordFormationTasksCompanion Function({
  required String id,
  required String baseWord,
  required String sentenceBefore,
  required String sentenceAfter,
  required String correctAnswer,
  required String acceptableAnswersJson,
  required String partOfSpeech,
  required String affix,
  required String explanation,
  Value<String> cefrLevel,
  Value<bool> isCompleted,
  Value<int> rowid,
});
typedef $$OgeWordFormationTasksTableUpdateCompanionBuilder
    = OgeWordFormationTasksCompanion Function({
  Value<String> id,
  Value<String> baseWord,
  Value<String> sentenceBefore,
  Value<String> sentenceAfter,
  Value<String> correctAnswer,
  Value<String> acceptableAnswersJson,
  Value<String> partOfSpeech,
  Value<String> affix,
  Value<String> explanation,
  Value<String> cefrLevel,
  Value<bool> isCompleted,
  Value<int> rowid,
});

class $$OgeWordFormationTasksTableFilterComposer
    extends Composer<_$AppDatabase, $OgeWordFormationTasksTable> {
  $$OgeWordFormationTasksTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get baseWord => $composableBuilder(
      column: $table.baseWord, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get sentenceBefore => $composableBuilder(
      column: $table.sentenceBefore,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get sentenceAfter => $composableBuilder(
      column: $table.sentenceAfter, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get correctAnswer => $composableBuilder(
      column: $table.correctAnswer, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get acceptableAnswersJson => $composableBuilder(
      column: $table.acceptableAnswersJson,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get partOfSpeech => $composableBuilder(
      column: $table.partOfSpeech, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get affix => $composableBuilder(
      column: $table.affix, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get explanation => $composableBuilder(
      column: $table.explanation, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get cefrLevel => $composableBuilder(
      column: $table.cefrLevel, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isCompleted => $composableBuilder(
      column: $table.isCompleted, builder: (column) => ColumnFilters(column));
}

class $$OgeWordFormationTasksTableOrderingComposer
    extends Composer<_$AppDatabase, $OgeWordFormationTasksTable> {
  $$OgeWordFormationTasksTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get baseWord => $composableBuilder(
      column: $table.baseWord, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get sentenceBefore => $composableBuilder(
      column: $table.sentenceBefore,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get sentenceAfter => $composableBuilder(
      column: $table.sentenceAfter,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get correctAnswer => $composableBuilder(
      column: $table.correctAnswer,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get acceptableAnswersJson => $composableBuilder(
      column: $table.acceptableAnswersJson,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get partOfSpeech => $composableBuilder(
      column: $table.partOfSpeech,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get affix => $composableBuilder(
      column: $table.affix, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get explanation => $composableBuilder(
      column: $table.explanation, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get cefrLevel => $composableBuilder(
      column: $table.cefrLevel, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isCompleted => $composableBuilder(
      column: $table.isCompleted, builder: (column) => ColumnOrderings(column));
}

class $$OgeWordFormationTasksTableAnnotationComposer
    extends Composer<_$AppDatabase, $OgeWordFormationTasksTable> {
  $$OgeWordFormationTasksTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get baseWord =>
      $composableBuilder(column: $table.baseWord, builder: (column) => column);

  GeneratedColumn<String> get sentenceBefore => $composableBuilder(
      column: $table.sentenceBefore, builder: (column) => column);

  GeneratedColumn<String> get sentenceAfter => $composableBuilder(
      column: $table.sentenceAfter, builder: (column) => column);

  GeneratedColumn<String> get correctAnswer => $composableBuilder(
      column: $table.correctAnswer, builder: (column) => column);

  GeneratedColumn<String> get acceptableAnswersJson => $composableBuilder(
      column: $table.acceptableAnswersJson, builder: (column) => column);

  GeneratedColumn<String> get partOfSpeech => $composableBuilder(
      column: $table.partOfSpeech, builder: (column) => column);

  GeneratedColumn<String> get affix =>
      $composableBuilder(column: $table.affix, builder: (column) => column);

  GeneratedColumn<String> get explanation => $composableBuilder(
      column: $table.explanation, builder: (column) => column);

  GeneratedColumn<String> get cefrLevel =>
      $composableBuilder(column: $table.cefrLevel, builder: (column) => column);

  GeneratedColumn<bool> get isCompleted => $composableBuilder(
      column: $table.isCompleted, builder: (column) => column);
}

class $$OgeWordFormationTasksTableTableManager extends RootTableManager<
    _$AppDatabase,
    $OgeWordFormationTasksTable,
    OgeWordFormationTaskRow,
    $$OgeWordFormationTasksTableFilterComposer,
    $$OgeWordFormationTasksTableOrderingComposer,
    $$OgeWordFormationTasksTableAnnotationComposer,
    $$OgeWordFormationTasksTableCreateCompanionBuilder,
    $$OgeWordFormationTasksTableUpdateCompanionBuilder,
    (
      OgeWordFormationTaskRow,
      BaseReferences<_$AppDatabase, $OgeWordFormationTasksTable,
          OgeWordFormationTaskRow>
    ),
    OgeWordFormationTaskRow,
    PrefetchHooks Function()> {
  $$OgeWordFormationTasksTableTableManager(
      _$AppDatabase db, $OgeWordFormationTasksTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$OgeWordFormationTasksTableFilterComposer(
                  $db: db, $table: table),
          createOrderingComposer: () =>
              $$OgeWordFormationTasksTableOrderingComposer(
                  $db: db, $table: table),
          createComputedFieldComposer: () =>
              $$OgeWordFormationTasksTableAnnotationComposer(
                  $db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> baseWord = const Value.absent(),
            Value<String> sentenceBefore = const Value.absent(),
            Value<String> sentenceAfter = const Value.absent(),
            Value<String> correctAnswer = const Value.absent(),
            Value<String> acceptableAnswersJson = const Value.absent(),
            Value<String> partOfSpeech = const Value.absent(),
            Value<String> affix = const Value.absent(),
            Value<String> explanation = const Value.absent(),
            Value<String> cefrLevel = const Value.absent(),
            Value<bool> isCompleted = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              OgeWordFormationTasksCompanion(
            id: id,
            baseWord: baseWord,
            sentenceBefore: sentenceBefore,
            sentenceAfter: sentenceAfter,
            correctAnswer: correctAnswer,
            acceptableAnswersJson: acceptableAnswersJson,
            partOfSpeech: partOfSpeech,
            affix: affix,
            explanation: explanation,
            cefrLevel: cefrLevel,
            isCompleted: isCompleted,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String baseWord,
            required String sentenceBefore,
            required String sentenceAfter,
            required String correctAnswer,
            required String acceptableAnswersJson,
            required String partOfSpeech,
            required String affix,
            required String explanation,
            Value<String> cefrLevel = const Value.absent(),
            Value<bool> isCompleted = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              OgeWordFormationTasksCompanion.insert(
            id: id,
            baseWord: baseWord,
            sentenceBefore: sentenceBefore,
            sentenceAfter: sentenceAfter,
            correctAnswer: correctAnswer,
            acceptableAnswersJson: acceptableAnswersJson,
            partOfSpeech: partOfSpeech,
            affix: affix,
            explanation: explanation,
            cefrLevel: cefrLevel,
            isCompleted: isCompleted,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable<$OgeWordFormationTasksTable,
                        OgeWordFormationTaskRow>(table),
                    BaseReferences<_$AppDatabase, $OgeWordFormationTasksTable,
                        OgeWordFormationTaskRow>(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$OgeWordFormationTasksTableProcessedTableManager
    = ProcessedTableManager<
        _$AppDatabase,
        $OgeWordFormationTasksTable,
        OgeWordFormationTaskRow,
        $$OgeWordFormationTasksTableFilterComposer,
        $$OgeWordFormationTasksTableOrderingComposer,
        $$OgeWordFormationTasksTableAnnotationComposer,
        $$OgeWordFormationTasksTableCreateCompanionBuilder,
        $$OgeWordFormationTasksTableUpdateCompanionBuilder,
        (
          OgeWordFormationTaskRow,
          BaseReferences<_$AppDatabase, $OgeWordFormationTasksTable,
              OgeWordFormationTaskRow>
        ),
        OgeWordFormationTaskRow,
        PrefetchHooks Function()>;
typedef $$IbInquiryUnitsTableCreateCompanionBuilder = IbInquiryUnitsCompanion
    Function({
  required String id,
  required String title,
  required String phase,
  required String globalContext,
  required String keyConcept,
  required String relatedConceptsJson,
  required String statementOfInquiry,
  required String inquiryQuestionsJson,
  required String criteriaTasksJson,
  Value<int> completedTasksCount,
  Value<int> rowid,
});
typedef $$IbInquiryUnitsTableUpdateCompanionBuilder = IbInquiryUnitsCompanion
    Function({
  Value<String> id,
  Value<String> title,
  Value<String> phase,
  Value<String> globalContext,
  Value<String> keyConcept,
  Value<String> relatedConceptsJson,
  Value<String> statementOfInquiry,
  Value<String> inquiryQuestionsJson,
  Value<String> criteriaTasksJson,
  Value<int> completedTasksCount,
  Value<int> rowid,
});

class $$IbInquiryUnitsTableFilterComposer
    extends Composer<_$AppDatabase, $IbInquiryUnitsTable> {
  $$IbInquiryUnitsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get title => $composableBuilder(
      column: $table.title, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get phase => $composableBuilder(
      column: $table.phase, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get globalContext => $composableBuilder(
      column: $table.globalContext, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get keyConcept => $composableBuilder(
      column: $table.keyConcept, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get relatedConceptsJson => $composableBuilder(
      column: $table.relatedConceptsJson,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get statementOfInquiry => $composableBuilder(
      column: $table.statementOfInquiry,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get inquiryQuestionsJson => $composableBuilder(
      column: $table.inquiryQuestionsJson,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get criteriaTasksJson => $composableBuilder(
      column: $table.criteriaTasksJson,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get completedTasksCount => $composableBuilder(
      column: $table.completedTasksCount,
      builder: (column) => ColumnFilters(column));
}

class $$IbInquiryUnitsTableOrderingComposer
    extends Composer<_$AppDatabase, $IbInquiryUnitsTable> {
  $$IbInquiryUnitsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get title => $composableBuilder(
      column: $table.title, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get phase => $composableBuilder(
      column: $table.phase, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get globalContext => $composableBuilder(
      column: $table.globalContext,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get keyConcept => $composableBuilder(
      column: $table.keyConcept, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get relatedConceptsJson => $composableBuilder(
      column: $table.relatedConceptsJson,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get statementOfInquiry => $composableBuilder(
      column: $table.statementOfInquiry,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get inquiryQuestionsJson => $composableBuilder(
      column: $table.inquiryQuestionsJson,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get criteriaTasksJson => $composableBuilder(
      column: $table.criteriaTasksJson,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get completedTasksCount => $composableBuilder(
      column: $table.completedTasksCount,
      builder: (column) => ColumnOrderings(column));
}

class $$IbInquiryUnitsTableAnnotationComposer
    extends Composer<_$AppDatabase, $IbInquiryUnitsTable> {
  $$IbInquiryUnitsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get phase =>
      $composableBuilder(column: $table.phase, builder: (column) => column);

  GeneratedColumn<String> get globalContext => $composableBuilder(
      column: $table.globalContext, builder: (column) => column);

  GeneratedColumn<String> get keyConcept => $composableBuilder(
      column: $table.keyConcept, builder: (column) => column);

  GeneratedColumn<String> get relatedConceptsJson => $composableBuilder(
      column: $table.relatedConceptsJson, builder: (column) => column);

  GeneratedColumn<String> get statementOfInquiry => $composableBuilder(
      column: $table.statementOfInquiry, builder: (column) => column);

  GeneratedColumn<String> get inquiryQuestionsJson => $composableBuilder(
      column: $table.inquiryQuestionsJson, builder: (column) => column);

  GeneratedColumn<String> get criteriaTasksJson => $composableBuilder(
      column: $table.criteriaTasksJson, builder: (column) => column);

  GeneratedColumn<int> get completedTasksCount => $composableBuilder(
      column: $table.completedTasksCount, builder: (column) => column);
}

class $$IbInquiryUnitsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $IbInquiryUnitsTable,
    IbInquiryUnitRow,
    $$IbInquiryUnitsTableFilterComposer,
    $$IbInquiryUnitsTableOrderingComposer,
    $$IbInquiryUnitsTableAnnotationComposer,
    $$IbInquiryUnitsTableCreateCompanionBuilder,
    $$IbInquiryUnitsTableUpdateCompanionBuilder,
    (
      IbInquiryUnitRow,
      BaseReferences<_$AppDatabase, $IbInquiryUnitsTable, IbInquiryUnitRow>
    ),
    IbInquiryUnitRow,
    PrefetchHooks Function()> {
  $$IbInquiryUnitsTableTableManager(
      _$AppDatabase db, $IbInquiryUnitsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$IbInquiryUnitsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$IbInquiryUnitsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$IbInquiryUnitsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> title = const Value.absent(),
            Value<String> phase = const Value.absent(),
            Value<String> globalContext = const Value.absent(),
            Value<String> keyConcept = const Value.absent(),
            Value<String> relatedConceptsJson = const Value.absent(),
            Value<String> statementOfInquiry = const Value.absent(),
            Value<String> inquiryQuestionsJson = const Value.absent(),
            Value<String> criteriaTasksJson = const Value.absent(),
            Value<int> completedTasksCount = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              IbInquiryUnitsCompanion(
            id: id,
            title: title,
            phase: phase,
            globalContext: globalContext,
            keyConcept: keyConcept,
            relatedConceptsJson: relatedConceptsJson,
            statementOfInquiry: statementOfInquiry,
            inquiryQuestionsJson: inquiryQuestionsJson,
            criteriaTasksJson: criteriaTasksJson,
            completedTasksCount: completedTasksCount,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String title,
            required String phase,
            required String globalContext,
            required String keyConcept,
            required String relatedConceptsJson,
            required String statementOfInquiry,
            required String inquiryQuestionsJson,
            required String criteriaTasksJson,
            Value<int> completedTasksCount = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              IbInquiryUnitsCompanion.insert(
            id: id,
            title: title,
            phase: phase,
            globalContext: globalContext,
            keyConcept: keyConcept,
            relatedConceptsJson: relatedConceptsJson,
            statementOfInquiry: statementOfInquiry,
            inquiryQuestionsJson: inquiryQuestionsJson,
            criteriaTasksJson: criteriaTasksJson,
            completedTasksCount: completedTasksCount,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable<$IbInquiryUnitsTable, IbInquiryUnitRow>(table),
                    BaseReferences<_$AppDatabase, $IbInquiryUnitsTable,
                        IbInquiryUnitRow>(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$IbInquiryUnitsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $IbInquiryUnitsTable,
    IbInquiryUnitRow,
    $$IbInquiryUnitsTableFilterComposer,
    $$IbInquiryUnitsTableOrderingComposer,
    $$IbInquiryUnitsTableAnnotationComposer,
    $$IbInquiryUnitsTableCreateCompanionBuilder,
    $$IbInquiryUnitsTableUpdateCompanionBuilder,
    (
      IbInquiryUnitRow,
      BaseReferences<_$AppDatabase, $IbInquiryUnitsTable, IbInquiryUnitRow>
    ),
    IbInquiryUnitRow,
    PrefetchHooks Function()>;
typedef $$SrsCardsTableCreateCompanionBuilder = SrsCardsCompanion Function({
  required String id,
  required String frontEnglish,
  required String backRussian,
  Value<String?> transcriptionIpa,
  Value<String> level,
  Value<String> category,
  Value<String?> exampleSentence,
  Value<String?> exampleTranslation,
  Value<String> fsrsState,
  Value<double> stability,
  Value<double> difficulty,
  Value<int> reps,
  Value<int> lapses,
  required DateTime dueAt,
  Value<DateTime?> lastReviewedAt,
  Value<int> rowid,
});
typedef $$SrsCardsTableUpdateCompanionBuilder = SrsCardsCompanion Function({
  Value<String> id,
  Value<String> frontEnglish,
  Value<String> backRussian,
  Value<String?> transcriptionIpa,
  Value<String> level,
  Value<String> category,
  Value<String?> exampleSentence,
  Value<String?> exampleTranslation,
  Value<String> fsrsState,
  Value<double> stability,
  Value<double> difficulty,
  Value<int> reps,
  Value<int> lapses,
  Value<DateTime> dueAt,
  Value<DateTime?> lastReviewedAt,
  Value<int> rowid,
});

class $$SrsCardsTableFilterComposer
    extends Composer<_$AppDatabase, $SrsCardsTable> {
  $$SrsCardsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get frontEnglish => $composableBuilder(
      column: $table.frontEnglish, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get backRussian => $composableBuilder(
      column: $table.backRussian, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get transcriptionIpa => $composableBuilder(
      column: $table.transcriptionIpa,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get level => $composableBuilder(
      column: $table.level, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get category => $composableBuilder(
      column: $table.category, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get exampleSentence => $composableBuilder(
      column: $table.exampleSentence,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get exampleTranslation => $composableBuilder(
      column: $table.exampleTranslation,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get fsrsState => $composableBuilder(
      column: $table.fsrsState, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get stability => $composableBuilder(
      column: $table.stability, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get difficulty => $composableBuilder(
      column: $table.difficulty, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get reps => $composableBuilder(
      column: $table.reps, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get lapses => $composableBuilder(
      column: $table.lapses, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get dueAt => $composableBuilder(
      column: $table.dueAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get lastReviewedAt => $composableBuilder(
      column: $table.lastReviewedAt,
      builder: (column) => ColumnFilters(column));
}

class $$SrsCardsTableOrderingComposer
    extends Composer<_$AppDatabase, $SrsCardsTable> {
  $$SrsCardsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get frontEnglish => $composableBuilder(
      column: $table.frontEnglish,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get backRussian => $composableBuilder(
      column: $table.backRussian, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get transcriptionIpa => $composableBuilder(
      column: $table.transcriptionIpa,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get level => $composableBuilder(
      column: $table.level, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get category => $composableBuilder(
      column: $table.category, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get exampleSentence => $composableBuilder(
      column: $table.exampleSentence,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get exampleTranslation => $composableBuilder(
      column: $table.exampleTranslation,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get fsrsState => $composableBuilder(
      column: $table.fsrsState, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get stability => $composableBuilder(
      column: $table.stability, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get difficulty => $composableBuilder(
      column: $table.difficulty, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get reps => $composableBuilder(
      column: $table.reps, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get lapses => $composableBuilder(
      column: $table.lapses, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get dueAt => $composableBuilder(
      column: $table.dueAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get lastReviewedAt => $composableBuilder(
      column: $table.lastReviewedAt,
      builder: (column) => ColumnOrderings(column));
}

class $$SrsCardsTableAnnotationComposer
    extends Composer<_$AppDatabase, $SrsCardsTable> {
  $$SrsCardsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get frontEnglish => $composableBuilder(
      column: $table.frontEnglish, builder: (column) => column);

  GeneratedColumn<String> get backRussian => $composableBuilder(
      column: $table.backRussian, builder: (column) => column);

  GeneratedColumn<String> get transcriptionIpa => $composableBuilder(
      column: $table.transcriptionIpa, builder: (column) => column);

  GeneratedColumn<String> get level =>
      $composableBuilder(column: $table.level, builder: (column) => column);

  GeneratedColumn<String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<String> get exampleSentence => $composableBuilder(
      column: $table.exampleSentence, builder: (column) => column);

  GeneratedColumn<String> get exampleTranslation => $composableBuilder(
      column: $table.exampleTranslation, builder: (column) => column);

  GeneratedColumn<String> get fsrsState =>
      $composableBuilder(column: $table.fsrsState, builder: (column) => column);

  GeneratedColumn<double> get stability =>
      $composableBuilder(column: $table.stability, builder: (column) => column);

  GeneratedColumn<double> get difficulty => $composableBuilder(
      column: $table.difficulty, builder: (column) => column);

  GeneratedColumn<int> get reps =>
      $composableBuilder(column: $table.reps, builder: (column) => column);

  GeneratedColumn<int> get lapses =>
      $composableBuilder(column: $table.lapses, builder: (column) => column);

  GeneratedColumn<DateTime> get dueAt =>
      $composableBuilder(column: $table.dueAt, builder: (column) => column);

  GeneratedColumn<DateTime> get lastReviewedAt => $composableBuilder(
      column: $table.lastReviewedAt, builder: (column) => column);
}

class $$SrsCardsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $SrsCardsTable,
    SrsCardRow,
    $$SrsCardsTableFilterComposer,
    $$SrsCardsTableOrderingComposer,
    $$SrsCardsTableAnnotationComposer,
    $$SrsCardsTableCreateCompanionBuilder,
    $$SrsCardsTableUpdateCompanionBuilder,
    (SrsCardRow, BaseReferences<_$AppDatabase, $SrsCardsTable, SrsCardRow>),
    SrsCardRow,
    PrefetchHooks Function()> {
  $$SrsCardsTableTableManager(_$AppDatabase db, $SrsCardsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SrsCardsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SrsCardsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SrsCardsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> frontEnglish = const Value.absent(),
            Value<String> backRussian = const Value.absent(),
            Value<String?> transcriptionIpa = const Value.absent(),
            Value<String> level = const Value.absent(),
            Value<String> category = const Value.absent(),
            Value<String?> exampleSentence = const Value.absent(),
            Value<String?> exampleTranslation = const Value.absent(),
            Value<String> fsrsState = const Value.absent(),
            Value<double> stability = const Value.absent(),
            Value<double> difficulty = const Value.absent(),
            Value<int> reps = const Value.absent(),
            Value<int> lapses = const Value.absent(),
            Value<DateTime> dueAt = const Value.absent(),
            Value<DateTime?> lastReviewedAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              SrsCardsCompanion(
            id: id,
            frontEnglish: frontEnglish,
            backRussian: backRussian,
            transcriptionIpa: transcriptionIpa,
            level: level,
            category: category,
            exampleSentence: exampleSentence,
            exampleTranslation: exampleTranslation,
            fsrsState: fsrsState,
            stability: stability,
            difficulty: difficulty,
            reps: reps,
            lapses: lapses,
            dueAt: dueAt,
            lastReviewedAt: lastReviewedAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String frontEnglish,
            required String backRussian,
            Value<String?> transcriptionIpa = const Value.absent(),
            Value<String> level = const Value.absent(),
            Value<String> category = const Value.absent(),
            Value<String?> exampleSentence = const Value.absent(),
            Value<String?> exampleTranslation = const Value.absent(),
            Value<String> fsrsState = const Value.absent(),
            Value<double> stability = const Value.absent(),
            Value<double> difficulty = const Value.absent(),
            Value<int> reps = const Value.absent(),
            Value<int> lapses = const Value.absent(),
            required DateTime dueAt,
            Value<DateTime?> lastReviewedAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              SrsCardsCompanion.insert(
            id: id,
            frontEnglish: frontEnglish,
            backRussian: backRussian,
            transcriptionIpa: transcriptionIpa,
            level: level,
            category: category,
            exampleSentence: exampleSentence,
            exampleTranslation: exampleTranslation,
            fsrsState: fsrsState,
            stability: stability,
            difficulty: difficulty,
            reps: reps,
            lapses: lapses,
            dueAt: dueAt,
            lastReviewedAt: lastReviewedAt,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable<$SrsCardsTable, SrsCardRow>(table),
                    BaseReferences<_$AppDatabase, $SrsCardsTable, SrsCardRow>(
                        db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$SrsCardsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $SrsCardsTable,
    SrsCardRow,
    $$SrsCardsTableFilterComposer,
    $$SrsCardsTableOrderingComposer,
    $$SrsCardsTableAnnotationComposer,
    $$SrsCardsTableCreateCompanionBuilder,
    $$SrsCardsTableUpdateCompanionBuilder,
    (SrsCardRow, BaseReferences<_$AppDatabase, $SrsCardsTable, SrsCardRow>),
    SrsCardRow,
    PrefetchHooks Function()>;
typedef $$StudyGoalsTableCreateCompanionBuilder = StudyGoalsCompanion Function({
  required String id,
  required String title,
  required String description,
  required String category,
  required int targetValue,
  required int currentValue,
  required String unit,
  required int deadlineDays,
  Value<bool> isPrimary,
  Value<int> rowid,
});
typedef $$StudyGoalsTableUpdateCompanionBuilder = StudyGoalsCompanion Function({
  Value<String> id,
  Value<String> title,
  Value<String> description,
  Value<String> category,
  Value<int> targetValue,
  Value<int> currentValue,
  Value<String> unit,
  Value<int> deadlineDays,
  Value<bool> isPrimary,
  Value<int> rowid,
});

class $$StudyGoalsTableFilterComposer
    extends Composer<_$AppDatabase, $StudyGoalsTable> {
  $$StudyGoalsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get title => $composableBuilder(
      column: $table.title, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get description => $composableBuilder(
      column: $table.description, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get category => $composableBuilder(
      column: $table.category, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get targetValue => $composableBuilder(
      column: $table.targetValue, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get currentValue => $composableBuilder(
      column: $table.currentValue, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get unit => $composableBuilder(
      column: $table.unit, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get deadlineDays => $composableBuilder(
      column: $table.deadlineDays, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isPrimary => $composableBuilder(
      column: $table.isPrimary, builder: (column) => ColumnFilters(column));
}

class $$StudyGoalsTableOrderingComposer
    extends Composer<_$AppDatabase, $StudyGoalsTable> {
  $$StudyGoalsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get title => $composableBuilder(
      column: $table.title, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get description => $composableBuilder(
      column: $table.description, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get category => $composableBuilder(
      column: $table.category, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get targetValue => $composableBuilder(
      column: $table.targetValue, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get currentValue => $composableBuilder(
      column: $table.currentValue,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get unit => $composableBuilder(
      column: $table.unit, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get deadlineDays => $composableBuilder(
      column: $table.deadlineDays,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isPrimary => $composableBuilder(
      column: $table.isPrimary, builder: (column) => ColumnOrderings(column));
}

class $$StudyGoalsTableAnnotationComposer
    extends Composer<_$AppDatabase, $StudyGoalsTable> {
  $$StudyGoalsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
      column: $table.description, builder: (column) => column);

  GeneratedColumn<String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<int> get targetValue => $composableBuilder(
      column: $table.targetValue, builder: (column) => column);

  GeneratedColumn<int> get currentValue => $composableBuilder(
      column: $table.currentValue, builder: (column) => column);

  GeneratedColumn<String> get unit =>
      $composableBuilder(column: $table.unit, builder: (column) => column);

  GeneratedColumn<int> get deadlineDays => $composableBuilder(
      column: $table.deadlineDays, builder: (column) => column);

  GeneratedColumn<bool> get isPrimary =>
      $composableBuilder(column: $table.isPrimary, builder: (column) => column);
}

class $$StudyGoalsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $StudyGoalsTable,
    StudyGoalRow,
    $$StudyGoalsTableFilterComposer,
    $$StudyGoalsTableOrderingComposer,
    $$StudyGoalsTableAnnotationComposer,
    $$StudyGoalsTableCreateCompanionBuilder,
    $$StudyGoalsTableUpdateCompanionBuilder,
    (
      StudyGoalRow,
      BaseReferences<_$AppDatabase, $StudyGoalsTable, StudyGoalRow>
    ),
    StudyGoalRow,
    PrefetchHooks Function()> {
  $$StudyGoalsTableTableManager(_$AppDatabase db, $StudyGoalsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$StudyGoalsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$StudyGoalsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$StudyGoalsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> title = const Value.absent(),
            Value<String> description = const Value.absent(),
            Value<String> category = const Value.absent(),
            Value<int> targetValue = const Value.absent(),
            Value<int> currentValue = const Value.absent(),
            Value<String> unit = const Value.absent(),
            Value<int> deadlineDays = const Value.absent(),
            Value<bool> isPrimary = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              StudyGoalsCompanion(
            id: id,
            title: title,
            description: description,
            category: category,
            targetValue: targetValue,
            currentValue: currentValue,
            unit: unit,
            deadlineDays: deadlineDays,
            isPrimary: isPrimary,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String title,
            required String description,
            required String category,
            required int targetValue,
            required int currentValue,
            required String unit,
            required int deadlineDays,
            Value<bool> isPrimary = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              StudyGoalsCompanion.insert(
            id: id,
            title: title,
            description: description,
            category: category,
            targetValue: targetValue,
            currentValue: currentValue,
            unit: unit,
            deadlineDays: deadlineDays,
            isPrimary: isPrimary,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable<$StudyGoalsTable, StudyGoalRow>(table),
                    BaseReferences<_$AppDatabase, $StudyGoalsTable,
                        StudyGoalRow>(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$StudyGoalsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $StudyGoalsTable,
    StudyGoalRow,
    $$StudyGoalsTableFilterComposer,
    $$StudyGoalsTableOrderingComposer,
    $$StudyGoalsTableAnnotationComposer,
    $$StudyGoalsTableCreateCompanionBuilder,
    $$StudyGoalsTableUpdateCompanionBuilder,
    (
      StudyGoalRow,
      BaseReferences<_$AppDatabase, $StudyGoalsTable, StudyGoalRow>
    ),
    StudyGoalRow,
    PrefetchHooks Function()>;
typedef $$UserProgressTableTableCreateCompanionBuilder
    = UserProgressTableCompanion Function({
  required String id,
  Value<int> ogeScore,
  Value<int> grammarCompletedCount,
  Value<int> wordFormationCompletedCount,
  Value<int> ibCompletedTasksCount,
  Value<int> srsMasteredCount,
  Value<int> streakDays,
  Value<DateTime?> lastPracticeAt,
  Value<int> rowid,
});
typedef $$UserProgressTableTableUpdateCompanionBuilder
    = UserProgressTableCompanion Function({
  Value<String> id,
  Value<int> ogeScore,
  Value<int> grammarCompletedCount,
  Value<int> wordFormationCompletedCount,
  Value<int> ibCompletedTasksCount,
  Value<int> srsMasteredCount,
  Value<int> streakDays,
  Value<DateTime?> lastPracticeAt,
  Value<int> rowid,
});

class $$UserProgressTableTableFilterComposer
    extends Composer<_$AppDatabase, $UserProgressTableTable> {
  $$UserProgressTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get ogeScore => $composableBuilder(
      column: $table.ogeScore, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get grammarCompletedCount => $composableBuilder(
      column: $table.grammarCompletedCount,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get wordFormationCompletedCount => $composableBuilder(
      column: $table.wordFormationCompletedCount,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get ibCompletedTasksCount => $composableBuilder(
      column: $table.ibCompletedTasksCount,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get srsMasteredCount => $composableBuilder(
      column: $table.srsMasteredCount,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get streakDays => $composableBuilder(
      column: $table.streakDays, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get lastPracticeAt => $composableBuilder(
      column: $table.lastPracticeAt,
      builder: (column) => ColumnFilters(column));
}

class $$UserProgressTableTableOrderingComposer
    extends Composer<_$AppDatabase, $UserProgressTableTable> {
  $$UserProgressTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get ogeScore => $composableBuilder(
      column: $table.ogeScore, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get grammarCompletedCount => $composableBuilder(
      column: $table.grammarCompletedCount,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get wordFormationCompletedCount => $composableBuilder(
      column: $table.wordFormationCompletedCount,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get ibCompletedTasksCount => $composableBuilder(
      column: $table.ibCompletedTasksCount,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get srsMasteredCount => $composableBuilder(
      column: $table.srsMasteredCount,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get streakDays => $composableBuilder(
      column: $table.streakDays, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get lastPracticeAt => $composableBuilder(
      column: $table.lastPracticeAt,
      builder: (column) => ColumnOrderings(column));
}

class $$UserProgressTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $UserProgressTableTable> {
  $$UserProgressTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get ogeScore =>
      $composableBuilder(column: $table.ogeScore, builder: (column) => column);

  GeneratedColumn<int> get grammarCompletedCount => $composableBuilder(
      column: $table.grammarCompletedCount, builder: (column) => column);

  GeneratedColumn<int> get wordFormationCompletedCount => $composableBuilder(
      column: $table.wordFormationCompletedCount, builder: (column) => column);

  GeneratedColumn<int> get ibCompletedTasksCount => $composableBuilder(
      column: $table.ibCompletedTasksCount, builder: (column) => column);

  GeneratedColumn<int> get srsMasteredCount => $composableBuilder(
      column: $table.srsMasteredCount, builder: (column) => column);

  GeneratedColumn<int> get streakDays => $composableBuilder(
      column: $table.streakDays, builder: (column) => column);

  GeneratedColumn<DateTime> get lastPracticeAt => $composableBuilder(
      column: $table.lastPracticeAt, builder: (column) => column);
}

class $$UserProgressTableTableTableManager extends RootTableManager<
    _$AppDatabase,
    $UserProgressTableTable,
    UserProgressRow,
    $$UserProgressTableTableFilterComposer,
    $$UserProgressTableTableOrderingComposer,
    $$UserProgressTableTableAnnotationComposer,
    $$UserProgressTableTableCreateCompanionBuilder,
    $$UserProgressTableTableUpdateCompanionBuilder,
    (
      UserProgressRow,
      BaseReferences<_$AppDatabase, $UserProgressTableTable, UserProgressRow>
    ),
    UserProgressRow,
    PrefetchHooks Function()> {
  $$UserProgressTableTableTableManager(
      _$AppDatabase db, $UserProgressTableTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$UserProgressTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$UserProgressTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$UserProgressTableTableAnnotationComposer(
                  $db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<int> ogeScore = const Value.absent(),
            Value<int> grammarCompletedCount = const Value.absent(),
            Value<int> wordFormationCompletedCount = const Value.absent(),
            Value<int> ibCompletedTasksCount = const Value.absent(),
            Value<int> srsMasteredCount = const Value.absent(),
            Value<int> streakDays = const Value.absent(),
            Value<DateTime?> lastPracticeAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              UserProgressTableCompanion(
            id: id,
            ogeScore: ogeScore,
            grammarCompletedCount: grammarCompletedCount,
            wordFormationCompletedCount: wordFormationCompletedCount,
            ibCompletedTasksCount: ibCompletedTasksCount,
            srsMasteredCount: srsMasteredCount,
            streakDays: streakDays,
            lastPracticeAt: lastPracticeAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            Value<int> ogeScore = const Value.absent(),
            Value<int> grammarCompletedCount = const Value.absent(),
            Value<int> wordFormationCompletedCount = const Value.absent(),
            Value<int> ibCompletedTasksCount = const Value.absent(),
            Value<int> srsMasteredCount = const Value.absent(),
            Value<int> streakDays = const Value.absent(),
            Value<DateTime?> lastPracticeAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              UserProgressTableCompanion.insert(
            id: id,
            ogeScore: ogeScore,
            grammarCompletedCount: grammarCompletedCount,
            wordFormationCompletedCount: wordFormationCompletedCount,
            ibCompletedTasksCount: ibCompletedTasksCount,
            srsMasteredCount: srsMasteredCount,
            streakDays: streakDays,
            lastPracticeAt: lastPracticeAt,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable<$UserProgressTableTable, UserProgressRow>(
                        table),
                    BaseReferences<_$AppDatabase, $UserProgressTableTable,
                        UserProgressRow>(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$UserProgressTableTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $UserProgressTableTable,
    UserProgressRow,
    $$UserProgressTableTableFilterComposer,
    $$UserProgressTableTableOrderingComposer,
    $$UserProgressTableTableAnnotationComposer,
    $$UserProgressTableTableCreateCompanionBuilder,
    $$UserProgressTableTableUpdateCompanionBuilder,
    (
      UserProgressRow,
      BaseReferences<_$AppDatabase, $UserProgressTableTable, UserProgressRow>
    ),
    UserProgressRow,
    PrefetchHooks Function()>;
typedef $$UserBadgesTableCreateCompanionBuilder = UserBadgesCompanion Function({
  required String id,
  required String title,
  required String description,
  required String icon,
  required String category,
  Value<bool> isUnlocked,
  Value<DateTime?> unlockedAt,
  Value<int> rowid,
});
typedef $$UserBadgesTableUpdateCompanionBuilder = UserBadgesCompanion Function({
  Value<String> id,
  Value<String> title,
  Value<String> description,
  Value<String> icon,
  Value<String> category,
  Value<bool> isUnlocked,
  Value<DateTime?> unlockedAt,
  Value<int> rowid,
});

class $$UserBadgesTableFilterComposer
    extends Composer<_$AppDatabase, $UserBadgesTable> {
  $$UserBadgesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get title => $composableBuilder(
      column: $table.title, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get description => $composableBuilder(
      column: $table.description, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get icon => $composableBuilder(
      column: $table.icon, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get category => $composableBuilder(
      column: $table.category, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isUnlocked => $composableBuilder(
      column: $table.isUnlocked, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get unlockedAt => $composableBuilder(
      column: $table.unlockedAt, builder: (column) => ColumnFilters(column));
}

class $$UserBadgesTableOrderingComposer
    extends Composer<_$AppDatabase, $UserBadgesTable> {
  $$UserBadgesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get title => $composableBuilder(
      column: $table.title, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get description => $composableBuilder(
      column: $table.description, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get icon => $composableBuilder(
      column: $table.icon, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get category => $composableBuilder(
      column: $table.category, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isUnlocked => $composableBuilder(
      column: $table.isUnlocked, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get unlockedAt => $composableBuilder(
      column: $table.unlockedAt, builder: (column) => ColumnOrderings(column));
}

class $$UserBadgesTableAnnotationComposer
    extends Composer<_$AppDatabase, $UserBadgesTable> {
  $$UserBadgesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
      column: $table.description, builder: (column) => column);

  GeneratedColumn<String> get icon =>
      $composableBuilder(column: $table.icon, builder: (column) => column);

  GeneratedColumn<String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<bool> get isUnlocked => $composableBuilder(
      column: $table.isUnlocked, builder: (column) => column);

  GeneratedColumn<DateTime> get unlockedAt => $composableBuilder(
      column: $table.unlockedAt, builder: (column) => column);
}

class $$UserBadgesTableTableManager extends RootTableManager<
    _$AppDatabase,
    $UserBadgesTable,
    UserBadgeRow,
    $$UserBadgesTableFilterComposer,
    $$UserBadgesTableOrderingComposer,
    $$UserBadgesTableAnnotationComposer,
    $$UserBadgesTableCreateCompanionBuilder,
    $$UserBadgesTableUpdateCompanionBuilder,
    (
      UserBadgeRow,
      BaseReferences<_$AppDatabase, $UserBadgesTable, UserBadgeRow>
    ),
    UserBadgeRow,
    PrefetchHooks Function()> {
  $$UserBadgesTableTableManager(_$AppDatabase db, $UserBadgesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$UserBadgesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$UserBadgesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$UserBadgesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> title = const Value.absent(),
            Value<String> description = const Value.absent(),
            Value<String> icon = const Value.absent(),
            Value<String> category = const Value.absent(),
            Value<bool> isUnlocked = const Value.absent(),
            Value<DateTime?> unlockedAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              UserBadgesCompanion(
            id: id,
            title: title,
            description: description,
            icon: icon,
            category: category,
            isUnlocked: isUnlocked,
            unlockedAt: unlockedAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String title,
            required String description,
            required String icon,
            required String category,
            Value<bool> isUnlocked = const Value.absent(),
            Value<DateTime?> unlockedAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              UserBadgesCompanion.insert(
            id: id,
            title: title,
            description: description,
            icon: icon,
            category: category,
            isUnlocked: isUnlocked,
            unlockedAt: unlockedAt,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable<$UserBadgesTable, UserBadgeRow>(table),
                    BaseReferences<_$AppDatabase, $UserBadgesTable,
                        UserBadgeRow>(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$UserBadgesTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $UserBadgesTable,
    UserBadgeRow,
    $$UserBadgesTableFilterComposer,
    $$UserBadgesTableOrderingComposer,
    $$UserBadgesTableAnnotationComposer,
    $$UserBadgesTableCreateCompanionBuilder,
    $$UserBadgesTableUpdateCompanionBuilder,
    (
      UserBadgeRow,
      BaseReferences<_$AppDatabase, $UserBadgesTable, UserBadgeRow>
    ),
    UserBadgeRow,
    PrefetchHooks Function()>;
typedef $$ExamAttemptsTableCreateCompanionBuilder = ExamAttemptsCompanion
    Function({
  required String id,
  required int scoreOutOf68,
  required int gradeMark,
  required int durationSeconds,
  required DateTime completedAt,
  Value<int> rowid,
});
typedef $$ExamAttemptsTableUpdateCompanionBuilder = ExamAttemptsCompanion
    Function({
  Value<String> id,
  Value<int> scoreOutOf68,
  Value<int> gradeMark,
  Value<int> durationSeconds,
  Value<DateTime> completedAt,
  Value<int> rowid,
});

class $$ExamAttemptsTableFilterComposer
    extends Composer<_$AppDatabase, $ExamAttemptsTable> {
  $$ExamAttemptsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get scoreOutOf68 => $composableBuilder(
      column: $table.scoreOutOf68, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get gradeMark => $composableBuilder(
      column: $table.gradeMark, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get durationSeconds => $composableBuilder(
      column: $table.durationSeconds,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get completedAt => $composableBuilder(
      column: $table.completedAt, builder: (column) => ColumnFilters(column));
}

class $$ExamAttemptsTableOrderingComposer
    extends Composer<_$AppDatabase, $ExamAttemptsTable> {
  $$ExamAttemptsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get scoreOutOf68 => $composableBuilder(
      column: $table.scoreOutOf68,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get gradeMark => $composableBuilder(
      column: $table.gradeMark, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get durationSeconds => $composableBuilder(
      column: $table.durationSeconds,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get completedAt => $composableBuilder(
      column: $table.completedAt, builder: (column) => ColumnOrderings(column));
}

class $$ExamAttemptsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ExamAttemptsTable> {
  $$ExamAttemptsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get scoreOutOf68 => $composableBuilder(
      column: $table.scoreOutOf68, builder: (column) => column);

  GeneratedColumn<int> get gradeMark =>
      $composableBuilder(column: $table.gradeMark, builder: (column) => column);

  GeneratedColumn<int> get durationSeconds => $composableBuilder(
      column: $table.durationSeconds, builder: (column) => column);

  GeneratedColumn<DateTime> get completedAt => $composableBuilder(
      column: $table.completedAt, builder: (column) => column);
}

class $$ExamAttemptsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $ExamAttemptsTable,
    ExamAttemptRow,
    $$ExamAttemptsTableFilterComposer,
    $$ExamAttemptsTableOrderingComposer,
    $$ExamAttemptsTableAnnotationComposer,
    $$ExamAttemptsTableCreateCompanionBuilder,
    $$ExamAttemptsTableUpdateCompanionBuilder,
    (
      ExamAttemptRow,
      BaseReferences<_$AppDatabase, $ExamAttemptsTable, ExamAttemptRow>
    ),
    ExamAttemptRow,
    PrefetchHooks Function()> {
  $$ExamAttemptsTableTableManager(_$AppDatabase db, $ExamAttemptsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ExamAttemptsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ExamAttemptsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ExamAttemptsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<int> scoreOutOf68 = const Value.absent(),
            Value<int> gradeMark = const Value.absent(),
            Value<int> durationSeconds = const Value.absent(),
            Value<DateTime> completedAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              ExamAttemptsCompanion(
            id: id,
            scoreOutOf68: scoreOutOf68,
            gradeMark: gradeMark,
            durationSeconds: durationSeconds,
            completedAt: completedAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required int scoreOutOf68,
            required int gradeMark,
            required int durationSeconds,
            required DateTime completedAt,
            Value<int> rowid = const Value.absent(),
          }) =>
              ExamAttemptsCompanion.insert(
            id: id,
            scoreOutOf68: scoreOutOf68,
            gradeMark: gradeMark,
            durationSeconds: durationSeconds,
            completedAt: completedAt,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable<$ExamAttemptsTable, ExamAttemptRow>(table),
                    BaseReferences<_$AppDatabase, $ExamAttemptsTable,
                        ExamAttemptRow>(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$ExamAttemptsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $ExamAttemptsTable,
    ExamAttemptRow,
    $$ExamAttemptsTableFilterComposer,
    $$ExamAttemptsTableOrderingComposer,
    $$ExamAttemptsTableAnnotationComposer,
    $$ExamAttemptsTableCreateCompanionBuilder,
    $$ExamAttemptsTableUpdateCompanionBuilder,
    (
      ExamAttemptRow,
      BaseReferences<_$AppDatabase, $ExamAttemptsTable, ExamAttemptRow>
    ),
    ExamAttemptRow,
    PrefetchHooks Function()>;
typedef $$MascotProfilesTableCreateCompanionBuilder = MascotProfilesCompanion
    Function({
  required String id,
  Value<int> xp,
  Value<int> energy,
  Value<String?> equippedAccessoryId,
  Value<String> unlockedAccessoryIdsJson,
  Value<int> duelsPlayed,
  Value<int> duelsWon,
  Value<int> voiceRecordingsCount,
  Value<int> questsCompletedCount,
  Value<DateTime?> lastFedAt,
  required DateTime updatedAt,
  Value<int> rowid,
});
typedef $$MascotProfilesTableUpdateCompanionBuilder = MascotProfilesCompanion
    Function({
  Value<String> id,
  Value<int> xp,
  Value<int> energy,
  Value<String?> equippedAccessoryId,
  Value<String> unlockedAccessoryIdsJson,
  Value<int> duelsPlayed,
  Value<int> duelsWon,
  Value<int> voiceRecordingsCount,
  Value<int> questsCompletedCount,
  Value<DateTime?> lastFedAt,
  Value<DateTime> updatedAt,
  Value<int> rowid,
});

class $$MascotProfilesTableFilterComposer
    extends Composer<_$AppDatabase, $MascotProfilesTable> {
  $$MascotProfilesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get xp => $composableBuilder(
      column: $table.xp, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get energy => $composableBuilder(
      column: $table.energy, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get equippedAccessoryId => $composableBuilder(
      column: $table.equippedAccessoryId,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get unlockedAccessoryIdsJson => $composableBuilder(
      column: $table.unlockedAccessoryIdsJson,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get duelsPlayed => $composableBuilder(
      column: $table.duelsPlayed, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get duelsWon => $composableBuilder(
      column: $table.duelsWon, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get voiceRecordingsCount => $composableBuilder(
      column: $table.voiceRecordingsCount,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get questsCompletedCount => $composableBuilder(
      column: $table.questsCompletedCount,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get lastFedAt => $composableBuilder(
      column: $table.lastFedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnFilters(column));
}

class $$MascotProfilesTableOrderingComposer
    extends Composer<_$AppDatabase, $MascotProfilesTable> {
  $$MascotProfilesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get xp => $composableBuilder(
      column: $table.xp, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get energy => $composableBuilder(
      column: $table.energy, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get equippedAccessoryId => $composableBuilder(
      column: $table.equippedAccessoryId,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get unlockedAccessoryIdsJson => $composableBuilder(
      column: $table.unlockedAccessoryIdsJson,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get duelsPlayed => $composableBuilder(
      column: $table.duelsPlayed, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get duelsWon => $composableBuilder(
      column: $table.duelsWon, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get voiceRecordingsCount => $composableBuilder(
      column: $table.voiceRecordingsCount,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get questsCompletedCount => $composableBuilder(
      column: $table.questsCompletedCount,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get lastFedAt => $composableBuilder(
      column: $table.lastFedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnOrderings(column));
}

class $$MascotProfilesTableAnnotationComposer
    extends Composer<_$AppDatabase, $MascotProfilesTable> {
  $$MascotProfilesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get xp =>
      $composableBuilder(column: $table.xp, builder: (column) => column);

  GeneratedColumn<int> get energy =>
      $composableBuilder(column: $table.energy, builder: (column) => column);

  GeneratedColumn<String> get equippedAccessoryId => $composableBuilder(
      column: $table.equippedAccessoryId, builder: (column) => column);

  GeneratedColumn<String> get unlockedAccessoryIdsJson => $composableBuilder(
      column: $table.unlockedAccessoryIdsJson, builder: (column) => column);

  GeneratedColumn<int> get duelsPlayed => $composableBuilder(
      column: $table.duelsPlayed, builder: (column) => column);

  GeneratedColumn<int> get duelsWon =>
      $composableBuilder(column: $table.duelsWon, builder: (column) => column);

  GeneratedColumn<int> get voiceRecordingsCount => $composableBuilder(
      column: $table.voiceRecordingsCount, builder: (column) => column);

  GeneratedColumn<int> get questsCompletedCount => $composableBuilder(
      column: $table.questsCompletedCount, builder: (column) => column);

  GeneratedColumn<DateTime> get lastFedAt =>
      $composableBuilder(column: $table.lastFedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$MascotProfilesTableTableManager extends RootTableManager<
    _$AppDatabase,
    $MascotProfilesTable,
    MascotProfileRow,
    $$MascotProfilesTableFilterComposer,
    $$MascotProfilesTableOrderingComposer,
    $$MascotProfilesTableAnnotationComposer,
    $$MascotProfilesTableCreateCompanionBuilder,
    $$MascotProfilesTableUpdateCompanionBuilder,
    (
      MascotProfileRow,
      BaseReferences<_$AppDatabase, $MascotProfilesTable, MascotProfileRow>
    ),
    MascotProfileRow,
    PrefetchHooks Function()> {
  $$MascotProfilesTableTableManager(
      _$AppDatabase db, $MascotProfilesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MascotProfilesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MascotProfilesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MascotProfilesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<int> xp = const Value.absent(),
            Value<int> energy = const Value.absent(),
            Value<String?> equippedAccessoryId = const Value.absent(),
            Value<String> unlockedAccessoryIdsJson = const Value.absent(),
            Value<int> duelsPlayed = const Value.absent(),
            Value<int> duelsWon = const Value.absent(),
            Value<int> voiceRecordingsCount = const Value.absent(),
            Value<int> questsCompletedCount = const Value.absent(),
            Value<DateTime?> lastFedAt = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              MascotProfilesCompanion(
            id: id,
            xp: xp,
            energy: energy,
            equippedAccessoryId: equippedAccessoryId,
            unlockedAccessoryIdsJson: unlockedAccessoryIdsJson,
            duelsPlayed: duelsPlayed,
            duelsWon: duelsWon,
            voiceRecordingsCount: voiceRecordingsCount,
            questsCompletedCount: questsCompletedCount,
            lastFedAt: lastFedAt,
            updatedAt: updatedAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            Value<int> xp = const Value.absent(),
            Value<int> energy = const Value.absent(),
            Value<String?> equippedAccessoryId = const Value.absent(),
            Value<String> unlockedAccessoryIdsJson = const Value.absent(),
            Value<int> duelsPlayed = const Value.absent(),
            Value<int> duelsWon = const Value.absent(),
            Value<int> voiceRecordingsCount = const Value.absent(),
            Value<int> questsCompletedCount = const Value.absent(),
            Value<DateTime?> lastFedAt = const Value.absent(),
            required DateTime updatedAt,
            Value<int> rowid = const Value.absent(),
          }) =>
              MascotProfilesCompanion.insert(
            id: id,
            xp: xp,
            energy: energy,
            equippedAccessoryId: equippedAccessoryId,
            unlockedAccessoryIdsJson: unlockedAccessoryIdsJson,
            duelsPlayed: duelsPlayed,
            duelsWon: duelsWon,
            voiceRecordingsCount: voiceRecordingsCount,
            questsCompletedCount: questsCompletedCount,
            lastFedAt: lastFedAt,
            updatedAt: updatedAt,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable<$MascotProfilesTable, MascotProfileRow>(table),
                    BaseReferences<_$AppDatabase, $MascotProfilesTable,
                        MascotProfileRow>(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$MascotProfilesTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $MascotProfilesTable,
    MascotProfileRow,
    $$MascotProfilesTableFilterComposer,
    $$MascotProfilesTableOrderingComposer,
    $$MascotProfilesTableAnnotationComposer,
    $$MascotProfilesTableCreateCompanionBuilder,
    $$MascotProfilesTableUpdateCompanionBuilder,
    (
      MascotProfileRow,
      BaseReferences<_$AppDatabase, $MascotProfilesTable, MascotProfileRow>
    ),
    MascotProfileRow,
    PrefetchHooks Function()>;
typedef $$DailyActivityStatsTableCreateCompanionBuilder
    = DailyActivityStatsCompanion Function({
  required String dateKey,
  Value<int> xpEarned,
  Value<int> tasksCompleted,
  Value<int> voiceRecordings,
  Value<int> srsReviews,
  Value<int> duelsPlayed,
  Value<int> studyMinutes,
  Value<int> rowid,
});
typedef $$DailyActivityStatsTableUpdateCompanionBuilder
    = DailyActivityStatsCompanion Function({
  Value<String> dateKey,
  Value<int> xpEarned,
  Value<int> tasksCompleted,
  Value<int> voiceRecordings,
  Value<int> srsReviews,
  Value<int> duelsPlayed,
  Value<int> studyMinutes,
  Value<int> rowid,
});

class $$DailyActivityStatsTableFilterComposer
    extends Composer<_$AppDatabase, $DailyActivityStatsTable> {
  $$DailyActivityStatsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get dateKey => $composableBuilder(
      column: $table.dateKey, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get xpEarned => $composableBuilder(
      column: $table.xpEarned, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get tasksCompleted => $composableBuilder(
      column: $table.tasksCompleted,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get voiceRecordings => $composableBuilder(
      column: $table.voiceRecordings,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get srsReviews => $composableBuilder(
      column: $table.srsReviews, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get duelsPlayed => $composableBuilder(
      column: $table.duelsPlayed, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get studyMinutes => $composableBuilder(
      column: $table.studyMinutes, builder: (column) => ColumnFilters(column));
}

class $$DailyActivityStatsTableOrderingComposer
    extends Composer<_$AppDatabase, $DailyActivityStatsTable> {
  $$DailyActivityStatsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get dateKey => $composableBuilder(
      column: $table.dateKey, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get xpEarned => $composableBuilder(
      column: $table.xpEarned, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get tasksCompleted => $composableBuilder(
      column: $table.tasksCompleted,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get voiceRecordings => $composableBuilder(
      column: $table.voiceRecordings,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get srsReviews => $composableBuilder(
      column: $table.srsReviews, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get duelsPlayed => $composableBuilder(
      column: $table.duelsPlayed, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get studyMinutes => $composableBuilder(
      column: $table.studyMinutes,
      builder: (column) => ColumnOrderings(column));
}

class $$DailyActivityStatsTableAnnotationComposer
    extends Composer<_$AppDatabase, $DailyActivityStatsTable> {
  $$DailyActivityStatsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get dateKey =>
      $composableBuilder(column: $table.dateKey, builder: (column) => column);

  GeneratedColumn<int> get xpEarned =>
      $composableBuilder(column: $table.xpEarned, builder: (column) => column);

  GeneratedColumn<int> get tasksCompleted => $composableBuilder(
      column: $table.tasksCompleted, builder: (column) => column);

  GeneratedColumn<int> get voiceRecordings => $composableBuilder(
      column: $table.voiceRecordings, builder: (column) => column);

  GeneratedColumn<int> get srsReviews => $composableBuilder(
      column: $table.srsReviews, builder: (column) => column);

  GeneratedColumn<int> get duelsPlayed => $composableBuilder(
      column: $table.duelsPlayed, builder: (column) => column);

  GeneratedColumn<int> get studyMinutes => $composableBuilder(
      column: $table.studyMinutes, builder: (column) => column);
}

class $$DailyActivityStatsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $DailyActivityStatsTable,
    DailyActivityStatRow,
    $$DailyActivityStatsTableFilterComposer,
    $$DailyActivityStatsTableOrderingComposer,
    $$DailyActivityStatsTableAnnotationComposer,
    $$DailyActivityStatsTableCreateCompanionBuilder,
    $$DailyActivityStatsTableUpdateCompanionBuilder,
    (
      DailyActivityStatRow,
      BaseReferences<_$AppDatabase, $DailyActivityStatsTable,
          DailyActivityStatRow>
    ),
    DailyActivityStatRow,
    PrefetchHooks Function()> {
  $$DailyActivityStatsTableTableManager(
      _$AppDatabase db, $DailyActivityStatsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DailyActivityStatsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DailyActivityStatsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DailyActivityStatsTableAnnotationComposer(
                  $db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> dateKey = const Value.absent(),
            Value<int> xpEarned = const Value.absent(),
            Value<int> tasksCompleted = const Value.absent(),
            Value<int> voiceRecordings = const Value.absent(),
            Value<int> srsReviews = const Value.absent(),
            Value<int> duelsPlayed = const Value.absent(),
            Value<int> studyMinutes = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              DailyActivityStatsCompanion(
            dateKey: dateKey,
            xpEarned: xpEarned,
            tasksCompleted: tasksCompleted,
            voiceRecordings: voiceRecordings,
            srsReviews: srsReviews,
            duelsPlayed: duelsPlayed,
            studyMinutes: studyMinutes,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String dateKey,
            Value<int> xpEarned = const Value.absent(),
            Value<int> tasksCompleted = const Value.absent(),
            Value<int> voiceRecordings = const Value.absent(),
            Value<int> srsReviews = const Value.absent(),
            Value<int> duelsPlayed = const Value.absent(),
            Value<int> studyMinutes = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              DailyActivityStatsCompanion.insert(
            dateKey: dateKey,
            xpEarned: xpEarned,
            tasksCompleted: tasksCompleted,
            voiceRecordings: voiceRecordings,
            srsReviews: srsReviews,
            duelsPlayed: duelsPlayed,
            studyMinutes: studyMinutes,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable<$DailyActivityStatsTable, DailyActivityStatRow>(
                        table),
                    BaseReferences<_$AppDatabase, $DailyActivityStatsTable,
                        DailyActivityStatRow>(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$DailyActivityStatsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $DailyActivityStatsTable,
    DailyActivityStatRow,
    $$DailyActivityStatsTableFilterComposer,
    $$DailyActivityStatsTableOrderingComposer,
    $$DailyActivityStatsTableAnnotationComposer,
    $$DailyActivityStatsTableCreateCompanionBuilder,
    $$DailyActivityStatsTableUpdateCompanionBuilder,
    (
      DailyActivityStatRow,
      BaseReferences<_$AppDatabase, $DailyActivityStatsTable,
          DailyActivityStatRow>
    ),
    DailyActivityStatRow,
    PrefetchHooks Function()>;
typedef $$DailyQuestsTableCreateCompanionBuilder = DailyQuestsCompanion
    Function({
  required String id,
  required String dateKey,
  required String title,
  required String description,
  required String emoji,
  required String questType,
  required int targetCount,
  Value<int> currentCount,
  required int xpReward,
  Value<bool> isClaimed,
  Value<int> rowid,
});
typedef $$DailyQuestsTableUpdateCompanionBuilder = DailyQuestsCompanion
    Function({
  Value<String> id,
  Value<String> dateKey,
  Value<String> title,
  Value<String> description,
  Value<String> emoji,
  Value<String> questType,
  Value<int> targetCount,
  Value<int> currentCount,
  Value<int> xpReward,
  Value<bool> isClaimed,
  Value<int> rowid,
});

class $$DailyQuestsTableFilterComposer
    extends Composer<_$AppDatabase, $DailyQuestsTable> {
  $$DailyQuestsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get dateKey => $composableBuilder(
      column: $table.dateKey, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get title => $composableBuilder(
      column: $table.title, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get description => $composableBuilder(
      column: $table.description, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get emoji => $composableBuilder(
      column: $table.emoji, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get questType => $composableBuilder(
      column: $table.questType, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get targetCount => $composableBuilder(
      column: $table.targetCount, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get currentCount => $composableBuilder(
      column: $table.currentCount, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get xpReward => $composableBuilder(
      column: $table.xpReward, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isClaimed => $composableBuilder(
      column: $table.isClaimed, builder: (column) => ColumnFilters(column));
}

class $$DailyQuestsTableOrderingComposer
    extends Composer<_$AppDatabase, $DailyQuestsTable> {
  $$DailyQuestsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get dateKey => $composableBuilder(
      column: $table.dateKey, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get title => $composableBuilder(
      column: $table.title, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get description => $composableBuilder(
      column: $table.description, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get emoji => $composableBuilder(
      column: $table.emoji, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get questType => $composableBuilder(
      column: $table.questType, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get targetCount => $composableBuilder(
      column: $table.targetCount, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get currentCount => $composableBuilder(
      column: $table.currentCount,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get xpReward => $composableBuilder(
      column: $table.xpReward, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isClaimed => $composableBuilder(
      column: $table.isClaimed, builder: (column) => ColumnOrderings(column));
}

class $$DailyQuestsTableAnnotationComposer
    extends Composer<_$AppDatabase, $DailyQuestsTable> {
  $$DailyQuestsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get dateKey =>
      $composableBuilder(column: $table.dateKey, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
      column: $table.description, builder: (column) => column);

  GeneratedColumn<String> get emoji =>
      $composableBuilder(column: $table.emoji, builder: (column) => column);

  GeneratedColumn<String> get questType =>
      $composableBuilder(column: $table.questType, builder: (column) => column);

  GeneratedColumn<int> get targetCount => $composableBuilder(
      column: $table.targetCount, builder: (column) => column);

  GeneratedColumn<int> get currentCount => $composableBuilder(
      column: $table.currentCount, builder: (column) => column);

  GeneratedColumn<int> get xpReward =>
      $composableBuilder(column: $table.xpReward, builder: (column) => column);

  GeneratedColumn<bool> get isClaimed =>
      $composableBuilder(column: $table.isClaimed, builder: (column) => column);
}

class $$DailyQuestsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $DailyQuestsTable,
    DailyQuestRow,
    $$DailyQuestsTableFilterComposer,
    $$DailyQuestsTableOrderingComposer,
    $$DailyQuestsTableAnnotationComposer,
    $$DailyQuestsTableCreateCompanionBuilder,
    $$DailyQuestsTableUpdateCompanionBuilder,
    (
      DailyQuestRow,
      BaseReferences<_$AppDatabase, $DailyQuestsTable, DailyQuestRow>
    ),
    DailyQuestRow,
    PrefetchHooks Function()> {
  $$DailyQuestsTableTableManager(_$AppDatabase db, $DailyQuestsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DailyQuestsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DailyQuestsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DailyQuestsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> dateKey = const Value.absent(),
            Value<String> title = const Value.absent(),
            Value<String> description = const Value.absent(),
            Value<String> emoji = const Value.absent(),
            Value<String> questType = const Value.absent(),
            Value<int> targetCount = const Value.absent(),
            Value<int> currentCount = const Value.absent(),
            Value<int> xpReward = const Value.absent(),
            Value<bool> isClaimed = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              DailyQuestsCompanion(
            id: id,
            dateKey: dateKey,
            title: title,
            description: description,
            emoji: emoji,
            questType: questType,
            targetCount: targetCount,
            currentCount: currentCount,
            xpReward: xpReward,
            isClaimed: isClaimed,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String dateKey,
            required String title,
            required String description,
            required String emoji,
            required String questType,
            required int targetCount,
            Value<int> currentCount = const Value.absent(),
            required int xpReward,
            Value<bool> isClaimed = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              DailyQuestsCompanion.insert(
            id: id,
            dateKey: dateKey,
            title: title,
            description: description,
            emoji: emoji,
            questType: questType,
            targetCount: targetCount,
            currentCount: currentCount,
            xpReward: xpReward,
            isClaimed: isClaimed,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable<$DailyQuestsTable, DailyQuestRow>(table),
                    BaseReferences<_$AppDatabase, $DailyQuestsTable,
                        DailyQuestRow>(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$DailyQuestsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $DailyQuestsTable,
    DailyQuestRow,
    $$DailyQuestsTableFilterComposer,
    $$DailyQuestsTableOrderingComposer,
    $$DailyQuestsTableAnnotationComposer,
    $$DailyQuestsTableCreateCompanionBuilder,
    $$DailyQuestsTableUpdateCompanionBuilder,
    (
      DailyQuestRow,
      BaseReferences<_$AppDatabase, $DailyQuestsTable, DailyQuestRow>
    ),
    DailyQuestRow,
    PrefetchHooks Function()>;
typedef $$StudyMistakesTableCreateCompanionBuilder = StudyMistakesCompanion
    Function({
  required String id,
  required String taskType,
  required String prompt,
  required String wrongAnswer,
  required String correctAnswer,
  required String explanation,
  Value<int> masteryStreak,
  Value<bool> isResolved,
  required DateTime lastAttemptAt,
  Value<int> rowid,
});
typedef $$StudyMistakesTableUpdateCompanionBuilder = StudyMistakesCompanion
    Function({
  Value<String> id,
  Value<String> taskType,
  Value<String> prompt,
  Value<String> wrongAnswer,
  Value<String> correctAnswer,
  Value<String> explanation,
  Value<int> masteryStreak,
  Value<bool> isResolved,
  Value<DateTime> lastAttemptAt,
  Value<int> rowid,
});

class $$StudyMistakesTableFilterComposer
    extends Composer<_$AppDatabase, $StudyMistakesTable> {
  $$StudyMistakesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get taskType => $composableBuilder(
      column: $table.taskType, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get prompt => $composableBuilder(
      column: $table.prompt, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get wrongAnswer => $composableBuilder(
      column: $table.wrongAnswer, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get correctAnswer => $composableBuilder(
      column: $table.correctAnswer, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get explanation => $composableBuilder(
      column: $table.explanation, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get masteryStreak => $composableBuilder(
      column: $table.masteryStreak, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isResolved => $composableBuilder(
      column: $table.isResolved, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get lastAttemptAt => $composableBuilder(
      column: $table.lastAttemptAt, builder: (column) => ColumnFilters(column));
}

class $$StudyMistakesTableOrderingComposer
    extends Composer<_$AppDatabase, $StudyMistakesTable> {
  $$StudyMistakesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get taskType => $composableBuilder(
      column: $table.taskType, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get prompt => $composableBuilder(
      column: $table.prompt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get wrongAnswer => $composableBuilder(
      column: $table.wrongAnswer, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get correctAnswer => $composableBuilder(
      column: $table.correctAnswer,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get explanation => $composableBuilder(
      column: $table.explanation, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get masteryStreak => $composableBuilder(
      column: $table.masteryStreak,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isResolved => $composableBuilder(
      column: $table.isResolved, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get lastAttemptAt => $composableBuilder(
      column: $table.lastAttemptAt,
      builder: (column) => ColumnOrderings(column));
}

class $$StudyMistakesTableAnnotationComposer
    extends Composer<_$AppDatabase, $StudyMistakesTable> {
  $$StudyMistakesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get taskType =>
      $composableBuilder(column: $table.taskType, builder: (column) => column);

  GeneratedColumn<String> get prompt =>
      $composableBuilder(column: $table.prompt, builder: (column) => column);

  GeneratedColumn<String> get wrongAnswer => $composableBuilder(
      column: $table.wrongAnswer, builder: (column) => column);

  GeneratedColumn<String> get correctAnswer => $composableBuilder(
      column: $table.correctAnswer, builder: (column) => column);

  GeneratedColumn<String> get explanation => $composableBuilder(
      column: $table.explanation, builder: (column) => column);

  GeneratedColumn<int> get masteryStreak => $composableBuilder(
      column: $table.masteryStreak, builder: (column) => column);

  GeneratedColumn<bool> get isResolved => $composableBuilder(
      column: $table.isResolved, builder: (column) => column);

  GeneratedColumn<DateTime> get lastAttemptAt => $composableBuilder(
      column: $table.lastAttemptAt, builder: (column) => column);
}

class $$StudyMistakesTableTableManager extends RootTableManager<
    _$AppDatabase,
    $StudyMistakesTable,
    StudyMistakeRow,
    $$StudyMistakesTableFilterComposer,
    $$StudyMistakesTableOrderingComposer,
    $$StudyMistakesTableAnnotationComposer,
    $$StudyMistakesTableCreateCompanionBuilder,
    $$StudyMistakesTableUpdateCompanionBuilder,
    (
      StudyMistakeRow,
      BaseReferences<_$AppDatabase, $StudyMistakesTable, StudyMistakeRow>
    ),
    StudyMistakeRow,
    PrefetchHooks Function()> {
  $$StudyMistakesTableTableManager(_$AppDatabase db, $StudyMistakesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$StudyMistakesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$StudyMistakesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$StudyMistakesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> taskType = const Value.absent(),
            Value<String> prompt = const Value.absent(),
            Value<String> wrongAnswer = const Value.absent(),
            Value<String> correctAnswer = const Value.absent(),
            Value<String> explanation = const Value.absent(),
            Value<int> masteryStreak = const Value.absent(),
            Value<bool> isResolved = const Value.absent(),
            Value<DateTime> lastAttemptAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              StudyMistakesCompanion(
            id: id,
            taskType: taskType,
            prompt: prompt,
            wrongAnswer: wrongAnswer,
            correctAnswer: correctAnswer,
            explanation: explanation,
            masteryStreak: masteryStreak,
            isResolved: isResolved,
            lastAttemptAt: lastAttemptAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String taskType,
            required String prompt,
            required String wrongAnswer,
            required String correctAnswer,
            required String explanation,
            Value<int> masteryStreak = const Value.absent(),
            Value<bool> isResolved = const Value.absent(),
            required DateTime lastAttemptAt,
            Value<int> rowid = const Value.absent(),
          }) =>
              StudyMistakesCompanion.insert(
            id: id,
            taskType: taskType,
            prompt: prompt,
            wrongAnswer: wrongAnswer,
            correctAnswer: correctAnswer,
            explanation: explanation,
            masteryStreak: masteryStreak,
            isResolved: isResolved,
            lastAttemptAt: lastAttemptAt,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable<$StudyMistakesTable, StudyMistakeRow>(table),
                    BaseReferences<_$AppDatabase, $StudyMistakesTable,
                        StudyMistakeRow>(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$StudyMistakesTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $StudyMistakesTable,
    StudyMistakeRow,
    $$StudyMistakesTableFilterComposer,
    $$StudyMistakesTableOrderingComposer,
    $$StudyMistakesTableAnnotationComposer,
    $$StudyMistakesTableCreateCompanionBuilder,
    $$StudyMistakesTableUpdateCompanionBuilder,
    (
      StudyMistakeRow,
      BaseReferences<_$AppDatabase, $StudyMistakesTable, StudyMistakeRow>
    ),
    StudyMistakeRow,
    PrefetchHooks Function()>;
typedef $$IbPortfolioEntriesTableCreateCompanionBuilder
    = IbPortfolioEntriesCompanion Function({
  required String id,
  required String unitId,
  required String unitTitle,
  required String criterion,
  required String taskTitle,
  required String content,
  required int scoreOutOf8,
  required DateTime createdAt,
  Value<int> rowid,
});
typedef $$IbPortfolioEntriesTableUpdateCompanionBuilder
    = IbPortfolioEntriesCompanion Function({
  Value<String> id,
  Value<String> unitId,
  Value<String> unitTitle,
  Value<String> criterion,
  Value<String> taskTitle,
  Value<String> content,
  Value<int> scoreOutOf8,
  Value<DateTime> createdAt,
  Value<int> rowid,
});

class $$IbPortfolioEntriesTableFilterComposer
    extends Composer<_$AppDatabase, $IbPortfolioEntriesTable> {
  $$IbPortfolioEntriesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get unitId => $composableBuilder(
      column: $table.unitId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get unitTitle => $composableBuilder(
      column: $table.unitTitle, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get criterion => $composableBuilder(
      column: $table.criterion, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get taskTitle => $composableBuilder(
      column: $table.taskTitle, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get content => $composableBuilder(
      column: $table.content, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get scoreOutOf8 => $composableBuilder(
      column: $table.scoreOutOf8, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));
}

class $$IbPortfolioEntriesTableOrderingComposer
    extends Composer<_$AppDatabase, $IbPortfolioEntriesTable> {
  $$IbPortfolioEntriesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get unitId => $composableBuilder(
      column: $table.unitId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get unitTitle => $composableBuilder(
      column: $table.unitTitle, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get criterion => $composableBuilder(
      column: $table.criterion, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get taskTitle => $composableBuilder(
      column: $table.taskTitle, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get content => $composableBuilder(
      column: $table.content, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get scoreOutOf8 => $composableBuilder(
      column: $table.scoreOutOf8, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));
}

class $$IbPortfolioEntriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $IbPortfolioEntriesTable> {
  $$IbPortfolioEntriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get unitId =>
      $composableBuilder(column: $table.unitId, builder: (column) => column);

  GeneratedColumn<String> get unitTitle =>
      $composableBuilder(column: $table.unitTitle, builder: (column) => column);

  GeneratedColumn<String> get criterion =>
      $composableBuilder(column: $table.criterion, builder: (column) => column);

  GeneratedColumn<String> get taskTitle =>
      $composableBuilder(column: $table.taskTitle, builder: (column) => column);

  GeneratedColumn<String> get content =>
      $composableBuilder(column: $table.content, builder: (column) => column);

  GeneratedColumn<int> get scoreOutOf8 => $composableBuilder(
      column: $table.scoreOutOf8, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$IbPortfolioEntriesTableTableManager extends RootTableManager<
    _$AppDatabase,
    $IbPortfolioEntriesTable,
    IbPortfolioEntryRow,
    $$IbPortfolioEntriesTableFilterComposer,
    $$IbPortfolioEntriesTableOrderingComposer,
    $$IbPortfolioEntriesTableAnnotationComposer,
    $$IbPortfolioEntriesTableCreateCompanionBuilder,
    $$IbPortfolioEntriesTableUpdateCompanionBuilder,
    (
      IbPortfolioEntryRow,
      BaseReferences<_$AppDatabase, $IbPortfolioEntriesTable,
          IbPortfolioEntryRow>
    ),
    IbPortfolioEntryRow,
    PrefetchHooks Function()> {
  $$IbPortfolioEntriesTableTableManager(
      _$AppDatabase db, $IbPortfolioEntriesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$IbPortfolioEntriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$IbPortfolioEntriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$IbPortfolioEntriesTableAnnotationComposer(
                  $db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> unitId = const Value.absent(),
            Value<String> unitTitle = const Value.absent(),
            Value<String> criterion = const Value.absent(),
            Value<String> taskTitle = const Value.absent(),
            Value<String> content = const Value.absent(),
            Value<int> scoreOutOf8 = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              IbPortfolioEntriesCompanion(
            id: id,
            unitId: unitId,
            unitTitle: unitTitle,
            criterion: criterion,
            taskTitle: taskTitle,
            content: content,
            scoreOutOf8: scoreOutOf8,
            createdAt: createdAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String unitId,
            required String unitTitle,
            required String criterion,
            required String taskTitle,
            required String content,
            required int scoreOutOf8,
            required DateTime createdAt,
            Value<int> rowid = const Value.absent(),
          }) =>
              IbPortfolioEntriesCompanion.insert(
            id: id,
            unitId: unitId,
            unitTitle: unitTitle,
            criterion: criterion,
            taskTitle: taskTitle,
            content: content,
            scoreOutOf8: scoreOutOf8,
            createdAt: createdAt,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable<$IbPortfolioEntriesTable, IbPortfolioEntryRow>(
                        table),
                    BaseReferences<_$AppDatabase, $IbPortfolioEntriesTable,
                        IbPortfolioEntryRow>(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$IbPortfolioEntriesTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $IbPortfolioEntriesTable,
    IbPortfolioEntryRow,
    $$IbPortfolioEntriesTableFilterComposer,
    $$IbPortfolioEntriesTableOrderingComposer,
    $$IbPortfolioEntriesTableAnnotationComposer,
    $$IbPortfolioEntriesTableCreateCompanionBuilder,
    $$IbPortfolioEntriesTableUpdateCompanionBuilder,
    (
      IbPortfolioEntryRow,
      BaseReferences<_$AppDatabase, $IbPortfolioEntriesTable,
          IbPortfolioEntryRow>
    ),
    IbPortfolioEntryRow,
    PrefetchHooks Function()>;
typedef $$CachedContentPacksTableCreateCompanionBuilder
    = CachedContentPacksCompanion Function({
  required String assetPath,
  required String contentHash,
  required String jsonPayload,
  required DateTime updatedAt,
  Value<int> rowid,
});
typedef $$CachedContentPacksTableUpdateCompanionBuilder
    = CachedContentPacksCompanion Function({
  Value<String> assetPath,
  Value<String> contentHash,
  Value<String> jsonPayload,
  Value<DateTime> updatedAt,
  Value<int> rowid,
});

class $$CachedContentPacksTableFilterComposer
    extends Composer<_$AppDatabase, $CachedContentPacksTable> {
  $$CachedContentPacksTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get assetPath => $composableBuilder(
      column: $table.assetPath, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get contentHash => $composableBuilder(
      column: $table.contentHash, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get jsonPayload => $composableBuilder(
      column: $table.jsonPayload, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnFilters(column));
}

class $$CachedContentPacksTableOrderingComposer
    extends Composer<_$AppDatabase, $CachedContentPacksTable> {
  $$CachedContentPacksTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get assetPath => $composableBuilder(
      column: $table.assetPath, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get contentHash => $composableBuilder(
      column: $table.contentHash, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get jsonPayload => $composableBuilder(
      column: $table.jsonPayload, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnOrderings(column));
}

class $$CachedContentPacksTableAnnotationComposer
    extends Composer<_$AppDatabase, $CachedContentPacksTable> {
  $$CachedContentPacksTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get assetPath =>
      $composableBuilder(column: $table.assetPath, builder: (column) => column);

  GeneratedColumn<String> get contentHash => $composableBuilder(
      column: $table.contentHash, builder: (column) => column);

  GeneratedColumn<String> get jsonPayload => $composableBuilder(
      column: $table.jsonPayload, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$CachedContentPacksTableTableManager extends RootTableManager<
    _$AppDatabase,
    $CachedContentPacksTable,
    CachedContentPackRow,
    $$CachedContentPacksTableFilterComposer,
    $$CachedContentPacksTableOrderingComposer,
    $$CachedContentPacksTableAnnotationComposer,
    $$CachedContentPacksTableCreateCompanionBuilder,
    $$CachedContentPacksTableUpdateCompanionBuilder,
    (
      CachedContentPackRow,
      BaseReferences<_$AppDatabase, $CachedContentPacksTable,
          CachedContentPackRow>
    ),
    CachedContentPackRow,
    PrefetchHooks Function()> {
  $$CachedContentPacksTableTableManager(
      _$AppDatabase db, $CachedContentPacksTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CachedContentPacksTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CachedContentPacksTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CachedContentPacksTableAnnotationComposer(
                  $db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> assetPath = const Value.absent(),
            Value<String> contentHash = const Value.absent(),
            Value<String> jsonPayload = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              CachedContentPacksCompanion(
            assetPath: assetPath,
            contentHash: contentHash,
            jsonPayload: jsonPayload,
            updatedAt: updatedAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String assetPath,
            required String contentHash,
            required String jsonPayload,
            required DateTime updatedAt,
            Value<int> rowid = const Value.absent(),
          }) =>
              CachedContentPacksCompanion.insert(
            assetPath: assetPath,
            contentHash: contentHash,
            jsonPayload: jsonPayload,
            updatedAt: updatedAt,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable<$CachedContentPacksTable, CachedContentPackRow>(
                        table),
                    BaseReferences<_$AppDatabase, $CachedContentPacksTable,
                        CachedContentPackRow>(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$CachedContentPacksTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $CachedContentPacksTable,
    CachedContentPackRow,
    $$CachedContentPacksTableFilterComposer,
    $$CachedContentPacksTableOrderingComposer,
    $$CachedContentPacksTableAnnotationComposer,
    $$CachedContentPacksTableCreateCompanionBuilder,
    $$CachedContentPacksTableUpdateCompanionBuilder,
    (
      CachedContentPackRow,
      BaseReferences<_$AppDatabase, $CachedContentPacksTable,
          CachedContentPackRow>
    ),
    CachedContentPackRow,
    PrefetchHooks Function()>;
typedef $$WritingDraftsTableCreateCompanionBuilder = WritingDraftsCompanion
    Function({
  required String id,
  required String mode,
  required String title,
  required String content,
  Value<int> wordCount,
  required DateTime updatedAt,
  Value<int> rowid,
});
typedef $$WritingDraftsTableUpdateCompanionBuilder = WritingDraftsCompanion
    Function({
  Value<String> id,
  Value<String> mode,
  Value<String> title,
  Value<String> content,
  Value<int> wordCount,
  Value<DateTime> updatedAt,
  Value<int> rowid,
});

class $$WritingDraftsTableFilterComposer
    extends Composer<_$AppDatabase, $WritingDraftsTable> {
  $$WritingDraftsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get mode => $composableBuilder(
      column: $table.mode, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get title => $composableBuilder(
      column: $table.title, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get content => $composableBuilder(
      column: $table.content, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get wordCount => $composableBuilder(
      column: $table.wordCount, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnFilters(column));
}

class $$WritingDraftsTableOrderingComposer
    extends Composer<_$AppDatabase, $WritingDraftsTable> {
  $$WritingDraftsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get mode => $composableBuilder(
      column: $table.mode, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get title => $composableBuilder(
      column: $table.title, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get content => $composableBuilder(
      column: $table.content, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get wordCount => $composableBuilder(
      column: $table.wordCount, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnOrderings(column));
}

class $$WritingDraftsTableAnnotationComposer
    extends Composer<_$AppDatabase, $WritingDraftsTable> {
  $$WritingDraftsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get mode =>
      $composableBuilder(column: $table.mode, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get content =>
      $composableBuilder(column: $table.content, builder: (column) => column);

  GeneratedColumn<int> get wordCount =>
      $composableBuilder(column: $table.wordCount, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$WritingDraftsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $WritingDraftsTable,
    WritingDraftRow,
    $$WritingDraftsTableFilterComposer,
    $$WritingDraftsTableOrderingComposer,
    $$WritingDraftsTableAnnotationComposer,
    $$WritingDraftsTableCreateCompanionBuilder,
    $$WritingDraftsTableUpdateCompanionBuilder,
    (
      WritingDraftRow,
      BaseReferences<_$AppDatabase, $WritingDraftsTable, WritingDraftRow>
    ),
    WritingDraftRow,
    PrefetchHooks Function()> {
  $$WritingDraftsTableTableManager(_$AppDatabase db, $WritingDraftsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$WritingDraftsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$WritingDraftsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$WritingDraftsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> mode = const Value.absent(),
            Value<String> title = const Value.absent(),
            Value<String> content = const Value.absent(),
            Value<int> wordCount = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              WritingDraftsCompanion(
            id: id,
            mode: mode,
            title: title,
            content: content,
            wordCount: wordCount,
            updatedAt: updatedAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String mode,
            required String title,
            required String content,
            Value<int> wordCount = const Value.absent(),
            required DateTime updatedAt,
            Value<int> rowid = const Value.absent(),
          }) =>
              WritingDraftsCompanion.insert(
            id: id,
            mode: mode,
            title: title,
            content: content,
            wordCount: wordCount,
            updatedAt: updatedAt,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable<$WritingDraftsTable, WritingDraftRow>(table),
                    BaseReferences<_$AppDatabase, $WritingDraftsTable,
                        WritingDraftRow>(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$WritingDraftsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $WritingDraftsTable,
    WritingDraftRow,
    $$WritingDraftsTableFilterComposer,
    $$WritingDraftsTableOrderingComposer,
    $$WritingDraftsTableAnnotationComposer,
    $$WritingDraftsTableCreateCompanionBuilder,
    $$WritingDraftsTableUpdateCompanionBuilder,
    (
      WritingDraftRow,
      BaseReferences<_$AppDatabase, $WritingDraftsTable, WritingDraftRow>
    ),
    WritingDraftRow,
    PrefetchHooks Function()>;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$OgeGrammarTasksTableTableManager get ogeGrammarTasks =>
      $$OgeGrammarTasksTableTableManager(_db, _db.ogeGrammarTasks);
  $$OgeWordFormationTasksTableTableManager get ogeWordFormationTasks =>
      $$OgeWordFormationTasksTableTableManager(_db, _db.ogeWordFormationTasks);
  $$IbInquiryUnitsTableTableManager get ibInquiryUnits =>
      $$IbInquiryUnitsTableTableManager(_db, _db.ibInquiryUnits);
  $$SrsCardsTableTableManager get srsCards =>
      $$SrsCardsTableTableManager(_db, _db.srsCards);
  $$StudyGoalsTableTableManager get studyGoals =>
      $$StudyGoalsTableTableManager(_db, _db.studyGoals);
  $$UserProgressTableTableTableManager get userProgressTable =>
      $$UserProgressTableTableTableManager(_db, _db.userProgressTable);
  $$UserBadgesTableTableManager get userBadges =>
      $$UserBadgesTableTableManager(_db, _db.userBadges);
  $$ExamAttemptsTableTableManager get examAttempts =>
      $$ExamAttemptsTableTableManager(_db, _db.examAttempts);
  $$MascotProfilesTableTableManager get mascotProfiles =>
      $$MascotProfilesTableTableManager(_db, _db.mascotProfiles);
  $$DailyActivityStatsTableTableManager get dailyActivityStats =>
      $$DailyActivityStatsTableTableManager(_db, _db.dailyActivityStats);
  $$DailyQuestsTableTableManager get dailyQuests =>
      $$DailyQuestsTableTableManager(_db, _db.dailyQuests);
  $$StudyMistakesTableTableManager get studyMistakes =>
      $$StudyMistakesTableTableManager(_db, _db.studyMistakes);
  $$IbPortfolioEntriesTableTableManager get ibPortfolioEntries =>
      $$IbPortfolioEntriesTableTableManager(_db, _db.ibPortfolioEntries);
  $$CachedContentPacksTableTableManager get cachedContentPacks =>
      $$CachedContentPacksTableTableManager(_db, _db.cachedContentPacks);
  $$WritingDraftsTableTableManager get writingDrafts =>
      $$WritingDraftsTableTableManager(_db, _db.writingDrafts);
}
