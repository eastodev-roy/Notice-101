import 'package:flutter_test/flutter_test.dart';
import 'package:notice_101/core/exceptions/app_exceptions.dart';
import 'package:notice_101/core/services/api_service.dart';
import 'package:notice_101/features/notices/data/datasources/notice_local_datasource.dart';
import 'package:notice_101/features/notices/data/datasources/notice_mock_api.dart';
import 'package:notice_101/features/notices/data/repositories/notice_repository_impl.dart';
import 'package:notice_101/features/notices/domain/entities/notice_entity.dart';

import '../../../helpers/test_fakes.dart';

void main() {
  group('Notice Data & Repository Layer', () {
    test(
      'parses all 12 bilingual notices and preserves original 5 records',
      () async {
        final storage = await createTestStorage();
        final local = NoticeLocalDataSource(
          storageService: storage,
          assetBundle: FileAssetBundle(),
        );

        final models = await local.loadSeedNotices();
        expect(models.length, 12);

        // Verify original 5 IDs and core fields
        expect(models.take(5).map((m) => m.id), [
          'n_001',
          'n_002',
          'n_003',
          'n_004',
          'n_005',
        ]);
        expect(models[0].titleEn, 'Class rescheduled');
        expect(models[0].isRead, false);
        expect(models[1].isRead, true);

        // Verify DTO -> Domain mapping & localized getters
        final entity = models[0].toDomain();
        expect(entity.category, NoticeCategory.classes);
        expect(entity.localizedTitle('en'), 'Class rescheduled');
        expect(entity.localizedTitle('bn'), 'ক্লাসের সময় পরিবর্তন');
        expect(models[5].toDomain().hasAttachment, true);
      },
    );

    test(
      'Mock API contracts, in-memory state, and persistence across restart',
      () async {
        final storage = await createTestStorage();
        final connectivity = FakeConnectivityChecker(isOnline: true);
        final local = NoticeLocalDataSource(
          storageService: storage,
          assetBundle: FileAssetBundle(),
        );
        final adapter = NoticeMockHttpAdapter(
          localDataSource: local,
          connectivityChecker: connectivity,
          getDelay: Duration.zero,
          postDelay: Duration.zero,
        );
        final api = ApiService(adapter: adapter);
        final repo = NoticeRepositoryImpl(
          apiService: api,
          localDataSource: local,
          mockApiAdapter: adapter,
        );

        final all = await repo.fetchNotices();
        expect(all.length, 12);

        final unreadBefore = await repo.fetchNotices(unreadOnly: true);
        expect(unreadBefore.length, 7);

        // Mark n_001 as read -> updates mock memory & persists
        await repo.markAsRead('n_001');
        final unreadAfter = await repo.fetchNotices(unreadOnly: true);
        expect(unreadAfter.any((n) => n.id == 'n_001'), false);
        expect(unreadAfter.length, 6);

        // Simulate app restart with fresh adapter/repo sharing the same storage
        final localAfterRestart = NoticeLocalDataSource(
          storageService: storage,
          assetBundle: FileAssetBundle(),
        );
        final adapterAfterRestart = NoticeMockHttpAdapter(
          localDataSource: localAfterRestart,
          connectivityChecker: connectivity,
          getDelay: Duration.zero,
          postDelay: Duration.zero,
        );
        final repoAfterRestart = NoticeRepositoryImpl(
          apiService: ApiService(adapter: adapterAfterRestart),
          localDataSource: localAfterRestart,
          mockApiAdapter: adapterAfterRestart,
        );

        final restartedNotices = await repoAfterRestart.fetchNotices();
        final n001 = restartedNotices.firstWhere((n) => n.id == 'n_001');
        expect(n001.isRead, true);

        // Mark all read returns remaining unread count (6)
        final updatedCount = await repoAfterRestart.markAllAsRead();
        expect(updatedCount, 6);
        final unreadAfterBulk = await repoAfterRestart.fetchNotices(
          unreadOnly: true,
        );
        expect(unreadAfterBulk, isEmpty);

        // Reset restores seed dataset
        await repoAfterRestart.resetNotices();
        final afterReset = await repoAfterRestart.fetchNotices(
          unreadOnly: true,
        );
        expect(afterReset.length, 7);
      },
    );

    test(
      'offline throws NoInternetException and failed saves never persist',
      () async {
        final storage = await createTestStorage();
        final connectivity = FakeConnectivityChecker(isOnline: false);
        var failSaveOnce = false;
        var failLoadOnce = false;
        var simulateEmpty = false;

        final local = NoticeLocalDataSource(
          storageService: storage,
          assetBundle: FileAssetBundle(),
        );
        final adapter = NoticeMockHttpAdapter(
          localDataSource: local,
          connectivityChecker: connectivity,
          getDelay: Duration.zero,
          postDelay: Duration.zero,
          consumeFailNextLoad: () {
            if (!failLoadOnce) return false;
            failLoadOnce = false;
            return true;
          },
          consumeFailNextSave: () {
            if (!failSaveOnce) return false;
            failSaveOnce = false;
            return true;
          },
          isSimulateEmpty: () => simulateEmpty,
        );
        final repo = NoticeRepositoryImpl(
          apiService: ApiService(adapter: adapter),
          localDataSource: local,
          mockApiAdapter: adapter,
        );

        // Offline -> NoInternetException
        await expectLater(
          repo.fetchNotices(),
          throwsA(isA<NoInternetException>()),
        );

        // Reconnect -> succeeds
        connectivity.setOnline(true);
        final notices = await repo.fetchNotices();
        expect(notices.length, 12);

        // One-shot load failure consumed once
        failLoadOnce = true;
        await expectLater(repo.fetchNotices(), throwsA(isA<ServerException>()));
        expect((await repo.fetchNotices()).length, 12);

        // One-shot save failure does not persist or mutate mock memory
        failSaveOnce = true;
        await expectLater(
          repo.markAsRead('n_001'),
          throwsA(isA<ServerException>()),
        );
        expect(local.getPersistedReadFlags().containsKey('n_001'), false);
        expect(
          (await repo.fetchNotices()).firstWhere((n) => n.id == 'n_001').isRead,
          false,
        );

        // Simulated empty response
        simulateEmpty = true;
        expect(await repo.fetchNotices(), isEmpty);
      },
    );
  });
}
