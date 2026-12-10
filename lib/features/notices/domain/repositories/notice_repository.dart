import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:notice_101/features/notices/domain/entities/debug_fault_config.dart';
import 'package:notice_101/features/notices/domain/entities/notice.dart';

part 'notice_repository.g.dart';

/// Safe domain error categories without leaking raw exception messages.
enum NoticeErrorType { loadFailed, saveFailed }

/// Domain exception thrown by [NoticeRepository].
class NoticeException implements Exception {
  const NoticeException(this.type);

  final NoticeErrorType type;

  @override
  String toString() => 'NoticeException($type)';
}

/// Abstract repository boundary for notice fetching and read-state persistence.
abstract class NoticeRepository {
  Future<List<Notice>> fetchNotices({bool unreadOnly = false});

  Future<void> markAsRead(String id);

  Future<void> markAsUnread(String id);

  Future<int> markAllAsRead();

  Future<void> resetReadState();

  DebugFaultConfig get debugConfig;

  void setFailNextLoad(bool value);

  void setFailNextSave(bool value);

  void setEmptyNextLoad(bool value);
}

/// Domain-level provider overridden in the app root with the data implementation.
@Riverpod(keepAlive: true)
NoticeRepository noticeRepository(Ref ref) {
  throw UnimplementedError('noticeRepositoryProvider must be overridden');
}
