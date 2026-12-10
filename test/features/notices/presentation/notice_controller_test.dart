import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:notice_101/core/di/dependency_injection.dart';
import 'package:notice_101/core/providers/debug_settings_provider.dart';
import 'package:notice_101/core/services/api_service.dart';
import 'package:notice_101/core/services/storage_service.dart';
import 'package:notice_101/features/notices/data/datasources/notice_local_datasource.dart';
import 'package:notice_101/features/notices/data/datasources/notice_mock_api.dart';
import 'package:notice_101/features/notices/data/repositories/notice_repository_impl.dart';
import 'package:notice_101/features/notices/domain/entities/notice_entity.dart';
import 'package:notice_101/features/notices/domain/repositories/notice_repository.dart';
import 'package:notice_101/features/notices/presentation/providers/notice_filter_provider.dart';
import 'package:notice_101/features/notices/presentation/providers/notice_provider.dart';
import 'package:notice_101/features/notices/presentation/states/notice_state.dart';

import '../../../helpers/test_fakes.dart';

class _CountingNoticeRepository implements NoticeRepository {
  _CountingNoticeRepository(this._inner);

  final NoticeRepository _inner;
  int markReadCalls = 0;
  int markAllCalls = 0;

  @override
  Future<List<NoticeEntity>> fetchNotices({bool unreadOnly = false}) =>
      _inner.fetchNotices(unreadOnly: unreadOnly);

  @override
  Future<void> markAsRead(String id) {
    markReadCalls++;
    return _inner.markAsRead(id);
  }

  @override
  Future<void> markAsUnread(String id) => _inner.markAsUnread(id);

  @override
  Future<int> markAllAsRead() {
    markAllCalls++;
    return _inner.markAllAsRead();
  }

  @override
  Future<void> resetNotices() => _inner.resetNotices();
}

Future<
  ({
    ProviderContainer container,
    FakeConnectivityChecker connectivity,
    _CountingNoticeRepository countingRepo,
    StorageService storage,
  })
>
_createHarness({
  bool isOnline = true,
  Duration getDelay = Duration.zero,
  Duration postDelay = const Duration(milliseconds: 30),
}) async {
  final storage = await createTestStorage();
  final connectivity = FakeConnectivityChecker(isOnline: isOnline);
  final local = NoticeLocalDataSource(
    storageService: storage,
    assetBundle: FileAssetBundle(),
  );

  late ProviderContainer container;
  final adapter = NoticeMockHttpAdapter(
    localDataSource: local,
    connectivityChecker: connectivity,
    getDelay: getDelay,
    postDelay: postDelay,
    consumeFailNextLoad: () => container
        .read(debugSettingsControllerProvider.notifier)
        .consumeFailNextLoad(),
    consumeFailNextSave: () => container
        .read(debugSettingsControllerProvider.notifier)
        .consumeFailNextSave(),
    isSimulateEmpty: () =>
        container.read(debugSettingsControllerProvider).simulateEmptyResponse,
  );
  final countingRepo = _CountingNoticeRepository(
    NoticeRepositoryImpl(
      apiService: ApiService(adapter: adapter),
      localDataSource: local,
      mockApiAdapter: adapter,
    ),
  );

  container = ProviderContainer(
    overrides: [
      storageServiceProvider.overrideWithValue(storage),
      connectivityCheckerProvider.overrideWithValue(connectivity),
      noticeLocalDataSourceProvider.overrideWithValue(local),
      noticeMockHttpAdapterProvider.overrideWithValue(adapter),
      noticeRepositoryProvider.overrideWithValue(countingRepo),
    ],
  );
  // Keep autoDispose noticeControllerProvider mounted during tests, matching UI behavior.
  final sub = container.listen(noticeControllerProvider, (_, _) {});
  addTearDown(sub.close);

  return (
    container: container,
    connectivity: connectivity,
    countingRepo: countingRepo,
    storage: storage,
  );
}

