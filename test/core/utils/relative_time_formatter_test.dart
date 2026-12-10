import 'package:flutter_test/flutter_test.dart';
import 'package:notice_101/core/utils/relative_time_formatter.dart';

void main() {
  group('RelativeTimeFormatter.parsePublishedAt', () {
    test('resolves same-day HH:mm:ss when at or before now', () {
      final now = DateTime(2026, 12, 9, 11, 53, 0);
      final parsed = RelativeTimeFormatter.parsePublishedAt(
        '11:50:00',
        now: now,
      );

      expect(parsed, DateTime(2026, 12, 9, 11, 50, 0));
      expect(now.difference(parsed!).inMinutes, 3);
    });

    test(
      'rolls back one day when HH:mm:ss is later than current clock time',
      () {
        final now = DateTime(2026, 12, 9, 10, 0, 0);
        final parsed = RelativeTimeFormatter.parsePublishedAt(
          '19:00:00',
          now: now,
        );

        expect(parsed, DateTime(2026, 12, 8, 19, 0, 0));
        expect(now.difference(parsed!).inHours, 15);
      },
    );

    test('parses ISO-8601 timestamps and returns null for invalid strings', () {
      final parsed = RelativeTimeFormatter.parsePublishedAt(
        '2026-12-09T09:45:00Z',
        now: DateTime(2026, 12, 9, 12, 0, 0),
      );
      expect(parsed, isNotNull);
      expect(RelativeTimeFormatter.parsePublishedAt('not-a-time'), isNull);
    });
  });
}
