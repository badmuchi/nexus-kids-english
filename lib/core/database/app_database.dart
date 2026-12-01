import 'dart:convert';
import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import '../content/seed_asset_loader.dart';

part 'app_database.g.dart';

@DataClassName('OgeGrammarTaskRow')
class OgeGrammarTasks extends Table {
  TextColumn get id => text()();
  TextColumn get baseWord => text()();
  TextColumn get sentenceBefore => text()();
  TextColumn get sentenceAfter => text()();
  TextColumn get correctAnswer => text()();
  TextColumn get acceptableAnswersJson => text()();
  TextColumn get ruleCategory => text()();
  TextColumn get ruleExplanation => text()();
  TextColumn get cefrLevel => text().withDefault(const Constant('A2'))();
  BoolColumn get isCompleted => boolean().withDefault(const Constant(false))();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('OgeWordFormationTaskRow')
class OgeWordFormationTasks extends Table {
  TextColumn get id => text()();
  TextColumn get baseWord => text()();
  TextColumn get sentenceBefore => text()();
  TextColumn get sentenceAfter => text()();
  TextColumn get correctAnswer => text()();
  TextColumn get acceptableAnswersJson => text()();
  TextColumn get partOfSpeech => text()();
  TextColumn get affix => text()();
  TextColumn get explanation => text()();
  TextColumn get cefrLevel => text().withDefault(const Constant('A2'))();
  BoolColumn get isCompleted => boolean().withDefault(const Constant(false))();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('IbInquiryUnitRow')
class IbInquiryUnits extends Table {
  TextColumn get id => text()();
  TextColumn get title => text()();
  TextColumn get phase => text()();
  TextColumn get globalContext => text()();
  TextColumn get keyConcept => text()();
  TextColumn get relatedConceptsJson => text()();
  TextColumn get statementOfInquiry => text()();
  TextColumn get inquiryQuestionsJson => text()();
  TextColumn get criteriaTasksJson => text()();
  IntColumn get completedTasksCount => integer().withDefault(const Constant(0))();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('SrsCardRow')
class SrsCards extends Table {
  TextColumn get id => text()();
  TextColumn get frontEnglish => text()();
  TextColumn get backRussian => text()();
  TextColumn get transcriptionIpa => text().nullable()();
  TextColumn get level => text().withDefault(const Constant('B1'))();
  TextColumn get category => text().withDefault(const Constant('OGE_Topic'))();
  TextColumn get exampleSentence => text().nullable()();
  TextColumn get exampleTranslation => text().nullable()();
  TextColumn get fsrsState => text().withDefault(const Constant('newCard'))();
  RealColumn get stability => real().withDefault(const Constant(0.0))();
  RealColumn get difficulty => real().withDefault(const Constant(0.0))();
  IntColumn get reps => integer().withDefault(const Constant(0))();
  IntColumn get lapses => integer().withDefault(const Constant(0))();
  DateTimeColumn get dueAt => dateTime()();
  DateTimeColumn get lastReviewedAt => dateTime().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('StudyGoalRow')
class StudyGoals extends Table {
  TextColumn get id => text()();
  TextColumn get title => text()();
  TextColumn get description => text()();
  TextColumn get category => text()();
  IntColumn get targetValue => integer()();
  IntColumn get currentValue => integer()();
  TextColumn get unit => text()();
  IntColumn get deadlineDays => integer()();
  BoolColumn get isPrimary => boolean().withDefault(const Constant(false))();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('UserProgressRow')
class UserProgressTable extends Table {
  TextColumn get id => text()();
  IntColumn get ogeScore => integer().withDefault(const Constant(0))();
  IntColumn get grammarCompletedCount => integer().withDefault(const Constant(0))();
  IntColumn get wordFormationCompletedCount => integer().withDefault(const Constant(0))();
  IntColumn get ibCompletedTasksCount => integer().withDefault(const Constant(0))();
  IntColumn get srsMasteredCount => integer().withDefault(const Constant(0))();
  IntColumn get streakDays => integer().withDefault(const Constant(1))();
  DateTimeColumn get lastPracticeAt => dateTime().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('UserBadgeRow')
class UserBadges extends Table {
  TextColumn get id => text()();
  TextColumn get title => text()();
  TextColumn get description => text()();
  TextColumn get icon => text()();
  TextColumn get category => text()();
  BoolColumn get isUnlocked => boolean().withDefault(const Constant(false))();
  DateTimeColumn get unlockedAt => dateTime().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('ExamAttemptRow')
class ExamAttempts extends Table {
  TextColumn get id => text()();
  IntColumn get scoreOutOf68 => integer()();
  IntColumn get gradeMark => integer()();
  IntColumn get durationSeconds => integer()();
  DateTimeColumn get completedAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('MascotProfileRow')
class MascotProfiles extends Table {
  TextColumn get id => text()();
  IntColumn get xp => integer().withDefault(const Constant(180))();
  IntColumn get energy => integer().withDefault(const Constant(80))();
  TextColumn get equippedAccessoryId =>
      text().nullable().withDefault(const Constant('acc_headphones'))();
  TextColumn get unlockedAccessoryIdsJson =>
      text().withDefault(const Constant('["acc_headphones","acc_detective_hat"]'))();
  IntColumn get duelsPlayed => integer().withDefault(const Constant(0))();
  IntColumn get duelsWon => integer().withDefault(const Constant(0))();
  IntColumn get voiceRecordingsCount => integer().withDefault(const Constant(0))();
  IntColumn get questsCompletedCount => integer().withDefault(const Constant(0))();
  DateTimeColumn get lastFedAt => dateTime().nullable()();
  DateTimeColumn get updatedAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('DailyActivityStatRow')
class DailyActivityStats extends Table {
  TextColumn get dateKey => text()();
  IntColumn get xpEarned => integer().withDefault(const Constant(0))();
  IntColumn get tasksCompleted => integer().withDefault(const Constant(0))();
  IntColumn get voiceRecordings => integer().withDefault(const Constant(0))();
  IntColumn get srsReviews => integer().withDefault(const Constant(0))();
  IntColumn get duelsPlayed => integer().withDefault(const Constant(0))();
  IntColumn get studyMinutes => integer().withDefault(const Constant(0))();

