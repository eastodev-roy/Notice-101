// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'notice_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$NoticeUiEvent {

 int get sequenceId;
/// Create a copy of NoticeUiEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NoticeUiEventCopyWith<NoticeUiEvent> get copyWith => _$NoticeUiEventCopyWithImpl<NoticeUiEvent>(this as NoticeUiEvent, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as NoticeUiEvent;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NoticeUiEvent&&(identical(other.sequenceId, _this.sequenceId) || other.sequenceId == _this.sequenceId));
}


@override
int get hashCode {
  final _this = this as NoticeUiEvent;
  return Object.hash(runtimeType,_this.sequenceId);
}

@override
String toString() {
  final _this = this as NoticeUiEvent;
  return 'NoticeUiEvent(sequenceId: ${_this.sequenceId})';
}


}

/// @nodoc
abstract mixin class $NoticeUiEventCopyWith<$Res>  {
  factory $NoticeUiEventCopyWith(NoticeUiEvent value, $Res Function(NoticeUiEvent) _then) = _$NoticeUiEventCopyWithImpl;
@useResult
$Res call({
 int sequenceId
});




}
/// @nodoc
class _$NoticeUiEventCopyWithImpl<$Res>
    implements $NoticeUiEventCopyWith<$Res> {
  _$NoticeUiEventCopyWithImpl(this._self, this._then);

  final NoticeUiEvent _self;
  final $Res Function(NoticeUiEvent) _then;

/// Create a copy of NoticeUiEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? sequenceId = null,}) {
  return _then(_self.copyWith(
sequenceId: null == sequenceId ? _self.sequenceId : sequenceId // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [NoticeUiEvent].
extension NoticeUiEventPatterns on NoticeUiEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( NoticeSaveSingleFailedEvent value)?  saveSingleFailed,TResult Function( NoticeSaveAllFailedEvent value)?  saveAllFailed,TResult Function( NoticeRefreshFailedEvent value)?  refreshFailed,TResult Function( NoticeSwipeToggledEvent value)?  swipeReadToggled,TResult Function( NoticeResetCompletedEvent value)?  resetCompleted,required TResult orElse(),}){
final _that = this;
switch (_that) {
case NoticeSaveSingleFailedEvent() when saveSingleFailed != null:
return saveSingleFailed(_that);case NoticeSaveAllFailedEvent() when saveAllFailed != null:
return saveAllFailed(_that);case NoticeRefreshFailedEvent() when refreshFailed != null:
return refreshFailed(_that);case NoticeSwipeToggledEvent() when swipeReadToggled != null:
return swipeReadToggled(_that);case NoticeResetCompletedEvent() when resetCompleted != null:
return resetCompleted(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( NoticeSaveSingleFailedEvent value)  saveSingleFailed,required TResult Function( NoticeSaveAllFailedEvent value)  saveAllFailed,required TResult Function( NoticeRefreshFailedEvent value)  refreshFailed,required TResult Function( NoticeSwipeToggledEvent value)  swipeReadToggled,required TResult Function( NoticeResetCompletedEvent value)  resetCompleted,}){
final _that = this;
switch (_that) {
case NoticeSaveSingleFailedEvent():
return saveSingleFailed(_that);case NoticeSaveAllFailedEvent():
return saveAllFailed(_that);case NoticeRefreshFailedEvent():
return refreshFailed(_that);case NoticeSwipeToggledEvent():
return swipeReadToggled(_that);case NoticeResetCompletedEvent():
return resetCompleted(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( NoticeSaveSingleFailedEvent value)?  saveSingleFailed,TResult? Function( NoticeSaveAllFailedEvent value)?  saveAllFailed,TResult? Function( NoticeRefreshFailedEvent value)?  refreshFailed,TResult? Function( NoticeSwipeToggledEvent value)?  swipeReadToggled,TResult? Function( NoticeResetCompletedEvent value)?  resetCompleted,}){
final _that = this;
switch (_that) {
case NoticeSaveSingleFailedEvent() when saveSingleFailed != null:
return saveSingleFailed(_that);case NoticeSaveAllFailedEvent() when saveAllFailed != null:
return saveAllFailed(_that);case NoticeRefreshFailedEvent() when refreshFailed != null:
return refreshFailed(_that);case NoticeSwipeToggledEvent() when swipeReadToggled != null:
return swipeReadToggled(_that);case NoticeResetCompletedEvent() when resetCompleted != null:
return resetCompleted(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( int sequenceId,  String noticeId,  bool targetReadState)?  saveSingleFailed,TResult Function( int sequenceId)?  saveAllFailed,TResult Function( int sequenceId)?  refreshFailed,TResult Function( int sequenceId,  String noticeId,  bool newReadState)?  swipeReadToggled,TResult Function( int sequenceId)?  resetCompleted,required TResult orElse(),}) {final _that = this;
switch (_that) {
case NoticeSaveSingleFailedEvent() when saveSingleFailed != null:
return saveSingleFailed(_that.sequenceId,_that.noticeId,_that.targetReadState);case NoticeSaveAllFailedEvent() when saveAllFailed != null:
return saveAllFailed(_that.sequenceId);case NoticeRefreshFailedEvent() when refreshFailed != null:
return refreshFailed(_that.sequenceId);case NoticeSwipeToggledEvent() when swipeReadToggled != null:
return swipeReadToggled(_that.sequenceId,_that.noticeId,_that.newReadState);case NoticeResetCompletedEvent() when resetCompleted != null:
return resetCompleted(_that.sequenceId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( int sequenceId,  String noticeId,  bool targetReadState)  saveSingleFailed,required TResult Function( int sequenceId)  saveAllFailed,required TResult Function( int sequenceId)  refreshFailed,required TResult Function( int sequenceId,  String noticeId,  bool newReadState)  swipeReadToggled,required TResult Function( int sequenceId)  resetCompleted,}) {final _that = this;
switch (_that) {
case NoticeSaveSingleFailedEvent():
return saveSingleFailed(_that.sequenceId,_that.noticeId,_that.targetReadState);case NoticeSaveAllFailedEvent():
return saveAllFailed(_that.sequenceId);case NoticeRefreshFailedEvent():
return refreshFailed(_that.sequenceId);case NoticeSwipeToggledEvent():
return swipeReadToggled(_that.sequenceId,_that.noticeId,_that.newReadState);case NoticeResetCompletedEvent():
return resetCompleted(_that.sequenceId);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( int sequenceId,  String noticeId,  bool targetReadState)?  saveSingleFailed,TResult? Function( int sequenceId)?  saveAllFailed,TResult? Function( int sequenceId)?  refreshFailed,TResult? Function( int sequenceId,  String noticeId,  bool newReadState)?  swipeReadToggled,TResult? Function( int sequenceId)?  resetCompleted,}) {final _that = this;
switch (_that) {
case NoticeSaveSingleFailedEvent() when saveSingleFailed != null:
return saveSingleFailed(_that.sequenceId,_that.noticeId,_that.targetReadState);case NoticeSaveAllFailedEvent() when saveAllFailed != null:
return saveAllFailed(_that.sequenceId);case NoticeRefreshFailedEvent() when refreshFailed != null:
return refreshFailed(_that.sequenceId);case NoticeSwipeToggledEvent() when swipeReadToggled != null:
return swipeReadToggled(_that.sequenceId,_that.noticeId,_that.newReadState);case NoticeResetCompletedEvent() when resetCompleted != null:
return resetCompleted(_that.sequenceId);case _:
  return null;

}
}

}

/// @nodoc


class NoticeSaveSingleFailedEvent implements NoticeUiEvent {
  const NoticeSaveSingleFailedEvent({required this.sequenceId, required this.noticeId, required this.targetReadState});
  

@override final  int sequenceId;
 final  String noticeId;
 final  bool targetReadState;

/// Create a copy of NoticeUiEvent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NoticeSaveSingleFailedEventCopyWith<NoticeSaveSingleFailedEvent> get copyWith => _$NoticeSaveSingleFailedEventCopyWithImpl<NoticeSaveSingleFailedEvent>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is NoticeSaveSingleFailedEvent&&(identical(other.sequenceId, sequenceId) || other.sequenceId == sequenceId)&&(identical(other.noticeId, noticeId) || other.noticeId == noticeId)&&(identical(other.targetReadState, targetReadState) || other.targetReadState == targetReadState));
}


@override
int get hashCode {
    return Object.hash(runtimeType,sequenceId,noticeId,targetReadState);
}

@override
String toString() {
    return 'NoticeUiEvent.saveSingleFailed(sequenceId: $sequenceId, noticeId: $noticeId, targetReadState: $targetReadState)';
}


}

/// @nodoc
abstract mixin class $NoticeSaveSingleFailedEventCopyWith<$Res> implements $NoticeUiEventCopyWith<$Res> {
  factory $NoticeSaveSingleFailedEventCopyWith(NoticeSaveSingleFailedEvent value, $Res Function(NoticeSaveSingleFailedEvent) _then) = _$NoticeSaveSingleFailedEventCopyWithImpl;
@override @useResult
$Res call({
 int sequenceId, String noticeId, bool targetReadState
});




}
/// @nodoc
class _$NoticeSaveSingleFailedEventCopyWithImpl<$Res>
    implements $NoticeSaveSingleFailedEventCopyWith<$Res> {
  _$NoticeSaveSingleFailedEventCopyWithImpl(this._self, this._then);

  final NoticeSaveSingleFailedEvent _self;
  final $Res Function(NoticeSaveSingleFailedEvent) _then;

/// Create a copy of NoticeUiEvent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? sequenceId = null,Object? noticeId = null,Object? targetReadState = null,}) {
  return _then(NoticeSaveSingleFailedEvent(
sequenceId: null == sequenceId ? _self.sequenceId : sequenceId // ignore: cast_nullable_to_non_nullable
as int,noticeId: null == noticeId ? _self.noticeId : noticeId // ignore: cast_nullable_to_non_nullable
as String,targetReadState: null == targetReadState ? _self.targetReadState : targetReadState // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class NoticeSaveAllFailedEvent implements NoticeUiEvent {
  const NoticeSaveAllFailedEvent({required this.sequenceId});
  

@override final  int sequenceId;

/// Create a copy of NoticeUiEvent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NoticeSaveAllFailedEventCopyWith<NoticeSaveAllFailedEvent> get copyWith => _$NoticeSaveAllFailedEventCopyWithImpl<NoticeSaveAllFailedEvent>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is NoticeSaveAllFailedEvent&&(identical(other.sequenceId, sequenceId) || other.sequenceId == sequenceId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,sequenceId);
}

@override
String toString() {
    return 'NoticeUiEvent.saveAllFailed(sequenceId: $sequenceId)';
}


}

/// @nodoc
abstract mixin class $NoticeSaveAllFailedEventCopyWith<$Res> implements $NoticeUiEventCopyWith<$Res> {
  factory $NoticeSaveAllFailedEventCopyWith(NoticeSaveAllFailedEvent value, $Res Function(NoticeSaveAllFailedEvent) _then) = _$NoticeSaveAllFailedEventCopyWithImpl;
@override @useResult
$Res call({
 int sequenceId
});




}
/// @nodoc
class _$NoticeSaveAllFailedEventCopyWithImpl<$Res>
    implements $NoticeSaveAllFailedEventCopyWith<$Res> {
  _$NoticeSaveAllFailedEventCopyWithImpl(this._self, this._then);

  final NoticeSaveAllFailedEvent _self;
  final $Res Function(NoticeSaveAllFailedEvent) _then;

/// Create a copy of NoticeUiEvent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? sequenceId = null,}) {
  return _then(NoticeSaveAllFailedEvent(
sequenceId: null == sequenceId ? _self.sequenceId : sequenceId // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class NoticeRefreshFailedEvent implements NoticeUiEvent {
  const NoticeRefreshFailedEvent({required this.sequenceId});
  

@override final  int sequenceId;

/// Create a copy of NoticeUiEvent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NoticeRefreshFailedEventCopyWith<NoticeRefreshFailedEvent> get copyWith => _$NoticeRefreshFailedEventCopyWithImpl<NoticeRefreshFailedEvent>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is NoticeRefreshFailedEvent&&(identical(other.sequenceId, sequenceId) || other.sequenceId == sequenceId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,sequenceId);
}

@override
String toString() {
    return 'NoticeUiEvent.refreshFailed(sequenceId: $sequenceId)';
}


}

/// @nodoc
abstract mixin class $NoticeRefreshFailedEventCopyWith<$Res> implements $NoticeUiEventCopyWith<$Res> {
  factory $NoticeRefreshFailedEventCopyWith(NoticeRefreshFailedEvent value, $Res Function(NoticeRefreshFailedEvent) _then) = _$NoticeRefreshFailedEventCopyWithImpl;
@override @useResult
$Res call({
 int sequenceId
});




}
/// @nodoc
class _$NoticeRefreshFailedEventCopyWithImpl<$Res>
    implements $NoticeRefreshFailedEventCopyWith<$Res> {
  _$NoticeRefreshFailedEventCopyWithImpl(this._self, this._then);

  final NoticeRefreshFailedEvent _self;
  final $Res Function(NoticeRefreshFailedEvent) _then;

/// Create a copy of NoticeUiEvent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? sequenceId = null,}) {
  return _then(NoticeRefreshFailedEvent(
sequenceId: null == sequenceId ? _self.sequenceId : sequenceId // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class NoticeSwipeToggledEvent implements NoticeUiEvent {
  const NoticeSwipeToggledEvent({required this.sequenceId, required this.noticeId, required this.newReadState});
  

@override final  int sequenceId;
 final  String noticeId;
 final  bool newReadState;

/// Create a copy of NoticeUiEvent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NoticeSwipeToggledEventCopyWith<NoticeSwipeToggledEvent> get copyWith => _$NoticeSwipeToggledEventCopyWithImpl<NoticeSwipeToggledEvent>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is NoticeSwipeToggledEvent&&(identical(other.sequenceId, sequenceId) || other.sequenceId == sequenceId)&&(identical(other.noticeId, noticeId) || other.noticeId == noticeId)&&(identical(other.newReadState, newReadState) || other.newReadState == newReadState));
}


@override
int get hashCode {
    return Object.hash(runtimeType,sequenceId,noticeId,newReadState);
}

@override
String toString() {
    return 'NoticeUiEvent.swipeReadToggled(sequenceId: $sequenceId, noticeId: $noticeId, newReadState: $newReadState)';
}


}

/// @nodoc
abstract mixin class $NoticeSwipeToggledEventCopyWith<$Res> implements $NoticeUiEventCopyWith<$Res> {
  factory $NoticeSwipeToggledEventCopyWith(NoticeSwipeToggledEvent value, $Res Function(NoticeSwipeToggledEvent) _then) = _$NoticeSwipeToggledEventCopyWithImpl;
@override @useResult
$Res call({
 int sequenceId, String noticeId, bool newReadState
});




}
/// @nodoc
class _$NoticeSwipeToggledEventCopyWithImpl<$Res>
    implements $NoticeSwipeToggledEventCopyWith<$Res> {
  _$NoticeSwipeToggledEventCopyWithImpl(this._self, this._then);

  final NoticeSwipeToggledEvent _self;
  final $Res Function(NoticeSwipeToggledEvent) _then;

/// Create a copy of NoticeUiEvent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? sequenceId = null,Object? noticeId = null,Object? newReadState = null,}) {
  return _then(NoticeSwipeToggledEvent(
sequenceId: null == sequenceId ? _self.sequenceId : sequenceId // ignore: cast_nullable_to_non_nullable
as int,noticeId: null == noticeId ? _self.noticeId : noticeId // ignore: cast_nullable_to_non_nullable
as String,newReadState: null == newReadState ? _self.newReadState : newReadState // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class NoticeResetCompletedEvent implements NoticeUiEvent {
  const NoticeResetCompletedEvent({required this.sequenceId});
  

@override final  int sequenceId;

/// Create a copy of NoticeUiEvent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NoticeResetCompletedEventCopyWith<NoticeResetCompletedEvent> get copyWith => _$NoticeResetCompletedEventCopyWithImpl<NoticeResetCompletedEvent>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is NoticeResetCompletedEvent&&(identical(other.sequenceId, sequenceId) || other.sequenceId == sequenceId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,sequenceId);
}

@override
String toString() {
    return 'NoticeUiEvent.resetCompleted(sequenceId: $sequenceId)';
}


}

/// @nodoc
abstract mixin class $NoticeResetCompletedEventCopyWith<$Res> implements $NoticeUiEventCopyWith<$Res> {
  factory $NoticeResetCompletedEventCopyWith(NoticeResetCompletedEvent value, $Res Function(NoticeResetCompletedEvent) _then) = _$NoticeResetCompletedEventCopyWithImpl;
@override @useResult
$Res call({
 int sequenceId
});




}
/// @nodoc
class _$NoticeResetCompletedEventCopyWithImpl<$Res>
    implements $NoticeResetCompletedEventCopyWith<$Res> {
  _$NoticeResetCompletedEventCopyWithImpl(this._self, this._then);

  final NoticeResetCompletedEvent _self;
  final $Res Function(NoticeResetCompletedEvent) _then;

/// Create a copy of NoticeUiEvent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? sequenceId = null,}) {
  return _then(NoticeResetCompletedEvent(
sequenceId: null == sequenceId ? _self.sequenceId : sequenceId // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
mixin _$NoticeState {

 List<NoticeEntity> get notices; Set<String> get expandedIds; Set<String> get retainedUnreadIds; Set<String> get inFlightNoticeIds; bool get isBulkMarkingRead; bool get isRefreshing; NoticeUiEvent? get pendingEvent;
/// Create a copy of NoticeState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NoticeStateCopyWith<NoticeState> get copyWith => _$NoticeStateCopyWithImpl<NoticeState>(this as NoticeState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as NoticeState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NoticeState&&const DeepCollectionEquality().equals(other.notices, _this.notices)&&const DeepCollectionEquality().equals(other.expandedIds, _this.expandedIds)&&const DeepCollectionEquality().equals(other.retainedUnreadIds, _this.retainedUnreadIds)&&const DeepCollectionEquality().equals(other.inFlightNoticeIds, _this.inFlightNoticeIds)&&(identical(other.isBulkMarkingRead, _this.isBulkMarkingRead) || other.isBulkMarkingRead == _this.isBulkMarkingRead)&&(identical(other.isRefreshing, _this.isRefreshing) || other.isRefreshing == _this.isRefreshing)&&(identical(other.pendingEvent, _this.pendingEvent) || other.pendingEvent == _this.pendingEvent));
}


@override
int get hashCode {
  final _this = this as NoticeState;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.notices),const DeepCollectionEquality().hash(_this.expandedIds),const DeepCollectionEquality().hash(_this.retainedUnreadIds),const DeepCollectionEquality().hash(_this.inFlightNoticeIds),_this.isBulkMarkingRead,_this.isRefreshing,_this.pendingEvent);
}

@override
String toString() {
  final _this = this as NoticeState;
  return 'NoticeState(notices: ${_this.notices}, expandedIds: ${_this.expandedIds}, retainedUnreadIds: ${_this.retainedUnreadIds}, inFlightNoticeIds: ${_this.inFlightNoticeIds}, isBulkMarkingRead: ${_this.isBulkMarkingRead}, isRefreshing: ${_this.isRefreshing}, pendingEvent: ${_this.pendingEvent})';
}


}

/// @nodoc
abstract mixin class $NoticeStateCopyWith<$Res>  {
  factory $NoticeStateCopyWith(NoticeState value, $Res Function(NoticeState) _then) = _$NoticeStateCopyWithImpl;
@useResult
$Res call({
 List<NoticeEntity> notices, Set<String> expandedIds, Set<String> retainedUnreadIds, Set<String> inFlightNoticeIds, bool isBulkMarkingRead, bool isRefreshing, NoticeUiEvent? pendingEvent
});


$NoticeUiEventCopyWith<$Res>? get pendingEvent;

}
/// @nodoc
class _$NoticeStateCopyWithImpl<$Res>
    implements $NoticeStateCopyWith<$Res> {
  _$NoticeStateCopyWithImpl(this._self, this._then);

  final NoticeState _self;
  final $Res Function(NoticeState) _then;

/// Create a copy of NoticeState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? notices = null,Object? expandedIds = null,Object? retainedUnreadIds = null,Object? inFlightNoticeIds = null,Object? isBulkMarkingRead = null,Object? isRefreshing = null,Object? pendingEvent = freezed,}) {
  return _then(NoticeState(
notices: null == notices ? _self.notices : notices // ignore: cast_nullable_to_non_nullable
as List<NoticeEntity>,expandedIds: null == expandedIds ? _self.expandedIds : expandedIds // ignore: cast_nullable_to_non_nullable
as Set<String>,retainedUnreadIds: null == retainedUnreadIds ? _self.retainedUnreadIds : retainedUnreadIds // ignore: cast_nullable_to_non_nullable
as Set<String>,inFlightNoticeIds: null == inFlightNoticeIds ? _self.inFlightNoticeIds : inFlightNoticeIds // ignore: cast_nullable_to_non_nullable
as Set<String>,isBulkMarkingRead: null == isBulkMarkingRead ? _self.isBulkMarkingRead : isBulkMarkingRead // ignore: cast_nullable_to_non_nullable
as bool,isRefreshing: null == isRefreshing ? _self.isRefreshing : isRefreshing // ignore: cast_nullable_to_non_nullable
as bool,pendingEvent: freezed == pendingEvent ? _self.pendingEvent : pendingEvent // ignore: cast_nullable_to_non_nullable
as NoticeUiEvent?,
  ));
}
/// Create a copy of NoticeState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NoticeUiEventCopyWith<$Res>? get pendingEvent {
    if (_self.pendingEvent == null) {
    return null;
  }

  return $NoticeUiEventCopyWith<$Res>(_self.pendingEvent!, (value) {
    return _then(_self.copyWith(pendingEvent: value));
  });
}
}


/// Adds pattern-matching-related methods to [NoticeState].
extension NoticeStatePatterns on NoticeState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NoticeState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NoticeState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NoticeState value)  $default,){
final _that = this;
switch (_that) {
case _NoticeState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NoticeState value)?  $default,){
final _that = this;
switch (_that) {
case _NoticeState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<NoticeEntity> notices,  Set<String> expandedIds,  Set<String> retainedUnreadIds,  Set<String> inFlightNoticeIds,  bool isBulkMarkingRead,  bool isRefreshing,  NoticeUiEvent? pendingEvent)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NoticeState() when $default != null:
return $default(_that.notices,_that.expandedIds,_that.retainedUnreadIds,_that.inFlightNoticeIds,_that.isBulkMarkingRead,_that.isRefreshing,_that.pendingEvent);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<NoticeEntity> notices,  Set<String> expandedIds,  Set<String> retainedUnreadIds,  Set<String> inFlightNoticeIds,  bool isBulkMarkingRead,  bool isRefreshing,  NoticeUiEvent? pendingEvent)  $default,) {final _that = this;
switch (_that) {
case _NoticeState():
return $default(_that.notices,_that.expandedIds,_that.retainedUnreadIds,_that.inFlightNoticeIds,_that.isBulkMarkingRead,_that.isRefreshing,_that.pendingEvent);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<NoticeEntity> notices,  Set<String> expandedIds,  Set<String> retainedUnreadIds,  Set<String> inFlightNoticeIds,  bool isBulkMarkingRead,  bool isRefreshing,  NoticeUiEvent? pendingEvent)?  $default,) {final _that = this;
switch (_that) {
case _NoticeState() when $default != null:
return $default(_that.notices,_that.expandedIds,_that.retainedUnreadIds,_that.inFlightNoticeIds,_that.isBulkMarkingRead,_that.isRefreshing,_that.pendingEvent);case _:
  return null;

}
}

}

/// @nodoc


class _NoticeState implements NoticeState {
  const _NoticeState({required  List<NoticeEntity> notices,  Set<String> expandedIds = const <String>{},  Set<String> retainedUnreadIds = const <String>{},  Set<String> inFlightNoticeIds = const <String>{}, this.isBulkMarkingRead = false, this.isRefreshing = false, this.pendingEvent}): _notices = notices,_expandedIds = expandedIds,_retainedUnreadIds = retainedUnreadIds,_inFlightNoticeIds = inFlightNoticeIds;
  

 final  List<NoticeEntity> _notices;
@override List<NoticeEntity> get notices {
  if (_notices is EqualUnmodifiableListView) return _notices;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_notices);
}

 final  Set<String> _expandedIds;
@override@JsonKey() Set<String> get expandedIds {
  if (_expandedIds is EqualUnmodifiableSetView) return _expandedIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_expandedIds);
}

 final  Set<String> _retainedUnreadIds;
