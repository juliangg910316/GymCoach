// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'ajustes_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AjustesState {

 AjustesStatus get status; Preferencias get preferencias; bool get falloGuardar;
/// Create a copy of AjustesState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AjustesStateCopyWith<AjustesState> get copyWith => _$AjustesStateCopyWithImpl<AjustesState>(this as AjustesState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as AjustesState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AjustesState&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.preferencias, _this.preferencias) || other.preferencias == _this.preferencias)&&(identical(other.falloGuardar, _this.falloGuardar) || other.falloGuardar == _this.falloGuardar));
}


@override
int get hashCode {
  final _this = this as AjustesState;
  return Object.hash(runtimeType,_this.status,_this.preferencias,_this.falloGuardar);
}

@override
String toString() {
  final _this = this as AjustesState;
  return 'AjustesState(status: ${_this.status}, preferencias: ${_this.preferencias}, falloGuardar: ${_this.falloGuardar})';
}


}

/// @nodoc
abstract mixin class $AjustesStateCopyWith<$Res>  {
  factory $AjustesStateCopyWith(AjustesState value, $Res Function(AjustesState) _then) = _$AjustesStateCopyWithImpl;
@useResult
$Res call({
 AjustesStatus status, Preferencias preferencias, bool falloGuardar
});


$PreferenciasCopyWith<$Res> get preferencias;

}
/// @nodoc
class _$AjustesStateCopyWithImpl<$Res>
    implements $AjustesStateCopyWith<$Res> {
  _$AjustesStateCopyWithImpl(this._self, this._then);

  final AjustesState _self;
  final $Res Function(AjustesState) _then;

/// Create a copy of AjustesState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? preferencias = null,Object? falloGuardar = null,}) {
  return _then(AjustesState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as AjustesStatus,preferencias: null == preferencias ? _self.preferencias : preferencias // ignore: cast_nullable_to_non_nullable
as Preferencias,falloGuardar: null == falloGuardar ? _self.falloGuardar : falloGuardar // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of AjustesState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PreferenciasCopyWith<$Res> get preferencias {
  
  return $PreferenciasCopyWith<$Res>(_self.preferencias, (value) {
    return _then(_self.copyWith(preferencias: value));
  });
}
}


/// Adds pattern-matching-related methods to [AjustesState].
extension AjustesStatePatterns on AjustesState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AjustesState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AjustesState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AjustesState value)  $default,){
final _that = this;
switch (_that) {
case _AjustesState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AjustesState value)?  $default,){
final _that = this;
switch (_that) {
case _AjustesState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( AjustesStatus status,  Preferencias preferencias,  bool falloGuardar)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AjustesState() when $default != null:
return $default(_that.status,_that.preferencias,_that.falloGuardar);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( AjustesStatus status,  Preferencias preferencias,  bool falloGuardar)  $default,) {final _that = this;
switch (_that) {
case _AjustesState():
return $default(_that.status,_that.preferencias,_that.falloGuardar);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( AjustesStatus status,  Preferencias preferencias,  bool falloGuardar)?  $default,) {final _that = this;
switch (_that) {
case _AjustesState() when $default != null:
return $default(_that.status,_that.preferencias,_that.falloGuardar);case _:
  return null;

}
}

}

/// @nodoc


class _AjustesState implements AjustesState {
  const _AjustesState({this.status = AjustesStatus.loading, this.preferencias = const Preferencias(), this.falloGuardar = false});
  

@override@JsonKey() final  AjustesStatus status;
@override@JsonKey() final  Preferencias preferencias;
@override@JsonKey() final  bool falloGuardar;

/// Create a copy of AjustesState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AjustesStateCopyWith<_AjustesState> get copyWith => __$AjustesStateCopyWithImpl<_AjustesState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AjustesState&&(identical(other.status, status) || other.status == status)&&(identical(other.preferencias, preferencias) || other.preferencias == preferencias)&&(identical(other.falloGuardar, falloGuardar) || other.falloGuardar == falloGuardar));
}


@override
int get hashCode {
    return Object.hash(runtimeType,status,preferencias,falloGuardar);
}

@override
String toString() {
    return 'AjustesState(status: $status, preferencias: $preferencias, falloGuardar: $falloGuardar)';
}


}

/// @nodoc
abstract mixin class _$AjustesStateCopyWith<$Res> implements $AjustesStateCopyWith<$Res> {
  factory _$AjustesStateCopyWith(_AjustesState value, $Res Function(_AjustesState) _then) = __$AjustesStateCopyWithImpl;
@override @useResult
$Res call({
 AjustesStatus status, Preferencias preferencias, bool falloGuardar
});


@override $PreferenciasCopyWith<$Res> get preferencias;

}
/// @nodoc
class __$AjustesStateCopyWithImpl<$Res>
    implements _$AjustesStateCopyWith<$Res> {
  __$AjustesStateCopyWithImpl(this._self, this._then);

  final _AjustesState _self;
  final $Res Function(_AjustesState) _then;

/// Create a copy of AjustesState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? preferencias = null,Object? falloGuardar = null,}) {
  return _then(_AjustesState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as AjustesStatus,preferencias: null == preferencias ? _self.preferencias : preferencias // ignore: cast_nullable_to_non_nullable
as Preferencias,falloGuardar: null == falloGuardar ? _self.falloGuardar : falloGuardar // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of AjustesState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PreferenciasCopyWith<$Res> get preferencias {
  
  return $PreferenciasCopyWith<$Res>(_self.preferencias, (value) {
    return _then(_self.copyWith(preferencias: value));
  });
}
}

// dart format on
