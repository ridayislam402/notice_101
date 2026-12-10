import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:notice_101/features/notices/domain/entities/notice.dart';
import 'package:notice_101/features/notices/domain/entities/notice_filter.dart';
import 'package:notice_101/features/notices/domain/repositories/notice_repository.dart';
import 'package:notice_101/features/notices/presentation/providers/debug_fault_provider.dart';

part 'notices_controller.freezed.dart';
part 'notices_controller.g.dart';

/// One-shot UI events emitted for snackbar feedback.
@freezed
sealed class NoticeUiEvent with _$NoticeUiEvent {
  const factory NoticeUiEvent.saveReadFailed(String noticeId) =
      _SaveReadFailedEvent;
  const factory NoticeUiEvent.saveUnreadFailed(String noticeId) =
      _SaveUnreadFailedEvent;
  const factory NoticeUiEvent.markAllFailed() = _MarkAllFailedEvent;
  const factory NoticeUiEvent.markedReadWithUndo(String noticeId) =
      _MarkedReadWithUndoEvent;
  const factory NoticeUiEvent.markedUnreadWithUndo(String noticeId) =
      _MarkedUnreadWithUndoEvent;
  const factory NoticeUiEvent.allMarkedRead() = _AllMarkedReadEvent;
  const factory NoticeUiEvent.readStateReset() = _ReadStateResetEvent;
}

/// Presentation state for the Notices board.
@freezed
abstract class NoticesBoardState with _$NoticesBoardState {
  const NoticesBoardState._();

  const factory NoticesBoardState({
    required List<Notice> notices,
    @Default(NoticeFilterState()) NoticeFilterState filter,
    @Default(<String>{}) Set<String> expandedIds,
    @Default(<String>{}) Set<String> savingIds,
    @Default(false) bool isMarkingAllRead,
    NoticeUiEvent? pendingEvent,
  }) = _NoticesBoardState;

  int get unreadCount => notices.where((n) => !n.isRead).length;

  /// Notices matching the active filter.
  /// When viewing `Unread`, an expanded notice remains visible until collapsed
  /// so its body text does not disappear immediately when tapped to read.
  List<Notice> get visibleNotices {
    return notices.where((notice) {
      if (filter.unreadOnly &&
          notice.isRead &&
          !expandedIds.contains(notice.id)) {
        return false;
      }
      if (filter.category != null && notice.category != filter.category) {
        return false;
      }
      return true;
    }).toList();
  }
}

/// Manages fetching, filtering, in-place expansion, and optimistic read-state updates.
@riverpod
class NoticesController extends _$NoticesController {
  @override
  FutureOr<NoticesBoardState> build() async {
    final notices = await ref.watch(noticeRepositoryProvider).fetchNotices();
    ref.read(debugFaultControllerProvider.notifier).syncFromRepository();
    return NoticesBoardState(notices: notices);
  }

  /// Refreshes notices from the repository.
  /// When [showSkeleton] is true (e.g. Retry button on error state), enters [AsyncLoading].
  Future<void> refresh({bool showSkeleton = false}) async {
    final previous = state.asData?.value;
    if (showSkeleton || previous == null) {
      state = const AsyncLoading();
    }

    try {
      final notices = await ref.read(noticeRepositoryProvider).fetchNotices();
      ref.read(debugFaultControllerProvider.notifier).syncFromRepository();
      state = AsyncData(
        (previous ?? NoticesBoardState(notices: notices)).copyWith(
          notices: notices,
          savingIds: const {},
          isMarkingAllRead: false,
          pendingEvent: null,
        ),
      );
    } catch (error, stackTrace) {
      ref.read(debugFaultControllerProvider.notifier).syncFromRepository();
      state = AsyncError(error, stackTrace);
    }
  }

  void selectAllFilter() {
    final current = state.asData?.value;
    if (current == null) return;
    state = AsyncData(current.copyWith(filter: const NoticeFilterState()));
  }

