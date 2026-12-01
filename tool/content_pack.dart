import 'dart:convert';
import 'dart:io';

/// Content pack validator, manifest builder, and batch importer for assets/seed.
///
/// Usage:
///   dart run tool/content_pack.dart validate
///   dart run tool/content_pack.dart manifest
///   dart run tool/content_pack.dart import-srs `<path_to_tsv_or_csv>`
///   dart run tool/content_pack.dart import-grammar `<path_to_tsv>`
void main(List<String> args) {
  final command = args.isEmpty ? 'validate' : args.first;
  switch (command) {
    case 'validate':
      final ok = validateAllSeeds();
      exit(ok ? 0 : 1);
    case 'manifest':
      final manifest = buildManifest();
      File('assets/seed/content_manifest.json').writeAsStringSync(
        '${const JsonEncoder.withIndent('  ').convert(manifest)}\n',
      );
      stdout.writeln(
        'Updated assets/seed/content_manifest.json (${(manifest['packs'] as List).length} packs).',
      );
      break;
    case 'import-srs':
      if (args.length < 2) {
        stderr.writeln('Usage: dart run tool/content_pack.dart import-srs <file.tsv>');
        exit(2);
      }
      importSrsFromFile(args[1]);
      break;
    case 'import-grammar':
      if (args.length < 2) {
        stderr.writeln('Usage: dart run tool/content_pack.dart import-grammar <file.tsv>');
        exit(2);
      }
      importGrammarFromFile(args[1]);
      break;
    default:
      stderr.writeln('Unknown command: $command');
      exit(2);
  }
}

const Set<String> _tableSeedFiles = {
  'oge_grammar_seed.json',
  'oge_word_formation_seed.json',
  'ib_inquiry_seed.json',
  'srs_seed.json',
  'goals_seed.json',
  'badges_seed.json',
};

String fnv1a64Hex(String input) {
  final bytes = utf8.encode(input);
  var hash = BigInt.parse('cbf29ce484222325', radix: 16);
  final prime = BigInt.parse('100000001b3', radix: 16);
  final mask = BigInt.parse('ffffffffffffffff', radix: 16);
  for (final b in bytes) {
    hash = hash ^ BigInt.from(b);
    hash = (hash * prime) & mask;
  }
  return hash.toRadixString(16).padLeft(16, '0');
}

Map<String, dynamic> buildManifest() {
  final seedDir = Directory('assets/seed');
  final files = seedDir
      .listSync()
      .whereType<File>()
      .where((f) => f.path.endsWith('.json') && !f.path.endsWith('content_manifest.json'))
      .toList()
    ..sort((a, b) => a.path.compareTo(b.path));

  final packs = <Map<String, dynamic>>[];
  for (final file in files) {
    final name = file.uri.pathSegments.last;
    final raw = file.readAsStringSync();
    final decoded = jsonDecode(raw);
    final itemCount = decoded is List ? decoded.length : 1;
    packs.add({
      'assetPath': 'assets/seed/$name',
      'fileName': name,
      'kind': _tableSeedFiles.contains(name) ? 'table' : 'json',
      'hash': fnv1a64Hex(raw),
      'itemCount': itemCount,
    });
  }
  return {
    'version': 1,
    'packs': packs,
  };
}

