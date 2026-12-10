import 'package:freezed_annotation/freezed_annotation.dart';

part 'notice_entity.freezed.dart';

/// Notice categories supported by Notice 101.
enum NoticeCategory {
  exams,
  classes,
  general;

  static NoticeCategory fromString(String value) {
    return switch (value.toLowerCase().trim()) {
      'exams' => NoticeCategory.exams,
      'classes' => NoticeCategory.classes,
      _ => NoticeCategory.general,
    };
  }
}

/// Filter options shown on the Notice 101 notice board.
enum NoticeFilter {
  all,
  unread,
  exams,
  classes,
  general;

  bool get isCategoryFilter =>
      this == NoticeFilter.exams ||
      this == NoticeFilter.classes ||
      this == NoticeFilter.general;

  NoticeCategory? get asCategory => switch (this) {
    NoticeFilter.exams => NoticeCategory.exams,
    NoticeFilter.classes => NoticeCategory.classes,
    NoticeFilter.general => NoticeCategory.general,
    _ => null,
  };
}

/// Immutable domain entity representing a single student notice.
@freezed
abstract class NoticeEntity with _$NoticeEntity {
  const NoticeEntity._();

  const factory NoticeEntity({
    required String id,
    required NoticeCategory category,
    required String titleEn,
    required String titleBn,
    required String bodyEn,
    required String bodyBn,
    required String publishedAt,
    required bool isRead,
    String? attachmentUrl,
    String? attachmentLabel,
  }) = _NoticeEntity;

  /// Returns the title matching the active language code (`bn` or `en`).
  String localizedTitle(String languageCode) =>
      languageCode == 'bn' ? titleBn : titleEn;

  /// Returns the body matching the active language code (`bn` or `en`).
  String localizedBody(String languageCode) =>
      languageCode == 'bn' ? bodyBn : bodyEn;

  bool get hasAttachment =>
      attachmentUrl != null && attachmentUrl!.trim().isNotEmpty;
}
