import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import '../../../../core/localization/locale_keys.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/utils/relative_time_formatter.dart';
import '../../domain/entities/notice_entity.dart';

/// Expandable notice card supporting unread visual distinction without relying
/// on color alone, smooth in-place expansion, swipe-to-toggle read state, and
/// optional attachment chip.
class NoticeCard extends StatelessWidget {
  const NoticeCard({
    super.key,
    required this.notice,
    required this.isExpanded,
    required this.onTap,
    required this.onSwipeToggleRead,
    this.onAttachmentTap,
  });

  final NoticeEntity notice;
  final bool isExpanded;
  final VoidCallback onTap;
  final Future<void> Function() onSwipeToggleRead;
  final ValueChanged<NoticeEntity>? onAttachmentTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final noticeColors = context.noticeColors;
    final langCode = context.locale.languageCode;
    final title = notice.localizedTitle(langCode);
    final body = notice.localizedBody(langCode);
    final categoryLabel = _localizedCategory(notice.category);
    final relativeTime = RelativeTimeFormatter.format(
      notice.publishedAt,
      languageCode: langCode,
    );

    final isUnread = !notice.isRead;
    final cardBg = isUnread
        ? noticeColors.unreadCardBg
        : noticeColors.readCardBg;
    final cardBorder = isUnread
        ? noticeColors.unreadCardBorder
        : noticeColors.readCardBorder;
    final iconBg = isUnread
        ? noticeColors.iconContainerBg
        : noticeColors.readIconContainerBg;
    final iconColor = isUnread
        ? theme.colorScheme.primary
        : noticeColors.mutedText;

    final semanticLabel = isUnread
        ? LocaleKeys.a11yNoticeUnread.tr(
            namedArgs: {
              'title': title,
              'category': categoryLabel,
              'time': relativeTime,
            },
          )
        : LocaleKeys.a11yNoticeRead.tr(
            namedArgs: {
              'title': title,
              'category': categoryLabel,
              'time': relativeTime,
            },
          );

    final swipeHint = isUnread
        ? LocaleKeys.swipeMarkRead.tr()
        : LocaleKeys.swipeMarkUnread.tr();
    final swipeIcon = isUnread
        ? Icons.mark_email_read_outlined
        : Icons.mark_email_unread_outlined;

