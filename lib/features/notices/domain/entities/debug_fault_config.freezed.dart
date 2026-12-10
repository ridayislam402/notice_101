// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'debug_fault_config.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$DebugFaultConfig {

 bool get failNextLoad; bool get failNextSave; bool get emptyNextLoad;
/// Create a copy of DebugFaultConfig
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DebugFaultConfigCopyWith<DebugFaultConfig> get copyWith => _$DebugFaultConfigCopyWithImpl<DebugFaultConfig>(this as DebugFaultConfig, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as DebugFaultConfig;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DebugFaultConfig&&(identical(other.failNextLoad, _this.failNextLoad) || other.failNextLoad == _this.failNextLoad)&&(identical(other.failNextSave, _this.failNextSave) || other.failNextSave == _this.failNextSave)&&(identical(other.emptyNextLoad, _this.emptyNextLoad) || other.emptyNextLoad == _this.emptyNextLoad));
}


@override
int get hashCode {
  final _this = this as DebugFaultConfig;
  return Object.hash(runtimeType,_this.failNextLoad,_this.failNextSave,_this.emptyNextLoad);
}

@override
String toString() {
  final _this = this as DebugFaultConfig;
  return 'DebugFaultConfig(failNextLoad: ${_this.failNextLoad}, failNextSave: ${_this.failNextSave}, emptyNextLoad: ${_this.emptyNextLoad})';
}


}

/// @nodoc
abstract mixin class $DebugFaultConfigCopyWith<$Res>  {
  factory $DebugFaultConfigCopyWith(DebugFaultConfig value, $Res Function(DebugFaultConfig) _then) = _$DebugFaultConfigCopyWithImpl;
@useResult
$Res call({
 bool failNextLoad, bool failNextSave, bool emptyNextLoad
});




}
/// @nodoc
class _$DebugFaultConfigCopyWithImpl<$Res>
    implements $DebugFaultConfigCopyWith<$Res> {
  _$DebugFaultConfigCopyWithImpl(this._self, this._then);

  final DebugFaultConfig _self;
  final $Res Function(DebugFaultConfig) _then;

/// Create a copy of DebugFaultConfig
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? failNextLoad = null,Object? failNextSave = null,Object? emptyNextLoad = null,}) {
  return _then(DebugFaultConfig(
failNextLoad: null == failNextLoad ? _self.failNextLoad : failNextLoad // ignore: cast_nullable_to_non_nullable
as bool,failNextSave: null == failNextSave ? _self.failNextSave : failNextSave // ignore: cast_nullable_to_non_nullable
as bool,emptyNextLoad: null == emptyNextLoad ? _self.emptyNextLoad : emptyNextLoad // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [DebugFaultConfig].
extension DebugFaultConfigPatterns on DebugFaultConfig {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DebugFaultConfig value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DebugFaultConfig() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DebugFaultConfig value)  $default,){
final _that = this;
switch (_that) {
case _DebugFaultConfig():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DebugFaultConfig value)?  $default,){
final _that = this;
switch (_that) {
case _DebugFaultConfig() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool failNextLoad,  bool failNextSave,  bool emptyNextLoad)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DebugFaultConfig() when $default != null:
return $default(_that.failNextLoad,_that.failNextSave,_that.emptyNextLoad);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool failNextLoad,  bool failNextSave,  bool emptyNextLoad)  $default,) {final _that = this;
switch (_that) {
case _DebugFaultConfig():
return $default(_that.failNextLoad,_that.failNextSave,_that.emptyNextLoad);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool failNextLoad,  bool failNextSave,  bool emptyNextLoad)?  $default,) {final _that = this;
switch (_that) {
case _DebugFaultConfig() when $default != null:
return $default(_that.failNextLoad,_that.failNextSave,_that.emptyNextLoad);case _:
  return null;

}
}

}

/// @nodoc


class _DebugFaultConfig implements DebugFaultConfig {
  const _DebugFaultConfig({this.failNextLoad = false, this.failNextSave = false, this.emptyNextLoad = false});
  

@override@JsonKey() final  bool failNextLoad;
@override@JsonKey() final  bool failNextSave;
@override@JsonKey() final  bool emptyNextLoad;

/// Create a copy of DebugFaultConfig
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DebugFaultConfigCopyWith<_DebugFaultConfig> get copyWith => __$DebugFaultConfigCopyWithImpl<_DebugFaultConfig>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DebugFaultConfig&&(identical(other.failNextLoad, failNextLoad) || other.failNextLoad == failNextLoad)&&(identical(other.failNextSave, failNextSave) || other.failNextSave == failNextSave)&&(identical(other.emptyNextLoad, emptyNextLoad) || other.emptyNextLoad == emptyNextLoad));
}


@override
int get hashCode {
    return Object.hash(runtimeType,failNextLoad,failNextSave,emptyNextLoad);
}

@override
String toString() {
    return 'DebugFaultConfig(failNextLoad: $failNextLoad, failNextSave: $failNextSave, emptyNextLoad: $emptyNextLoad)';
}


}

/// @nodoc
abstract mixin class _$DebugFaultConfigCopyWith<$Res> implements $DebugFaultConfigCopyWith<$Res> {
  factory _$DebugFaultConfigCopyWith(_DebugFaultConfig value, $Res Function(_DebugFaultConfig) _then) = __$DebugFaultConfigCopyWithImpl;
@override @useResult
$Res call({
 bool failNextLoad, bool failNextSave, bool emptyNextLoad
});




}
/// @nodoc
class __$DebugFaultConfigCopyWithImpl<$Res>
    implements _$DebugFaultConfigCopyWith<$Res> {
  __$DebugFaultConfigCopyWithImpl(this._self, this._then);

  final _DebugFaultConfig _self;
  final $Res Function(_DebugFaultConfig) _then;

/// Create a copy of DebugFaultConfig
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? failNextLoad = null,Object? failNextSave = null,Object? emptyNextLoad = null,}) {
  return _then(_DebugFaultConfig(
failNextLoad: null == failNextLoad ? _self.failNextLoad : failNextLoad // ignore: cast_nullable_to_non_nullable
as bool,failNextSave: null == failNextSave ? _self.failNextSave : failNextSave // ignore: cast_nullable_to_non_nullable
as bool,emptyNextLoad: null == emptyNextLoad ? _self.emptyNextLoad : emptyNextLoad // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
