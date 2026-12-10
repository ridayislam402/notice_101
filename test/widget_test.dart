import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:notice_101/core/storage/local_storage_service.dart';
import 'package:notice_101/core/theme/theme_controller.dart';
import 'package:notice_101/features/notices/domain/entities/debug_fault_config.dart';
import 'package:notice_101/features/notices/domain/entities/notice.dart';
import 'package:notice_101/features/notices/domain/repositories/notice_repository.dart';
import 'package:notice_101/features/notices/presentation/widgets/notice_skeleton_list.dart';
import 'package:notice_101/main.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _TestAssetLoader extends AssetLoader {
  const _TestAssetLoader(this.enMap, this.bnMap);

  final Map<String, dynamic> enMap;
  final Map<String, dynamic> bnMap;

  @override
  Future<Map<String, dynamic>?> load(String path, Locale locale) async {
    return locale.languageCode == 'bn' ? bnMap : enMap;
  }
}

class _WidgetTestNoticeRepository implements NoticeRepository {
  _WidgetTestNoticeRepository({this.fetchCompleter});

  Completer<List<Notice>>? fetchCompleter;
  DebugFaultConfig _config = const DebugFaultConfig();

  List<Notice> items = [
    const Notice(
      id: 'n_001',
      category: NoticeCategory.classes,
      titleEn: 'Class rescheduled',
      titleBn: 'ক্লাসের সময় পরিবর্তন',
      bodyEn: "Tomorrow's Math class moves from 4 PM to 5 PM.",
      bodyBn: 'আগামীকালের গণিত ক্লাস বিকাল ৪টার বদলে ৫টায় হবে।',
      publishedAt: '09:45:00',
      isRead: false,
      link: 'https://notice101.example.edu/schedule/math',
    ),
    const Notice(
      id: 'n_002',
      category: NoticeCategory.general,
      titleEn: 'Holiday notice',
      titleBn: 'ছুটির বিজ্ঞপ্তি',
      bodyEn: 'Classes will be off on Monday for the national holiday.',
      bodyBn: 'জাতীয় ছুটির কারণে সোমবার ক্লাস বন্ধ থাকবে।',
      publishedAt: '11:59:59',
      isRead: true,
    ),
  ];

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
    if (fetchCompleter != null && !fetchCompleter!.isCompleted) {
      return fetchCompleter!.future;
    }
    if (_config.failNextLoad) {
      _config = _config.copyWith(failNextLoad: false);
      throw const NoticeException(NoticeErrorType.loadFailed);
    }
    if (_config.emptyNextLoad) {
      _config = _config.copyWith(emptyNextLoad: false);
      return [];
    }
    return List<Notice>.from(items);
  }

  @override
  Future<void> markAsRead(String id) async {
    if (_config.failNextSave) {
      _config = _config.copyWith(failNextSave: false);
      throw const NoticeException(NoticeErrorType.saveFailed);
    }
    items = [
      for (final item in items)
        item.id == id ? item.copyWith(isRead: true) : item,
    ];
  }

  @override
  Future<void> markAsUnread(String id) async {
    items = [
      for (final item in items)
        item.id == id ? item.copyWith(isRead: false) : item,
    ];
  }

  @override
  Future<int> markAllAsRead() async {
    if (_config.failNextSave) {
      _config = _config.copyWith(failNextSave: false);
      throw const NoticeException(NoticeErrorType.saveFailed);
    }
    items = [for (final item in items) item.copyWith(isRead: true)];
    return 1;
  }

  @override
  Future<void> resetReadState() async {}
}