@override@JsonKey() Set<String> get retainedUnreadIds {
  if (_retainedUnreadIds is EqualUnmodifiableSetView) return _retainedUnreadIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_retainedUnreadIds);
}

 final  Set<String> _inFlightNoticeIds;
@override@JsonKey() Set<String> get inFlightNoticeIds {
  if (_inFlightNoticeIds is EqualUnmodifiableSetView) return _inFlightNoticeIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_inFlightNoticeIds);
}

@override@JsonKey() final  bool isBulkMarkingRead;
@override@JsonKey() final  bool isRefreshing;
@override final  NoticeUiEvent? pendingEvent;

/// Create a copy of NoticeState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NoticeStateCopyWith<_NoticeState> get copyWith => __$NoticeStateCopyWithImpl<_NoticeState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _NoticeState&&const DeepCollectionEquality().equals(other.notices, _notices)&&const DeepCollectionEquality().equals(other.expandedIds, _expandedIds)&&const DeepCollectionEquality().equals(other.retainedUnreadIds, _retainedUnreadIds)&&const DeepCollectionEquality().equals(other.inFlightNoticeIds, _inFlightNoticeIds)&&(identical(other.isBulkMarkingRead, isBulkMarkingRead) || other.isBulkMarkingRead == isBulkMarkingRead)&&(identical(other.isRefreshing, isRefreshing) || other.isRefreshing == isRefreshing)&&(identical(other.pendingEvent, pendingEvent) || other.pendingEvent == pendingEvent));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_notices),const DeepCollectionEquality().hash(_expandedIds),const DeepCollectionEquality().hash(_retainedUnreadIds),const DeepCollectionEquality().hash(_inFlightNoticeIds),isBulkMarkingRead,isRefreshing,pendingEvent);
}

