// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'notice_response_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$NoticeResponseModel {

@JsonKey(name: 'server_time') String get serverTime; List<NoticeModel> get notices;
/// Create a copy of NoticeResponseModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NoticeResponseModelCopyWith<NoticeResponseModel> get copyWith => _$NoticeResponseModelCopyWithImpl<NoticeResponseModel>(this as NoticeResponseModel, _$identity);

  /// Serializes this NoticeResponseModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as NoticeResponseModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NoticeResponseModel&&(identical(other.serverTime, _this.serverTime) || other.serverTime == _this.serverTime)&&const DeepCollectionEquality().equals(other.notices, _this.notices));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as NoticeResponseModel;
  return Object.hash(runtimeType,_this.serverTime,const DeepCollectionEquality().hash(_this.notices));
}

@override
String toString() {
  final _this = this as NoticeResponseModel;
  return 'NoticeResponseModel(serverTime: ${_this.serverTime}, notices: ${_this.notices})';
}


}

/// @nodoc
abstract mixin class $NoticeResponseModelCopyWith<$Res>  {
  factory $NoticeResponseModelCopyWith(NoticeResponseModel value, $Res Function(NoticeResponseModel) _then) = _$NoticeResponseModelCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'server_time') String serverTime, List<NoticeModel> notices
});




}
/// @nodoc
class _$NoticeResponseModelCopyWithImpl<$Res>
    implements $NoticeResponseModelCopyWith<$Res> {
  _$NoticeResponseModelCopyWithImpl(this._self, this._then);

  final NoticeResponseModel _self;
  final $Res Function(NoticeResponseModel) _then;

/// Create a copy of NoticeResponseModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? serverTime = null,Object? notices = null,}) {
  return _then(NoticeResponseModel(
serverTime: null == serverTime ? _self.serverTime : serverTime // ignore: cast_nullable_to_non_nullable
as String,notices: null == notices ? _self.notices : notices // ignore: cast_nullable_to_non_nullable
as List<NoticeModel>,
  ));
}

}


/// Adds pattern-matching-related methods to [NoticeResponseModel].
extension NoticeResponseModelPatterns on NoticeResponseModel {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NoticeResponseModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NoticeResponseModel() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NoticeResponseModel value)  $default,){
final _that = this;
switch (_that) {
case _NoticeResponseModel():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NoticeResponseModel value)?  $default,){
final _that = this;
switch (_that) {
case _NoticeResponseModel() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'server_time')  String serverTime,  List<NoticeModel> notices)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NoticeResponseModel() when $default != null:
return $default(_that.serverTime,_that.notices);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'server_time')  String serverTime,  List<NoticeModel> notices)  $default,) {final _that = this;
switch (_that) {
case _NoticeResponseModel():
return $default(_that.serverTime,_that.notices);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'server_time')  String serverTime,  List<NoticeModel> notices)?  $default,) {final _that = this;
switch (_that) {
case _NoticeResponseModel() when $default != null:
return $default(_that.serverTime,_that.notices);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _NoticeResponseModel implements NoticeResponseModel {
  const _NoticeResponseModel({@JsonKey(name: 'server_time') required this.serverTime, required  List<NoticeModel> notices}): _notices = notices;
  factory _NoticeResponseModel.fromJson(Map<String, dynamic> json) => _$NoticeResponseModelFromJson(json);

@override@JsonKey(name: 'server_time') final  String serverTime;
 final  List<NoticeModel> _notices;
@override List<NoticeModel> get notices {
  if (_notices is EqualUnmodifiableListView) return _notices;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_notices);
}


/// Create a copy of NoticeResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NoticeResponseModelCopyWith<_NoticeResponseModel> get copyWith => __$NoticeResponseModelCopyWithImpl<_NoticeResponseModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$NoticeResponseModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _NoticeResponseModel&&(identical(other.serverTime, serverTime) || other.serverTime == serverTime)&&const DeepCollectionEquality().equals(other.notices, _notices));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,serverTime,const DeepCollectionEquality().hash(_notices));
}

@override
String toString() {
    return 'NoticeResponseModel(serverTime: $serverTime, notices: $notices)';
}


}

/// @nodoc
abstract mixin class _$NoticeResponseModelCopyWith<$Res> implements $NoticeResponseModelCopyWith<$Res> {
  factory _$NoticeResponseModelCopyWith(_NoticeResponseModel value, $Res Function(_NoticeResponseModel) _then) = __$NoticeResponseModelCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'server_time') String serverTime, List<NoticeModel> notices
});




}
/// @nodoc
class __$NoticeResponseModelCopyWithImpl<$Res>
    implements _$NoticeResponseModelCopyWith<$Res> {
  __$NoticeResponseModelCopyWithImpl(this._self, this._then);

  final _NoticeResponseModel _self;
  final $Res Function(_NoticeResponseModel) _then;

/// Create a copy of NoticeResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? serverTime = null,Object? notices = null,}) {
  return _then(_NoticeResponseModel(
serverTime: null == serverTime ? _self.serverTime : serverTime // ignore: cast_nullable_to_non_nullable
as String,notices: null == notices ? _self._notices : notices // ignore: cast_nullable_to_non_nullable
as List<NoticeModel>,
  ));
}


}