void main() {
  late Map<String, dynamic> enMap;
  late Map<String, dynamic> bnMap;

  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    enMap = jsonDecode(
      await File('assets/translations/en.json').readAsString(),
    ) as Map<String, dynamic>;
    bnMap = jsonDecode(
      await File('assets/translations/bn.json').readAsString(),
    ) as Map<String, dynamic>;
  });

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await EasyLocalization.ensureInitialized();
  });

  Future<void> pumpApp(
    WidgetTester tester,
    _WidgetTestNoticeRepository repo,
  ) async {
    final prefs = await SharedPreferences.getInstance();
    final storage = LocalStorageService(prefs);

    await tester.pumpWidget(
      EasyLocalization(
        supportedLocales: const [Locale('en'), Locale('bn')],
        path: 'assets/translations',
        fallbackLocale: const Locale('en'),
        assetLoader: _TestAssetLoader(enMap, bnMap),
        child: ProviderScope(
          retry: (_, _) => null,
          overrides: [
            localStorageServiceProvider.overrideWithValue(storage),
            noticeRepositoryProvider.overrideWithValue(repo),
          ],
          child: const Notice101App(),
        ),
      ),
    );
    await tester.pump();
  }

  testWidgets(
    'shows loading skeletons, then notices, expands in place, and shows attachment chip',
    (tester) async {
      final completer = Completer<List<Notice>>();
      final repo = _WidgetTestNoticeRepository(fetchCompleter: completer);

      await pumpApp(tester, repo);
      await tester.pump();

      expect(find.byType(NoticeSkeletonList), findsOneWidget);

      completer.complete(repo.items);
      await tester.pumpAndSettle();

      expect(find.text('Class rescheduled'), findsOneWidget);
      expect(find.text('New'), findsOneWidget);
      expect(find.text('1 unread'), findsOneWidget);

      await tester.tap(find.text('Class rescheduled'));
      await tester.pumpAndSettle();

      expect(
        find.text("Tomorrow's Math class moves from 4 PM to 5 PM."),
        findsOneWidget,
      );
      expect(find.text('Open attachment'), findsOneWidget);
      expect(find.text('New'), findsNothing);
      expect(find.text('1 unread'), findsNothing);
    },
  );

  testWidgets('failed save rolls back and shows Retry snackbar', (
    tester,
  ) async {
    final repo = _WidgetTestNoticeRepository()..setFailNextSave(true);

    await pumpApp(tester, repo);
    await tester.pumpAndSettle();

    await tester.tap(find.text('Class rescheduled'));
    await tester.pumpAndSettle();

    expect(find.text("Couldn't mark as read"), findsOneWidget);
    expect(find.text('RETRY'), findsOneWidget);
    expect(find.text('New'), findsOneWidget);

    await tester.tap(find.text('RETRY'));
    await tester.pumpAndSettle();

    expect(find.text('New'), findsNothing);
  });

  testWidgets(
    'error state recovers on Retry and Unread empty view shows caught up',
    (tester) async {
      final repo = _WidgetTestNoticeRepository()..setFailNextLoad(true);

      await pumpApp(tester, repo);
      await tester.pumpAndSettle();

      expect(find.text("Couldn't load notices"), findsOneWidget);
      await tester.tap(find.text('Retry'));
      await tester.pumpAndSettle();

      expect(find.text('Class rescheduled'), findsOneWidget);

      await tester.tap(find.text('Mark all read'));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Unread'));
      await tester.pumpAndSettle();

      expect(find.text("You're all caught up"), findsOneWidget);
    },
  );

  testWidgets('empty response displays No notices yet state', (tester) async {
    final repo = _WidgetTestNoticeRepository()..setEmptyNextLoad(true);

    await pumpApp(tester, repo);
    await tester.pumpAndSettle();

    expect(find.text('No notices yet'), findsOneWidget);
  });

  testWidgets(
    'switching locale to Bangla updates UI without localization errors',
    (tester) async {
      final repo = _WidgetTestNoticeRepository();

      await pumpApp(tester, repo);
      await tester.pumpAndSettle();

      expect(find.text('Notices'), findsOneWidget);

      await tester.tap(find.text('বাং'));
      await tester.pumpAndSettle();

      expect(find.text('নোটিশসমূহ'), findsOneWidget);
      expect(find.text('ক্লাসের সময় পরিবর্তন'), findsOneWidget);
      expect(tester.takeException(), isNull);
    },
  );
}