bool validateAllSeeds() {
  final seedDir = Directory('assets/seed');
  if (!seedDir.existsSync()) {
    stderr.writeln('ERROR: assets/seed directory not found.');
    return false;
  }
  final files = seedDir
      .listSync()
      .whereType<File>()
      .where((f) => f.path.endsWith('.json') && !f.path.endsWith('content_manifest.json'))
      .toList()
    ..sort((a, b) => a.path.compareTo(b.path));

  var allOk = true;
  for (final file in files) {
    final name = file.uri.pathSegments.last;
    final raw = file.readAsStringSync();
    dynamic decoded;
    try {
      decoded = jsonDecode(raw);
    } catch (e) {
      stderr.writeln('ERROR [$name]: Invalid JSON: $e');
      allOk = false;
      continue;
    }

    if (decoded is List) {
      final seenIds = <String>{};
      for (var i = 0; i < decoded.length; i++) {
        final item = decoded[i];
        if (item is! Map<String, dynamic>) {
          stderr.writeln('ERROR [$name#$i]: Expected object.');
          allOk = false;
          continue;
        }
        final id = item['id'];
        if (id is String && id.trim().isNotEmpty) {
          if (!seenIds.add(id)) {
            stderr.writeln('ERROR [$name#$i]: Duplicate id "$id".');
            allOk = false;
          }
        }
        allOk &= _validateSpecificItem(name, i, item);
      }
      stdout.writeln('OK   [$name]: ${decoded.length} items verified.');
    } else if (decoded is Map<String, dynamic>) {
      stdout.writeln('OK   [$name]: object verified.');
    } else {
      stderr.writeln('ERROR [$name]: Root must be List or Map.');
      allOk = false;
    }
  }

  final manifestFile = File('assets/seed/content_manifest.json');
  if (!manifestFile.existsSync()) {
    stderr.writeln('ERROR: assets/seed/content_manifest.json is missing. Run "manifest" command.');
    allOk = false;
  } else {
    try {
      final actual = jsonDecode(manifestFile.readAsStringSync()) as Map<String, dynamic>;
      final expected = buildManifest();
      if (jsonEncode(actual['packs']) != jsonEncode(expected['packs'])) {
        stderr.writeln(
          'ERROR: assets/seed/content_manifest.json is stale. Run: dart run tool/content_pack.dart manifest',
        );
        allOk = false;
      } else {
        stdout.writeln('OK   [content_manifest.json]: matches all seed files.');
      }
    } catch (e) {
      stderr.writeln('ERROR [content_manifest.json]: $e');
      allOk = false;
    }
  }

  return allOk;
}

bool _validateSpecificItem(String fileName, int idx, Map<String, dynamic> item) {
  List<String> requiredFields = switch (fileName) {
    'srs_seed.json' => ['id', 'frontEnglish', 'backRussian'],
    'oge_grammar_seed.json' => [
        'id',
        'baseWord',
        'sentenceBefore',
        'sentenceAfter',
        'correctAnswer',
        'acceptableAnswers',
        'ruleCategory',
        'ruleExplanation',
      ],
    'oge_word_formation_seed.json' => [
        'id',
        'baseWord',
        'sentenceBefore',
        'sentenceAfter',
        'correctAnswer',
        'acceptableAnswers',
        'partOfSpeech',
        'affix',
        'explanation',
      ],
    'irregular_verbs_seed.json' => ['id', 'v1', 'v2', 'v3', 'translation', 'rhymeGroup'],
    'reading_lab_seed.json' => ['id', 'title', 'grade', 'paragraphs', 'questions'],
    'sentence_puzzles_seed.json' => ['id', 'grade', 'words', 'correctSentence'],
    'minimal_pairs_seed.json' => ['id', 'wordA', 'wordB', 'ipaA', 'ipaB'],
    'vpr_seed.json' => ['id', 'grade', 'taskType', 'title'],
    'ib_inquiry_seed.json' => ['id', 'title', 'phase', 'globalContext', 'statementOfInquiry'],
    _ => const [],
  };

  for (final key in requiredFields) {
    final val = item[key];
    if (val == null || (val is String && val.trim().isEmpty)) {
      stderr.writeln('ERROR [$fileName#$idx]: Missing or empty "$key".');
      return false;
    }
  }
  return true;
}

