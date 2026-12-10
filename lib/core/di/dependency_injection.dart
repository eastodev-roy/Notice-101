import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../features/notices/data/datasources/notice_local_datasource.dart';
import '../../features/notices/data/datasources/notice_mock_api.dart';
import '../../features/notices/data/repositories/notice_repository_impl.dart';
import '../../features/notices/domain/repositories/notice_repository.dart';
import '../providers/debug_settings_provider.dart';
import '../services/api_service.dart';
import '../services/connectivity_service.dart';
import '../services/storage_service.dart';

part 'dependency_injection.g.dart';

/// Overridden in `main.dart` (and tests) with an initialized [StorageService].
@Riverpod(keepAlive: true)
StorageService storageService(Ref ref) {
  throw UnimplementedError(
    'storageServiceProvider must be overridden with an initialized StorageService.',
  );
}

@Riverpod(keepAlive: true)
ConnectivityChecker connectivityChecker(Ref ref) {
  final service = ConnectivityService();
  ref.onDispose(service.dispose);
  return service;
}

@Riverpod(keepAlive: true)
NoticeLocalDataSource noticeLocalDataSource(Ref ref) {
  return NoticeLocalDataSource(
    storageService: ref.watch(storageServiceProvider),
  );
}

@Riverpod(keepAlive: true)
NoticeMockHttpAdapter noticeMockHttpAdapter(Ref ref) {
  return NoticeMockHttpAdapter(
    localDataSource: ref.watch(noticeLocalDataSourceProvider),
    connectivityChecker: ref.watch(connectivityCheckerProvider),
    consumeFailNextLoad: () => ref
        .read(debugSettingsControllerProvider.notifier)
        .consumeFailNextLoad(),
    consumeFailNextSave: () => ref
        .read(debugSettingsControllerProvider.notifier)
        .consumeFailNextSave(),
    isSimulateEmpty: () =>
        ref.read(debugSettingsControllerProvider).simulateEmptyResponse,
  );
}

@Riverpod(keepAlive: true)
ApiService apiService(Ref ref) {
  final service = ApiService(adapter: ref.watch(noticeMockHttpAdapterProvider));
  ref.onDispose(service.dispose);
  return service;
}

@Riverpod(keepAlive: true)
NoticeRepository noticeRepository(Ref ref) {
  return NoticeRepositoryImpl(
    apiService: ref.watch(apiServiceProvider),
    localDataSource: ref.watch(noticeLocalDataSourceProvider),
    mockApiAdapter: ref.watch(noticeMockHttpAdapterProvider),
  );
}
