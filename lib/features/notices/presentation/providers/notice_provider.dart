import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../../core/di/dependency_injection.dart';
import '../../domain/entities/notice_entity.dart';
import '../states/notice_state.dart';
import 'notice_filter_provider.dart';

part 'notice_provider.g.dart';

Duration? _noRetry(int retryCount, Object error) => null;

/// Manages the canonical notice collection, optimistic updates, rollback,
/// retry, pull-to-refresh, and deterministic concurrency protection.
@Riverpod(retry: _noRetry)
class NoticeController extends _$NoticeController {
  bool _isDisposed = false;
  int _fetchEpoch = 0;
  int _eventSeq = 0;
  final Map<String, int> _noticeVersions = <String, int>{};
  Future<void> _mutationQueue = Future<void>.value();

  @override
  Future<NoticeState> build() async {
    _isDisposed = false;
    ref.onDispose(() {
      _isDisposed = true;
    });

    final epoch = ++_fetchEpoch;
    final notices = await ref.read(noticeRepositoryProvider).fetchNotices();
    if (_isDisposed || epoch != _fetchEpoch) {
      return NoticeState(notices: notices);
    }

    _noticeVersions.clear();
    for (final notice in notices) {
      _noticeVersions[notice.id] = 0;
    }
    return NoticeState(notices: notices);
  }

  /// Retries loading from the error state (shows full loading skeleton).
  Future<void> retryLoad() async {
    final epoch = ++_fetchEpoch;
    state = const AsyncLoading();
    try {
      final notices = await ref.read(noticeRepositoryProvider).fetchNotices();
      if (_isDisposed || epoch != _fetchEpoch) return;
      _noticeVersions.clear();
      for (final notice in notices) {
        _noticeVersions[notice.id] = 0;
      }
      state = AsyncData(NoticeState(notices: notices));
    } catch (error, stackTrace) {
      if (_isDisposed || epoch != _fetchEpoch) return;
      state = AsyncError(error, stackTrace);
    }
  }

  /// Pull-to-refresh that waits for pending mutations and preserves already
  /// loaded notices if refreshing fails.
  Future<void> refreshNotices() async {
    final current = state.value;
    if (current == null) {
      await retryLoad();
      return;
    }
    if (current.isRefreshing) return;

    state = AsyncData(current.copyWith(isRefreshing: true));

    // Wait for any in-flight mutations so GET reflects committed mock state.
    await _mutationQueue.catchError((_) {});
    if (_isDisposed) return;

    final epoch = ++_fetchEpoch;
    try {
      final fetched = await ref.read(noticeRepositoryProvider).fetchNotices();
      if (_isDisposed || epoch != _fetchEpoch) return;

      final latest = state.value;
      _noticeVersions.clear();
      for (final notice in fetched) {
        _noticeVersions[notice.id] = 0;
      }
      state = AsyncData(
        NoticeState(
          notices: fetched,
          expandedIds: latest?.expandedIds ?? const <String>{},
          retainedUnreadIds: const <String>{},
          inFlightNoticeIds: const <String>{},
          isBulkMarkingRead: false,
          isRefreshing: false,
        ),
      );
    } catch (_) {
      if (_isDisposed) return;
      final latest = state.value;
      if (latest != null) {
        state = AsyncData(
          latest.copyWith(
            isRefreshing: false,
            pendingEvent: NoticeUiEvent.refreshFailed(sequenceId: ++_eventSeq),
          ),
        );
      }
    }
  }

  /// Toggles in-place expansion of a notice card.
  ///
  /// Opening an unread notice immediately triggers an optimistic mark-as-read
  /// mutation. Under the Unread filter, the notice remains visible while
  /// expanded until collapsed or until the filter changes.
  Future<void> toggleExpandNotice(String id) async {
    final current = state.value;
    if (current == null) return;

    final targetIndex = current.notices.indexWhere((n) => n.id == id);
    if (targetIndex == -1) return;
    final target = current.notices[targetIndex];

    final isCurrentlyExpanded = current.expandedIds.contains(id);
    final nextExpanded = Set<String>.from(current.expandedIds);
    final nextRetained = Set<String>.from(current.retainedUnreadIds);

    if (isCurrentlyExpanded) {
      nextExpanded.remove(id);
      nextRetained.remove(id);
      state = AsyncData(
        current.copyWith(
          expandedIds: nextExpanded,
          retainedUnreadIds: nextRetained,
        ),
      );
      return;
    }

    nextExpanded.add(id);
    final activeFilter = ref.read(activeNoticeFilterProvider);
    if (!target.isRead && activeFilter == NoticeFilter.unread) {
      nextRetained.add(id);
    }

    state = AsyncData(
      current.copyWith(
        expandedIds: nextExpanded,
        retainedUnreadIds: nextRetained,
      ),
    );

    if (!target.isRead) {
      await _optimisticSetSingleRead(id: id, targetReadState: true);
    }
  }