    return Semantics(
      button: true,
      label: semanticLabel,
      value: isExpanded
          ? LocaleKeys.a11yNoticeExpanded.tr()
          : LocaleKeys.a11yNoticeCollapsed.tr(),
      child: Dismissible(
        key: ValueKey('dismiss_${notice.id}'),
        direction: DismissDirection.horizontal,
        confirmDismiss: (_) async {
          await onSwipeToggleRead();
          return false;
        },
        background: _SwipeBackground(
          alignment: AlignmentDirectional.centerStart,
          icon: swipeIcon,
          label: swipeHint,
        ),
        secondaryBackground: _SwipeBackground(
          alignment: AlignmentDirectional.centerEnd,
          icon: swipeIcon,
          label: swipeHint,
        ),
        child: Material(
          color: cardBg,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
            side: BorderSide(color: cardBorder, width: isUnread ? 1.25 : 1.0),
          ),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: onTap,
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.md),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: AppSpacing.cardIconSize,
                        height: AppSpacing.cardIconSize,
                        decoration: BoxDecoration(
                          color: iconBg.withValues(alpha: 0.8),
                          borderRadius: BorderRadius.circular(
                            AppSpacing.radiusMd,
                          ),
                        ),
                        child: Icon(
                          _categoryIcon(notice.category),
                          color: iconColor,
                          size: 22,
                        ),
                      ),
                      const SizedBox(width: AppSpacing.sm),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                  child: Text(
                                    title,
                                    style: theme.textTheme.titleMedium
                                        ?.copyWith(
                                          fontWeight: isUnread
                                              ? FontWeight.w700
                                              : FontWeight.w500,
                                          color: isUnread
                                              ? theme.colorScheme.onSurface
                                              : theme.colorScheme.onSurface
                                                    .withValues(alpha: 0.72),
                                        ),
                                  ),
                                ),
                                if (isUnread) ...[
                                  const SizedBox(width: AppSpacing.xs),
                                  _NewBadge(label: LocaleKeys.badgeNew.tr()),
                                ],
                              ],
                            ),
                            const SizedBox(height: AppSpacing.xxs),
                            Text(
                              '$relativeTime • $categoryLabel',
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: isUnread
                                    ? theme.colorScheme.onSurfaceVariant
                                    : noticeColors.mutedText,
                                fontWeight: isUnread
                                    ? FontWeight.w500
                                    : FontWeight.w400,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: AppSpacing.xxs),
                      Padding(
                        padding: const EdgeInsets.only(top: 2),
                        child: AnimatedRotation(
                          turns: isExpanded ? 0.5 : 0.0,
                          duration: const Duration(milliseconds: 220),
                          child: Icon(
                            Icons.keyboard_arrow_down_rounded,
                            color: noticeColors.mutedText,
                            size: 20,
                          ),
                        ),
                      ),
                    ],
                  ),
                  AnimatedSize(
                    duration: const Duration(milliseconds: 220),
                    curve: Curves.easeInOut,
                    alignment: Alignment.topCenter,
                    child: isExpanded
                        ? Padding(
                            padding: const EdgeInsets.only(
                              top: AppSpacing.sm,
                              left: AppSpacing.cardIconSize + AppSpacing.sm,
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Divider(height: 1),
                                const SizedBox(height: AppSpacing.sm),
                                Text(
                                  body,
                                  style: theme.textTheme.bodyMedium?.copyWith(
                                    height: 1.5,
                                    color: theme.colorScheme.onSurface,
                                  ),
                                ),
                                if (notice.hasAttachment) ...[
                                  const SizedBox(height: AppSpacing.sm),
                                  ActionChip(
                                    avatar: Icon(
                                      Icons.attach_file_rounded,
                                      size: 16,
                                      color: theme.colorScheme.primary,
                                    ),
                                    label: Text(
                                      notice.attachmentLabel ??
                                          LocaleKeys.attachmentTitle.tr(),
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                    onPressed: onAttachmentTap == null
                                        ? null
                                        : () => onAttachmentTap!(notice),
                                    backgroundColor:
                                        noticeColors.iconContainerBg,
                                    side: BorderSide(
                                      color: noticeColors.unreadCardBorder,
                                    ),
                                  ),
                                ],
                              ],
                            ),
                          )
                        : const SizedBox.shrink(),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  IconData _categoryIcon(NoticeCategory category) {
    return switch (category) {
      NoticeCategory.exams => Icons.campaign_rounded,
      NoticeCategory.classes => Icons.videocam_rounded,
      NoticeCategory.general => Icons.info_outline_rounded,
    };
  }

  String _localizedCategory(NoticeCategory category) {
    return switch (category) {
      NoticeCategory.exams => LocaleKeys.categoryExams.tr(),
      NoticeCategory.classes => LocaleKeys.categoryClasses.tr(),
      NoticeCategory.general => LocaleKeys.categoryGeneral.tr(),
    };
  }
}

//========================New Badge Widget========================
class _NewBadge extends StatelessWidget {
  const _NewBadge({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    final noticeColors = context.noticeColors;
    final theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.xs,
        vertical: 2,
      ),
      child: Text(
        label,
        style: theme.textTheme.labelSmall?.copyWith(
          color: noticeColors.unreadBadgeText,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

//========================Swipe Background========================
class _SwipeBackground extends StatelessWidget {
  const _SwipeBackground({
    required this.alignment,
    required this.icon,
    required this.label,
  });

  final AlignmentGeometry alignment;
  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final noticeColors = context.noticeColors;

    return Container(
      alignment: alignment,
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
      decoration: BoxDecoration(
        color: noticeColors.iconContainerBg,
        borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: theme.colorScheme.primary, size: 20),
          const SizedBox(width: AppSpacing.xs),
          Text(
            label,
            style: theme.textTheme.labelLarge?.copyWith(
              color: theme.colorScheme.primary,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}
