// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'notices_controller.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$NoticeUiEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is NoticeUiEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'NoticeUiEvent()';
}


}

/// @nodoc
class $NoticeUiEventCopyWith<$Res>  {
$NoticeUiEventCopyWith(NoticeUiEvent _, $Res Function(NoticeUiEvent) __);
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _SaveReadFailedEvent value)?  saveReadFailed,TResult Function( _SaveUnreadFailedEvent value)?  saveUnreadFailed,TResult Function( _MarkAllFailedEvent value)?  markAllFailed,TResult Function( _MarkedReadWithUndoEvent value)?  markedReadWithUndo,TResult Function( _MarkedUnreadWithUndoEvent value)?  markedUnreadWithUndo,TResult Function( _AllMarkedReadEvent value)?  allMarkedRead,TResult Function( _ReadStateResetEvent value)?  readStateReset,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SaveReadFailedEvent() when saveReadFailed != null:
return saveReadFailed(_that);case _SaveUnreadFailedEvent() when saveUnreadFailed != null:
return saveUnreadFailed(_that);case _MarkAllFailedEvent() when markAllFailed != null:
return markAllFailed(_that);case _MarkedReadWithUndoEvent() when markedReadWithUndo != null:
return markedReadWithUndo(_that);case _MarkedUnreadWithUndoEvent() when markedUnreadWithUndo != null:
return markedUnreadWithUndo(_that);case _AllMarkedReadEvent() when allMarkedRead != null:
return allMarkedRead(_that);case _ReadStateResetEvent() when readStateReset != null:
return readStateReset(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _SaveReadFailedEvent value)  saveReadFailed,required TResult Function( _SaveUnreadFailedEvent value)  saveUnreadFailed,required TResult Function( _MarkAllFailedEvent value)  markAllFailed,required TResult Function( _MarkedReadWithUndoEvent value)  markedReadWithUndo,required TResult Function( _MarkedUnreadWithUndoEvent value)  markedUnreadWithUndo,required TResult Function( _AllMarkedReadEvent value)  allMarkedRead,required TResult Function( _ReadStateResetEvent value)  readStateReset,}){
final _that = this;
switch (_that) {
case _SaveReadFailedEvent():
return saveReadFailed(_that);case _SaveUnreadFailedEvent():
return saveUnreadFailed(_that);case _MarkAllFailedEvent():
return markAllFailed(_that);case _MarkedReadWithUndoEvent():
return markedReadWithUndo(_that);case _MarkedUnreadWithUndoEvent():
return markedUnreadWithUndo(_that);case _AllMarkedReadEvent():
return allMarkedRead(_that);case _ReadStateResetEvent():
return readStateReset(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _SaveReadFailedEvent value)?  saveReadFailed,TResult? Function( _SaveUnreadFailedEvent value)?  saveUnreadFailed,TResult? Function( _MarkAllFailedEvent value)?  markAllFailed,TResult? Function( _MarkedReadWithUndoEvent value)?  markedReadWithUndo,TResult? Function( _MarkedUnreadWithUndoEvent value)?  markedUnreadWithUndo,TResult? Function( _AllMarkedReadEvent value)?  allMarkedRead,TResult? Function( _ReadStateResetEvent value)?  readStateReset,}){
final _that = this;
switch (_that) {
case _SaveReadFailedEvent() when saveReadFailed != null:
return saveReadFailed(_that);case _SaveUnreadFailedEvent() when saveUnreadFailed != null:
return saveUnreadFailed(_that);case _MarkAllFailedEvent() when markAllFailed != null:
return markAllFailed(_that);case _MarkedReadWithUndoEvent() when markedReadWithUndo != null:
return markedReadWithUndo(_that);case _MarkedUnreadWithUndoEvent() when markedUnreadWithUndo != null:
return markedUnreadWithUndo(_that);case _AllMarkedReadEvent() when allMarkedRead != null:
return allMarkedRead(_that);case _ReadStateResetEvent() when readStateReset != null:
return readStateReset(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String noticeId)?  saveReadFailed,TResult Function( String noticeId)?  saveUnreadFailed,TResult Function()?  markAllFailed,TResult Function( String noticeId)?  markedReadWithUndo,TResult Function( String noticeId)?  markedUnreadWithUndo,TResult Function()?  allMarkedRead,TResult Function()?  readStateReset,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SaveReadFailedEvent() when saveReadFailed != null:
return saveReadFailed(_that.noticeId);case _SaveUnreadFailedEvent() when saveUnreadFailed != null:
return saveUnreadFailed(_that.noticeId);case _MarkAllFailedEvent() when markAllFailed != null:
return markAllFailed();case _MarkedReadWithUndoEvent() when markedReadWithUndo != null:
return markedReadWithUndo(_that.noticeId);case _MarkedUnreadWithUndoEvent() when markedUnreadWithUndo != null:
return markedUnreadWithUndo(_that.noticeId);case _AllMarkedReadEvent() when allMarkedRead != null:
return allMarkedRead();case _ReadStateResetEvent() when readStateReset != null:
return readStateReset();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String noticeId)  saveReadFailed,required TResult Function( String noticeId)  saveUnreadFailed,required TResult Function()  markAllFailed,required TResult Function( String noticeId)  markedReadWithUndo,required TResult Function( String noticeId)  markedUnreadWithUndo,required TResult Function()  allMarkedRead,required TResult Function()  readStateReset,}) {final _that = this;
switch (_that) {
case _SaveReadFailedEvent():
return saveReadFailed(_that.noticeId);case _SaveUnreadFailedEvent():
return saveUnreadFailed(_that.noticeId);case _MarkAllFailedEvent():
return markAllFailed();case _MarkedReadWithUndoEvent():
return markedReadWithUndo(_that.noticeId);case _MarkedUnreadWithUndoEvent():
return markedUnreadWithUndo(_that.noticeId);case _AllMarkedReadEvent():
return allMarkedRead();case _ReadStateResetEvent():
return readStateReset();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String noticeId)?  saveReadFailed,TResult? Function( String noticeId)?  saveUnreadFailed,TResult? Function()?  markAllFailed,TResult? Function( String noticeId)?  markedReadWithUndo,TResult? Function( String noticeId)?  markedUnreadWithUndo,TResult? Function()?  allMarkedRead,TResult? Function()?  readStateReset,}) {final _that = this;
switch (_that) {
case _SaveReadFailedEvent() when saveReadFailed != null:
return saveReadFailed(_that.noticeId);case _SaveUnreadFailedEvent() when saveUnreadFailed != null:
return saveUnreadFailed(_that.noticeId);case _MarkAllFailedEvent() when markAllFailed != null:
return markAllFailed();case _MarkedReadWithUndoEvent() when markedReadWithUndo != null:
return markedReadWithUndo(_that.noticeId);case _MarkedUnreadWithUndoEvent() when markedUnreadWithUndo != null:
return markedUnreadWithUndo(_that.noticeId);case _AllMarkedReadEvent() when allMarkedRead != null:
return allMarkedRead();case _ReadStateResetEvent() when readStateReset != null:
return readStateReset();case _:
  return null;

}
}

}

