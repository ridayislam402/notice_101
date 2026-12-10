import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:notice_101/features/notices/domain/entities/debug_fault_config.dart';
import 'package:notice_101/features/notices/domain/entities/notice.dart';
import 'package:notice_101/features/notices/domain/repositories/notice_repository.dart';
import 'package:notice_101/features/notices/presentation/providers/notices_controller.dart';

class _FakeNoticeRepository implements NoticeRepository {
  List<Notice> notices = [
    const Notice(
      id: 'n_1',
      category: NoticeCategory.classes,
      titleEn: 'Math Class',
      titleBn: 'গণিত ক্লাস',
      bodyEn: 'Moved to 5 PM.',
      bodyBn: '৫টায় হবে।',
      publishedAt: '09:45:00',
      isRead: false,
      link: 'https://example.com/math',
    ),
    const Notice(
      id: 'n_2',
      category: NoticeCategory.exams,
      titleEn: 'Exam Reminder',
      titleBn: 'পরীক্ষা',
      bodyEn: 'Starts at 10 AM.',
      bodyBn: 'সকাল ১০টায়।',
      publishedAt: '16:00:01',
      isRead: false,
    ),
    const Notice(
      id: 'n_3',
      category: NoticeCategory.general,
      titleEn: 'Holiday',
      titleBn: 'ছুটি',
      bodyEn: 'Closed Monday.',
      bodyBn: 'সোমবার বন্ধ।',
      publishedAt: '11:59:59',
      isRead: true,
    ),
  ];

  DebugFaultConfig _config = const DebugFaultConfig();
  int markReadCalls = 0;
  Completer<void>? pendingSaveCompleter;

  @override
  DebugFaultConfig get debugConfig => _config;

  @override
  void setFailNextLoad(bool value) =>
      _config = _config.copyWith(failNextLoad: value);

  @override
  void setFailNextSave(bool value) =>
      _config = _config.copyWith(failNextSave: value);

  @override
  void setEmptyNextLoad(bool value) =>
      _config = _config.copyWith(emptyNextLoad: value);

  @override
  Future<List<Notice>> fetchNotices({bool unreadOnly = false}) async {
    if (_config.failNextLoad) {
      _config = _config.copyWith(failNextLoad: false);
      throw const NoticeException(NoticeErrorType.loadFailed);
    }
    if (_config.emptyNextLoad) {
      _config = _config.copyWith(emptyNextLoad: false);
      return [];
    }
    return unreadOnly
        ? notices.where((n) => !n.isRead).toList()
        : List<Notice>.from(notices);
  }

  @override
  Future<void> markAsRead(String id) async {
    markReadCalls++;
    if (pendingSaveCompleter != null) {
      await pendingSaveCompleter!.future;
    }
    if (_config.failNextSave) {
      _config = _config.copyWith(failNextSave: false);
      throw const NoticeException(NoticeErrorType.saveFailed);
    }
    notices = [
      for (final n in notices) n.id == id ? n.copyWith(isRead: true) : n,
    ];
  }

  @override
  Future<void> markAsUnread(String id) async {
    if (_config.failNextSave) {
      _config = _config.copyWith(failNextSave: false);
      throw const NoticeException(NoticeErrorType.saveFailed);
    }
    notices = [
      for (final n in notices) n.id == id ? n.copyWith(isRead: false) : n,
    ];
  }

  @override
  Future<int> markAllAsRead() async {
    if (_config.failNextSave) {
      _config = _config.copyWith(failNextSave: false);
      throw const NoticeException(NoticeErrorType.saveFailed);
    }
    var count = 0;
    final updated = <Notice>[];
    for (final n in notices) {
      if (!n.isRead) {
        count++;
        updated.add(n.copyWith(isRead: true));
      } else {
        updated.add(n);
      }
    }
    notices = updated;
    return count;
  }

  @override
  Future<void> resetReadState() async {}
}