  @override
  Set<Column> get primaryKey => {dateKey};
}

@DataClassName('DailyQuestRow')
class DailyQuests extends Table {
  TextColumn get id => text()();
  TextColumn get dateKey => text()();
  TextColumn get title => text()();
  TextColumn get description => text()();
  TextColumn get emoji => text()();
  TextColumn get questType => text()();
  IntColumn get targetCount => integer()();
  IntColumn get currentCount => integer().withDefault(const Constant(0))();
  IntColumn get xpReward => integer()();
  BoolColumn get isClaimed => boolean().withDefault(const Constant(false))();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('StudyMistakeRow')
class StudyMistakes extends Table {
  TextColumn get id => text()();
  TextColumn get taskType => text()();
  TextColumn get prompt => text()();
  TextColumn get wrongAnswer => text()();
  TextColumn get correctAnswer => text()();
  TextColumn get explanation => text()();
  IntColumn get masteryStreak => integer().withDefault(const Constant(0))();
  BoolColumn get isResolved => boolean().withDefault(const Constant(false))();
  DateTimeColumn get lastAttemptAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('IbPortfolioEntryRow')
class IbPortfolioEntries extends Table {
  TextColumn get id => text()();
  TextColumn get unitId => text()();
  TextColumn get unitTitle => text()();
  TextColumn get criterion => text()();
  TextColumn get taskTitle => text()();
  TextColumn get content => text()();
  IntColumn get scoreOutOf8 => integer()();
  DateTimeColumn get createdAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('CachedContentPackRow')
class CachedContentPacks extends Table {
  TextColumn get assetPath => text()();
  TextColumn get contentHash => text()();
  TextColumn get jsonPayload => text()();
  DateTimeColumn get updatedAt => dateTime()();