/// @nodoc


class _SaveReadFailedEvent implements NoticeUiEvent {
  const _SaveReadFailedEvent(this.noticeId);
  

 final  String noticeId;

/// Create a copy of NoticeUiEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SaveReadFailedEventCopyWith<_SaveReadFailedEvent> get copyWith => __$SaveReadFailedEventCopyWithImpl<_SaveReadFailedEvent>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SaveReadFailedEvent&&(identical(other.noticeId, noticeId) || other.noticeId == noticeId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,noticeId);
}

@override
String toString() {
    return 'NoticeUiEvent.saveReadFailed(noticeId: $noticeId)';
}


}

/// @nodoc
abstract mixin class _$SaveReadFailedEventCopyWith<$Res> implements $NoticeUiEventCopyWith<$Res> {
  factory _$SaveReadFailedEventCopyWith(_SaveReadFailedEvent value, $Res Function(_SaveReadFailedEvent) _then) = __$SaveReadFailedEventCopyWithImpl;
@useResult
$Res call({
 String noticeId
});




}
/// @nodoc
class __$SaveReadFailedEventCopyWithImpl<$Res>
    implements _$SaveReadFailedEventCopyWith<$Res> {
  __$SaveReadFailedEventCopyWithImpl(this._self, this._then);

  final _SaveReadFailedEvent _self;
  final $Res Function(_SaveReadFailedEvent) _then;

/// Create a copy of NoticeUiEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? noticeId = null,}) {
  return _then(_SaveReadFailedEvent(
null == noticeId ? _self.noticeId : noticeId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _SaveUnreadFailedEvent implements NoticeUiEvent {
  const _SaveUnreadFailedEvent(this.noticeId);
  

 final  String noticeId;

/// Create a copy of NoticeUiEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SaveUnreadFailedEventCopyWith<_SaveUnreadFailedEvent> get copyWith => __$SaveUnreadFailedEventCopyWithImpl<_SaveUnreadFailedEvent>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SaveUnreadFailedEvent&&(identical(other.noticeId, noticeId) || other.noticeId == noticeId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,noticeId);
}

@override
String toString() {
    return 'NoticeUiEvent.saveUnreadFailed(noticeId: $noticeId)';
}


}

/// @nodoc
abstract mixin class _$SaveUnreadFailedEventCopyWith<$Res> implements $NoticeUiEventCopyWith<$Res> {
  factory _$SaveUnreadFailedEventCopyWith(_SaveUnreadFailedEvent value, $Res Function(_SaveUnreadFailedEvent) _then) = __$SaveUnreadFailedEventCopyWithImpl;
@useResult
$Res call({
 String noticeId
});




}
/// @nodoc
class __$SaveUnreadFailedEventCopyWithImpl<$Res>
    implements _$SaveUnreadFailedEventCopyWith<$Res> {
  __$SaveUnreadFailedEventCopyWithImpl(this._self, this._then);

  final _SaveUnreadFailedEvent _self;
  final $Res Function(_SaveUnreadFailedEvent) _then;

/// Create a copy of NoticeUiEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? noticeId = null,}) {
  return _then(_SaveUnreadFailedEvent(
null == noticeId ? _self.noticeId : noticeId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _MarkAllFailedEvent implements NoticeUiEvent {
  const _MarkAllFailedEvent();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MarkAllFailedEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'NoticeUiEvent.markAllFailed()';
}


}




/// @nodoc


class _MarkedReadWithUndoEvent implements NoticeUiEvent {
  const _MarkedReadWithUndoEvent(this.noticeId);
  

 final  String noticeId;

/// Create a copy of NoticeUiEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MarkedReadWithUndoEventCopyWith<_MarkedReadWithUndoEvent> get copyWith => __$MarkedReadWithUndoEventCopyWithImpl<_MarkedReadWithUndoEvent>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MarkedReadWithUndoEvent&&(identical(other.noticeId, noticeId) || other.noticeId == noticeId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,noticeId);
}

@override
String toString() {
    return 'NoticeUiEvent.markedReadWithUndo(noticeId: $noticeId)';
}


}

/// @nodoc
abstract mixin class _$MarkedReadWithUndoEventCopyWith<$Res> implements $NoticeUiEventCopyWith<$Res> {
  factory _$MarkedReadWithUndoEventCopyWith(_MarkedReadWithUndoEvent value, $Res Function(_MarkedReadWithUndoEvent) _then) = __$MarkedReadWithUndoEventCopyWithImpl;
@useResult
$Res call({
 String noticeId
});




}
/// @nodoc
class __$MarkedReadWithUndoEventCopyWithImpl<$Res>
    implements _$MarkedReadWithUndoEventCopyWith<$Res> {
  __$MarkedReadWithUndoEventCopyWithImpl(this._self, this._then);

  final _MarkedReadWithUndoEvent _self;
  final $Res Function(_MarkedReadWithUndoEvent) _then;

/// Create a copy of NoticeUiEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? noticeId = null,}) {
  return _then(_MarkedReadWithUndoEvent(
null == noticeId ? _self.noticeId : noticeId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _MarkedUnreadWithUndoEvent implements NoticeUiEvent {
  const _MarkedUnreadWithUndoEvent(this.noticeId);
  

 final  String noticeId;

/// Create a copy of NoticeUiEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MarkedUnreadWithUndoEventCopyWith<_MarkedUnreadWithUndoEvent> get copyWith => __$MarkedUnreadWithUndoEventCopyWithImpl<_MarkedUnreadWithUndoEvent>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MarkedUnreadWithUndoEvent&&(identical(other.noticeId, noticeId) || other.noticeId == noticeId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,noticeId);
}

@override
String toString() {
    return 'NoticeUiEvent.markedUnreadWithUndo(noticeId: $noticeId)';
}


}

/// @nodoc
abstract mixin class _$MarkedUnreadWithUndoEventCopyWith<$Res> implements $NoticeUiEventCopyWith<$Res> {
  factory _$MarkedUnreadWithUndoEventCopyWith(_MarkedUnreadWithUndoEvent value, $Res Function(_MarkedUnreadWithUndoEvent) _then) = __$MarkedUnreadWithUndoEventCopyWithImpl;
@useResult
$Res call({
 String noticeId
});




}
/// @nodoc
class __$MarkedUnreadWithUndoEventCopyWithImpl<$Res>
    implements _$MarkedUnreadWithUndoEventCopyWith<$Res> {
  __$MarkedUnreadWithUndoEventCopyWithImpl(this._self, this._then);

  final _MarkedUnreadWithUndoEvent _self;
  final $Res Function(_MarkedUnreadWithUndoEvent) _then;

/// Create a copy of NoticeUiEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? noticeId = null,}) {
  return _then(_MarkedUnreadWithUndoEvent(
null == noticeId ? _self.noticeId : noticeId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _AllMarkedReadEvent implements NoticeUiEvent {
  const _AllMarkedReadEvent();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AllMarkedReadEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'NoticeUiEvent.allMarkedRead()';
}


}




/// @nodoc


class _ReadStateResetEvent implements NoticeUiEvent {
  const _ReadStateResetEvent();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ReadStateResetEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'NoticeUiEvent.readStateReset()';
}


}




/// @nodoc
mixin _$NoticesBoardState {

 List<Notice> get notices; NoticeFilterState get filter; Set<String> get expandedIds; Set<String> get savingIds; bool get isMarkingAllRead; NoticeUiEvent? get pendingEvent;
/// Create a copy of NoticesBoardState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NoticesBoardStateCopyWith<NoticesBoardState> get copyWith => _$NoticesBoardStateCopyWithImpl<NoticesBoardState>(this as NoticesBoardState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as NoticesBoardState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NoticesBoardState&&const DeepCollectionEquality().equals(other.notices, _this.notices)&&(identical(other.filter, _this.filter) || other.filter == _this.filter)&&const DeepCollectionEquality().equals(other.expandedIds, _this.expandedIds)&&const DeepCollectionEquality().equals(other.savingIds, _this.savingIds)&&(identical(other.isMarkingAllRead, _this.isMarkingAllRead) || other.isMarkingAllRead == _this.isMarkingAllRead)&&(identical(other.pendingEvent, _this.pendingEvent) || other.pendingEvent == _this.pendingEvent));
}


@override
int get hashCode {
  final _this = this as NoticesBoardState;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.notices),_this.filter,const DeepCollectionEquality().hash(_this.expandedIds),const DeepCollectionEquality().hash(_this.savingIds),_this.isMarkingAllRead,_this.pendingEvent);
}

@override
String toString() {
  final _this = this as NoticesBoardState;
  return 'NoticesBoardState(notices: ${_this.notices}, filter: ${_this.filter}, expandedIds: ${_this.expandedIds}, savingIds: ${_this.savingIds}, isMarkingAllRead: ${_this.isMarkingAllRead}, pendingEvent: ${_this.pendingEvent})';
}


}

/// @nodoc
abstract mixin class $NoticesBoardStateCopyWith<$Res>  {
  factory $NoticesBoardStateCopyWith(NoticesBoardState value, $Res Function(NoticesBoardState) _then) = _$NoticesBoardStateCopyWithImpl;
@useResult
$Res call({
 List<Notice> notices, NoticeFilterState filter, Set<String> expandedIds, Set<String> savingIds, bool isMarkingAllRead, NoticeUiEvent? pendingEvent
});


$NoticeFilterStateCopyWith<$Res> get filter;$NoticeUiEventCopyWith<$Res>? get pendingEvent;

}
/// @nodoc
class _$NoticesBoardStateCopyWithImpl<$Res>
    implements $NoticesBoardStateCopyWith<$Res> {
  _$NoticesBoardStateCopyWithImpl(this._self, this._then);

  final NoticesBoardState _self;
  final $Res Function(NoticesBoardState) _then;

/// Create a copy of NoticesBoardState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? notices = null,Object? filter = null,Object? expandedIds = null,Object? savingIds = null,Object? isMarkingAllRead = null,Object? pendingEvent = freezed,}) {
  return _then(NoticesBoardState(
notices: null == notices ? _self.notices : notices // ignore: cast_nullable_to_non_nullable
as List<Notice>,filter: null == filter ? _self.filter : filter // ignore: cast_nullable_to_non_nullable
as NoticeFilterState,expandedIds: null == expandedIds ? _self.expandedIds : expandedIds // ignore: cast_nullable_to_non_nullable
as Set<String>,savingIds: null == savingIds ? _self.savingIds : savingIds // ignore: cast_nullable_to_non_nullable
as Set<String>,isMarkingAllRead: null == isMarkingAllRead ? _self.isMarkingAllRead : isMarkingAllRead // ignore: cast_nullable_to_non_nullable
as bool,pendingEvent: freezed == pendingEvent ? _self.pendingEvent : pendingEvent // ignore: cast_nullable_to_non_nullable
as NoticeUiEvent?,
  ));
}
/// Create a copy of NoticesBoardState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NoticeFilterStateCopyWith<$Res> get filter {
  
  return $NoticeFilterStateCopyWith<$Res>(_self.filter, (value) {
    return _then(_self.copyWith(filter: value));
  });
}/// Create a copy of NoticesBoardState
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


/// Adds pattern-matching-related methods to [NoticesBoardState].
extension NoticesBoardStatePatterns on NoticesBoardState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NoticesBoardState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NoticesBoardState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NoticesBoardState value)  $default,){
final _that = this;
switch (_that) {
case _NoticesBoardState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NoticesBoardState value)?  $default,){
final _that = this;
switch (_that) {
case _NoticesBoardState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<Notice> notices,  NoticeFilterState filter,  Set<String> expandedIds,  Set<String> savingIds,  bool isMarkingAllRead,  NoticeUiEvent? pendingEvent)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NoticesBoardState() when $default != null:
return $default(_that.notices,_that.filter,_that.expandedIds,_that.savingIds,_that.isMarkingAllRead,_that.pendingEvent);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<Notice> notices,  NoticeFilterState filter,  Set<String> expandedIds,  Set<String> savingIds,  bool isMarkingAllRead,  NoticeUiEvent? pendingEvent)  $default,) {final _that = this;
switch (_that) {
case _NoticesBoardState():
return $default(_that.notices,_that.filter,_that.expandedIds,_that.savingIds,_that.isMarkingAllRead,_that.pendingEvent);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<Notice> notices,  NoticeFilterState filter,  Set<String> expandedIds,  Set<String> savingIds,  bool isMarkingAllRead,  NoticeUiEvent? pendingEvent)?  $default,) {final _that = this;
switch (_that) {
case _NoticesBoardState() when $default != null:
return $default(_that.notices,_that.filter,_that.expandedIds,_that.savingIds,_that.isMarkingAllRead,_that.pendingEvent);case _:
  return null;

}
}

}