void importSrsFromFile(String inputPath) {
  final srcFile = File(inputPath);
  if (!srcFile.existsSync()) {
    stderr.writeln('File not found: $inputPath');
    exit(2);
  }
  final srsFile = File('assets/seed/srs_seed.json');
  final existing = (jsonDecode(srsFile.readAsStringSync()) as List).cast<Map<String, dynamic>>();
  final existingWords = existing.map((e) => (e['frontEnglish'] as String).toLowerCase()).toSet();

  var maxNum = 0;
  for (final e in existing) {
    final m = RegExp(r'^srs_w_(\d+)$').firstMatch(e['id'] as String);
    if (m != null) {
      final n = int.parse(m.group(1)!);
      if (n > maxNum) maxNum = n;
    }
  }

  var added = 0;
  for (final line in srcFile.readAsLinesSync()) {
    final trimmed = line.trim();
    if (trimmed.isEmpty || trimmed.startsWith('#')) continue;
    final parts = trimmed.contains('\t')
        ? trimmed.split('\t')
        : trimmed.split(';');
    if (parts.length < 2) continue;
    final front = parts[0].trim();
    final back = parts[1].trim();
    if (front.isEmpty || back.isEmpty || existingWords.contains(front.toLowerCase())) {
      continue;
    }
    maxNum++;
    final nextId = 'srs_w_${maxNum.toString().padLeft(3, '0')}';
    existing.add({
      'id': nextId,
      'frontEnglish': front,
      'backRussian': back,
      'transcriptionIpa': parts.length > 2 && parts[2].trim().isNotEmpty ? parts[2].trim() : null,
      'level': parts.length > 3 && parts[3].trim().isNotEmpty ? parts[3].trim() : 'B1',
      'category': parts.length > 4 && parts[4].trim().isNotEmpty ? parts[4].trim() : 'Custom_Pack',
      'exampleSentence': parts.length > 5 && parts[5].trim().isNotEmpty ? parts[5].trim() : null,
      'exampleTranslation': parts.length > 6 && parts[6].trim().isNotEmpty ? parts[6].trim() : null,
    });
    existingWords.add(front.toLowerCase());
    added++;
  }

  srsFile.writeAsStringSync('${const JsonEncoder.withIndent('  ').convert(existing)}\n');
  final manifest = buildManifest();
  File('assets/seed/content_manifest.json').writeAsStringSync(
    '${const JsonEncoder.withIndent('  ').convert(manifest)}\n',
  );
  stdout.writeln('Imported $added new SRS cards into assets/seed/srs_seed.json and updated manifest.');
}

void importGrammarFromFile(String inputPath) {
  final srcFile = File(inputPath);
  if (!srcFile.existsSync()) {
    stderr.writeln('File not found: $inputPath');
    exit(2);
  }
  final gramFile = File('assets/seed/oge_grammar_seed.json');
  final existing = (jsonDecode(gramFile.readAsStringSync()) as List).cast<Map<String, dynamic>>();

  var maxNum = 0;
  for (final e in existing) {
    final m = RegExp(r'^og_gram_(\d+)$').firstMatch(e['id'] as String);
    if (m != null) {
      final n = int.parse(m.group(1)!);
      if (n > maxNum) maxNum = n;
    }
  }

  var added = 0;
  for (final line in srcFile.readAsLinesSync()) {
    final trimmed = line.trim();
    if (trimmed.isEmpty || trimmed.startsWith('#')) continue;
    final parts = trimmed.contains('\t') ? trimmed.split('\t') : trimmed.split(';');
    if (parts.length < 6) continue;
    maxNum++;
    final nextId = 'og_gram_${maxNum.toString().padLeft(3, '0')}';
    final correct = parts[3].trim();
    existing.add({
      'id': nextId,
      'baseWord': parts[0].trim().toUpperCase(),
      'sentenceBefore': parts[1].trim(),
      'sentenceAfter': parts[2].trim(),
      'correctAnswer': correct,
      'acceptableAnswers': [correct],
      'ruleCategory': parts[4].trim(),
      'ruleExplanation': parts[5].trim(),
      'cefrLevel': parts.length > 6 && parts[6].trim().isNotEmpty ? parts[6].trim() : 'B1',
    });
    added++;
  }

  gramFile.writeAsStringSync('${const JsonEncoder.withIndent('  ').convert(existing)}\n');
  final manifest = buildManifest();
  File('assets/seed/content_manifest.json').writeAsStringSync(
    '${const JsonEncoder.withIndent('  ').convert(manifest)}\n',
  );
  stdout.writeln('Imported $added grammar tasks into assets/seed/oge_grammar_seed.json.');
}
