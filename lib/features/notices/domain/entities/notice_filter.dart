import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:notice_101/features/notices/domain/entities/notice.dart';

part 'notice_filter.freezed.dart';

/// Filter criteria currently active on the notices list.
@freezed
abstract class NoticeFilterState with _$NoticeFilterState {
  const NoticeFilterState._();

  const factory NoticeFilterState({
    @Default(false) bool unreadOnly,
    NoticeCategory? category,
  }) = _NoticeFilterState;

  /// True when neither unread-only nor a category filter is active.
  bool get isAll => !unreadOnly && category == null;

  /// Filters [notices] in memory according to the active chip selection.
  List<Notice> apply(List<Notice> notices) {
    return notices.where((notice) {
      if (unreadOnly && notice.isRead) return false;
      if (category != null && notice.category != category) return false;
      return true;
    }).toList();
  }
}
