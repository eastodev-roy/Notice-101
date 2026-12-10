import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';
import '../utils/app_colors.dart';
import 'app_spacing.dart';

/// Semantic extension colors for notice read/unread visual hierarchy and shimmers.
@immutable
class NoticeThemeColors extends ThemeExtension<NoticeThemeColors> {
  const NoticeThemeColors({
    required this.unreadCardBg,
    required this.unreadCardBorder,
    required this.readCardBg,
    required this.readCardBorder,
    required this.unreadBadgeBg,
    required this.unreadBadgeText,
    required this.iconContainerBg,
    required this.readIconContainerBg,
    required this.mutedText,
    required this.shimmerBase,
    required this.shimmerHighlight,
    required this.errorSurface,
  });

  final Color unreadCardBg;
  final Color unreadCardBorder;
  final Color readCardBg;
  final Color readCardBorder;
  final Color unreadBadgeBg;
  final Color unreadBadgeText;
  final Color iconContainerBg;
  final Color readIconContainerBg;
  final Color mutedText;
  final Color shimmerBase;
  final Color shimmerHighlight;
  final Color errorSurface;

  static const light = NoticeThemeColors(
    unreadCardBg: AppColors.lightSurface,
    unreadCardBorder: Color(0xFFB7E4EF),
    readCardBg: AppColors.lightReadSurface,
    readCardBorder: AppColors.lightReadBorder,
    unreadBadgeBg: AppColors.primarySurface,
    unreadBadgeText: AppColors.primaryDark,
    iconContainerBg: AppColors.primarySurface,
    readIconContainerBg: AppColors.lightIconSurface,
    mutedText: AppColors.lightMutedText,
    shimmerBase: AppColors.shimmerBaseLight,
    shimmerHighlight: AppColors.shimmerHighlightLight,
    errorSurface: AppColors.errorSurface,
  );

  static const dark = NoticeThemeColors(
    unreadCardBg: AppColors.darkSurface,
    unreadCardBorder: Color(0xFF1A5266),
    readCardBg: AppColors.darkReadSurface,
    readCardBorder: AppColors.darkReadBorder,
    unreadBadgeBg: AppColors.darkPrimarySurface,
    unreadBadgeText: Color(0xFF67E8F9),
    iconContainerBg: AppColors.darkPrimarySurface,
    readIconContainerBg: Color(0xFF182831),
    mutedText: AppColors.darkMutedText,
    shimmerBase: AppColors.shimmerBaseDark,
    shimmerHighlight: AppColors.shimmerHighlightDark,
    errorSurface: AppColors.darkErrorSurface,
  );

  @override
  NoticeThemeColors copyWith({
    Color? unreadCardBg,
    Color? unreadCardBorder,
    Color? readCardBg,
    Color? readCardBorder,
    Color? unreadBadgeBg,
    Color? unreadBadgeText,
    Color? iconContainerBg,
    Color? readIconContainerBg,
    Color? mutedText,
    Color? shimmerBase,
    Color? shimmerHighlight,
    Color? errorSurface,
  }) {
    return NoticeThemeColors(
      unreadCardBg: unreadCardBg ?? this.unreadCardBg,
      unreadCardBorder: unreadCardBorder ?? this.unreadCardBorder,
      readCardBg: readCardBg ?? this.readCardBg,
      readCardBorder: readCardBorder ?? this.readCardBorder,
      unreadBadgeBg: unreadBadgeBg ?? this.unreadBadgeBg,
      unreadBadgeText: unreadBadgeText ?? this.unreadBadgeText,
      iconContainerBg: iconContainerBg ?? this.iconContainerBg,
      readIconContainerBg: readIconContainerBg ?? this.readIconContainerBg,
      mutedText: mutedText ?? this.mutedText,
      shimmerBase: shimmerBase ?? this.shimmerBase,
      shimmerHighlight: shimmerHighlight ?? this.shimmerHighlight,
      errorSurface: errorSurface ?? this.errorSurface,
    );
  }

  @override
  NoticeThemeColors lerp(ThemeExtension<NoticeThemeColors>? other, double t) {
    if (other is! NoticeThemeColors) return this;
    return NoticeThemeColors(
      unreadCardBg: Color.lerp(unreadCardBg, other.unreadCardBg, t)!,
      unreadCardBorder: Color.lerp(
        unreadCardBorder,
        other.unreadCardBorder,
        t,
      )!,
      readCardBg: Color.lerp(readCardBg, other.readCardBg, t)!,
      readCardBorder: Color.lerp(readCardBorder, other.readCardBorder, t)!,
      unreadBadgeBg: Color.lerp(unreadBadgeBg, other.unreadBadgeBg, t)!,
      unreadBadgeText: Color.lerp(unreadBadgeText, other.unreadBadgeText, t)!,
      iconContainerBg: Color.lerp(iconContainerBg, other.iconContainerBg, t)!,
      readIconContainerBg: Color.lerp(
        readIconContainerBg,
        other.readIconContainerBg,
        t,
      )!,
      mutedText: Color.lerp(mutedText, other.mutedText, t)!,
      shimmerBase: Color.lerp(shimmerBase, other.shimmerBase, t)!,
      shimmerHighlight: Color.lerp(
        shimmerHighlight,
        other.shimmerHighlight,
        t,
      )!,
      errorSurface: Color.lerp(errorSurface, other.errorSurface, t)!,
    );
  }
}

/// Centralized Material 3 light and dark theme definitions for Notice 101.
class AppTheme {
  AppTheme._();