  @override
  Set<Column> get primaryKey => {assetPath};
}

@DataClassName('WritingDraftRow')
class WritingDrafts extends Table {
  TextColumn get id => text()();
  TextColumn get mode => text()();
  TextColumn get title => text()();
  TextColumn get content => text()();
  IntColumn get wordCount => integer().withDefault(const Constant(0))();
  DateTimeColumn get updatedAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}

@DriftDatabase(tables: [
  OgeGrammarTasks,
  OgeWordFormationTasks,
  IbInquiryUnits,
  SrsCards,
  StudyGoals,
  UserProgressTable,
  UserBadges,
  ExamAttempts,
  MascotProfiles,
  DailyActivityStats,
  DailyQuests,
  StudyMistakes,
  IbPortfolioEntries,
  CachedContentPacks,
  WritingDrafts,
])
class AppDatabase extends _$AppDatabase {
  AppDatabase([QueryExecutor? e]) : super(e ?? driftDatabase(
          name: 'english_for_children_db',
          web: DriftWebOptions(
            sqlite3Wasm: Uri.parse('sqlite3.wasm'),
            driftWorker: Uri.parse('drift_worker.js'),
          ),
        ));

  @override
  int get schemaVersion => 3;

  @override
  MigrationStrategy get migration => MigrationStrategy(
        onCreate: (m) async {
          await m.createAll();
        },
        onUpgrade: (m, from, to) async {
          if (from < 2) {
            await m.createTable(mascotProfiles);
            await m.createTable(dailyActivityStats);
            await m.createTable(dailyQuests);
            await m.createTable(studyMistakes);
            await m.createTable(ibPortfolioEntries);
          }
          if (from < 3) {
            await m.createTable(cachedContentPacks);
            await m.createTable(writingDrafts);
          }
        },
      );

  // ---------------- OGE Grammar Tasks ----------------
  Future<List<OgeGrammarTaskRow>> getAllGrammarTasks() => select(ogeGrammarTasks).get();

  Future<void> markGrammarTaskCompleted(String id) async {
    await (update(ogeGrammarTasks)..where((t) => t.id.equals(id)))
        .write(const OgeGrammarTasksCompanion(isCompleted: Value(true)));
    await _incrementGrammarProgress();
  }

  Future<void> _incrementGrammarProgress() async {
    final count = await (select(ogeGrammarTasks)..where((t) => t.isCompleted.equals(true))).get();
    await (update(userProgressTable)..where((t) => t.id.equals('current_user'))).write(
      UserProgressTableCompanion(
        grammarCompletedCount: Value(count.length),
        lastPracticeAt: Value(DateTime.now()),
      ),
    );
  }

  // ---------------- OGE Word Formation Tasks ----------------
  Future<List<OgeWordFormationTaskRow>> getAllWordFormationTasks() => select(ogeWordFormationTasks).get();

  Future<void> markWordFormationTaskCompleted(String id) async {
    await (update(ogeWordFormationTasks)..where((t) => t.id.equals(id)))
        .write(const OgeWordFormationTasksCompanion(isCompleted: Value(true)));
    await _incrementWordFormationProgress();
  }

  Future<void> _incrementWordFormationProgress() async {
    final count = await (select(ogeWordFormationTasks)..where((t) => t.isCompleted.equals(true))).get();
    await (update(userProgressTable)..where((t) => t.id.equals('current_user'))).write(
      UserProgressTableCompanion(
        wordFormationCompletedCount: Value(count.length),
        lastPracticeAt: Value(DateTime.now()),
      ),
    );
  }

  // ---------------- IB Inquiry Units ----------------
  Future<List<IbInquiryUnitRow>> getAllIbUnits() => select(ibInquiryUnits).get();

  Future<void> incrementIbTaskCompleted(String unitId) async {
    final unit = await (select(ibInquiryUnits)..where((t) => t.id.equals(unitId))).getSingleOrNull();
    if (unit != null) {
      await (update(ibInquiryUnits)..where((t) => t.id.equals(unitId))).write(
        IbInquiryUnitsCompanion(
          completedTasksCount: Value(unit.completedTasksCount + 1),
        ),
      );
    }
  }

  // ---------------- SRS Cards ----------------
  Future<List<SrsCardRow>> getAllSrsCards() => select(srsCards).get();