/// @nodoc


class _NoticesBoardState extends NoticesBoardState {
  const _NoticesBoardState({required  List<Notice> notices, this.filter = const NoticeFilterState(),  Set<String> expandedIds = const <String>{},  Set<String> savingIds = const <String>{}, this.isMarkingAllRead = false, this.pendingEvent}): _notices = notices,_expandedIds = expandedIds,_savingIds = savingIds,super._();
  

 final  List<Notice> _notices;
@override List<Notice> get notices {
  if (_notices is EqualUnmodifiableListView) return _notices;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_notices);
}

@override@JsonKey() final  NoticeFilterState filter;
 final  Set<String> _expandedIds;
@override@JsonKey() Set<String> get expandedIds {
  if (_expandedIds is EqualUnmodifiableSetView) return _expandedIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_expandedIds);
}

 final  Set<String> _savingIds;
@override@JsonKey() Set<String> get savingIds {
  if (_savingIds is EqualUnmodifiableSetView) return _savingIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_savingIds);
}

@override@JsonKey() final  bool isMarkingAllRead;
@override final  NoticeUiEvent? pendingEvent;

/// Create a copy of NoticesBoardState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NoticesBoardStateCopyWith<_NoticesBoardState> get copyWith => __$NoticesBoardStateCopyWithImpl<_NoticesBoardState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _NoticesBoardState&&const DeepCollectionEquality().equals(other.notices, _notices)&&(identical(other.filter, filter) || other.filter == filter)&&const DeepCollectionEquality().equals(other.expandedIds, _expandedIds)&&const DeepCollectionEquality().equals(other.savingIds, _savingIds)&&(identical(other.isMarkingAllRead, isMarkingAllRead) || other.isMarkingAllRead == isMarkingAllRead)&&(identical(other.pendingEvent, pendingEvent) || other.pendingEvent == pendingEvent));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_notices),filter,const DeepCollectionEquality().hash(_expandedIds),const DeepCollectionEquality().hash(_savingIds),isMarkingAllRead,pendingEvent);
}

