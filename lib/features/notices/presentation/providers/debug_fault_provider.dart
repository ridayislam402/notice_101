import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:notice_101/features/notices/domain/entities/debug_fault_config.dart';
import 'package:notice_101/features/notices/domain/repositories/notice_repository.dart';

part 'debug_fault_provider.g.dart';

/// Exposes deterministic one-shot debug fault toggles to the presentation layer
/// without importing the data layer.
@riverpod
class DebugFaultController extends _$DebugFaultController {
  @override
  DebugFaultConfig build() {
    return ref.watch(noticeRepositoryProvider).debugConfig;
  }

  void syncFromRepository() {
    state = ref.read(noticeRepositoryProvider).debugConfig;
  }

  void setFailNextLoad(bool value) {
    ref.read(noticeRepositoryProvider).setFailNextLoad(value);
    syncFromRepository();
  }

  void setFailNextSave(bool value) {
    ref.read(noticeRepositoryProvider).setFailNextSave(value);
    syncFromRepository();
  }

  void setEmptyNextLoad(bool value) {
    ref.read(noticeRepositoryProvider).setEmptyNextLoad(value);
    syncFromRepository();
  }
}