  Future<List<SrsCardRow>> getDueSrsCards() {
    final now = DateTime.now();
    return (select(srsCards)..where((t) => t.dueAt.isSmallerOrEqualValue(now))).get();
  }

  Future<void> updateSrsCard(SrsCardsCompanion card) =>
      into(srsCards).insertOnConflictUpdate(card);

  Future<void> insertSrsCardIfAbsent(SrsCardsCompanion card) =>
      into(srsCards).insert(card, mode: InsertMode.insertOrIgnore);

  // ---------------- Study Goals ----------------
  Future<List<StudyGoalRow>> getAllGoals() => select(studyGoals).get();

  Future<void> updateGoalProgress(String id, int newValue) =>
      (update(studyGoals)..where((t) => t.id.equals(id))).write(
        StudyGoalsCompanion(currentValue: Value(newValue)),
      );

  // ---------------- User Progress ----------------
  Future<UserProgressRow> getUserProgress() async {
    var row = await (select(userProgressTable)..where((t) => t.id.equals('current_user'))).getSingleOrNull();
    if (row == null) {
      final initial = UserProgressTableCompanion.insert(
        id: 'current_user',
        ogeScore: const Value(45),
        grammarCompletedCount: const Value(0),
        wordFormationCompletedCount: const Value(0),
        ibCompletedTasksCount: const Value(0),
        srsMasteredCount: const Value(8),
        streakDays: const Value(5),
        lastPracticeAt: Value(DateTime.now()),
      );
      await into(userProgressTable).insert(initial);
      row = await (select(userProgressTable)..where((t) => t.id.equals('current_user'))).getSingle();
    }
    return row;
  }

  // ---------------- Badges ----------------
  Future<List<UserBadgeRow>> getAllBadges() => select(userBadges).get();

  Future<void> unlockBadge(String badgeId) =>
      (update(userBadges)..where((t) => t.id.equals(badgeId))).write(
        UserBadgesCompanion(
          isUnlocked: const Value(true),
          unlockedAt: Value(DateTime.now()),
        ),
      );

  // ---------------- Exam Attempts ----------------
  Future<void> recordExamAttempt(ExamAttemptsCompanion attempt) =>
      into(examAttempts).insert(attempt);

  Future<List<ExamAttemptRow>> getRecentExamAttempts({int limit = 5}) =>
      (select(examAttempts)
            ..orderBy([(t) => OrderingTerm.desc(t.completedAt)])
            ..limit(limit))
          .get();

  // ---------------- Sparky Profile & Activity Stats ----------------
  static String formatDateKey(DateTime dt) {
    final y = dt.year.toString().padLeft(4, '0');
    final m = dt.month.toString().padLeft(2, '0');
    final d = dt.day.toString().padLeft(2, '0');
    return '$y-$m-$d';
  }

  Future<MascotProfileRow> getOrCreateMascotProfile() async {
    var row = await (select(mascotProfiles)..where((t) => t.id.equals('sparky'))).getSingleOrNull();
    if (row == null) {
      await into(mascotProfiles).insert(
        MascotProfilesCompanion.insert(
          id: 'sparky',
          updatedAt: DateTime.now(),
        ),
      );
      row = await (select(mascotProfiles)..where((t) => t.id.equals('sparky'))).getSingle();
    }
    return row;
  }

  Future<void> updateMascotProfile(MascotProfilesCompanion companion) =>
      (update(mascotProfiles)..where((t) => t.id.equals('sparky'))).write(companion);

  Future<DailyActivityStatRow> getOrCreateDailyActivity(String dateKey) async {
    var row = await (select(dailyActivityStats)..where((t) => t.dateKey.equals(dateKey)))
        .getSingleOrNull();
    if (row == null) {
      await into(dailyActivityStats).insert(
        DailyActivityStatsCompanion.insert(dateKey: dateKey),
      );
      row = await (select(dailyActivityStats)..where((t) => t.dateKey.equals(dateKey)))
          .getSingle();
    }
    return row;
  }

  Future<void> upsertDailyActivity(DailyActivityStatsCompanion companion) =>
      into(dailyActivityStats).insertOnConflictUpdate(companion);

