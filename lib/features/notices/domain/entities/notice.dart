import 'package:freezed_annotation/freezed_annotation.dart';

part 'notice.freezed.dart';

/// Categories supported by Notice 101.
enum NoticeCategory {
  classes,
  exams,
  general;

  /// Parses a category string from the API payload, defaulting to [general].
  static NoticeCategory fromRaw(String raw) {
    return switch (raw.toLowerCase()) {
      'classes' => NoticeCategory.classes,
      'exams' => NoticeCategory.exams,
      _ => NoticeCategory.general,
    };
  }
}

/// Core domain entity representing a single school notice.
@freezed
abstract class Notice with _$Notice {
  const Notice._();

  const factory Notice({
    required String id,
    required NoticeCategory category,
    required String titleEn,
    required String titleBn,
    required String bodyEn,
    required String bodyBn,
    required String publishedAt,
    required bool isRead,
    String? link,
  }) = _Notice;

  /// Returns the localized title based on [languageCode] (`en` or `bn`).
  String titleFor(String languageCode) =>
      languageCode == 'bn' ? titleBn : titleEn;

  /// Returns the localized body based on [languageCode] (`en` or `bn`).
  String bodyFor(String languageCode) => languageCode == 'bn' ? bodyBn : bodyEn;
}
