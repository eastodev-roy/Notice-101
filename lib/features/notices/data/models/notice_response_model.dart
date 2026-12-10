import 'package:freezed_annotation/freezed_annotation.dart';
import 'notice_model.dart';

part 'notice_response_model.freezed.dart';
part 'notice_response_model.g.dart';

/// Response DTO for `GET /notices` and `GET /notices?filter=unread`.
@freezed
abstract class NoticeResponseModel with _$NoticeResponseModel {
  const factory NoticeResponseModel({
    @JsonKey(name: 'server_time') required String serverTime,
    required List<NoticeModel> notices,
  }) = _NoticeResponseModel;

  factory NoticeResponseModel.fromJson(Map<String, dynamic> json) =>
      _$NoticeResponseModelFromJson(json);
}

/// Response DTO for `POST /notices/{id}/read` and `POST /notices/{id}/unread`.
@freezed
abstract class MarkNoticeReadResponseModel with _$MarkNoticeReadResponseModel {
  const factory MarkNoticeReadResponseModel({
    required String id,
    @JsonKey(name: 'is_read') required bool isRead,
  }) = _MarkNoticeReadResponseModel;

  factory MarkNoticeReadResponseModel.fromJson(Map<String, dynamic> json) =>
      _$MarkNoticeReadResponseModelFromJson(json);
}

/// Response DTO for `POST /notices/read-all`.
@freezed
abstract class MarkAllReadResponseModel with _$MarkAllReadResponseModel {
  const factory MarkAllReadResponseModel({required int updated}) =
      _MarkAllReadResponseModel;

  factory MarkAllReadResponseModel.fromJson(Map<String, dynamic> json) =>
      _$MarkAllReadResponseModelFromJson(json);
}
