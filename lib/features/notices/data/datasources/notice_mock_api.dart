import 'dart:convert';
import 'dart:typed_data';
import 'package:dio/dio.dart';
import '../../../../core/constants/api_constants.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/services/connectivity_service.dart';
import '../models/notice_model.dart';
import 'notice_local_datasource.dart';

/// Dio [HttpClientAdapter] implementing the local mock Notice 101 backend.
///
/// Endpoints:
/// - `GET /notices`
/// - `GET /notices?filter=unread`
/// - `POST /notices/{id}/read`
/// - `POST /notices/{id}/unread` (documented bonus extension for swipe/undo)
/// - `POST /notices/read-all`
class NoticeMockHttpAdapter implements HttpClientAdapter {
  NoticeMockHttpAdapter({
    required NoticeLocalDataSource localDataSource,
    required ConnectivityChecker connectivityChecker,
    this.getDelay = AppConstants.mockGetDelay,
    this.postDelay = AppConstants.mockPostDelay,
    bool Function()? consumeFailNextLoad,
    bool Function()? consumeFailNextSave,
    bool Function()? isSimulateEmpty,
    DateTime Function()? clock,
  }) : _localDataSource = localDataSource,
       _connectivity = connectivityChecker,
       _consumeFailNextLoad = consumeFailNextLoad ?? (() => false),
       _consumeFailNextSave = consumeFailNextSave ?? (() => false),
       _isSimulateEmpty = isSimulateEmpty ?? (() => false),
       _clock = clock ?? DateTime.now;

  final NoticeLocalDataSource _localDataSource;
  final ConnectivityChecker _connectivity;
  final Duration getDelay;
  final Duration postDelay;
  final bool Function() _consumeFailNextLoad;
  final bool Function() _consumeFailNextSave;
  final bool Function() _isSimulateEmpty;
  final DateTime Function() _clock;

  List<NoticeModel>? _inMemoryNotices;

  Future<List<NoticeModel>> _ensureNoticesLoaded() async {
    final existing = _inMemoryNotices;
    if (existing != null) return existing;
    final merged = await _localDataSource.loadMergedNotices();
    _inMemoryNotices = List<NoticeModel>.from(merged);
    return _inMemoryNotices!;
  }

  /// Resets the in-memory mock dataset back to the seed JSON defaults.
  Future<void> resetToSeed() async {
    final seed = await _localDataSource.loadSeedNotices();
    _inMemoryNotices = List<NoticeModel>.from(seed);
  }

  /// Exposes an unmodifiable snapshot for verification in unit tests.
  List<NoticeModel> get currentSnapshot =>
      List<NoticeModel>.unmodifiable(_inMemoryNotices ?? const []);

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    final isGet = options.method.toUpperCase() == 'GET';
    final delay = isGet ? getDelay : postDelay;
    if (delay > Duration.zero) {
      await Future<void>.delayed(delay);
    }

    final isOnline = await _connectivity.checkConnectivity();
    if (!isOnline) {
      throw DioException(
        requestOptions: options,
        type: DioExceptionType.connectionError,
        message: 'No internet connection',
      );
    }

    final path = options.path;
    if (isGet && path == ApiConstants.notices) {
      return _handleGetNotices(options);
    }

    if (!isGet && path == ApiConstants.markAllNoticesRead) {
      return _handleMarkAllRead();
    }

    final readMatch = RegExp(r'^/notices/([^/]+)/read$').firstMatch(path);
    if (!isGet && readMatch != null) {
      return _handleSetReadState(readMatch.group(1)!, isRead: true);
    }

    final unreadMatch = RegExp(r'^/notices/([^/]+)/unread$').firstMatch(path);
    if (!isGet && unreadMatch != null) {
      return _handleSetReadState(unreadMatch.group(1)!, isRead: false);
    }

    return _jsonResponse({
      'message': 'Endpoint not found: ${options.method} $path',
    }, statusCode: 404);
  }

  Future<ResponseBody> _handleGetNotices(RequestOptions options) async {
    if (_consumeFailNextLoad()) {
      return _jsonResponse({
        'message': 'Simulated load failure',
      }, statusCode: 503);
    }

    if (_isSimulateEmpty()) {
      return _jsonResponse({
        'server_time': _clock().toUtc().toIso8601String(),
        'notices': <Map<String, dynamic>>[],
      });
    }

    final notices = await _ensureNoticesLoaded();
    final unreadOnly = options.queryParameters['filter'] == 'unread';
    final filtered = unreadOnly
        ? notices.where((n) => !n.isRead).toList(growable: false)
        : notices;

    return _jsonResponse({
      'server_time': _clock().toUtc().toIso8601String(),
      'notices': filtered.map((n) => n.toJson()).toList(growable: false),
    });
  }

  Future<ResponseBody> _handleSetReadState(
    String id, {
    required bool isRead,
  }) async {
    if (_consumeFailNextSave()) {
      return _jsonResponse({
        'message': 'Simulated save failure',
      }, statusCode: 503);
    }

    final notices = await _ensureNoticesLoaded();
    final index = notices.indexWhere((n) => n.id == id);
    if (index == -1) {
      return _jsonResponse({
        'message': 'Notice $id not found',
      }, statusCode: 404);
    }

    notices[index] = notices[index].copyWith(isRead: isRead);
    return _jsonResponse({'id': id, 'is_read': isRead});
  }

  Future<ResponseBody> _handleMarkAllRead() async {
    if (_consumeFailNextSave()) {
      return _jsonResponse({
        'message': 'Simulated bulk save failure',
      }, statusCode: 503);
    }

    final notices = await _ensureNoticesLoaded();
    var updated = 0;
    for (var i = 0; i < notices.length; i++) {
      if (!notices[i].isRead) {
        notices[i] = notices[i].copyWith(isRead: true);
        updated++;
      }
    }

    return _jsonResponse({'updated': updated});
  }

  ResponseBody _jsonResponse(
    Map<String, dynamic> data, {
    int statusCode = 200,
  }) {
    return ResponseBody.fromString(
      jsonEncode(data),
      statusCode,
      headers: const {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}
