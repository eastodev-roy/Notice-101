import '../entities/notice_entity.dart';

/// Domain repository contract for fetching and updating notices.
abstract class NoticeRepository {
  /// Fetches notices from the data source (optionally filtered to unread only).
  Future<List<NoticeEntity>> fetchNotices({bool unreadOnly = false});

  /// Marks a single notice as read and persists the committed state.
  Future<void> markAsRead(String id);

  /// Marks a single notice as unread and persists the committed state.
  ///
  /// Used by the swipe-to-unread / Undo bonus workflow.
  Future<void> markAsUnread(String id);

  /// Marks all unread notices as read, persists changes, and returns the
  /// number of updated notices.
  Future<int> markAllAsRead();

  /// Clears persisted read flags and restores the original mock dataset.
  Future<void> resetNotices();
}
