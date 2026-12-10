import 'package:material_ui/material_ui.dart';
import '../utils/app_colors.dart';

/// Material [ScaffoldMessenger] snackbar helper for Notice 101.
///
/// Replaces the legacy GetX snackbar helper while preserving a clean static API.
class SnackbarHelper {
  SnackbarHelper._();

  static void showErrorWithRetry(
    BuildContext context, {
    required String message,
    required String retryLabel,
    required VoidCallback onRetry,
  }) {
    final messenger = ScaffoldMessenger.maybeOf(context);
    if (messenger == null) return;

    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(message),
          duration: const Duration(seconds: 5),
          action: SnackBarAction(
            label: retryLabel,
            textColor: AppColors.snackbarAction,
            onPressed: onRetry,
          ),
        ),
      );
  }

  static void showUndoable(
    BuildContext context, {
    required String message,
    required String undoLabel,
    required VoidCallback onUndo,
  }) {
    final messenger = ScaffoldMessenger.maybeOf(context);
    if (messenger == null) return;

    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(message),
          duration: const Duration(seconds: 4),
          action: SnackBarAction(
            label: undoLabel,
            textColor: AppColors.snackbarAction,
            onPressed: onUndo,
          ),
        ),
      );
  }

  static void showInfo(BuildContext context, String message) {
    final messenger = ScaffoldMessenger.maybeOf(context);
    if (messenger == null) return;

    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(content: Text(message), duration: const Duration(seconds: 3)),
      );
  }
}