  void toggleUnreadFilter() {
    final current = state.asData?.value;
    if (current == null) return;
    state = AsyncData(
      current.copyWith(
        filter: current.filter.copyWith(unreadOnly: !current.filter.unreadOnly),
      ),
    );
  }

  void toggleCategoryFilter(NoticeCategory category) {
    final current = state.asData?.value;
    if (current == null) return;
    final nextCategory = current.filter.category == category ? null : category;
    state = AsyncData(
      current.copyWith(filter: current.filter.copyWith(category: nextCategory)),
    );
  }

  void consumeEvent() {
    final current = state.asData?.value;
    if (current == null || current.pendingEvent == null) return;
    state = AsyncData(current.copyWith(pendingEvent: null));
  }

  /// Expands or collapses a notice in place and optimistically marks unread notices read.
  Future<void> onNoticeTap(String id) async {
    final current = state.asData?.value;
    if (current == null) return;

    final noticeIndex = current.notices.indexWhere((n) => n.id == id);
    if (noticeIndex == -1) return;

    final nextExpanded = Set<String>.from(current.expandedIds);
    if (nextExpanded.contains(id)) {
      nextExpanded.remove(id);
    } else {
      nextExpanded.add(id);
    }

    final notice = current.notices[noticeIndex];
    final shouldMarkRead =
        !notice.isRead &&
        !current.savingIds.contains(id) &&
        !current.isMarkingAllRead;

    if (!shouldMarkRead) {
      state = AsyncData(current.copyWith(expandedIds: nextExpanded));
      return;
    }

    await _optimisticSetRead(
      id: id,
      targetRead: true,
      expandedIdsOverride: nextExpanded,
      emitUndoOnSuccess: false,
    );
  }

  /// Retries marking a notice read after a failed save rollback.
  Future<void> retryMarkAsRead(String id) async {
    final current = state.asData?.value;
    if (current == null) return;
    if (current.savingIds.contains(id) || current.isMarkingAllRead) return;

    await _optimisticSetRead(
      id: id,
      targetRead: true,
      emitUndoOnSuccess: false,
    );
  }

  /// Retries marking a notice unread after a failed swipe-unread rollback.
  Future<void> retryMarkAsUnread(String id) async {
    final current = state.asData?.value;
    if (current == null) return;
    if (current.savingIds.contains(id) || current.isMarkingAllRead) return;

    await _optimisticSetRead(
      id: id,
      targetRead: false,
      emitUndoOnSuccess: false,
    );
  }

  /// Toggles read status from a swipe gesture and offers Undo on success.
  Future<void> toggleReadBySwipe(String id) async {
    final current = state.asData?.value;
    if (current == null) return;
    if (current.savingIds.contains(id) || current.isMarkingAllRead) return;

    final index = current.notices.indexWhere((n) => n.id == id);
    if (index == -1) return;
    final targetRead = !current.notices[index].isRead;

    await _optimisticSetRead(
      id: id,
      targetRead: targetRead,
      emitUndoOnSuccess: true,
    );
  }

  /// Reverts a swipe read/unread change via the snackbar Undo action.
  Future<void> undoReadChange(String id, {required bool revertToRead}) async {
    final current = state.asData?.value;
    if (current == null) return;
    if (current.savingIds.contains(id) || current.isMarkingAllRead) return;

    await _optimisticSetRead(
      id: id,
      targetRead: revertToRead,
      emitUndoOnSuccess: false,
    );
  }

