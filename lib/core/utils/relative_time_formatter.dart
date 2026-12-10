import 'package:easy_localization/easy_localization.dart';
import '../localization/locale_keys.dart';

/// Formats notice `published_at` timestamps (`HH:mm:ss` or ISO-8601) into
/// localized relative time strings (e.g., "3 minutes ago", "2 hours ago").
class RelativeTimeFormatter {
  RelativeTimeFormatter._();

  static final RegExp _timeOnlyPattern = RegExp(
    r'^(\d{1,2}):(\d{2})(?::(\d{2}))?$',
  );

  /// Parses [publishedAt] into a [DateTime] relative to [now].
  ///
  /// For time-only values (`HH:mm:ss`), resolves the most recent occurrence at
  /// or before [now] (rolling back one day if today's clock time is still
  /// ahead of [now]). Returns `null` if [publishedAt] cannot be parsed.
  static DateTime? parsePublishedAt(String publishedAt, {DateTime? now}) {
    final reference = now ?? DateTime.now();
    final trimmed = publishedAt.trim();
    if (trimmed.isEmpty) return null;

    final timeMatch = _timeOnlyPattern.firstMatch(trimmed);
    if (timeMatch != null) {
      final hour = int.tryParse(timeMatch.group(1)!);
      final minute = int.tryParse(timeMatch.group(2)!);
      final second = int.tryParse(timeMatch.group(3) ?? '0');
      if (hour == null ||
          minute == null ||
          second == null ||
          hour > 23 ||
          minute > 59 ||
          second > 59) {
        return null;
      }

      var candidate = DateTime(
        reference.year,
        reference.month,
        reference.day,
        hour,
        minute,
        second,
      );
      if (candidate.isAfter(reference)) {
        candidate = candidate.subtract(const Duration(days: 1));
      }
      return candidate;
    }

    return DateTime.tryParse(trimmed)?.toLocal();
  }

  /// Returns a localized relative time string using `easy_localization`,
  /// falling back to [publishedAt] if parsing fails.
  static String format(
    String publishedAt, {
    required String languageCode,
    DateTime? now,
  }) {
    final reference = now ?? DateTime.now();
    final parsed = parsePublishedAt(publishedAt, now: reference);
    if (parsed == null) return publishedAt;

    final diff = reference.difference(parsed);
    if (diff.isNegative || diff.inMinutes < 1) {
      return LocaleKeys.timeJustNow.tr();
    }

    if (diff.inMinutes < 60) {
      final minutes = diff.inMinutes;
      if (minutes == 1) {
        return LocaleKeys.timeMinuteAgo.tr();
      }
      return LocaleKeys.timeMinutesAgo.tr(
        namedArgs: {'count': _formatCount(minutes, languageCode)},
      );
    }

    if (diff.inHours < 24) {
      final hours = diff.inHours;
      if (hours == 1) {
        return LocaleKeys.timeHourAgo.tr();
      }
      return LocaleKeys.timeHoursAgo.tr(
        namedArgs: {'count': _formatCount(hours, languageCode)},
      );
    }

    final days = diff.inDays;
    if (days == 1) {
      return LocaleKeys.timeDayAgo.tr();
    }
    return LocaleKeys.timeDaysAgo.tr(
      namedArgs: {'count': _formatCount(days, languageCode)},
    );
  }

  static String _formatCount(int value, String languageCode) {
    final digits = value.toString();
    if (languageCode != 'bn') return digits;
    const banglaDigits = ['০', '১', '২', '৩', '৪', '৫', '৬', '৭', '৮', '৯'];
    final buffer = StringBuffer();
    for (final codeUnit in digits.codeUnits) {
      final index = codeUnit - 48;
      if (index >= 0 && index <= 9) {
        buffer.write(banglaDigits[index]);
      } else {
        buffer.writeCharCode(codeUnit);
      }
    }
    return buffer.toString();
  }
}
