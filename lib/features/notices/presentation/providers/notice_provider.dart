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
  final Map<String, bool> _bulkRollbackReadStates = <String, bool>{};
  Future<void> _operationQueue = Future<void>.value();

  @override
  Future<NoticeState> build() async {
    _isDisposed = false;
    ref.onDispose(() {
      _isDisposed = true;
    });

    _fetchEpoch++;
    final notices = await ref.read(noticeRepositoryProvider).fetchNotices();
    return NoticeState(notices: notices);
  }

  /// Retries loading from the error state (shows full loading skeleton).
  Future<void> retryLoad() async {
    final epoch = ++_fetchEpoch;
    state = const AsyncLoading();
    try {
      final notices = await ref.read(noticeRepositoryProvider).fetchNotices();
      if (_isDisposed || epoch != _fetchEpoch) return;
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

    // Refresh shares the request queue with writes. Actions accepted after
    // refresh starts can still update the UI optimistically.
    final operation = _enqueueOperation(() async {
      final epoch = _fetchEpoch;
      try {
        final fetched = await ref.read(noticeRepositoryProvider).fetchNotices();
        if (_isDisposed || epoch != _fetchEpoch) return;

        final latest = state.value;
        if (latest == null) return;
        final fetchedIds = fetched.map((notice) => notice.id).toSet();
        final pendingReads = {
          for (final notice in latest.notices)
            if (latest.inFlightNoticeIds.contains(notice.id))
              notice.id: notice.isRead,
        };
        final notices = fetched
            .map((notice) {
              if (latest.isBulkMarkingRead) {
                // A bulk save also affects items that appeared in this refresh.
                if (!latest.inFlightNoticeIds.contains(notice.id)) {
                  _bulkRollbackReadStates[notice.id] = notice.isRead;
                }
                return notice.copyWith(isRead: true);
              }
              final pending = pendingReads[notice.id];
              return pending == null
                  ? notice
                  : notice.copyWith(isRead: pending);
            })
            .toList(growable: false);

        final expanded = latest.expandedIds.intersection(fetchedIds);
        state = AsyncData(
          latest.copyWith(
            notices: notices,
            expandedIds: expanded,
            retainedUnreadIds: latest.retainedUnreadIds.intersection(expanded),
            isRefreshing: false,
          ),
        );
      } catch (_) {
        if (_isDisposed || epoch != _fetchEpoch) return;
        final latest = state.value;
        if (latest == null) return;
        state = AsyncData(
          latest.copyWith(
            isRefreshing: false,
            pendingEvent: NoticeUiEvent.refreshFailed(sequenceId: ++_eventSeq),
          ),
        );
      }
    });
    state = AsyncData(current.copyWith(isRefreshing: true));
    await operation;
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

    final updatedNotices = List<NoticeEntity>.from(current.notices);
    updatedNotices[index] = updatedNotices[index].copyWith(
      isRead: targetReadState,
    );
    final nextInFlight = Set<String>.from(current.inFlightNoticeIds)..add(id);

    final operation = _enqueueOperation(() async {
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
        if (latest.isBulkMarkingRead) {
          // Keep the newer optimistic bulk state visible. If bulk also fails,
          // restore the committed value from before this failed single save.
          _bulkRollbackReadStates[id] = previousReadState;
        } else {
          final latestIndex = rolledBackNotices.indexWhere((n) => n.id == id);
          if (latestIndex != -1) {
            rolledBackNotices[latestIndex] = rolledBackNotices[latestIndex]
                .copyWith(isRead: previousReadState);
          }
        }

        state = AsyncData(
          latest.copyWith(
            notices: rolledBackNotices,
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
    state = AsyncData(
      current.copyWith(
        notices: updatedNotices,
        inFlightNoticeIds: nextInFlight,
      ),
    );
    await operation;
  }

  /// Marks all unread notices across the complete canonical collection as read
  /// optimistically, with full rollback of affected items and Retry on failure.
  Future<void> markAllAsRead() async {
    final current = state.value;
    if (current == null || current.isBulkMarkingRead) return;

    if (current.notices.every((notice) => notice.isRead)) return;

    _bulkRollbackReadStates
      ..clear()
      ..addEntries(
        current.notices.map((notice) => MapEntry(notice.id, notice.isRead)),
      );
    final updatedNotices = current.notices
        .map((notice) => notice.copyWith(isRead: true))
        .toList(growable: false);

    final epochAtStart = _fetchEpoch;
    final operation = _enqueueOperation(() async {
      try {
        await ref.read(noticeRepositoryProvider).markAllAsRead();
        if (_isDisposed || epochAtStart != _fetchEpoch) return;
        final latest = state.value;
        if (latest == null) return;
        _bulkRollbackReadStates.clear();
        state = AsyncData(latest.copyWith(isBulkMarkingRead: false));
      } catch (_) {
        if (_isDisposed || epochAtStart != _fetchEpoch) return;
        final latest = state.value;
        if (latest == null) return;

        final rolledBackNotices = latest.notices
            .map((notice) {
              final previous = _bulkRollbackReadStates[notice.id];
              return previous == null
                  ? notice
                  : notice.copyWith(isRead: previous);
            })
            .toList(growable: false);
        _bulkRollbackReadStates.clear();

        state = AsyncData(
          latest.copyWith(
            notices: rolledBackNotices,
            isBulkMarkingRead: false,
            pendingEvent: NoticeUiEvent.saveAllFailed(sequenceId: ++_eventSeq),
          ),
        );
      }
    });
    state = AsyncData(
      current.copyWith(notices: updatedNotices, isBulkMarkingRead: true),
    );
    await operation;
  }

  /// Debug-only reset that clears persisted read flags, restores seed data,
  /// and reloads the notice list.
  Future<void> resetAllData() => _enqueueOperation(() async {
    final epoch = ++_fetchEpoch;
    _bulkRollbackReadStates.clear();
    state = const AsyncLoading();
    try {
      final repository = ref.read(noticeRepositoryProvider);
      await repository.resetNotices();
      if (_isDisposed || epoch != _fetchEpoch) return;
      final notices = await repository.fetchNotices();
      if (_isDisposed || epoch != _fetchEpoch) return;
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
  });

  Future<void> _enqueueOperation(Future<void> Function() task) {
    final epoch = _fetchEpoch;
    final operation = _operationQueue.then((_) async {
      if (_isDisposed || epoch != _fetchEpoch) return;
      await task();
    });
    _operationQueue = operation.catchError((_) {});
    return operation;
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
