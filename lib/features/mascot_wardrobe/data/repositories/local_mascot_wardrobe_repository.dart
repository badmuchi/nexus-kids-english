import 'dart:convert';
import 'package:drift/drift.dart';
import '../../../../core/content/seed_asset_loader.dart';
import '../../../../core/database/app_database.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/result/result.dart';
import '../../domain/entities/mascot_accessory_entity.dart';
import '../../domain/repositories/mascot_wardrobe_repository.dart';

class LocalMascotWardrobeRepository implements MascotWardrobeRepository {
  final AppDatabase? _db;
  List<MascotAccessoryEntity>? _accessories;
  List<BadgeEntity>? _badges;
  int _badgesRevision = -1;
  String? _equippedHatId = 'acc_headphones';

  LocalMascotWardrobeRepository([this._db]);

  Future<List<Map<String, dynamic>>> _loadAccessoryTemplates() async {
    final raw = await SeedAssetLoader.instance.loadString('assets/seed/mascot_rewards_seed.json');
    final data = jsonDecode(raw) as Map<String, dynamic>;
    return (data['accessories'] as List).cast<Map<String, dynamic>>();
  }

  @override
  Future<Result<List<MascotAccessoryEntity>>> getAccessories() async {
    try {
      final templates = await _loadAccessoryTemplates();
      if (_db != null) {
        final profile = await _db.getOrCreateMascotProfile();
        List<String> unlockedIds = const ['acc_headphones', 'acc_detective_hat'];
        try {
          unlockedIds =
              (jsonDecode(profile.unlockedAccessoryIdsJson) as List).cast<String>();
        } catch (_) {}
        final unlockedSet = unlockedIds.toSet();
        final equippedId = profile.equippedAccessoryId;

        final result = templates.map((item) {
          final id = item['id'] as String;
          final defaultUnlocked = item['isUnlocked'] as bool? ?? false;
          return MascotAccessoryEntity(
            id: id,
            name: item['name'] as String,
            emoji: item['emoji'] as String,
            slot: item['slot'] as String,
            costXp: item['costXp'] as int,
            description: item['description'] as String,
            isUnlocked: unlockedSet.contains(id) || defaultUnlocked,
            isEquipped: id == equippedId,
          );
        }).toList();
        _accessories = result;
        return Result.success(result);
      }

      _accessories ??= templates.map((item) {
        final id = item['id'] as String;
        return MascotAccessoryEntity(
          id: id,
          name: item['name'] as String,
          emoji: item['emoji'] as String,
          slot: item['slot'] as String,
          costXp: item['costXp'] as int,
          description: item['description'] as String,
          isUnlocked: item['isUnlocked'] as bool? ?? false,
          isEquipped: id == _equippedHatId,
        );
      }).toList();

      final result = _accessories!
          .map((a) => a.copyWith(isEquipped: a.id == _equippedHatId))
          .toList();
      return Result.success(result);
    } catch (e, st) {
      return Result.failure(DatabaseFailure('Не удалось загрузить гардероб Спарки: $e', st));
    }
  }

  @override
  Future<Result<List<BadgeEntity>>> getBadges() async {
    try {
      final rev = SeedAssetLoader.instance.contentRevision;
      if (_badges == null || _badgesRevision != rev) {
        final raw = await SeedAssetLoader.instance.loadString('assets/seed/mascot_rewards_seed.json');
        _badgesRevision = rev;
        final data = jsonDecode(raw) as Map<String, dynamic>;
        final badgeList = data['badges'] as List;
        _badges = badgeList.map((item) {
          return BadgeEntity(
            id: item['id'] as String,
            title: item['title'] as String,
            emoji: item['emoji'] as String,
            description: item['description'] as String,
            isUnlocked: item['isUnlocked'] as bool? ?? false,
          );
        }).toList();
      }
      return Result.success(_badges!);
    } catch (e, st) {
      return Result.failure(DatabaseFailure('Не удалось загрузить бейджи: $e', st));
    }
  }

  @override
  Future<Result<void>> equipAccessory(String id) async {
    try {
      if (_db != null) {
        final profile = await _db.getOrCreateMascotProfile();
        final newEquipped = profile.equippedAccessoryId == id ? null : id;
        await _db.updateMascotProfile(
          MascotProfilesCompanion(
            equippedAccessoryId: Value(newEquipped),
            updatedAt: Value(DateTime.now()),
          ),
        );
        return const Result.success(null);
      }
      _equippedHatId = _equippedHatId == id ? null : id;
      return const Result.success(null);
    } catch (e, st) {
      return Result.failure(DatabaseFailure('Не удалось надеть аксессуар: $e', st));
    }
  }

  @override
  Future<Result<void>> unlockAccessory(String id) async {
    try {
      if (_db != null) {
        final templates = await _loadAccessoryTemplates();
        final item = templates.where((e) => e['id'] == id).firstOrNull;
        if (item == null) {
          return Result.failure(DatabaseFailure('Аксессуар $id не найден'));
        }
        final costXp = item['costXp'] as int;
        final profile = await _db.getOrCreateMascotProfile();
        List<String> unlockedIds = [];
        try {
          unlockedIds =
              (jsonDecode(profile.unlockedAccessoryIdsJson) as List).cast<String>();
        } catch (_) {}

        if (unlockedIds.contains(id)) {
          return const Result.success(null);
        }
        if (profile.xp < costXp) {
          return Result.failure(
            ValidationFailure('Недостаточно XP! Нужно ещё ${costXp - profile.xp} XP.'),
          );
        }

        final updatedUnlocked = [...unlockedIds, id];
        await _db.updateMascotProfile(
          MascotProfilesCompanion(
            xp: Value(profile.xp - costXp),
            unlockedAccessoryIdsJson: Value(jsonEncode(updatedUnlocked)),
            equippedAccessoryId: Value(id),
            updatedAt: Value(DateTime.now()),
          ),
        );
        return const Result.success(null);
      }

      if (_accessories != null) {
        final index = _accessories!.indexWhere((a) => a.id == id);
        if (index != -1) {
          _accessories![index] = _accessories![index].copyWith(isUnlocked: true);
        }
      }
      return const Result.success(null);
    } catch (e, st) {
      return Result.failure(DatabaseFailure('Не удалось открыть аксессуар: $e', st));
    }
  }
}
