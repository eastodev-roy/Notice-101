import 'package:material_ui/material_ui.dart';
import '../theme/app_spacing.dart';

/// Reusable theme-aware app bar adapted from the starter project.
class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  const CustomAppBar({
    super.key,
    required this.title,
    this.actions,
    this.centerTitle = false,
  });

  final String title;
  final List<Widget>? actions;
  final bool centerTitle;

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return AppBar(
      title: Text(
        title,
        style: theme.textTheme.headlineSmall?.copyWith(
          fontWeight: FontWeight.w700,
        ),
      ),
      centerTitle: centerTitle,
      actions: actions == null
          ? null
          : [...actions!, const SizedBox(width: AppSpacing.xs)],
    );
  }
}