/// @nodoc
mixin _$MarkNoticeReadResponseModel {

 String get id;@JsonKey(name: 'is_read') bool get isRead;
/// Create a copy of MarkNoticeReadResponseModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MarkNoticeReadResponseModelCopyWith<MarkNoticeReadResponseModel> get copyWith => _$MarkNoticeReadResponseModelCopyWithImpl<MarkNoticeReadResponseModel>(this as MarkNoticeReadResponseModel, _$identity);

  /// Serializes this MarkNoticeReadResponseModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as MarkNoticeReadResponseModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarkNoticeReadResponseModel&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.isRead, _this.isRead) || other.isRead == _this.isRead));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as MarkNoticeReadResponseModel;
  return Object.hash(runtimeType,_this.id,_this.isRead);
}

@override
String toString() {
  final _this = this as MarkNoticeReadResponseModel;
  return 'MarkNoticeReadResponseModel(id: ${_this.id}, isRead: ${_this.isRead})';
}


}

/// @nodoc
abstract mixin class $MarkNoticeReadResponseModelCopyWith<$Res>  {
  factory $MarkNoticeReadResponseModelCopyWith(MarkNoticeReadResponseModel value, $Res Function(MarkNoticeReadResponseModel) _then) = _$MarkNoticeReadResponseModelCopyWithImpl;
@useResult
$Res call({
 String id,@JsonKey(name: 'is_read') bool isRead
});




}
/// @nodoc
class _$MarkNoticeReadResponseModelCopyWithImpl<$Res>
    implements $MarkNoticeReadResponseModelCopyWith<$Res> {
  _$MarkNoticeReadResponseModelCopyWithImpl(this._self, this._then);

  final MarkNoticeReadResponseModel _self;
  final $Res Function(MarkNoticeReadResponseModel) _then;

/// Create a copy of MarkNoticeReadResponseModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? isRead = null,}) {
  return _then(MarkNoticeReadResponseModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,isRead: null == isRead ? _self.isRead : isRead // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [MarkNoticeReadResponseModel].
extension MarkNoticeReadResponseModelPatterns on MarkNoticeReadResponseModel {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MarkNoticeReadResponseModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MarkNoticeReadResponseModel() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MarkNoticeReadResponseModel value)  $default,){
final _that = this;
switch (_that) {
case _MarkNoticeReadResponseModel():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MarkNoticeReadResponseModel value)?  $default,){
final _that = this;
switch (_that) {
case _MarkNoticeReadResponseModel() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'is_read')  bool isRead)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MarkNoticeReadResponseModel() when $default != null:
return $default(_that.id,_that.isRead);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'is_read')  bool isRead)  $default,) {final _that = this;
switch (_that) {
case _MarkNoticeReadResponseModel():
return $default(_that.id,_that.isRead);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id, @JsonKey(name: 'is_read')  bool isRead)?  $default,) {final _that = this;
switch (_that) {
case _MarkNoticeReadResponseModel() when $default != null:
return $default(_that.id,_that.isRead);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MarkNoticeReadResponseModel implements MarkNoticeReadResponseModel {
  const _MarkNoticeReadResponseModel({required this.id, @JsonKey(name: 'is_read') required this.isRead});
  factory _MarkNoticeReadResponseModel.fromJson(Map<String, dynamic> json) => _$MarkNoticeReadResponseModelFromJson(json);

@override final  String id;
@override@JsonKey(name: 'is_read') final  bool isRead;

/// Create a copy of MarkNoticeReadResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MarkNoticeReadResponseModelCopyWith<_MarkNoticeReadResponseModel> get copyWith => __$MarkNoticeReadResponseModelCopyWithImpl<_MarkNoticeReadResponseModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MarkNoticeReadResponseModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MarkNoticeReadResponseModel&&(identical(other.id, id) || other.id == id)&&(identical(other.isRead, isRead) || other.isRead == isRead));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,isRead);
}

@override
String toString() {
    return 'MarkNoticeReadResponseModel(id: $id, isRead: $isRead)';
}


}

/// @nodoc
abstract mixin class _$MarkNoticeReadResponseModelCopyWith<$Res> implements $MarkNoticeReadResponseModelCopyWith<$Res> {
  factory _$MarkNoticeReadResponseModelCopyWith(_MarkNoticeReadResponseModel value, $Res Function(_MarkNoticeReadResponseModel) _then) = __$MarkNoticeReadResponseModelCopyWithImpl;
@override @useResult
$Res call({
 String id,@JsonKey(name: 'is_read') bool isRead
});




}
/// @nodoc
class __$MarkNoticeReadResponseModelCopyWithImpl<$Res>
    implements _$MarkNoticeReadResponseModelCopyWith<$Res> {
  __$MarkNoticeReadResponseModelCopyWithImpl(this._self, this._then);

  final _MarkNoticeReadResponseModel _self;
  final $Res Function(_MarkNoticeReadResponseModel) _then;

/// Create a copy of MarkNoticeReadResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? isRead = null,}) {
  return _then(_MarkNoticeReadResponseModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,isRead: null == isRead ? _self.isRead : isRead // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$MarkAllReadResponseModel {

 int get updated;
/// Create a copy of MarkAllReadResponseModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MarkAllReadResponseModelCopyWith<MarkAllReadResponseModel> get copyWith => _$MarkAllReadResponseModelCopyWithImpl<MarkAllReadResponseModel>(this as MarkAllReadResponseModel, _$identity);

  /// Serializes this MarkAllReadResponseModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as MarkAllReadResponseModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarkAllReadResponseModel&&(identical(other.updated, _this.updated) || other.updated == _this.updated));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as MarkAllReadResponseModel;
  return Object.hash(runtimeType,_this.updated);
}

@override
String toString() {
  final _this = this as MarkAllReadResponseModel;
  return 'MarkAllReadResponseModel(updated: ${_this.updated})';
}


}

/// @nodoc
abstract mixin class $MarkAllReadResponseModelCopyWith<$Res>  {
  factory $MarkAllReadResponseModelCopyWith(MarkAllReadResponseModel value, $Res Function(MarkAllReadResponseModel) _then) = _$MarkAllReadResponseModelCopyWithImpl;
@useResult
$Res call({
 int updated
});




}
/// @nodoc
class _$MarkAllReadResponseModelCopyWithImpl<$Res>
    implements $MarkAllReadResponseModelCopyWith<$Res> {
  _$MarkAllReadResponseModelCopyWithImpl(this._self, this._then);

  final MarkAllReadResponseModel _self;
  final $Res Function(MarkAllReadResponseModel) _then;

/// Create a copy of MarkAllReadResponseModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? updated = null,}) {
  return _then(MarkAllReadResponseModel(
updated: null == updated ? _self.updated : updated // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [MarkAllReadResponseModel].
extension MarkAllReadResponseModelPatterns on MarkAllReadResponseModel {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MarkAllReadResponseModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MarkAllReadResponseModel() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MarkAllReadResponseModel value)  $default,){
final _that = this;
switch (_that) {
case _MarkAllReadResponseModel():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MarkAllReadResponseModel value)?  $default,){
final _that = this;
switch (_that) {
case _MarkAllReadResponseModel() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int updated)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MarkAllReadResponseModel() when $default != null:
return $default(_that.updated);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int updated)  $default,) {final _that = this;
switch (_that) {
case _MarkAllReadResponseModel():
return $default(_that.updated);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int updated)?  $default,) {final _that = this;
switch (_that) {
case _MarkAllReadResponseModel() when $default != null:
return $default(_that.updated);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MarkAllReadResponseModel implements MarkAllReadResponseModel {
  const _MarkAllReadResponseModel({required this.updated});
  factory _MarkAllReadResponseModel.fromJson(Map<String, dynamic> json) => _$MarkAllReadResponseModelFromJson(json);

@override final  int updated;

/// Create a copy of MarkAllReadResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MarkAllReadResponseModelCopyWith<_MarkAllReadResponseModel> get copyWith => __$MarkAllReadResponseModelCopyWithImpl<_MarkAllReadResponseModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MarkAllReadResponseModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MarkAllReadResponseModel&&(identical(other.updated, updated) || other.updated == updated));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,updated);
}

@override
String toString() {
    return 'MarkAllReadResponseModel(updated: $updated)';
}


}

/// @nodoc
abstract mixin class _$MarkAllReadResponseModelCopyWith<$Res> implements $MarkAllReadResponseModelCopyWith<$Res> {
  factory _$MarkAllReadResponseModelCopyWith(_MarkAllReadResponseModel value, $Res Function(_MarkAllReadResponseModel) _then) = __$MarkAllReadResponseModelCopyWithImpl;
@override @useResult
$Res call({
 int updated
});




}
/// @nodoc
class __$MarkAllReadResponseModelCopyWithImpl<$Res>
    implements _$MarkAllReadResponseModelCopyWith<$Res> {
  __$MarkAllReadResponseModelCopyWithImpl(this._self, this._then);

  final _MarkAllReadResponseModel _self;
  final $Res Function(_MarkAllReadResponseModel) _then;

/// Create a copy of MarkAllReadResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? updated = null,}) {
  return _then(_MarkAllReadResponseModel(
updated: null == updated ? _self.updated : updated // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
