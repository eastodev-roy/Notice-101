import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import '../../../../core/localization/locale_keys.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_theme.dart';

/// Friendly empty state supporting both empty notice list and "all caught up"
/// under the Unread filter, while preserving pull-to-refresh.
class NoticeEmpty extends StatelessWidget {
  const NoticeEmpty({super.key, required this.isUnreadFilter});

  final bool isUnreadFilter;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final noticeColors = context.noticeColors;

    final title = isUnreadFilter
        ? LocaleKeys.unreadEmptyTitle.tr()
        : LocaleKeys.emptyTitle.tr();
    final subtitle = isUnreadFilter
        ? LocaleKeys.unreadEmptySubtitle.tr()
        : LocaleKeys.emptySubtitle.tr();
    final icon = isUnreadFilter
        ? Icons.mark_email_read_outlined
        : Icons.campaign_rounded;

    return LayoutBuilder(
      builder: (context, constraints) {
        return SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: constraints.maxHeight),
            child: Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.xl,
                  vertical: AppSpacing.xxl,
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: AppSpacing.emptyIconBadgeSize,
                      height: AppSpacing.emptyIconBadgeSize,
                      decoration: BoxDecoration(
                        color: noticeColors.iconContainerBg,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        icon,
                        size: 38,
                        color: theme.colorScheme.primary,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.lg),
                    Text(
                      title,
                      textAlign: TextAlign.center,
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                        color: theme.colorScheme.onSurface,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    Text(
                      subtitle,
                      textAlign: TextAlign.center,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