  static ThemeData light({bool useGoogleFonts = true}) {
    const colorScheme = ColorScheme(
      brightness: Brightness.light,
      primary: AppColors.primary,
      onPrimary: Colors.white,
      primaryContainer: AppColors.primarySurface,
      onPrimaryContainer: AppColors.primaryText,
      secondary: AppColors.primaryDark,
      onSecondary: Colors.white,
      secondaryContainer: AppColors.primarySurface,
      onSecondaryContainer: AppColors.primaryText,
      error: AppColors.error,
      onError: Colors.white,
      errorContainer: AppColors.errorSurface,
      onErrorContainer: AppColors.error,
      surface: AppColors.lightSurface,
      onSurface: AppColors.primaryText,
      onSurfaceVariant: AppColors.lightSecondaryText,
      outline: AppColors.lightBorder,
      outlineVariant: AppColors.lightReadBorder,
    );

    return _buildTheme(
      colorScheme: colorScheme,
      scaffoldBg: AppColors.lightBackground,
      snackbarBg: AppColors.snackbarLightBg,
      noticeColors: NoticeThemeColors.light,
      useGoogleFonts: useGoogleFonts,
    );
  }

  static ThemeData dark({bool useGoogleFonts = true}) {
    const colorScheme = ColorScheme(
      brightness: Brightness.dark,
      primary: Color(0xFF22D3EE),
      onPrimary: Color(0xFF06202A),
      primaryContainer: AppColors.darkPrimarySurface,
      onPrimaryContainer: AppColors.darkPrimaryText,
      secondary: AppColors.primary,
      onSecondary: Colors.white,
      secondaryContainer: AppColors.darkPrimarySurface,
      onSecondaryContainer: AppColors.darkPrimaryText,
      error: AppColors.darkError,
      onError: Color(0xFF2A090B),
      errorContainer: AppColors.darkErrorSurface,
      onErrorContainer: AppColors.darkError,
      surface: AppColors.darkSurface,
      onSurface: AppColors.darkPrimaryText,
      onSurfaceVariant: AppColors.darkSecondaryText,
      outline: AppColors.darkBorder,
      outlineVariant: AppColors.darkReadBorder,
    );

    return _buildTheme(
      colorScheme: colorScheme,
      scaffoldBg: AppColors.darkBackground,
      snackbarBg: AppColors.snackbarDarkBg,
      noticeColors: NoticeThemeColors.dark,
      useGoogleFonts: useGoogleFonts,
    );
  }

  static ThemeData _buildTheme({
    required ColorScheme colorScheme,
    required Color scaffoldBg,
    required Color snackbarBg,
    required NoticeThemeColors noticeColors,
    required bool useGoogleFonts,
  }) {
    final baseTextTheme = ThemeData(
      brightness: colorScheme.brightness,
      useMaterial3: true,
    ).textTheme;

    final textTheme = useGoogleFonts
        ? _applyPlusJakartaSans(baseTextTheme, colorScheme.onSurface)
        : baseTextTheme.apply(
            bodyColor: colorScheme.onSurface,
            displayColor: colorScheme.onSurface,
          );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: scaffoldBg,
      textTheme: textTheme,
      extensions: [noticeColors],
      appBarTheme: AppBarTheme(
        backgroundColor: scaffoldBg,
        foregroundColor: colorScheme.onSurface,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        titleTextStyle: textTheme.headlineSmall?.copyWith(
          fontWeight: FontWeight.w700,
          color: colorScheme.onSurface,
        ),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: colorScheme.surface,
        selectedColor: colorScheme.primary,
        side: BorderSide(color: colorScheme.outline),
        shape: const StadiumBorder(),
        labelStyle: textTheme.labelLarge?.copyWith(
          fontWeight: FontWeight.w600,
          color: colorScheme.onSurface,
        ),
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.sm,
          vertical: AppSpacing.xs,
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: colorScheme.primary,
          foregroundColor: colorScheme.onPrimary,
          minimumSize: const Size(0, AppSpacing.minTouchTarget),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
          ),
          textStyle: textTheme.labelLarge?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: colorScheme.primary,
          minimumSize: const Size(0, 40),
          textStyle: textTheme.labelLarge?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: snackbarBg,
        contentTextStyle: textTheme.bodyMedium?.copyWith(
          color: Colors.white,
          fontWeight: FontWeight.w500,
        ),
        actionTextColor: AppColors.snackbarAction,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
        ),
      ),
      dividerTheme: DividerThemeData(
        color: colorScheme.outlineVariant,
        thickness: 1,
      ),
    );
  }

  static TextTheme _applyPlusJakartaSans(TextTheme base, Color textColor) {
    TextStyle? styled(TextStyle? style) {
      if (style == null) return null;
      return GoogleFonts.plusJakartaSans(
        textStyle: style.copyWith(
          color: textColor,
          fontFamilyFallback: const ['Noto Sans Bengali', 'sans-serif'],
        ),
      );
    }

    return base.copyWith(
      displayLarge: styled(base.displayLarge),
      displayMedium: styled(base.displayMedium),
      displaySmall: styled(base.displaySmall),
      headlineLarge: styled(base.headlineLarge),
      headlineMedium: styled(base.headlineMedium),
      headlineSmall: styled(base.headlineSmall),
      titleLarge: styled(base.titleLarge),
      titleMedium: styled(base.titleMedium),
      titleSmall: styled(base.titleSmall),
      bodyLarge: styled(base.bodyLarge),
      bodyMedium: styled(base.bodyMedium),
      bodySmall: styled(base.bodySmall),
      labelLarge: styled(base.labelLarge),
      labelMedium: styled(base.labelMedium),
      labelSmall: styled(base.labelSmall),
    );
  }
}

extension NoticeThemeContextX on BuildContext {
  NoticeThemeColors get noticeColors =>
      Theme.of(this).extension<NoticeThemeColors>() ?? NoticeThemeColors.light;
}
