import 'package:material_ui/material_ui.dart';

/// Centralized color palette for Notice 101.
///
/// Assessment palette tokens:
/// - Primary: `#0891B2`
/// - Primary surface: `#E6F6FA`
/// - Primary text: `#0F2530`
/// - Error: `#E5484D`
class AppColors {
  AppColors._();

  // Assessment brand palette
  static const Color primary = Color(0xFF0891B2);
  static const Color primaryDark = Color(0xFF0E7490);
  static const Color primarySurface = Color(0xFFE6F6FA);
  static const Color primaryText = Color(0xFF0F2530);
  static const Color error = Color(0xFFE5484D);
  static const Color errorSurface = Color(0xFFFDECEC);

  // Light theme surfaces and neutrals
  static const Color lightBackground = Color(0xFFF8FAFC);
  static const Color lightSurface = Color(0xFFFFFFFF);
  static const Color lightReadSurface = Color(0xFFF3F6F8);
  static const Color lightBorder = Color(0xFFE2E8F0);
  static const Color lightReadBorder = Color(0xFFEBF0F4);
  static const Color lightSecondaryText = Color(0xFF526672);
  static const Color lightMutedText = Color(0xFF7B8E99);
  static const Color lightIconSurface = Color(0xFFEAF1F4);

  // Dark theme surfaces and neutrals
  static const Color darkBackground = Color(0xFF0B1419);
  static const Color darkSurface = Color(0xFF132028);
  static const Color darkReadSurface = Color(0xFF0F1920);
  static const Color darkPrimarySurface = Color(0xFF123642);
  static const Color darkBorder = Color(0xFF223540);
  static const Color darkReadBorder = Color(0xFF1A2A33);
  static const Color darkPrimaryText = Color(0xFFF1F5F9);
  static const Color darkSecondaryText = Color(0xFF9FB2BD);
  static const Color darkMutedText = Color(0xFF7A8F9B);
  static const Color darkErrorSurface = Color(0xFF3A1A1D);
  static const Color darkError = Color(0xFFF87171);

  // Snackbar & feedback
  static const Color snackbarLightBg = Color(0xFF0F2530);
  static const Color snackbarDarkBg = Color(0xFF1E323D);
  static const Color snackbarAction = Color(0xFF38BDF8);
  static const Color success = Color(0xFF0D9488);

  // Shimmer tokens
  static const Color shimmerBaseLight = Color(0xFFE2E8F0);
  static const Color shimmerHighlightLight = Color(0xFFF8FAFC);
  static const Color shimmerBaseDark = Color(0xFF1D2D36);
  static const Color shimmerHighlightDark = Color(0xFF2A3E4A);
}