  /// Clears retained opened items when the user switches filter chips.
  void clearRetainedUnreadItems() {
    final current = state.value;
    if (current == null || current.retainedUnreadIds.isEmpty) return;
    state = AsyncData(current.copyWith(retainedUnreadIds: const <String>{}));
  }

  /// Retries a previously failed single-notice save operation.
  Future<void> retrySingleReadState(
    String id, {
    required bool targetReadState,
  }) async {
    await _optimisticSetSingleRead(id: id, targetReadState: targetReadState);
  }

  /// Bonus swipe action: toggles read/unread state optimistically and emits an
  /// Undo snackbar event on success.
  Future<void> toggleReadFromSwipe(String id) async {
    final current = state.value;
    if (current == null) return;
    final index = current.notices.indexWhere((n) => n.id == id);
    if (index == -1) return;
    final target = current.notices[index];
    await _optimisticSetSingleRead(
      id: id,
      targetReadState: !target.isRead,
      emitUndoOnSuccess: true,
    );
  }

  /// Undoes a swipe toggle by restoring the previous read state through the
  /// same optimistic + persisted pipeline.
  Future<void> undoSwipeToggle(String id, {required bool targetReadState}) {
    return _optimisticSetSingleRead(id: id, targetReadState: targetReadState);
  }

  Future<void> _optimisticSetSingleRead({
    required String id,
    required bool targetReadState,
    bool emitUndoOnSuccess = false,
  }) async {
    final current = state.value;
    if (current == null) return;
    if (current.inFlightNoticeIds.contains(id) || current.isBulkMarkingRead) {
      return;
    }

    final index = current.notices.indexWhere((n) => n.id == id);
    if (index == -1) return;
    final previousReadState = current.notices[index].isRead;
    if (previousReadState == targetReadState) return;

    final epochAtStart = _fetchEpoch;
    final versionAtStart = (_noticeVersions[id] ?? 0) + 1;
    _noticeVersions[id] = versionAtStart;

    final updatedNotices = List<NoticeEntity>.from(current.notices);
    updatedNotices[index] = updatedNotices[index].copyWith(
      isRead: targetReadState,
    );
    final nextInFlight = Set<String>.from(current.inFlightNoticeIds)..add(id);

    state = AsyncData(
      current.copyWith(
        notices: updatedNotices,
        inFlightNoticeIds: nextInFlight,
      ),
    );

    await _enqueueMutation(() async {
      try {
        final repo = ref.read(noticeRepositoryProvider);
        if (targetReadState) {
          await repo.markAsRead(id);
        } else {
          await repo.markAsUnread(id);
        }

        if (_isDisposed || epochAtStart != _fetchEpoch) return;
        final latest = state.value;
        if (latest == null) return;

        final nextPending = emitUndoOnSuccess
            ? NoticeUiEvent.swipeReadToggled(
                sequenceId: ++_eventSeq,
                noticeId: id,
                newReadState: targetReadState,
              )
            : latest.pendingEvent;

        state = AsyncData(
          latest.copyWith(
            inFlightNoticeIds: Set<String>.from(latest.inFlightNoticeIds)
              ..remove(id),
            pendingEvent: nextPending,
          ),
        );
      } catch (_) {
        if (_isDisposed || epochAtStart != _fetchEpoch) return;
        final latest = state.value;
        if (latest == null) return;

        final rolledBackNotices = List<NoticeEntity>.from(latest.notices);
        if (_noticeVersions[id] == versionAtStart) {
          final latestIndex = rolledBackNotices.indexWhere((n) => n.id == id);
          if (latestIndex != -1) {
            rolledBackNotices[latestIndex] = rolledBackNotices[latestIndex]
                .copyWith(isRead: previousReadState);
          }
        }

        final nextRetained = Set<String>.from(latest.retainedUnreadIds)
          ..remove(id);

        state = AsyncData(
          latest.copyWith(
            notices: rolledBackNotices,
            retainedUnreadIds: nextRetained,
            inFlightNoticeIds: Set<String>.from(latest.inFlightNoticeIds)
              ..remove(id),
            pendingEvent: NoticeUiEvent.saveSingleFailed(
              sequenceId: ++_eventSeq,
              noticeId: id,
              targetReadState: targetReadState,
            ),
          ),
        );
      }
    });
  }

