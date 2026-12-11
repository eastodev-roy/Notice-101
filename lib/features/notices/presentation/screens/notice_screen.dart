import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/localization/locale_controller.dart';
import '../../../../core/localization/locale_keys.dart';
import '../../../../core/providers/theme_provider.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/utils/snackbar_helper.dart';
import '../../domain/entities/notice_entity.dart';
import '../providers/notice_filter_provider.dart';
import '../providers/notice_provider.dart';
import '../states/notice_state.dart';
import '../widgets/notice_card.dart';
import '../widgets/notice_debug_panel.dart';
import '../widgets/notice_empty.dart';
import '../widgets/notice_error.dart';
import '../widgets/notice_filter_chips.dart';
import '../widgets/notice_loading.dart';

/// Main single-screen Notice 101 notice board.
class NoticeScreen extends ConsumerStatefulWidget {
  const NoticeScreen({super.key});

  @override
  ConsumerState<NoticeScreen> createState() => _NoticeScreenState();
}

class _NoticeScreenState extends ConsumerState<NoticeScreen> {
  int? _lastHandledEventSeq;

  @override
  Widget build(BuildContext context) {
    final asyncNoticeState = ref.watch(noticeControllerProvider);
    final activeFilter = ref.watch(activeNoticeFilterProvider);
    final unreadCount = ref.watch(unreadNoticeCountProvider);
    final filteredNotices = ref.watch(filteredNoticesProvider);
    final themeMode = ref.watch(themeModeControllerProvider);
    final theme = Theme.of(context);

    ref.listen<AsyncValue<NoticeState>>(noticeControllerProvider, (prev, next) {
      final event = next.value?.pendingEvent;
      if (event == null || event.sequenceId == _lastHandledEventSeq) return;
      _lastHandledEventSeq = event.sequenceId;
      _handleUiEvent(context, event);
    });

    final hasData = asyncNoticeState.hasValue;
    final showBoardControls =
        asyncNoticeState.value?.notices.isNotEmpty ?? false;
    final canMarkAllRead =
        hasData &&
        unreadCount > 0 &&
        !(asyncNoticeState.value?.isBulkMarkingRead ?? false);

    return Scaffold(
      body: SafeArea(
        child: RefreshIndicator(
          notificationPredicate: (notification) =>
              hasData && defaultScrollNotificationPredicate(notification),
          onRefresh: () =>
              ref.read(noticeControllerProvider.notifier).refreshNotices(),
          child: CustomScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            slivers: [
              SliverToBoxAdapter(
                child: _HeaderBar(
                  unreadCount: unreadCount,
                  showBoardControls: showBoardControls,
                  canMarkAllRead: canMarkAllRead,
                  themeMode: themeMode,
                  onMarkAllRead: () => ref
                      .read(noticeControllerProvider.notifier)
                      .markAllAsRead(),
                  onToggleLanguage: () => _toggleLanguage(context),
                  onThemeChanged: (mode) => ref
                      .read(themeModeControllerProvider.notifier)
                      .setThemeMode(mode),
                  onOpenDebug: () => NoticeDebugPanel.show(context),
                ),
              ),
              if (showBoardControls)
                SliverPadding(
                  padding: const EdgeInsets.fromLTRB(
                    AppSpacing.md,
                    AppSpacing.xxs,
                    AppSpacing.md,
                    AppSpacing.sm,
                  ),
                  sliver: SliverToBoxAdapter(
                    child: NoticeFilterChips(
                      activeFilter: activeFilter,
                      onSelected: (filter) {
                        if (filter == activeFilter) return;
                        ref
                            .read(activeNoticeFilterProvider.notifier)
                            .select(filter);
                        ref
                            .read(noticeControllerProvider.notifier)
                            .clearRetainedUnreadItems();
                      },
                    ),
                  ),
                ),
              if (asyncNoticeState.value?.isRefreshing ?? false)
                SliverToBoxAdapter(
                  child: LinearProgressIndicator(
                    minHeight: 2,
                    color: theme.colorScheme.primary,
                  ),
                ),
              asyncNoticeState.when(
                loading: () => const SliverToBoxAdapter(child: NoticeLoading()),
                error: (error, _) => SliverFillRemaining(
                  hasScrollBody: false,
                  child: NoticeError(
                    onRetry: () =>
                        ref.read(noticeControllerProvider.notifier).retryLoad(),
                  ),
                ),
                data: (state) => filteredNotices.isEmpty
                    ? SliverFillRemaining(
                        hasScrollBody: false,
                        child: NoticeEmpty(
                          isUnreadFilter:
                              activeFilter == NoticeFilter.unread &&
                              state.notices.isNotEmpty,
                        ),
                      )
                    : SliverPadding(
                        padding: const EdgeInsets.fromLTRB(
                          AppSpacing.md,
                          AppSpacing.xs,
                          AppSpacing.md,
                          AppSpacing.xl,
                        ),
                        sliver: SliverList.separated(
                          itemCount: filteredNotices.length,
                          separatorBuilder: (_, _) =>
                              const SizedBox(height: AppSpacing.sm),
                          itemBuilder: (context, index) {
                            final notice = filteredNotices[index];
                            return NoticeCard(
                              key: ValueKey(notice.id),
                              notice: notice,
                              isExpanded: state.expandedIds.contains(notice.id),
                              onTap: () => ref
                                  .read(noticeControllerProvider.notifier)
                                  .toggleExpandNotice(notice.id),
                              onSwipeToggleRead: () => ref
                                  .read(noticeControllerProvider.notifier)
                                  .toggleReadFromSwipe(notice.id),
                              onAttachmentTap: (item) {
                                SnackbarHelper.showInfo(
                                  context,
                                  LocaleKeys.attachmentPreviewMessage.tr(
                                    namedArgs: {
                                      'url': item.attachmentUrl ?? '',
                                    },
                                  ),
                                );
                              },
                            );
                          },
                        ),
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _toggleLanguage(BuildContext context) {
    return ref.read(localeControllerProvider.notifier).toggleLocale(context);
  }

  void _handleUiEvent(BuildContext context, NoticeUiEvent event) {
    final notifier = ref.read(noticeControllerProvider.notifier);

    switch (event) {
      case NoticeSaveSingleFailedEvent(:final noticeId, :final targetReadState):
        SnackbarHelper.showErrorWithRetry(
          context,
          message: targetReadState
              ? LocaleKeys.saveFailedSingle.tr()
              : LocaleKeys.saveFailedUnread.tr(),
          retryLabel: LocaleKeys.retry.tr().toUpperCase(),
          onRetry: () => notifier.retrySingleReadState(
            noticeId,
            targetReadState: targetReadState,
          ),
        );
      case NoticeSaveAllFailedEvent():
        SnackbarHelper.showErrorWithRetry(
          context,
          message: LocaleKeys.saveFailedAll.tr(),
          retryLabel: LocaleKeys.retry.tr().toUpperCase(),
          onRetry: notifier.markAllAsRead,
        );
      case NoticeRefreshFailedEvent():
        SnackbarHelper.showErrorWithRetry(
          context,
          message: LocaleKeys.refreshFailed.tr(),
          retryLabel: LocaleKeys.retry.tr().toUpperCase(),
          onRetry: notifier.refreshNotices,
        );
      case NoticeSwipeToggledEvent(:final noticeId, :final newReadState):
        SnackbarHelper.showUndoable(
          context,
          message: newReadState
              ? LocaleKeys.markedReadSuccess.tr()
              : LocaleKeys.markedUnreadSuccess.tr(),
          undoLabel: LocaleKeys.undo.tr().toUpperCase(),
          onUndo: () => notifier.undoSwipeToggle(
            noticeId,
            targetReadState: !newReadState,
          ),
        );
      case NoticeResetCompletedEvent():
        break;
    }
  }
}

class _HeaderBar extends StatelessWidget {
  const _HeaderBar({
    required this.unreadCount,
    required this.showBoardControls,
    required this.canMarkAllRead,
    required this.themeMode,
    required this.onMarkAllRead,
    required this.onToggleLanguage,
    required this.onThemeChanged,
    required this.onOpenDebug,
  });

  final int unreadCount;
  final bool showBoardControls;
  final bool canMarkAllRead;
  final ThemeMode themeMode;
  final VoidCallback onMarkAllRead;
  final VoidCallback onToggleLanguage;
  final ValueChanged<ThemeMode> onThemeChanged;
  final VoidCallback onOpenDebug;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final noticeColors = context.noticeColors;
    final isBangla = context.locale.languageCode == 'bn';

    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.md,
        AppSpacing.sm,
        AppSpacing.sm,
        AppSpacing.xs,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Wrap(
                  spacing: AppSpacing.xs,
                  runSpacing: AppSpacing.xxs,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Text(
                      LocaleKeys.noticesTitle.tr(),
                      style: theme.textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    if (showBoardControls && unreadCount > 0)
                      Semantics(
                        label: LocaleKeys.unreadCountA11y.tr(
                          namedArgs: {'count': '$unreadCount'},
                        ),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: AppSpacing.xs,
                            vertical: 3,
                          ),
                          decoration: BoxDecoration(
                            color: noticeColors.unreadBadgeBg,
                            borderRadius: BorderRadius.circular(
                              AppSpacing.radiusPill,
                            ),
                          ),
                          child: Text(
                            LocaleKeys.unreadBadgeLabel.tr(
                              namedArgs: {'count': '$unreadCount'},
                            ),
                            style: theme.textTheme.labelSmall?.copyWith(
                              color: noticeColors.unreadBadgeText,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
              TextButton(
                onPressed: onToggleLanguage,
                style: TextButton.styleFrom(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.xs,
                  ),
                  minimumSize: const Size(40, 40),
                ),
                child: Tooltip(
                  message: LocaleKeys.languageTooltip.tr(),
                  child: Text(
                    isBangla
                        ? LocaleKeys.languageEn.tr()
                        : LocaleKeys.languageBn.tr(),
                  ),
                ),
              ),
              PopupMenuButton<ThemeMode>(
                tooltip: LocaleKeys.themeTooltip.tr(),
                initialValue: themeMode,
                onSelected: onThemeChanged,
                icon: Icon(switch (themeMode) {
                  ThemeMode.light => Icons.light_mode_outlined,
                  ThemeMode.dark => Icons.dark_mode_outlined,
                  ThemeMode.system => Icons.brightness_auto_outlined,
                }),
                itemBuilder: (context) => [
                  PopupMenuItem(
                    value: ThemeMode.system,
                    child: Text(LocaleKeys.themeSystem.tr()),
                  ),
                  PopupMenuItem(
                    value: ThemeMode.light,
                    child: Text(LocaleKeys.themeLight.tr()),
                  ),
                  PopupMenuItem(
                    value: ThemeMode.dark,
                    child: Text(LocaleKeys.themeDark.tr()),
                  ),
                ],
              ),
              if (kDebugMode)
                IconButton(
                  tooltip: LocaleKeys.debugControlsTitle.tr(),
                  onPressed: onOpenDebug,
                  icon: const Icon(Icons.bug_report_outlined),
                ),
            ],
          ),
          if (showBoardControls)
            Align(
              alignment: AlignmentDirectional.centerEnd,
              child: Semantics(
                button: true,
                label: LocaleKeys.a11yMarkAllRead.tr(),
                child: TextButton(
                  onPressed: canMarkAllRead ? onMarkAllRead : null,
                  style: TextButton.styleFrom(
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    visualDensity: VisualDensity.compact,
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.xs,
                      vertical: AppSpacing.xxs,
                    ),
                  ),
                  child: Text(LocaleKeys.markAllRead.tr()),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
