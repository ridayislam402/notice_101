// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notices_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Manages fetching, filtering, in-place expansion, and optimistic read-state updates.

@ProviderFor(NoticesController)
final noticesControllerProvider = NoticesControllerProvider._();

/// Manages fetching, filtering, in-place expansion, and optimistic read-state updates.
final class NoticesControllerProvider
    extends $AsyncNotifierProvider<NoticesController, NoticesBoardState> {
  /// Manages fetching, filtering, in-place expansion, and optimistic read-state updates.
  NoticesControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'noticesControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$noticesControllerHash();

  @$internal
  @override
  NoticesController create() => NoticesController();
}

String _$noticesControllerHash() => r'493acd5b8c492e1dffe7c12e057b3e52f4bc7f64';

/// Manages fetching, filtering, in-place expansion, and optimistic read-state updates.

abstract class _$NoticesController extends $AsyncNotifier<NoticesBoardState> {
  FutureOr<NoticesBoardState> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref as $Ref<AsyncValue<NoticesBoardState>, NoticesBoardState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<NoticesBoardState>, NoticesBoardState>,
              AsyncValue<NoticesBoardState>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
