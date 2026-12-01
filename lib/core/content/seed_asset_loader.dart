import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

/// Abstraction over reading seed JSONs with optional OTA database cache override.
class SeedAssetLoader extends ChangeNotifier {
  SeedAssetLoader._();

  static final SeedAssetLoader instance = SeedAssetLoader._();

  Future<String?> Function(String assetPath)? _cacheReader;
  final Map<String, String> _memoryOverrides = {};
  int _contentRevision = 0;

  int get contentRevision => _contentRevision;

  void attachCacheReader(Future<String?> Function(String assetPath) reader) {
    _cacheReader = reader;
  }

  /// Stores an OTA override in memory and notifies repositories to drop stale caches.
  void setMemoryOverride(String assetPath, String jsonPayload) {
    _memoryOverrides[assetPath] = jsonPayload;
    _contentRevision++;
    notifyListeners();
  }

  void bumpRevision() {
    _contentRevision++;
    notifyListeners();
  }

  Future<String> loadString(String assetPath) async {
    final mem = _memoryOverrides[assetPath];
    if (mem != null && mem.isNotEmpty) {
      return mem;
    }
    final reader = _cacheReader;
    if (reader != null) {
      try {
        final cached = await reader(assetPath);
        if (cached != null && cached.isNotEmpty) {
          _memoryOverrides[assetPath] = cached;
          return cached;
        }
      } catch (_) {}
    }
    return rootBundle.loadString(assetPath);
  }
}