  Future<void> _optimisticSetRead({
    required String id,
    required bool targetRead,
    Set<String>? expandedIdsOverride,
    required bool emitUndoOnSuccess,
  }) async {
    final current = state.asData?.value;
    if (current == null) return;

    final index = current.notices.indexWhere((n) => n.id == id);
    if (index == -1) return;

    final previousRead = current.notices[index].isRead;
    final updatedNotices = List<Notice>.from(current.notices);
    updatedNotices[index] = updatedNotices[index].copyWith(isRead: targetRead);

    final nextSaving = Set<String>.from(current.savingIds)..add(id);
    state = AsyncData(
      current.copyWith(
        notices: updatedNotices,
        expandedIds: expandedIdsOverride ?? current.expandedIds,
        savingIds: nextSaving,
        pendingEvent: null,
      ),
    );

    final repo = ref.read(noticeRepositoryProvider);
    try {
      if (targetRead) {
        await repo.markAsRead(id);
      } else {
        await repo.markAsUnread(id);
      }
      ref.read(debugFaultControllerProvider.notifier).syncFromRepository();

      final latest = state.asData?.value;
      if (latest == null) return;
      final remainingSaving = Set<String>.from(latest.savingIds)..remove(id);
      state = AsyncData(
        latest.copyWith(
          savingIds: remainingSaving,
          pendingEvent: emitUndoOnSuccess
              ? (targetRead
                    ? NoticeUiEvent.markedReadWithUndo(id)
                    : NoticeUiEvent.markedUnreadWithUndo(id))
              : null,
        ),
      );
    } catch (_) {
      ref.read(debugFaultControllerProvider.notifier).syncFromRepository();
      final latest = state.asData?.value;
      if (latest == null) return;

      final rolledBackNotices = List<Notice>.from(latest.notices);
      final rollbackIndex = rolledBackNotices.indexWhere((n) => n.id == id);
      if (rollbackIndex != -1) {
        rolledBackNotices[rollbackIndex] = rolledBackNotices[rollbackIndex]
            .copyWith(isRead: previousRead);
      }
      final remainingSaving = Set<String>.from(latest.savingIds)..remove(id);

      state = AsyncData(
        latest.copyWith(
          notices: rolledBackNotices,
          savingIds: remainingSaving,
          pendingEvent: targetRead
              ? NoticeUiEvent.saveReadFailed(id)
              : NoticeUiEvent.saveUnreadFailed(id),
        ),
      );
    }
  }

  /// Optimistically marks all notices read, rolling back if the mock save fails.
  Future<void> markAllAsRead() async {
    final current = state.asData?.value;
    if (current == null) return;
    if (current.isMarkingAllRead || current.unreadCount == 0) return;

    final previousReadById = <String, bool>{
      for (final n in current.notices) n.id: n.isRead,
    };

    final optimistic = current.notices
        .map((n) => n.isRead ? n : n.copyWith(isRead: true))
        .toList();

    state = AsyncData(
      current.copyWith(
        notices: optimistic,
        isMarkingAllRead: true,
        pendingEvent: null,
      ),
    );

    try {
      await ref.read(noticeRepositoryProvider).markAllAsRead();
      ref.read(debugFaultControllerProvider.notifier).syncFromRepository();

      final latest = state.asData?.value;
      if (latest == null) return;
      state = AsyncData(
        latest.copyWith(
          isMarkingAllRead: false,
          pendingEvent: const NoticeUiEvent.allMarkedRead(),
        ),
      );
    } catch (_) {
      ref.read(debugFaultControllerProvider.notifier).syncFromRepository();
      final latest = state.asData?.value;
      if (latest == null) return;

      final rolledBack = latest.notices
          .map((n) => n.copyWith(isRead: previousReadById[n.id] ?? n.isRead))
          .toList();

      state = AsyncData(
        latest.copyWith(
          notices: rolledBack,
          isMarkingAllRead: false,
          pendingEvent: const NoticeUiEvent.markAllFailed(),
        ),
      );
    }
  }

  /// Resets stored read flags to mock JSON defaults and reloads the board.
  Future<void> resetDemoState() async {
    await ref.read(noticeRepositoryProvider).resetReadState();
    await refresh(showSkeleton: true);
    final latest = state.asData?.value;
    if (latest != null) {
      state = AsyncData(
        latest.copyWith(pendingEvent: const NoticeUiEvent.readStateReset()),
      );
    }
  }
}
