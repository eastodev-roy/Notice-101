import '../../../../core/constants/api_constants.dart';
import '../../../../core/exceptions/app_exceptions.dart';
import '../../../../core/services/api_service.dart';
import '../../domain/entities/notice_entity.dart';
import '../../domain/repositories/notice_repository.dart';
import '../datasources/notice_local_datasource.dart';
import '../datasources/notice_mock_api.dart';
import '../models/notice_response_model.dart';

/// Concrete [NoticeRepository] coordinating [ApiService] (backed by
/// [NoticeMockHttpAdapter]) and [NoticeLocalDataSource].
class NoticeRepositoryImpl implements NoticeRepository {
  NoticeRepositoryImpl({
    required ApiService apiService,
    required NoticeLocalDataSource localDataSource,
    required NoticeMockHttpAdapter mockApiAdapter,
  }) : _apiService = apiService,
       _localDataSource = localDataSource,
       _mockApiAdapter = mockApiAdapter;

  final ApiService _apiService;
  final NoticeLocalDataSource _localDataSource;
  final NoticeMockHttpAdapter _mockApiAdapter;

  @override
  Future<List<NoticeEntity>> fetchNotices({bool unreadOnly = false}) async {
    final response = await _apiService.get<Map<String, dynamic>>(
      ApiConstants.notices,
      queryParameters: unreadOnly ? {'filter': 'unread'} : null,
    );

    final data = response.data;
    if (data == null) {
      throw ParsingException('Empty notices response');
    }

    try {
      final parsed = NoticeResponseModel.fromJson(data);
      return parsed.notices.map((m) => m.toDomain()).toList(growable: false);
    } catch (e) {
      throw ParsingException('Failed to parse notices response: $e');
    }
  }

  @override
  Future<void> markAsRead(String id) async {
    final response = await _apiService.post<Map<String, dynamic>>(
      ApiConstants.markNoticeRead(id),
    );
    final data = response.data;
    if (data == null) {
      throw ParsingException('Empty mark-read response');
    }
    final parsed = MarkNoticeReadResponseModel.fromJson(data);
    if (!parsed.isRead) {
      throw ServerException('Server did not confirm read state');
    }
    await _localDataSource.saveReadFlag(id, true);
  }

  @override
  Future<void> markAsUnread(String id) async {
    final response = await _apiService.post<Map<String, dynamic>>(
      ApiConstants.markNoticeUnread(id),
    );
    final data = response.data;
    if (data == null) {
      throw ParsingException('Empty mark-unread response');
    }
    final parsed = MarkNoticeReadResponseModel.fromJson(data);
    if (parsed.isRead) {
      throw ServerException('Server did not confirm unread state');
    }
    await _localDataSource.saveReadFlag(id, false);
  }

  @override
  Future<int> markAllAsRead() async {
    final response = await _apiService.post<Map<String, dynamic>>(
      ApiConstants.markAllNoticesRead,
    );
    final data = response.data;
    if (data == null) {
      throw ParsingException('Empty mark-all-read response');
    }
    final parsed = MarkAllReadResponseModel.fromJson(data);
    final currentSeed = await _localDataSource.loadSeedNotices();
    await _localDataSource.saveAllReadFlags(currentSeed.map((n) => n.id), true);
    return parsed.updated;
  }

  @override
  Future<void> resetNotices() async {
    await _localDataSource.clearReadFlags();
    await _mockApiAdapter.resetToSeed();
  }
}
