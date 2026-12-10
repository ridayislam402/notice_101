import 'package:dio/dio.dart';
import 'package:notice_101/features/notices/data/datasources/mock_notice_dio_adapter.dart';
import 'package:notice_101/features/notices/data/models/notice_dto.dart';
import 'package:notice_101/features/notices/domain/entities/debug_fault_config.dart';
import 'package:notice_101/features/notices/domain/entities/notice.dart';
import 'package:notice_101/features/notices/domain/repositories/notice_repository.dart';

/// Dio-backed [NoticeRepository] communicating with [MockNoticeDioAdapter].
class NoticeRepositoryImpl implements NoticeRepository {
  NoticeRepositoryImpl({
    required Dio dio,
    required MockNoticeDioAdapter adapter,
  }) : this._internal(dio, adapter);

  NoticeRepositoryImpl._internal(this._dio, this._adapter);

  final Dio _dio;
  final MockNoticeDioAdapter _adapter;

  static Dio createMockDio(MockNoticeDioAdapter adapter) {
    final dio = Dio(
      BaseOptions(
        baseUrl: 'https://mock.notice101.local',
        connectTimeout: const Duration(seconds: 10),
        receiveTimeout: const Duration(seconds: 10),
      ),
    );
    dio.httpClientAdapter = adapter;
    return dio;
  }

  @override
  Future<List<Notice>> fetchNotices({bool unreadOnly = false}) async {
    try {
      final response = await _dio.get<Map<String, dynamic>>(
        '/notices',
        queryParameters: unreadOnly ? {'filter': 'unread'} : null,
      );
      final data = response.data;
      if (data == null) {
        throw const NoticeException(NoticeErrorType.loadFailed);
      }
      final parsed = NoticesApiResponseDto.fromJson(data);
      return parsed.notices.map((dto) => dto.toDomain()).toList();
    } on DioException {
      throw const NoticeException(NoticeErrorType.loadFailed);
    } catch (_) {
      throw const NoticeException(NoticeErrorType.loadFailed);
    }
  }

  @override
  Future<void> markAsRead(String id) async {
    try {
      await _dio.post<Map<String, dynamic>>('/notices/$id/read');
    } on DioException {
      throw const NoticeException(NoticeErrorType.saveFailed);
    } catch (_) {
      throw const NoticeException(NoticeErrorType.saveFailed);
    }
  }

  @override
  Future<void> markAsUnread(String id) async {
    try {
      await _dio.post<Map<String, dynamic>>('/notices/$id/unread');
    } on DioException {
      throw const NoticeException(NoticeErrorType.saveFailed);
    } catch (_) {
      throw const NoticeException(NoticeErrorType.saveFailed);
    }
  }

  @override
  Future<int> markAllAsRead() async {
    try {
      final response = await _dio.post<Map<String, dynamic>>(
        '/notices/read-all',
      );
      return (response.data?['updated'] as num?)?.toInt() ?? 0;
    } on DioException {
      throw const NoticeException(NoticeErrorType.saveFailed);
    } catch (_) {
      throw const NoticeException(NoticeErrorType.saveFailed);
    }
  }

  @override
  Future<void> resetReadState() => _adapter.resetReadState();

  @override
  DebugFaultConfig get debugConfig => _adapter.debugConfig;

  @override
  void setFailNextLoad(bool value) => _adapter.setFailNextLoad(value);

  @override
  void setFailNextSave(bool value) => _adapter.setFailNextSave(value);

  @override
  void setEmptyNextLoad(bool value) => _adapter.setEmptyNextLoad(value);
}