void main() {
  ProviderContainer createContainer(_FakeNoticeRepository repo) {
    final container = ProviderContainer(
      retry: (_, _) => null,
      overrides: [noticeRepositoryProvider.overrideWithValue(repo)],
    );
    addTearDown(container.dispose);
    return container;
  }

  test(
    'tapping unread notice expands in place and optimistically marks read',
    () async {
      final repo = _FakeNoticeRepository();
      final container = createContainer(repo);

      final initial = await container.read(noticesControllerProvider.future);
      expect(initial.unreadCount, 2);

      await container
          .read(noticesControllerProvider.notifier)
          .onNoticeTap('n_1');

      final updated = container.read(noticesControllerProvider).asData!.value;
      expect(updated.expandedIds, contains('n_1'));
      expect(updated.unreadCount, 1);
      expect(updated.notices.first.isRead, isTrue);
      expect(repo.markReadCalls, 1);
    },
  );

  test(
    'double-tap protection avoids duplicate markAsRead calls in flight',
    () async {
      final repo = _FakeNoticeRepository()..pendingSaveCompleter = Completer();
      final container = createContainer(repo);
      await container.read(noticesControllerProvider.future);

      final notifier = container.read(noticesControllerProvider.notifier);
      final firstTap = notifier.onNoticeTap('n_1');
      final secondTap = notifier.onNoticeTap('n_1');

      expect(repo.markReadCalls, 1);
      repo.pendingSaveCompleter!.complete();
      await Future.wait([firstTap, secondTap]);
      expect(repo.markReadCalls, 1);
    },
  );

  test(
    'failed markAsRead rolls back read flag and emits saveReadFailed',
    () async {
      final repo = _FakeNoticeRepository()..setFailNextSave(true);
      final container = createContainer(repo);
      await container.read(noticesControllerProvider.future);

      final notifier = container.read(noticesControllerProvider.notifier);
      await notifier.onNoticeTap('n_1');

      final afterFailure = container
          .read(noticesControllerProvider)
          .asData!
          .value;
      expect(afterFailure.notices.first.isRead, isFalse);
      expect(afterFailure.unreadCount, 2);
      expect(
        afterFailure.pendingEvent,
        const NoticeUiEvent.saveReadFailed('n_1'),
      );

      await notifier.retryMarkAsRead('n_1');
      final afterRetry = container
          .read(noticesControllerProvider)
          .asData!
          .value;
      expect(afterRetry.notices.first.isRead, isTrue);
      expect(afterRetry.unreadCount, 1);
    },
  );

  test('markAllAsRead rolls back on failure and succeeds on retry', () async {
    final repo = _FakeNoticeRepository()..setFailNextSave(true);
    final container = createContainer(repo);
    await container.read(noticesControllerProvider.future);

    final notifier = container.read(noticesControllerProvider.notifier);
    await notifier.markAllAsRead();

    final failedState = container.read(noticesControllerProvider).asData!.value;
    expect(failedState.unreadCount, 2);
    expect(failedState.pendingEvent, const NoticeUiEvent.markAllFailed());

    await notifier.markAllAsRead();
    final successState = container
        .read(noticesControllerProvider)
        .asData!
        .value;
    expect(successState.unreadCount, 0);
  });

  test('filters by Unread and Category chips', () async {
    final repo = _FakeNoticeRepository();
    final container = createContainer(repo);
    await container.read(noticesControllerProvider.future);

    final notifier = container.read(noticesControllerProvider.notifier);
    notifier.toggleUnreadFilter();
    expect(
      container
          .read(noticesControllerProvider)
          .asData!
          .value
          .visibleNotices
          .length,
      2,
    );

    notifier.toggleCategoryFilter(NoticeCategory.exams);
    final examUnread = container
        .read(noticesControllerProvider)
        .asData!
        .value
        .visibleNotices;
    expect(examUnread.length, 1);
    expect(examUnread.single.id, 'n_2');

    notifier.selectAllFilter();
    expect(
      container
          .read(noticesControllerProvider)
          .asData!
          .value
          .visibleNotices
          .length,
      3,
    );
  });
}
