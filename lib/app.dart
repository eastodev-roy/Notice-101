import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'core/constants/app_constants.dart';
import 'core/providers/theme_provider.dart';
import 'core/routes/app_pages.dart';
import 'core/theme/app_theme.dart';

/// Root widget for Notice 101.
///
/// Refactored from `GetMaterialApp` to `MaterialApp.router` with `go_router`,
/// `easy_localization`, and Riverpod theme state.
class Notice101App extends ConsumerStatefulWidget {
  const Notice101App({super.key, this.useGoogleFonts = true});

  final bool useGoogleFonts;

  @override
  ConsumerState<Notice101App> createState() => _Notice101AppState();
}

class _Notice101AppState extends ConsumerState<Notice101App> {
  late final GoRouter _router;

  @override
  void initState() {
    super.initState();
    _router = AppPages.createRouter();
  }

  @override
  void dispose() {
    _router.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final themeMode = ref.watch(themeModeControllerProvider);

    return MaterialApp.router(
      title: AppConstants.appName,
      debugShowCheckedModeBanner: false,
      localizationsDelegates: [
        ...context.localizationDelegates,
        ...GlobalMaterialLocalizations.delegates,
      ],
      supportedLocales: context.supportedLocales,
      locale: context.locale,
      themeMode: themeMode,
      theme: AppTheme.light(useGoogleFonts: widget.useGoogleFonts),
      darkTheme: AppTheme.dark(useGoogleFonts: widget.useGoogleFonts),
      routerConfig: _router,
    );
  }
}
