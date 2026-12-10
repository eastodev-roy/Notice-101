import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import '../../../../core/localization/locale_keys.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../domain/entities/notice_entity.dart';

/// Filter chips row for All, Unread, and category filters matching the
/// Notice 101 wireframe.
class NoticeFilterChips extends StatelessWidget {
  const NoticeFilterChips({
    super.key,
    required this.activeFilter,
    required this.onSelected,
  });

  final NoticeFilter activeFilter;
  final ValueChanged<NoticeFilter> onSelected;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    final items = <(NoticeFilter, String)>[
      (NoticeFilter.all, LocaleKeys.filterAll.tr()),
      (NoticeFilter.unread, LocaleKeys.filterUnread.tr()),
      (NoticeFilter.exams, LocaleKeys.categoryExams.tr()),
      (NoticeFilter.classes, LocaleKeys.categoryClasses.tr()),
      (NoticeFilter.general, LocaleKeys.categoryGeneral.tr()),
    ];

    return Wrap(
      spacing: AppSpacing.xs,
      runSpacing: AppSpacing.xs,
      children: [
        for (final (filter, label) in items)
          ChoiceChip(
            label: Text(label),
            selected: activeFilter == filter,
            showCheckmark: false,
            onSelected: (_) => onSelected(filter),
            selectedColor: theme.colorScheme.primary,
            backgroundColor: theme.colorScheme.surface,
            labelStyle: theme.textTheme.labelLarge?.copyWith(
              fontWeight: FontWeight.w600,
              color: activeFilter == filter
                  ? theme.colorScheme.onPrimary
                  : theme.colorScheme.onSurface,
            ),
            side: BorderSide(
              color: activeFilter == filter
                  ? theme.colorScheme.primary
                  : theme.colorScheme.outline,
            ),
            shape: const StadiumBorder(),
            materialTapTargetSize: MaterialTapTargetSize.padded,
          ),
      ],
    );
  }
}