@override
String toString() {
    return 'NoticesBoardState(notices: $notices, filter: $filter, expandedIds: $expandedIds, savingIds: $savingIds, isMarkingAllRead: $isMarkingAllRead, pendingEvent: $pendingEvent)';
}


}

/// @nodoc
abstract mixin class _$NoticesBoardStateCopyWith<$Res> implements $NoticesBoardStateCopyWith<$Res> {
  factory _$NoticesBoardStateCopyWith(_NoticesBoardState value, $Res Function(_NoticesBoardState) _then) = __$NoticesBoardStateCopyWithImpl;
@override @useResult
$Res call({
 List<Notice> notices, NoticeFilterState filter, Set<String> expandedIds, Set<String> savingIds, bool isMarkingAllRead, NoticeUiEvent? pendingEvent
});


@override $NoticeFilterStateCopyWith<$Res> get filter;@override $NoticeUiEventCopyWith<$Res>? get pendingEvent;

}
/// @nodoc
class __$NoticesBoardStateCopyWithImpl<$Res>
    implements _$NoticesBoardStateCopyWith<$Res> {
  __$NoticesBoardStateCopyWithImpl(this._self, this._then);

  final _NoticesBoardState _self;
  final $Res Function(_NoticesBoardState) _then;

/// Create a copy of NoticesBoardState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? notices = null,Object? filter = null,Object? expandedIds = null,Object? savingIds = null,Object? isMarkingAllRead = null,Object? pendingEvent = freezed,}) {
  return _then(_NoticesBoardState(
notices: null == notices ? _self._notices : notices // ignore: cast_nullable_to_non_nullable
as List<Notice>,filter: null == filter ? _self.filter : filter // ignore: cast_nullable_to_non_nullable
as NoticeFilterState,expandedIds: null == expandedIds ? _self._expandedIds : expandedIds // ignore: cast_nullable_to_non_nullable
as Set<String>,savingIds: null == savingIds ? _self._savingIds : savingIds // ignore: cast_nullable_to_non_nullable
as Set<String>,isMarkingAllRead: null == isMarkingAllRead ? _self.isMarkingAllRead : isMarkingAllRead // ignore: cast_nullable_to_non_nullable
as bool,pendingEvent: freezed == pendingEvent ? _self.pendingEvent : pendingEvent // ignore: cast_nullable_to_non_nullable
as NoticeUiEvent?,
  ));
}

/// Create a copy of NoticesBoardState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NoticeFilterStateCopyWith<$Res> get filter {
  
  return $NoticeFilterStateCopyWith<$Res>(_self.filter, (value) {
    return _then(_self.copyWith(filter: value));
  });
}/// Create a copy of NoticesBoardState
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
