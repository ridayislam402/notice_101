import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:notice_101/core/router/app_router.dart';
import 'package:notice_101/core/storage/local_storage_service.dart';
import 'package:notice_101/core/theme/app_theme.dart';
import 'package:notice_101/core/theme/theme_controller.dart';
import 'package:notice_101/features/notices/data/datasources/mock_notice_dio_adapter.dart';
import 'package:notice_101/features/notices/data/repositories/notice_repository_impl.dart';
import 'package:notice_101/features/notices/domain/repositories/notice_repository.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();

  final prefs = await SharedPreferences.getInstance();
  final storage = LocalStorageService(prefs);
  final mockAdapter = MockNoticeDioAdapter(storage: storage);
  final dio = NoticeRepositoryImpl.createMockDio(mockAdapter);
  final repository = NoticeRepositoryImpl(dio: dio, adapter: mockAdapter);

  runApp(
    EasyLocalization(
      supportedLocales: const [Locale('en'), Locale('bn')],
      path: 'assets/translations',
      fallbackLocale: const Locale('en'),
      child: ProviderScope(
        retry: (_, _) => null,
        overrides: [
          localStorageServiceProvider.overrideWithValue(storage),
          noticeRepositoryProvider.overrideWithValue(repository),
        ],
        child: const Notice101App(),
      ),
    ),
  );
}

/// Root application widget wiring localization, light/dark themes, and GoRouter.
class Notice101App extends ConsumerWidget {
  const Notice101App({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeModeControllerProvider);

    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      onGenerateTitle: (_) => 'app_title'.tr(),
      theme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      themeMode: themeMode,
      routerConfig: appRouter,
      localizationsDelegates: [
        ...context.localizationDelegates,
        ...GlobalMaterialLocalizations.delegates,
      ],
      supportedLocales: context.supportedLocales,
      locale: context.locale,
    );
  }
}
