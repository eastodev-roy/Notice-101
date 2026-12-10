import 'package:go_router/go_router.dart';
import '../../features/notices/presentation/screens/notice_screen.dart';
import 'app_routes.dart';

/// Centralized GoRouter configuration for Notice 101.
///
/// Replaces the legacy GetX `AppPages` configuration with a single-screen route
/// that opens directly onto [NoticeScreen].
abstract class AppPages {
  AppPages._();

  static GoRouter createRouter() {
    return GoRouter(
      initialLocation: AppRoutes.initial,
      routes: [
        GoRoute(
          path: AppRoutes.initial,
          name: 'notices',
          builder: (context, state) => const NoticeScreen(),
        ),
      ],
    );
  }
}
