import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'app.dart';
import 'core/constants/app_constants.dart';
import 'core/di/dependency_injection.dart';
import 'core/localization/locale_keys.dart';
import 'core/services/storage_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();

  final storageService = StorageService();
  await storageService.init();

  final savedLocale = LocaleKeys.parseLocale(
    storageService.getString(StorageKeys.selectedLanguage),
  );

  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  runApp(
    EasyLocalization(
      supportedLocales: AppConstants.supportedLocales,
      path: AppConstants.translationsPath,
      fallbackLocale: AppConstants.englishLocale,
      startLocale: savedLocale,
      saveLocale: true,
      child: ProviderScope(
        overrides: [storageServiceProvider.overrideWithValue(storageService)],
        child: const Notice101App(),
      ),
    ),
  );
}
