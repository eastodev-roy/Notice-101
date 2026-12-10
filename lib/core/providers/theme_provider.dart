import 'package:material_ui/material_ui.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../di/dependency_injection.dart';
import '../services/storage_service.dart';

part 'theme_provider.g.dart';

/// Persisted Light / Dark / System theme controller using Riverpod codegen.
@Riverpod(keepAlive: true)
class ThemeModeController extends _$ThemeModeController {
  @override
  ThemeMode build() {
    final storage = ref.watch(storageServiceProvider);
    return _decode(storage.getString(StorageKeys.themeMode));
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    state = mode;
    final storage = ref.read(storageServiceProvider);
    await storage.setString(StorageKeys.themeMode, mode.name);
  }

  ThemeMode _decode(String? value) {
    return switch (value) {
      'light' => ThemeMode.light,
      'dark' => ThemeMode.dark,
      _ => ThemeMode.system,
    };
  }
}
