import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../constants/app_constants.dart';
import '../di/dependency_injection.dart';
import '../services/storage_service.dart';
import 'locale_keys.dart';

part 'locale_controller.g.dart';

/// Persisted locale controller bridging Riverpod and `easy_localization`.
@Riverpod(keepAlive: true)
class LocaleController extends _$LocaleController {
  @override
  Locale build() {
    final storage = ref.watch(storageServiceProvider);
    return LocaleKeys.parseLocale(
      storage.getString(StorageKeys.selectedLanguage),
    );
  }

  Future<void> toggleLocale(BuildContext context) async {
    final isBangla = context.locale.languageCode == 'bn';
    final nextLocale = isBangla
        ? AppConstants.englishLocale
        : AppConstants.banglaLocale;

    state = nextLocale;
    await context.setLocale(nextLocale);
    final storage = ref.read(storageServiceProvider);
    await storage.setString(
      StorageKeys.selectedLanguage,
      nextLocale.languageCode,
    );
  }
}