void main() {
  group('NoticeController & Providers', () {
    test(
      'loads notices, derives unread count, and filters correctly',
      () async {
        final harness = await _createHarness();
        addTearDown(harness.container.dispose);

        await harness.container.read(noticeControllerProvider.future);

        expect(harness.container.read(unreadNoticeCountProvider), 7);
        expect(harness.container.read(filteredNoticesProvider).length, 12);

        harness.container
            .read(activeNoticeFilterProvider.notifier)
            .select(NoticeFilter.unread);
        expect(harness.container.read(filteredNoticesProvider).length, 7);

        harness.container
            .read(activeNoticeFilterProvider.notifier)
            .select(NoticeFilter.exams);
        expect(harness.container.read(filteredNoticesProvider).length, 4);
      },
    );

    test(
      'optimistic mark-as-read updates immediately, retains under Unread filter, and prevents duplicate requests',
      () async {
        final harness = await _createHarness(
          postDelay: const Duration(milliseconds: 50),
        );
        addTearDown(harness.container.dispose);

        await harness.container.read(noticeControllerProvider.future);
        harness.container
            .read(activeNoticeFilterProvider.notifier)
            .select(NoticeFilter.unread);

        final notifier = harness.container.read(
          noticeControllerProvider.notifier,
        );

        // Rapid taps on n_001 while POST is still in flight
        final firstTap = notifier.toggleExpandNotice('n_001');
        // Synchronously after first call starts: already marked read & count decremented
        expect(harness.container.read(unreadNoticeCountProvider), 6);
        // Still visible under Unread filter because it's expanded
        expect(
          harness.container
              .read(filteredNoticesProvider)
              .any((n) => n.id == 'n_001'),
          true,
        );

        // Second & third rapid taps collapse & expand while save is in flight
        await notifier.toggleExpandNotice('n_001');
        // Collapsed -> no longer retained in Unread filter
        expect(
          harness.container
              .read(filteredNoticesProvider)
              .any((n) => n.id == 'n_001'),
          false,
        );

        await notifier.toggleExpandNotice('n_001');
        await firstTap;

        // Only 1 API save call should have fired!
        expect(harness.countingRepo.markReadCalls, 1);

        // Opening an already-read notice (n_002) never sends a save request
        await notifier.toggleExpandNotice('n_002');
        expect(harness.countingRepo.markReadCalls, 1);
      },
    );

    test(
      'failed single save rolls back, restores unread count, and succeeds on retry',
      () async {
        final harness = await _createHarness();
        addTearDown(harness.container.dispose);

        await harness.container.read(noticeControllerProvider.future);
        harness.container
            .read(debugSettingsControllerProvider.notifier)
            .setFailNextSaveOnce(true);

        final notifier = harness.container.read(
          noticeControllerProvider.notifier,
        );
        await notifier.toggleExpandNotice('n_001');

        // Rolled back
        final state = harness.container
            .read(noticeControllerProvider)
            .requireValue;
        expect(state.notices.firstWhere((n) => n.id == 'n_001').isRead, false);
        expect(harness.container.read(unreadNoticeCountProvider), 7);
        expect(state.pendingEvent, isA<NoticeSaveSingleFailedEvent>());

        // Retry succeeds
        await notifier.retrySingleReadState('n_001', targetReadState: true);
        expect(harness.container.read(unreadNoticeCountProvider), 6);
        expect(
          harness.container
              .read(noticeControllerProvider)
              .requireValue
              .notices
              .firstWhere((n) => n.id == 'n_001')
              .isRead,
          true,
        );
      },
    );

    test(
      'markAllAsRead affects full collection, rolls back on failure without clobbering prior single save',
      () async {
        final harness = await _createHarness();
        addTearDown(harness.container.dispose);

        await harness.container.read(noticeControllerProvider.future);
        final notifier = harness.container.read(
          noticeControllerProvider.notifier,
        );

        // Filter to exams only, then mark n_001 (classes) read first
        harness.container
            .read(activeNoticeFilterProvider.notifier)
            .select(NoticeFilter.exams);
        await notifier.toggleExpandNotice('n_001');
        expect(harness.container.read(unreadNoticeCountProvider), 6);

        // Fail next bulk save
        harness.container
            .read(debugSettingsControllerProvider.notifier)
            .setFailNextSaveOnce(true);

        await notifier.markAllAsRead();

        // Bulk rollback restores 6 unread (keeps n_001 read!)
        final stateAfterFail = harness.container
            .read(noticeControllerProvider)
            .requireValue;
        expect(
          stateAfterFail.notices.firstWhere((n) => n.id == 'n_001').isRead,
          true,
        );
        expect(harness.container.read(unreadNoticeCountProvider), 6);
        expect(stateAfterFail.pendingEvent, isA<NoticeSaveAllFailedEvent>());

        // Retry markAllAsRead succeeds across entire collection
        await notifier.markAllAsRead();
        expect(harness.container.read(unreadNoticeCountProvider), 0);
      },
    );

    test(
      'refresh waits for pending save and preserves notices if refresh fails',
      () async {
        final harness = await _createHarness(
          postDelay: const Duration(milliseconds: 50),
        );
        addTearDown(harness.container.dispose);

        await harness.container.read(noticeControllerProvider.future);
        final notifier = harness.container.read(
          noticeControllerProvider.notifier,
        );

        // Start a save and immediately trigger refresh
        final saveFuture = notifier.toggleExpandNotice('n_001');
        final refreshFuture = notifier.refreshNotices();
        await Future.wait([saveFuture, refreshFuture]);

        // Refresh saw the committed read state
        expect(harness.container.read(unreadNoticeCountProvider), 6);

        // Simulate refresh failure -> preserves existing notices & emits event
        harness.container
            .read(debugSettingsControllerProvider.notifier)
            .setFailNextLoadOnce(true);
        await notifier.refreshNotices();

        final stateAfterFail = harness.container
            .read(noticeControllerProvider)
            .requireValue;
        expect(stateAfterFail.notices.length, 12);
        expect(stateAfterFail.pendingEvent, isA<NoticeRefreshFailedEvent>());
      },
    );

    test('offline initial load errors and reconnect retry succeeds', () async {
      final harness = await _createHarness(isOnline: false);
      addTearDown(harness.container.dispose);

      await expectLater(
        harness.container.read(noticeControllerProvider.future),
        throwsA(anything),
      );

      harness.connectivity.setOnline(true);
      await harness.container
          .read(noticeControllerProvider.notifier)
          .retryLoad();

      expect(harness.container.read(noticeControllerProvider).hasValue, true);
      expect(harness.container.read(unreadNoticeCountProvider), 7);
    });

    test(
      'a failed refresh and queued read both settle and can be retried',
      () async {
        final harness = await _createHarness(
          getDelay: const Duration(milliseconds: 20),
          postDelay: Duration.zero,
        );
        addTearDown(harness.container.dispose);
        await harness.container.read(noticeControllerProvider.future);
        final controller = harness.container.read(
          noticeControllerProvider.notifier,
        );
        final debug = harness.container.read(
          debugSettingsControllerProvider.notifier,
        );
        debug.setFailNextLoadOnce(true);
        debug.setFailNextSaveOnce(true);

        final refresh = controller.refreshNotices();
        final save = controller.toggleExpandNotice('n_001');
        expect(harness.container.read(unreadNoticeCountProvider), 6);
        await Future.wait([refresh, save]);

        final result = harness.container
            .read(noticeControllerProvider)
            .requireValue;
        expect(result.isRefreshing, false);
        expect(result.inFlightNoticeIds, isEmpty);
        expect(
          result.notices.firstWhere((notice) => notice.id == 'n_001').isRead,
          false,
        );
        expect(harness.container.read(unreadNoticeCountProvider), 7);
        final local = NoticeLocalDataSource(storageService: harness.storage);
        expect(local.getPersistedReadFlags(), isEmpty);

        await controller.retrySingleReadState('n_001', targetReadState: true);
        await controller.refreshNotices();
        expect(harness.container.read(unreadNoticeCountProvider), 6);
        expect(local.getPersistedReadFlags()['n_001'], true);
      },
    );

    test('bulk success reconciles a failed overlapping single save', () async {
      final harness = await _createHarness();
      addTearDown(harness.container.dispose);
      await harness.container.read(noticeControllerProvider.future);
      final controller = harness.container.read(
        noticeControllerProvider.notifier,
      );
      harness.container
          .read(debugSettingsControllerProvider.notifier)
          .setFailNextSaveOnce(true);
      final single = controller.toggleExpandNotice('n_001');
      final bulk = controller.markAllAsRead();
      expect(harness.container.read(unreadNoticeCountProvider), 0);
      await Future.wait([single, bulk]);

      final result = harness.container
          .read(noticeControllerProvider)
          .requireValue;
      expect(result.inFlightNoticeIds, isEmpty);
      expect(result.isBulkMarkingRead, false);
      expect(harness.container.read(unreadNoticeCountProvider), 0);
      expect(
        await harness.countingRepo.fetchNotices(unreadOnly: true),
        isEmpty,
      );
      final local = NoticeLocalDataSource(
        storageService: harness.storage,
        assetBundle: FileAssetBundle(),
      );
      final restored = await local.loadMergedNotices();
      expect(restored.length, 12);
      expect(restored.every((notice) => notice.isRead), true);
    });

    test(
      'bulk rollback preserves a read flag when an overlapping swipe fails',
      () async {
        final harness = await _createHarness();
        addTearDown(harness.container.dispose);
        await harness.container.read(noticeControllerProvider.future);
        final controller = harness.container.read(
          noticeControllerProvider.notifier,
        );
        final debug = harness.container.read(
          debugSettingsControllerProvider.notifier,
        );
        debug.setFailNextSaveOnce(true);
        final swipe = controller.toggleReadFromSwipe('n_002');
        final bulk = controller.markAllAsRead();
        await swipe;
        debug.setFailNextSaveOnce(true);
        await bulk;

        final result = harness.container
            .read(noticeControllerProvider)
            .requireValue;
        expect(
          result.notices.firstWhere((notice) => notice.id == 'n_002').isRead,
          true,
        );
        expect(harness.container.read(unreadNoticeCountProvider), 7);
        expect(result.pendingEvent, isA<NoticeSaveAllFailedEvent>());
      },
    );

    test(
      'refresh retains expanded read notices under Unread until collapse or filter change',
      () async {
        final harness = await _createHarness();
        addTearDown(harness.container.dispose);
        final filtered = harness.container.listen(
          filteredNoticesProvider,
          (_, _) {},
        );
        addTearDown(filtered.close);
        await harness.container.read(noticeControllerProvider.future);
        final controller = harness.container.read(
          noticeControllerProvider.notifier,
        );
        final filter = harness.container.read(
          activeNoticeFilterProvider.notifier,
        );
        filter.select(NoticeFilter.unread);
        await controller.toggleExpandNotice('n_001');
        await controller.toggleExpandNotice('n_003');
        await controller.refreshNotices();

        expect(
          harness.container
              .read(noticeControllerProvider)
              .requireValue
              .expandedIds,
          containsAll(['n_001', 'n_003']),
        );
        expect(
          filtered.read().map((notice) => notice.id),
          containsAll(['n_001', 'n_003']),
        );
        expect(harness.container.read(unreadNoticeCountProvider), 5);
        await controller.toggleExpandNotice('n_001');
        expect(
          filtered.read().map((notice) => notice.id),
          isNot(contains('n_001')),
        );
        filter.select(NoticeFilter.all);
        controller.clearRetainedUnreadItems();
        filter.select(NoticeFilter.unread);
        expect(
          filtered.read().map((notice) => notice.id),
          isNot(contains('n_003')),
        );
      },
    );
  });
}
