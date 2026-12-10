import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:notice_101/features/notices/domain/entities/notice.dart';

/// Shared UI helpers for [NoticeCategory] icons and localized labels.
extension NoticeCategoryUi on NoticeCategory {
  IconData get icon {
    return switch (this) {
      NoticeCategory.exams => Icons.campaign_rounded,
      NoticeCategory.classes => Icons.videocam_rounded,
      NoticeCategory.general => Icons.description_rounded,
    };
  }

  String get localizedLabel {
    return switch (this) {
      NoticeCategory.exams => 'category_exams'.tr(),
      NoticeCategory.classes => 'category_classes'.tr(),
      NoticeCategory.general => 'category_general'.tr(),
    };
  }
}
