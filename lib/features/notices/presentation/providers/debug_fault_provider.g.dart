// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'debug_fault_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Exposes deterministic one-shot debug fault toggles to the presentation layer
/// without importing the data layer.

@ProviderFor(DebugFaultController)
final debugFaultControllerProvider = DebugFaultControllerProvider._();

/// Exposes deterministic one-shot debug fault toggles to the presentation layer
/// without importing the data layer.
final class DebugFaultControllerProvider
    extends $NotifierProvider<DebugFaultController, DebugFaultConfig> {
  /// Exposes deterministic one-shot debug fault toggles to the presentation layer
  /// without importing the data layer.
  DebugFaultControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'debugFaultControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$debugFaultControllerHash();

  @$internal
  @override
  DebugFaultController create() => DebugFaultController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(DebugFaultConfig value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<DebugFaultConfig>(value),
    );
  }
}

String _$debugFaultControllerHash() =>
    r'4cb83cd9c052abe19a76b87c60ec78dede4bbfda';

/// Exposes deterministic one-shot debug fault toggles to the presentation layer
/// without importing the data layer.

abstract class _$DebugFaultController extends $Notifier<DebugFaultConfig> {
  DebugFaultConfig build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<DebugFaultConfig, DebugFaultConfig>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<DebugFaultConfig, DebugFaultConfig>,
              DebugFaultConfig,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
