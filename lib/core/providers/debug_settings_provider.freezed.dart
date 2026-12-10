// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'debug_settings_provider.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$DebugSettingsState {

 bool get failNextLoadOnce; bool get failNextSaveOnce; bool get simulateEmptyResponse;
/// Create a copy of DebugSettingsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DebugSettingsStateCopyWith<DebugSettingsState> get copyWith => _$DebugSettingsStateCopyWithImpl<DebugSettingsState>(this as DebugSettingsState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as DebugSettingsState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DebugSettingsState&&(identical(other.failNextLoadOnce, _this.failNextLoadOnce) || other.failNextLoadOnce == _this.failNextLoadOnce)&&(identical(other.failNextSaveOnce, _this.failNextSaveOnce) || other.failNextSaveOnce == _this.failNextSaveOnce)&&(identical(other.simulateEmptyResponse, _this.simulateEmptyResponse) || other.simulateEmptyResponse == _this.simulateEmptyResponse));
}


@override
int get hashCode {
  final _this = this as DebugSettingsState;
  return Object.hash(runtimeType,_this.failNextLoadOnce,_this.failNextSaveOnce,_this.simulateEmptyResponse);
}

@override
String toString() {
  final _this = this as DebugSettingsState;
  return 'DebugSettingsState(failNextLoadOnce: ${_this.failNextLoadOnce}, failNextSaveOnce: ${_this.failNextSaveOnce}, simulateEmptyResponse: ${_this.simulateEmptyResponse})';
}


}

/// @nodoc
abstract mixin class $DebugSettingsStateCopyWith<$Res>  {
  factory $DebugSettingsStateCopyWith(DebugSettingsState value, $Res Function(DebugSettingsState) _then) = _$DebugSettingsStateCopyWithImpl;
@useResult
$Res call({
 bool failNextLoadOnce, bool failNextSaveOnce, bool simulateEmptyResponse
});




}
/// @nodoc
class _$DebugSettingsStateCopyWithImpl<$Res>
    implements $DebugSettingsStateCopyWith<$Res> {
  _$DebugSettingsStateCopyWithImpl(this._self, this._then);

  final DebugSettingsState _self;
  final $Res Function(DebugSettingsState) _then;

/// Create a copy of DebugSettingsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? failNextLoadOnce = null,Object? failNextSaveOnce = null,Object? simulateEmptyResponse = null,}) {
  return _then(DebugSettingsState(
failNextLoadOnce: null == failNextLoadOnce ? _self.failNextLoadOnce : failNextLoadOnce // ignore: cast_nullable_to_non_nullable
as bool,failNextSaveOnce: null == failNextSaveOnce ? _self.failNextSaveOnce : failNextSaveOnce // ignore: cast_nullable_to_non_nullable
as bool,simulateEmptyResponse: null == simulateEmptyResponse ? _self.simulateEmptyResponse : simulateEmptyResponse // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [DebugSettingsState].
extension DebugSettingsStatePatterns on DebugSettingsState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DebugSettingsState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DebugSettingsState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DebugSettingsState value)  $default,){
final _that = this;
switch (_that) {
case _DebugSettingsState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DebugSettingsState value)?  $default,){
final _that = this;
switch (_that) {
case _DebugSettingsState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool failNextLoadOnce,  bool failNextSaveOnce,  bool simulateEmptyResponse)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DebugSettingsState() when $default != null:
return $default(_that.failNextLoadOnce,_that.failNextSaveOnce,_that.simulateEmptyResponse);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool failNextLoadOnce,  bool failNextSaveOnce,  bool simulateEmptyResponse)  $default,) {final _that = this;
switch (_that) {
case _DebugSettingsState():
return $default(_that.failNextLoadOnce,_that.failNextSaveOnce,_that.simulateEmptyResponse);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool failNextLoadOnce,  bool failNextSaveOnce,  bool simulateEmptyResponse)?  $default,) {final _that = this;
switch (_that) {
case _DebugSettingsState() when $default != null:
return $default(_that.failNextLoadOnce,_that.failNextSaveOnce,_that.simulateEmptyResponse);case _:
  return null;

}
}

}

/// @nodoc


class _DebugSettingsState implements DebugSettingsState {
  const _DebugSettingsState({this.failNextLoadOnce = false, this.failNextSaveOnce = false, this.simulateEmptyResponse = false});
  

@override@JsonKey() final  bool failNextLoadOnce;
@override@JsonKey() final  bool failNextSaveOnce;
@override@JsonKey() final  bool simulateEmptyResponse;

/// Create a copy of DebugSettingsState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DebugSettingsStateCopyWith<_DebugSettingsState> get copyWith => __$DebugSettingsStateCopyWithImpl<_DebugSettingsState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DebugSettingsState&&(identical(other.failNextLoadOnce, failNextLoadOnce) || other.failNextLoadOnce == failNextLoadOnce)&&(identical(other.failNextSaveOnce, failNextSaveOnce) || other.failNextSaveOnce == failNextSaveOnce)&&(identical(other.simulateEmptyResponse, simulateEmptyResponse) || other.simulateEmptyResponse == simulateEmptyResponse));
}


@override
int get hashCode {
    return Object.hash(runtimeType,failNextLoadOnce,failNextSaveOnce,simulateEmptyResponse);
}

@override
String toString() {
    return 'DebugSettingsState(failNextLoadOnce: $failNextLoadOnce, failNextSaveOnce: $failNextSaveOnce, simulateEmptyResponse: $simulateEmptyResponse)';
}


}

/// @nodoc
abstract mixin class _$DebugSettingsStateCopyWith<$Res> implements $DebugSettingsStateCopyWith<$Res> {
  factory _$DebugSettingsStateCopyWith(_DebugSettingsState value, $Res Function(_DebugSettingsState) _then) = __$DebugSettingsStateCopyWithImpl;
@override @useResult
$Res call({
 bool failNextLoadOnce, bool failNextSaveOnce, bool simulateEmptyResponse
});




}
/// @nodoc
class __$DebugSettingsStateCopyWithImpl<$Res>
    implements _$DebugSettingsStateCopyWith<$Res> {
  __$DebugSettingsStateCopyWithImpl(this._self, this._then);

  final _DebugSettingsState _self;
  final $Res Function(_DebugSettingsState) _then;

/// Create a copy of DebugSettingsState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? failNextLoadOnce = null,Object? failNextSaveOnce = null,Object? simulateEmptyResponse = null,}) {
  return _then(_DebugSettingsState(
failNextLoadOnce: null == failNextLoadOnce ? _self.failNextLoadOnce : failNextLoadOnce // ignore: cast_nullable_to_non_nullable
as bool,failNextSaveOnce: null == failNextSaveOnce ? _self.failNextSaveOnce : failNextSaveOnce // ignore: cast_nullable_to_non_nullable
as bool,simulateEmptyResponse: null == simulateEmptyResponse ? _self.simulateEmptyResponse : simulateEmptyResponse // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