  Future<List<DailyActivityStatRow>> getRecentDailyActivity({int days = 7}) async {
    final now = DateTime.now();
    final rows = <DailyActivityStatRow>[];
    for (int i = days - 1; i >= 0; i--) {
      final dateKey = formatDateKey(now.subtract(Duration(days: i)));
      rows.add(await getOrCreateDailyActivity(dateKey));
    }
    return rows;
  }

  Future<List<DailyQuestRow>> getDailyQuestsForDate(String dateKey) async {
    final existing =
        await (select(dailyQuests)..where((t) => t.dateKey.equals(dateKey))).get();
    if (existing.isNotEmpty) return existing;

    final defaults = [
      DailyQuestsCompanion.insert(
        id: '${dateKey}_voice',
        dateKey: dateKey,
        title: 'Голос дня',
        description: 'Запиши 1 ответ в микрофон и прослушай себя',
        emoji: '🎙️',
        questType: 'voice',
        targetCount: 1,
        xpReward: 40,
      ),
      DailyQuestsCompanion.insert(
        id: '${dateKey}_tasks',
        dateKey: dateKey,
        title: 'Мастер правил',
        description: 'Реши 3 задания ОГЭ, ВПР или грамматики',
        emoji: '⚡',
        questType: 'tasks',
        targetCount: 3,
        xpReward: 35,
      ),
      DailyQuestsCompanion.insert(
        id: '${dateKey}_srs',
        dateKey: dateKey,
        title: 'Память лисёнка',
        description: 'Повтори 5 карточек в интервальном словаре SRS',
        emoji: '🧠',
        questType: 'srs',
        targetCount: 5,
        xpReward: 30,
      ),
      DailyQuestsCompanion.insert(
        id: '${dateKey}_duel',
        dateKey: dateKey,
        title: 'Блиц со Спарки',
        description: 'Сыграй 1 дуэль со Спарки на арене',
        emoji: '⚔️',
        questType: 'duel',
        targetCount: 1,
        xpReward: 50,
      ),
    ];

    for (final q in defaults) {
      await into(dailyQuests).insertOnConflictUpdate(q);
    }
    return (select(dailyQuests)..where((t) => t.dateKey.equals(dateKey))).get();
  }

  Future<void> updateDailyQuest(String id, DailyQuestsCompanion companion) =>
      (update(dailyQuests)..where((t) => t.id.equals(id))).write(companion);

  Future<void> touchUserPracticeStreak() async {
    final progress = await getUserProgress();
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final last = progress.lastPracticeAt;
    int newStreak = progress.streakDays;
    if (last == null) {
      newStreak = 1;
    } else {
      final lastDay = DateTime(last.year, last.month, last.day);
      final diffDays = today.difference(lastDay).inDays;
      if (diffDays == 1) {
        newStreak = progress.streakDays + 1;
      } else if (diffDays > 1) {
        newStreak = 1;
      }
    }
    await (update(userProgressTable)..where((t) => t.id.equals('current_user'))).write(
      UserProgressTableCompanion(
        streakDays: Value(newStreak),
        lastPracticeAt: Value(now),
      ),
    );
  }

  // ---------------- Study Mistakes ----------------
  Future<List<StudyMistakeRow>> getAllStudyMistakes() =>
      (select(studyMistakes)..orderBy([(t) => OrderingTerm.desc(t.lastAttemptAt)])).get();

  Future<List<StudyMistakeRow>> getUnresolvedStudyMistakes() =>
      (select(studyMistakes)
            ..where((t) => t.isResolved.equals(false))
            ..orderBy([(t) => OrderingTerm.desc(t.lastAttemptAt)]))
          .get();

  Future<void> upsertStudyMistake(StudyMistakesCompanion mistake) =>
      into(studyMistakes).insertOnConflictUpdate(mistake);

  Future<StudyMistakeRow?> getStudyMistakeById(String id) =>
      (select(studyMistakes)..where((t) => t.id.equals(id))).getSingleOrNull();