@override
String toString() {
    return 'NoticeState(notices: $notices, expandedIds: $expandedIds, retainedUnreadIds: $retainedUnreadIds, inFlightNoticeIds: $inFlightNoticeIds, isBulkMarkingRead: $isBulkMarkingRead, isRefreshing: $isRefreshing, pendingEvent: $pendingEvent)';
}


}

/// @nodoc
abstract mixin class _$NoticeStateCopyWith<$Res> implements $NoticeStateCopyWith<$Res> {
  factory _$NoticeStateCopyWith(_NoticeState value, $Res Function(_NoticeState) _then) = __$NoticeStateCopyWithImpl;
@override @useResult
$Res call({
 List<NoticeEntity> notices, Set<String> expandedIds, Set<String> retainedUnreadIds, Set<String> inFlightNoticeIds, bool isBulkMarkingRead, bool isRefreshing, NoticeUiEvent? pendingEvent
});


@override $NoticeUiEventCopyWith<$Res>? get pendingEvent;

}
/// @nodoc
class __$NoticeStateCopyWithImpl<$Res>
    implements _$NoticeStateCopyWith<$Res> {
  __$NoticeStateCopyWithImpl(this._self, this._then);

  final _NoticeState _self;
  final $Res Function(_NoticeState) _then;

/// Create a copy of NoticeState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? notices = null,Object? expandedIds = null,Object? retainedUnreadIds = null,Object? inFlightNoticeIds = null,Object? isBulkMarkingRead = null,Object? isRefreshing = null,Object? pendingEvent = freezed,}) {
  return _then(_NoticeState(
notices: null == notices ? _self._notices : notices // ignore: cast_nullable_to_non_nullable
as List<NoticeEntity>,expandedIds: null == expandedIds ? _self._expandedIds : expandedIds // ignore: cast_nullable_to_non_nullable
as Set<String>,retainedUnreadIds: null == retainedUnreadIds ? _self._retainedUnreadIds : retainedUnreadIds // ignore: cast_nullable_to_non_nullable
as Set<String>,inFlightNoticeIds: null == inFlightNoticeIds ? _self._inFlightNoticeIds : inFlightNoticeIds // ignore: cast_nullable_to_non_nullable
as Set<String>,isBulkMarkingRead: null == isBulkMarkingRead ? _self.isBulkMarkingRead : isBulkMarkingRead // ignore: cast_nullable_to_non_nullable
as bool,isRefreshing: null == isRefreshing ? _self.isRefreshing : isRefreshing // ignore: cast_nullable_to_non_nullable
as bool,pendingEvent: freezed == pendingEvent ? _self.pendingEvent : pendingEvent // ignore: cast_nullable_to_non_nullable
as NoticeUiEvent?,
  ));
}

/// Create a copy of NoticeState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NoticeUiEventCopyWith<$Res>? get pendingEvent {
    if (_self.pendingEvent == null) {
    return null;
  }

  return $NoticeUiEventCopyWith<$Res>(_self.pendingEvent!, (value) {
    return _then(_self.copyWith(pendingEvent: value));
  });
}
}

// dart format on
