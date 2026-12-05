// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'idioma_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$IdiomaState {

 IdiomaStatus get status; Idioma get idioma; bool get falloGuardar;
/// Create a copy of IdiomaState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$IdiomaStateCopyWith<IdiomaState> get copyWith => _$IdiomaStateCopyWithImpl<IdiomaState>(this as IdiomaState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as IdiomaState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is IdiomaState&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.idioma, _this.idioma) || other.idioma == _this.idioma)&&(identical(other.falloGuardar, _this.falloGuardar) || other.falloGuardar == _this.falloGuardar));
}


@override
int get hashCode {
  final _this = this as IdiomaState;
  return Object.hash(runtimeType,_this.status,_this.idioma,_this.falloGuardar);
}

@override
String toString() {
  final _this = this as IdiomaState;
  return 'IdiomaState(status: ${_this.status}, idioma: ${_this.idioma}, falloGuardar: ${_this.falloGuardar})';
}


}

/// @nodoc
abstract mixin class $IdiomaStateCopyWith<$Res>  {
  factory $IdiomaStateCopyWith(IdiomaState value, $Res Function(IdiomaState) _then) = _$IdiomaStateCopyWithImpl;
@useResult
$Res call({
 IdiomaStatus status, Idioma idioma, bool falloGuardar
});




}
/// @nodoc
class _$IdiomaStateCopyWithImpl<$Res>
    implements $IdiomaStateCopyWith<$Res> {
  _$IdiomaStateCopyWithImpl(this._self, this._then);

  final IdiomaState _self;
  final $Res Function(IdiomaState) _then;

/// Create a copy of IdiomaState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? idioma = null,Object? falloGuardar = null,}) {
  return _then(IdiomaState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as IdiomaStatus,idioma: null == idioma ? _self.idioma : idioma // ignore: cast_nullable_to_non_nullable
as Idioma,falloGuardar: null == falloGuardar ? _self.falloGuardar : falloGuardar // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [IdiomaState].
extension IdiomaStatePatterns on IdiomaState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _IdiomaState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _IdiomaState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _IdiomaState value)  $default,){
final _that = this;
switch (_that) {
case _IdiomaState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _IdiomaState value)?  $default,){
final _that = this;
switch (_that) {
case _IdiomaState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( IdiomaStatus status,  Idioma idioma,  bool falloGuardar)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _IdiomaState() when $default != null:
return $default(_that.status,_that.idioma,_that.falloGuardar);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( IdiomaStatus status,  Idioma idioma,  bool falloGuardar)  $default,) {final _that = this;
switch (_that) {
case _IdiomaState():
return $default(_that.status,_that.idioma,_that.falloGuardar);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( IdiomaStatus status,  Idioma idioma,  bool falloGuardar)?  $default,) {final _that = this;
switch (_that) {
case _IdiomaState() when $default != null:
return $default(_that.status,_that.idioma,_that.falloGuardar);case _:
  return null;

}
}

}

/// @nodoc


class _IdiomaState implements IdiomaState {
  const _IdiomaState({this.status = IdiomaStatus.cargando, this.idioma = Idioma.sistema, this.falloGuardar = false});
  

@override@JsonKey() final  IdiomaStatus status;
@override@JsonKey() final  Idioma idioma;
@override@JsonKey() final  bool falloGuardar;

/// Create a copy of IdiomaState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$IdiomaStateCopyWith<_IdiomaState> get copyWith => __$IdiomaStateCopyWithImpl<_IdiomaState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _IdiomaState&&(identical(other.status, status) || other.status == status)&&(identical(other.idioma, idioma) || other.idioma == idioma)&&(identical(other.falloGuardar, falloGuardar) || other.falloGuardar == falloGuardar));
}


@override
int get hashCode {
    return Object.hash(runtimeType,status,idioma,falloGuardar);
}

@override
String toString() {
    return 'IdiomaState(status: $status, idioma: $idioma, falloGuardar: $falloGuardar)';
}


}

/// @nodoc
abstract mixin class _$IdiomaStateCopyWith<$Res> implements $IdiomaStateCopyWith<$Res> {
  factory _$IdiomaStateCopyWith(_IdiomaState value, $Res Function(_IdiomaState) _then) = __$IdiomaStateCopyWithImpl;
@override @useResult
$Res call({
 IdiomaStatus status, Idioma idioma, bool falloGuardar
});




}
/// @nodoc
class __$IdiomaStateCopyWithImpl<$Res>
    implements _$IdiomaStateCopyWith<$Res> {
  __$IdiomaStateCopyWithImpl(this._self, this._then);

  final _IdiomaState _self;
  final $Res Function(_IdiomaState) _then;

/// Create a copy of IdiomaState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? idioma = null,Object? falloGuardar = null,}) {
  return _then(_IdiomaState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as IdiomaStatus,idioma: null == idioma ? _self.idioma : idioma // ignore: cast_nullable_to_non_nullable
as Idioma,falloGuardar: null == falloGuardar ? _self.falloGuardar : falloGuardar // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