  /// Marks all unread notices across the complete canonical collection as read
  /// optimistically, with full rollback of affected items and Retry on failure.
  Future<void> markAllAsRead() async {
    final current = state.value;
    if (current == null || current.isBulkMarkingRead) return;

    final affectedVersions = <String, int>{};
    final updatedNotices = <NoticeEntity>[];
    for (final notice in current.notices) {
      if (!notice.isRead) {
        final nextVersion = (_noticeVersions[notice.id] ?? 0) + 1;
        _noticeVersions[notice.id] = nextVersion;
        affectedVersions[notice.id] = nextVersion;
        updatedNotices.add(notice.copyWith(isRead: true));
      } else {
        updatedNotices.add(notice);
      }
    }

    if (affectedVersions.isEmpty) return;

    final epochAtStart = _fetchEpoch;
    state = AsyncData(
      current.copyWith(notices: updatedNotices, isBulkMarkingRead: true),
    );

    await _enqueueMutation(() async {
      try {
        await ref.read(noticeRepositoryProvider).markAllAsRead();
        if (_isDisposed || epochAtStart != _fetchEpoch) return;
        final latest = state.value;
        if (latest == null) return;
        state = AsyncData(latest.copyWith(isBulkMarkingRead: false));
      } catch (_) {
        if (_isDisposed || epochAtStart != _fetchEpoch) return;
        final latest = state.value;
        if (latest == null) return;

        final rolledBackNotices = latest.notices
            .map((notice) {
              final expectedVersion = affectedVersions[notice.id];
              if (expectedVersion != null &&
                  _noticeVersions[notice.id] == expectedVersion) {
                return notice.copyWith(isRead: false);
              }
              return notice;
            })
            .toList(growable: false);

        state = AsyncData(
          latest.copyWith(
            notices: rolledBackNotices,
            isBulkMarkingRead: false,
            pendingEvent: NoticeUiEvent.saveAllFailed(sequenceId: ++_eventSeq),
          ),
        );
      }
    });
  }

  /// Debug-only reset that clears persisted read flags, restores seed data,
  /// and reloads the notice list.
  Future<void> resetAllData() async {
    await _mutationQueue.catchError((_) {});
    await ref.read(noticeRepositoryProvider).resetNotices();
    if (_isDisposed) return;

    final epoch = ++_fetchEpoch;
    state = const AsyncLoading();
    try {
      final notices = await ref.read(noticeRepositoryProvider).fetchNotices();
      if (_isDisposed || epoch != _fetchEpoch) return;
      _noticeVersions.clear();
      for (final notice in notices) {
        _noticeVersions[notice.id] = 0;
      }
      state = AsyncData(
        NoticeState(
          notices: notices,
          pendingEvent: NoticeUiEvent.resetCompleted(sequenceId: ++_eventSeq),
        ),
      );
    } catch (error, stackTrace) {
      if (_isDisposed || epoch != _fetchEpoch) return;
      state = AsyncError(error, stackTrace);
    }
  }

  Future<void> _enqueueMutation(Future<void> Function() task) {
    final completer = Completer<void>();
    _mutationQueue = _mutationQueue.then((_) async {
      try {
        await task();
      } finally {
        if (!completer.isCompleted) {
          completer.complete();
        }
      }
    });
    return completer.future;
  }
}

/// Derived unread count computed from the canonical notice collection.
@riverpod
int unreadNoticeCount(Ref ref) {
  return ref.watch(
    noticeControllerProvider.select(
      (asyncState) =>
          asyncState.value?.notices.where((n) => !n.isRead).length ?? 0,
    ),
  );
}

/// Derived notice list filtered by the active filter chip.
@riverpod
List<NoticeEntity> filteredNotices(Ref ref) {
  final filter = ref.watch(activeNoticeFilterProvider);
  final noticesState = ref.watch(
    noticeControllerProvider.select((asyncState) => asyncState.value),
  );
  if (noticesState == null) return const [];

  final notices = noticesState.notices;
  return switch (filter) {
    NoticeFilter.all => notices,
    NoticeFilter.unread =>
      notices
          .where(
            (n) => !n.isRead || noticesState.retainedUnreadIds.contains(n.id),
          )
          .toList(growable: false),
    NoticeFilter.exams || NoticeFilter.classes || NoticeFilter.general =>
      notices
          .where((n) => n.category == filter.asCategory)
          .toList(growable: false),
  };
}