  // ---------------- IB Portfolio ----------------
  Future<List<IbPortfolioEntryRow>> getAllIbPortfolioEntries() =>
      (select(ibPortfolioEntries)..orderBy([(t) => OrderingTerm.desc(t.createdAt)])).get();

  Future<void> insertIbPortfolioEntry(IbPortfolioEntriesCompanion entry) =>
      into(ibPortfolioEntries).insertOnConflictUpdate(entry);

  // ---------------- Cached OTA Content Packs ----------------
  Future<CachedContentPackRow?> getCachedContentPack(String assetPath) =>
      (select(cachedContentPacks)..where((t) => t.assetPath.equals(assetPath))).getSingleOrNull();

  Future<List<CachedContentPackRow>> getAllCachedContentPacks() =>
      select(cachedContentPacks).get();

  Future<void> upsertCachedContentPack({
    required String assetPath,
    required String contentHash,
    required String jsonPayload,
  }) =>
      into(cachedContentPacks).insertOnConflictUpdate(
        CachedContentPacksCompanion.insert(
          assetPath: assetPath,
          contentHash: contentHash,
          jsonPayload: jsonPayload,
          updatedAt: DateTime.now(),
        ),
      );

  // ---------------- Writing Drafts ----------------
  Future<WritingDraftRow?> getWritingDraft(String id) =>
      (select(writingDrafts)..where((t) => t.id.equals(id))).getSingleOrNull();

  Future<List<WritingDraftRow>> getWritingDraftsByMode(String mode) =>
      (select(writingDrafts)
            ..where((t) => t.mode.equals(mode))
            ..orderBy([(t) => OrderingTerm.desc(t.updatedAt)]))
          .get();

  Future<void> upsertWritingDraft(WritingDraftsCompanion draft) =>
      into(writingDrafts).insertOnConflictUpdate(draft);

  // ---------------- Seed Initializer (Idempotent Incremental) ----------------
  Future<void> seedDatabaseIfEmpty() async {
    final isFirstInstall = (await countGrammarTasks()) == 0;
    await transaction(() async {
      await _seedGrammar();
      await _seedWordFormation();
      await _seedIbUnits();
      await _seedSrsCards();
      await _seedGoals();
      await _seedBadges();
    });
    await getUserProgress();
    await getOrCreateMascotProfile();
    await getDailyQuestsForDate(formatDateKey(DateTime.now()));
    if (isFirstInstall) {
      await _seedDefaultMistakesIfEmpty();
      await _seedDefaultIbPortfolioIfEmpty();
    }
  }

  /// Applies OTA JSON seed updates safely without overwriting user progress.
  Future<void> syncTableSeedFromJson(String assetPath, String rawJson) async {
    await transaction(() async {
      switch (assetPath) {
        case 'assets/seed/oge_grammar_seed.json':
          await _seedGrammar(rawOverride: rawJson);
        case 'assets/seed/oge_word_formation_seed.json':
          await _seedWordFormation(rawOverride: rawJson);
        case 'assets/seed/ib_inquiry_seed.json':
          await _seedIbUnits(rawOverride: rawJson);
        case 'assets/seed/srs_seed.json':
          await _seedSrsCards(rawOverride: rawJson);
        case 'assets/seed/goals_seed.json':
          await _seedGoals(rawOverride: rawJson);
        case 'assets/seed/badges_seed.json':
          await _seedBadges(rawOverride: rawJson);
      }
    });
  }

