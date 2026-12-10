import 'package:shared_preferences/shared_preferences.dart';

/// A clean-architecture wrapper around [SharedPreferences] for persistent
/// key-value storage.
///
/// Reused from the starter project and refactored for Riverpod dependency
/// injection in Notice 101.
class StorageService {
  StorageService([SharedPreferences? prefs]) : _prefs = prefs;

  SharedPreferences? _prefs;

  /// Initializes the underlying [SharedPreferences] instance.
  Future<void> init() async {
    _prefs ??= await SharedPreferences.getInstance();
  }

  SharedPreferences get _instance {
    final prefs = _prefs;
    if (prefs == null) {
      throw StateError('StorageService.init() must be called before use.');
    }
    return prefs;
  }

  Future<bool> setString(String key, String value) =>
      _instance.setString(key, value);

  String? getString(String key) => _instance.getString(key);

  Future<bool> setInt(String key, int value) => _instance.setInt(key, value);

  int? getInt(String key) => _instance.getInt(key);

  Future<bool> setDouble(String key, double value) =>
      _instance.setDouble(key, value);

  double? getDouble(String key) => _instance.getDouble(key);

  Future<bool> setBool(String key, bool value) => _instance.setBool(key, value);

  bool? getBool(String key) => _instance.getBool(key);

  Future<bool> setStringList(String key, List<String> value) =>
      _instance.setStringList(key, value);

  List<String>? getStringList(String key) => _instance.getStringList(key);

  bool containsKey(String key) => _instance.containsKey(key);

  Future<bool> remove(String key) => _instance.remove(key);

  Future<bool> clear() => _instance.clear();

  Set<String> getKeys() => _instance.getKeys();
}

/// Predefined key constants for [StorageService].
abstract class StorageKeys {
  StorageKeys._();

  static const String themeMode = 'notice101_theme_mode';
  static const String selectedLanguage = 'notice101_selected_language';
  static const String noticeReadFlags = 'notice101_read_flags';
}
