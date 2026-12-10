// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notice_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_NoticeResponseModel _$NoticeResponseModelFromJson(Map<String, dynamic> json) =>
    _NoticeResponseModel(
      serverTime: json['server_time'] as String,
      notices: (json['notices'] as List<dynamic>)
          .map((e) => NoticeModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$NoticeResponseModelToJson(
  _NoticeResponseModel instance,
) => <String, dynamic>{
  'server_time': instance.serverTime,
  'notices': instance.notices,
};

_MarkNoticeReadResponseModel _$MarkNoticeReadResponseModelFromJson(
  Map<String, dynamic> json,
) => _MarkNoticeReadResponseModel(
  id: json['id'] as String,
  isRead: json['is_read'] as bool,
);

Map<String, dynamic> _$MarkNoticeReadResponseModelToJson(
  _MarkNoticeReadResponseModel instance,
) => <String, dynamic>{'id': instance.id, 'is_read': instance.isRead};

_MarkAllReadResponseModel _$MarkAllReadResponseModelFromJson(
  Map<String, dynamic> json,
) => _MarkAllReadResponseModel(updated: (json['updated'] as num).toInt());

Map<String, dynamic> _$MarkAllReadResponseModelToJson(
  _MarkAllReadResponseModel instance,
) => <String, dynamic>{'updated': instance.updated};
