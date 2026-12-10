import 'package:material_ui/material_ui.dart';
import '../constants/app_constants.dart';

/// Centralized translation keys for `easy_localization`.
abstract class LocaleKeys {
  LocaleKeys._();

  static const String appTitle = 'app_title';
  static const String noticesTitle = 'notices_title';
  static const String markAllRead = 'mark_all_read';
  static const String unreadBadgeLabel = 'unread_badge_label';
  static const String unreadCountA11y = 'unread_count_a11y';
  static const String filterAll = 'filter_all';
  static const String filterUnread = 'filter_unread';
  static const String categoryExams = 'category_exams';
  static const String categoryClasses = 'category_classes';
  static const String categoryGeneral = 'category_general';
  static const String badgeNew = 'badge_new';
  static const String emptyTitle = 'empty_title';
  static const String emptySubtitle = 'empty_subtitle';
  static const String unreadEmptyTitle = 'unread_empty_title';
  static const String unreadEmptySubtitle = 'unread_empty_subtitle';
  static const String errorTitle = 'error_title';
  static const String errorSubtitle = 'error_subtitle';
  static const String retry = 'retry';
  static const String undo = 'undo';
  static const String saveFailedSingle = 'save_failed_single';
  static const String saveFailedUnread = 'save_failed_unread';
  static const String saveFailedAll = 'save_failed_all';
  static const String markedAllReadSuccess = 'marked_all_read_success';
  static const String markedReadSuccess = 'marked_read_success';
  static const String markedUnreadSuccess = 'marked_unread_success';
  static const String refreshFailed = 'refresh_failed';
  static const String attachmentTitle = 'attachment_title';
  static const String attachmentPreviewMessage = 'attachment_preview_message';
  static const String swipeMarkRead = 'swipe_mark_read';
  static const String swipeMarkUnread = 'swipe_mark_unread';
  static const String themeTooltip = 'theme_tooltip';
  static const String themeSystem = 'theme_system';
  static const String themeLight = 'theme_light';
  static const String themeDark = 'theme_dark';
  static const String languageTooltip = 'language_tooltip';
  static const String languageEn = 'language_en';
  static const String languageBn = 'language_bn';
  static const String debugControlsTitle = 'debug_controls_title';
  static const String debugFailNextLoad = 'debug_fail_next_load';
  static const String debugFailNextSave = 'debug_fail_next_save';
  static const String debugSimulateEmpty = 'debug_simulate_empty';
  static const String debugResetData = 'debug_reset_data';
  static const String debugResetDone = 'debug_reset_done';
  static const String a11yNoticeUnread = 'a11y_notice_unread';
  static const String a11yNoticeRead = 'a11y_notice_read';
  static const String a11yNoticeExpanded = 'a11y_notice_expanded';
  static const String a11yNoticeCollapsed = 'a11y_notice_collapsed';
  static const String a11yMarkAllRead = 'a11y_mark_all_read';
  static const String a11yLoadingNotices = 'a11y_loading_notices';
  static const String timeJustNow = 'time_just_now';
  static const String timeMinuteAgo = 'time_minute_ago';
  static const String timeMinutesAgo = 'time_minutes_ago';
  static const String timeHourAgo = 'time_hour_ago';
  static const String timeHoursAgo = 'time_hours_ago';
  static const String timeDayAgo = 'time_day_ago';
  static const String timeDaysAgo = 'time_days_ago';

  static Locale parseLocale(String? code) {
    if (code == AppConstants.banglaLocale.languageCode) {
      return AppConstants.banglaLocale;
    }
    return AppConstants.englishLocale;
  }
}
