import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:notice_101/core/storage/local_storage_service.dart';
import 'package:notice_101/features/notices/data/datasources/mock_notice_dio_adapter.dart';
import 'package:notice_101/features/notices/data/repositories/notice_repository_impl.dart';
import 'package:notice_101/features/notices/domain/repositories/notice_repository.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  late String mockJson;

  setUpAll(() async {
    mockJson = await File('assets/mock/notices.json').readAsString();
  });

  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  Future<NoticeRepositoryImpl> createRepo({
    Duration loadDelay = Duration.zero,
    Duration saveDelay = Duration.zero,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    final storage = LocalStorageService(prefs);
    final adapter = MockNoticeDioAdapter(
      storage: storage,
      jsonLoader: () async => mockJson,
      loadDelay: loadDelay,
      saveDelay: saveDelay,
    );
    final dio = NoticeRepositoryImpl.createMockDio(adapter);
    return NoticeRepositoryImpl(dio: dio, adapter: adapter);
  }

  test('fetches all 12 notices and supports unread filter', () async {
    final repo = await createRepo();

    final all = await repo.fetchNotices();
    expect(all.length, 12);

    final unread = await repo.fetchNotices(unreadOnly: true);
    expect(unread.length, 6);
    expect(unread.every((n) => !n.isRead), isTrue);
  });

  test('markAsRead updates memory and persists across restarts', () async {
    final repo1 = await createRepo();
    await repo1.markAsRead('n_001');

    final afterRead = await repo1.fetchNotices();
    expect(afterRead.firstWhere((n) => n.id == 'n_001').isRead, isTrue);

    // Simulate app restart with a fresh adapter & repository over SharedPreferences.
    final repo2 = await createRepo();
    final afterRestart = await repo2.fetchNotices();
    expect(afterRestart.firstWhere((n) => n.id == 'n_001').isRead, isTrue);
  });

  test(
    'markAllAsRead marks remaining unread notices and returns count',
    () async {
      final repo = await createRepo();
      final updatedCount = await repo.markAllAsRead();
      expect(updatedCount, 6);

      final unread = await repo.fetchNotices(unreadOnly: true);
      expect(unread, isEmpty);
    },
  );

  test('one-shot debug fault toggles fail once then recover', () async {
    final repo = await createRepo();

    repo.setFailNextLoad(true);
    await expectLater(
      repo.fetchNotices(),
      throwsA(
        isA<NoticeException>().having(
          (e) => e.type,
          'type',
          NoticeErrorType.loadFailed,
        ),
      ),
    );
    // Subsequent load succeeds automatically.
    final recovered = await repo.fetchNotices();
    expect(recovered.length, 12);

    repo.setFailNextSave(true);
    await expectLater(
      repo.markAsRead('n_001'),
      throwsA(
        isA<NoticeException>().having(
          (e) => e.type,
          'type',
          NoticeErrorType.saveFailed,
        ),
      ),
    );
    await repo.markAsRead('n_001');

    repo.setEmptyNextLoad(true);
    final empty = await repo.fetchNotices();
    expect(empty, isEmpty);
  });
}
