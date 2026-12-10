import 'dart:convert';
import 'package:flutter/services.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/exceptions/app_exceptions.dart';
import '../../../../core/services/storage_service.dart';
import '../models/notice_model.dart';

/// Local data source responsible for loading the seed JSON notices from assets
/// and persisting/merging committed read flags in [StorageService].
class NoticeLocalDataSource {
  NoticeLocalDataSource({
    required StorageService storageService,
    AssetBundle? assetBundle,
    String assetPath = AppConstants.noticesMockAssetPath,
  }) : _storage = storageService,
       _assetBundle = assetBundle ?? rootBundle,
       _assetPath = assetPath;

  final StorageService _storage;
  final AssetBundle _assetBundle;
  final String _assetPath;

  /// Loads the raw seed notices from `assets/mock/notices.json`.
  Future<List<NoticeModel>> loadSeedNotices() async {
    try {
      final rawJson = await _assetBundle.loadString(_assetPath);
      final decoded = jsonDecode(rawJson);
      if (decoded is! Map<String, dynamic> || decoded['notices'] is! List) {
        throw ParsingException('Invalid notices JSON root structure');
      }
      final list = decoded['notices'] as List<dynamic>;
      return list
          .map((item) => NoticeModel.fromJson(item as Map<String, dynamic>))
          .toList(growable: false);
    } on AppException {
      rethrow;
    } catch (e) {
      throw ParsingException('Failed to parse mock notices JSON: $e');
    }
  }

  /// Loads seed notices merged with persisted read-flag overrides.
  Future<List<NoticeModel>> loadMergedNotices() async {
    final seeds = await loadSeedNotices();
    final savedFlags = getPersistedReadFlags();
    if (savedFlags.isEmpty) return seeds;

    return seeds
        .map(
          (notice) => savedFlags.containsKey(notice.id)
              ? notice.copyWith(isRead: savedFlags[notice.id]!)
              : notice,
        )
        .toList(growable: false);
  }

  /// Returns the persisted map of `noticeId -> isRead`.
  Map<String, bool> getPersistedReadFlags() {
    try {
      final raw = _storage.getString(StorageKeys.noticeReadFlags);
      if (raw == null || raw.isEmpty) return const {};
      final decoded = jsonDecode(raw);
      if (decoded is! Map) return const {};
      return decoded.map(
        (key, value) => MapEntry(key.toString(), value == true),
      );
    } catch (_) {
      return const {};
    }
  }

  /// Persists a single notice read state, skipping redundant writes when unchanged.
  Future<void> saveReadFlag(String id, bool isRead) async {
    try {
      final current = Map<String, bool>.from(getPersistedReadFlags());
      if (current[id] == isRead) return;
      current[id] = isRead;
      final ok = await _storage.setString(
        StorageKeys.noticeReadFlags,
        jsonEncode(current),
      );
      if (!ok) {
        throw CacheException('Failed to persist read flag for $id');
      }
    } on AppException {
      rethrow;
    } catch (e) {
      throw CacheException('Storage write failed: $e');
    }
  }

  /// Persists read state for multiple notice IDs in a single storage write.
  Future<void> saveAllReadFlags(Iterable<String> ids, bool isRead) async {
    try {
      final current = Map<String, bool>.from(getPersistedReadFlags());
      var changed = false;
      for (final id in ids) {
        if (current[id] != isRead) {
          current[id] = isRead;
          changed = true;
        }
      }
      if (!changed) return;
      final ok = await _storage.setString(
        StorageKeys.noticeReadFlags,
        jsonEncode(current),
      );
      if (!ok) {
        throw CacheException('Failed to persist bulk read flags');
      }
    } on AppException {
      rethrow;
    } catch (e) {
      throw CacheException('Bulk storage write failed: $e');
    }
  }

  /// Clears all persisted read-state overrides.
  Future<void> clearReadFlags() async {
    try {
      await _storage.remove(StorageKeys.noticeReadFlags);
    } catch (e) {
      throw CacheException('Failed to clear persisted read flags: $e');
    }
  }
}
