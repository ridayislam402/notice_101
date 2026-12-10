import 'package:freezed_annotation/freezed_annotation.dart';

part 'debug_fault_config.freezed.dart';

/// Deterministic one-shot debug fault toggles for verifying error and empty states.
@freezed
abstract class DebugFaultConfig with _$DebugFaultConfig {
  const factory DebugFaultConfig({
    @Default(false) bool failNextLoad,
    @Default(false) bool failNextSave,
    @Default(false) bool emptyNextLoad,
  }) = _DebugFaultConfig;
}