  Future<void> _seedDefaultMistakesIfEmpty() async {
    final existing = await select(studyMistakes).get();
    if (existing.isNotEmpty) return;
    final now = DateTime.now();
    final defaults = [
      StudyMistakesCompanion.insert(
        id: 'mst_001',
        taskType: 'GRAMMAR',
        prompt: 'Last summer, our class [ TAKE ] a fascinating trip.',
        wrongAnswer: 'taken',
        correctAnswer: 'took',
        explanation: 'Маркер "last summer" требует Past Simple (V2), а не Past Participle (V3).',
        masteryStreak: const Value(1),
        isResolved: const Value(false),
        lastAttemptAt: now,
      ),
      StudyMistakesCompanion.insert(
        id: 'mst_002',
        taskType: 'WORD_FORMATION',
        prompt: 'Exploring deep underwater caves is almost [ POSSIBLE ] for divers.',
        wrongAnswer: 'unpossible',
        correctAnswer: 'impossible',
        explanation: 'Слова, начинающиеся на "p", образуют отрицание с приставкой im- (impossible), а не un-.',
        masteryStreak: const Value(0),
        isResolved: const Value(false),
        lastAttemptAt: now,
      ),
      StudyMistakesCompanion.insert(
        id: 'mst_003',
        taskType: 'GRAMMAR',
        prompt: 'If I [ HAVE ] more spare time, I would definitely learn how to play guitar.',
        wrongAnswer: 'will have',
        correctAnswer: 'had',
        explanation: 'В Conditionals Type 2 в придаточном предложении с if используется Past Simple (had).',
        masteryStreak: const Value(2),
        isResolved: const Value(false),
        lastAttemptAt: now,
      ),
    ];
    for (final item in defaults) {
      await into(studyMistakes).insertOnConflictUpdate(item);
    }
  }

  Future<void> _seedDefaultIbPortfolioIfEmpty() async {
    final existing = await select(ibPortfolioEntries).get();
    if (existing.isNotEmpty) return;
    final now = DateTime.now();
    final defaults = [
      IbPortfolioEntriesCompanion.insert(
        id: 'port_001',
        unitId: 'ib_unit_001',
        unitTitle: 'Digital Footprint: Who Are We Online?',
        criterion: 'Criterion D',
        taskTitle: 'A Teen Guide to Mindful Tech Use',
        content:
            'To begin with, smartphones are an inseparable part of modern adolescent life. Furthermore, they allow teenagers to collaborate across global contexts. However, continuous exposure to notifications can generate digital anxiety. Consequently, students must cultivate intentional digital balance. In conclusion, maintaining offline hobbies strengthens real-world relationships.',
        scoreOutOf8: 7,
        createdAt: now.subtract(const Duration(days: 2)),
      ),
      IbPortfolioEntriesCompanion.insert(
        id: 'port_002',
        unitId: 'ib_unit_002',
        unitTitle: 'AI & The Future: Creativity or Code?',
        criterion: 'Criterion B',
        taskTitle: 'Editorial: The Robot Novelist',
        content:
            'The author effectively contrasts computational neural networks with Shakespearean metaphorical ambiguity. Through vivid imagery, the text demonstrates that human emotional vulnerability remains unique.',
        scoreOutOf8: 6,
        createdAt: now.subtract(const Duration(days: 5)),
      ),
    ];
    for (final item in defaults) {
      await into(ibPortfolioEntries).insertOnConflictUpdate(item);
    }
  }

  Future<int> countGrammarTasks() async {
    final count = countAll();
    final row = await (selectOnly(ogeGrammarTasks)..addColumns([count])).getSingle();
    return row.read(count) ?? 0;
  }

  Future<void> _seedGrammar({String? rawOverride}) async {
    final raw = rawOverride ??
        await SeedAssetLoader.instance.loadString('assets/seed/oge_grammar_seed.json');
    final list = jsonDecode(raw) as List;
    for (final item in list) {
      await into(ogeGrammarTasks).insert(
        OgeGrammarTasksCompanion.insert(
          id: item['id'] as String,
          baseWord: item['baseWord'] as String,
          sentenceBefore: item['sentenceBefore'] as String,
          sentenceAfter: item['sentenceAfter'] as String,
          correctAnswer: item['correctAnswer'] as String,
          acceptableAnswersJson: jsonEncode(item['acceptableAnswers']),
          ruleCategory: item['ruleCategory'] as String,
          ruleExplanation: item['ruleExplanation'] as String,
          cefrLevel: Value(item['cefrLevel'] as String? ?? 'A2'),
        ),
        mode: InsertMode.insertOrIgnore,
      );
    }
  }

