import 'package:material_ui/material_ui.dart';

/// Application-wide constants for Notice 101.
class AppConstants {
  AppConstants._();

  static const String appName = 'Notice 101';

  /// Assessment requirement: 5-second delay for GET /notices so the skeleton
  /// loading state remains clearly visible.
  static const Duration mockGetDelay = Duration(seconds: 5);

  /// Assessment requirement: ~500 ms delay for POST mutations so optimistic UI
  /// updates and rollback transitions are observable.
  static const Duration mockPostDelay = Duration(milliseconds: 500);

  static const Locale englishLocale = Locale('en');
  static const Locale banglaLocale = Locale('bn');
  static const List<Locale> supportedLocales = [englishLocale, banglaLocale];

  static const String translationsPath = 'assets/translations';
  static const String noticesMockAssetPath = 'assets/mock/notices.json';
}
