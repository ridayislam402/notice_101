import 'package:material_ui/material_ui.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:notice_101/core/storage/local_storage_service.dart';

part 'theme_controller.g.dart';

/// Provides the initialized [LocalStorageService]; overridden at app startup.
@Riverpod(keepAlive: true)
LocalStorageService localStorageService(Ref ref) {
  throw UnimplementedError('localStorageServiceProvider must be overridden');
}

/// Manages and persists the active [ThemeMode].
@Riverpod(keepAlive: true)
class ThemeModeController extends _$ThemeModeController {
  @override
  ThemeMode build() {
    return ref.watch(localStorageServiceProvider).loadThemeMode();
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    state = mode;
    await ref.read(localStorageServiceProvider).saveThemeMode(mode);
  }
}