  Future<void> _seedWordFormation({String? rawOverride}) async {
    final raw = rawOverride ??
        await SeedAssetLoader.instance.loadString('assets/seed/oge_word_formation_seed.json');
    final list = jsonDecode(raw) as List;
    for (final item in list) {
      await into(ogeWordFormationTasks).insert(
        OgeWordFormationTasksCompanion.insert(
          id: item['id'] as String,
          baseWord: item['baseWord'] as String,
          sentenceBefore: item['sentenceBefore'] as String,
          sentenceAfter: item['sentenceAfter'] as String,
          correctAnswer: item['correctAnswer'] as String,
          acceptableAnswersJson: jsonEncode(item['acceptableAnswers']),
          partOfSpeech: item['partOfSpeech'] as String,
          affix: item['affix'] as String,
          explanation: item['explanation'] as String,
          cefrLevel: Value(item['cefrLevel'] as String? ?? 'A2'),
        ),
        mode: InsertMode.insertOrIgnore,
      );
    }
  }

  Future<void> _seedIbUnits({String? rawOverride}) async {
    final raw = rawOverride ??
        await SeedAssetLoader.instance.loadString('assets/seed/ib_inquiry_seed.json');
    final list = jsonDecode(raw) as List;
    for (final item in list) {
      await into(ibInquiryUnits).insert(
        IbInquiryUnitsCompanion.insert(
          id: item['id'] as String,
          title: item['title'] as String,
          phase: item['phase'] as String,
          globalContext: item['globalContext'] as String,
          keyConcept: item['keyConcept'] as String,
          relatedConceptsJson: jsonEncode(item['relatedConcepts']),
          statementOfInquiry: item['statementOfInquiry'] as String,
          inquiryQuestionsJson: jsonEncode(item['inquiryQuestions']),
          criteriaTasksJson: jsonEncode(item['criteriaTasks']),
        ),
        mode: InsertMode.insertOrIgnore,
      );
    }
  }

  Future<void> _seedSrsCards({String? rawOverride}) async {
    final raw = rawOverride ??
        await SeedAssetLoader.instance.loadString('assets/seed/srs_seed.json');
    final list = jsonDecode(raw) as List;
    final now = DateTime.now();
    for (final item in list) {
      await into(srsCards).insert(
        SrsCardsCompanion.insert(
          id: item['id'] as String,
          frontEnglish: item['frontEnglish'] as String,
          backRussian: item['backRussian'] as String,
          transcriptionIpa: Value(item['transcriptionIpa'] as String?),
          level: Value(item['level'] as String? ?? 'B1'),
          category: Value(item['category'] as String? ?? 'OGE_Topic'),
          exampleSentence: Value(item['exampleSentence'] as String?),
          exampleTranslation: Value(item['exampleTranslation'] as String?),
          dueAt: now,
        ),
        mode: InsertMode.insertOrIgnore,
      );
    }
  }

  Future<void> _seedGoals({String? rawOverride}) async {
    final raw = rawOverride ??
        await SeedAssetLoader.instance.loadString('assets/seed/goals_seed.json');
    final list = jsonDecode(raw) as List;
    for (final item in list) {
      await into(studyGoals).insert(
        StudyGoalsCompanion.insert(
          id: item['id'] as String,
          title: item['title'] as String,
          description: item['description'] as String,
          category: item['category'] as String,
          targetValue: item['targetValue'] as int,
          currentValue: item['currentValue'] as int,
          unit: item['unit'] as String,
          deadlineDays: item['deadlineDays'] as int,
          isPrimary: Value(item['isPrimary'] as bool? ?? false),
        ),
        mode: InsertMode.insertOrIgnore,
      );
    }
  }

  Future<void> _seedBadges({String? rawOverride}) async {
    final raw = rawOverride ??
        await SeedAssetLoader.instance.loadString('assets/seed/badges_seed.json');
    final list = jsonDecode(raw) as List;
    for (final item in list) {
      await into(userBadges).insert(
        UserBadgesCompanion.insert(
          id: item['id'] as String,
          title: item['title'] as String,
          description: item['description'] as String,
          icon: item['icon'] as String,
          category: item['category'] as String,
          isUnlocked: Value(item['isUnlocked'] as bool? ?? false),
        ),
        mode: InsertMode.insertOrIgnore,
      );
    }
  }
}
