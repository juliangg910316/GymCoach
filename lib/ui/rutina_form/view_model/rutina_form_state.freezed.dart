// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'rutina_form_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$RutinaFormState {

 RutinaFormStatus get status;/// `true` al editar la rutina actual (el tipo no se puede cambiar).
 bool get editar; String get nombre; TipoRutina get tipo;/// Lunes de inicio elegido.
 DateTime? get fechaInicio;/// Último lunes que se puede elegir (el de la semana siguiente).
 DateTime? get ultimoLunes; ErrorNombre? get errorNombre; bool get falloGuardar;
/// Create a copy of RutinaFormState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RutinaFormStateCopyWith<RutinaFormState> get copyWith => _$RutinaFormStateCopyWithImpl<RutinaFormState>(this as RutinaFormState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as RutinaFormState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RutinaFormState&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.editar, _this.editar) || other.editar == _this.editar)&&(identical(other.nombre, _this.nombre) || other.nombre == _this.nombre)&&(identical(other.tipo, _this.tipo) || other.tipo == _this.tipo)&&(identical(other.fechaInicio, _this.fechaInicio) || other.fechaInicio == _this.fechaInicio)&&(identical(other.ultimoLunes, _this.ultimoLunes) || other.ultimoLunes == _this.ultimoLunes)&&(identical(other.errorNombre, _this.errorNombre) || other.errorNombre == _this.errorNombre)&&(identical(other.falloGuardar, _this.falloGuardar) || other.falloGuardar == _this.falloGuardar));
}


@override
int get hashCode {
  final _this = this as RutinaFormState;
  return Object.hash(runtimeType,_this.status,_this.editar,_this.nombre,_this.tipo,_this.fechaInicio,_this.ultimoLunes,_this.errorNombre,_this.falloGuardar);
}

@override
String toString() {
  final _this = this as RutinaFormState;
  return 'RutinaFormState(status: ${_this.status}, editar: ${_this.editar}, nombre: ${_this.nombre}, tipo: ${_this.tipo}, fechaInicio: ${_this.fechaInicio}, ultimoLunes: ${_this.ultimoLunes}, errorNombre: ${_this.errorNombre}, falloGuardar: ${_this.falloGuardar})';
}


}

/// @nodoc
abstract mixin class $RutinaFormStateCopyWith<$Res>  {
  factory $RutinaFormStateCopyWith(RutinaFormState value, $Res Function(RutinaFormState) _then) = _$RutinaFormStateCopyWithImpl;
@useResult
$Res call({
 RutinaFormStatus status, bool editar, String nombre, TipoRutina tipo, DateTime? fechaInicio, DateTime? ultimoLunes, ErrorNombre? errorNombre, bool falloGuardar
});




}
/// @nodoc
class _$RutinaFormStateCopyWithImpl<$Res>
    implements $RutinaFormStateCopyWith<$Res> {
  _$RutinaFormStateCopyWithImpl(this._self, this._then);

  final RutinaFormState _self;
  final $Res Function(RutinaFormState) _then;

/// Create a copy of RutinaFormState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? editar = null,Object? nombre = null,Object? tipo = null,Object? fechaInicio = freezed,Object? ultimoLunes = freezed,Object? errorNombre = freezed,Object? falloGuardar = null,}) {
  return _then(RutinaFormState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as RutinaFormStatus,editar: null == editar ? _self.editar : editar // ignore: cast_nullable_to_non_nullable
as bool,nombre: null == nombre ? _self.nombre : nombre // ignore: cast_nullable_to_non_nullable
as String,tipo: null == tipo ? _self.tipo : tipo // ignore: cast_nullable_to_non_nullable
as TipoRutina,fechaInicio: freezed == fechaInicio ? _self.fechaInicio : fechaInicio // ignore: cast_nullable_to_non_nullable
as DateTime?,ultimoLunes: freezed == ultimoLunes ? _self.ultimoLunes : ultimoLunes // ignore: cast_nullable_to_non_nullable
as DateTime?,errorNombre: freezed == errorNombre ? _self.errorNombre : errorNombre // ignore: cast_nullable_to_non_nullable
as ErrorNombre?,falloGuardar: null == falloGuardar ? _self.falloGuardar : falloGuardar // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [RutinaFormState].
extension RutinaFormStatePatterns on RutinaFormState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RutinaFormState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RutinaFormState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RutinaFormState value)  $default,){
final _that = this;
switch (_that) {
case _RutinaFormState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RutinaFormState value)?  $default,){
final _that = this;
switch (_that) {
case _RutinaFormState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( RutinaFormStatus status,  bool editar,  String nombre,  TipoRutina tipo,  DateTime? fechaInicio,  DateTime? ultimoLunes,  ErrorNombre? errorNombre,  bool falloGuardar)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RutinaFormState() when $default != null:
return $default(_that.status,_that.editar,_that.nombre,_that.tipo,_that.fechaInicio,_that.ultimoLunes,_that.errorNombre,_that.falloGuardar);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( RutinaFormStatus status,  bool editar,  String nombre,  TipoRutina tipo,  DateTime? fechaInicio,  DateTime? ultimoLunes,  ErrorNombre? errorNombre,  bool falloGuardar)  $default,) {final _that = this;
switch (_that) {
case _RutinaFormState():
return $default(_that.status,_that.editar,_that.nombre,_that.tipo,_that.fechaInicio,_that.ultimoLunes,_that.errorNombre,_that.falloGuardar);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( RutinaFormStatus status,  bool editar,  String nombre,  TipoRutina tipo,  DateTime? fechaInicio,  DateTime? ultimoLunes,  ErrorNombre? errorNombre,  bool falloGuardar)?  $default,) {final _that = this;
switch (_that) {
case _RutinaFormState() when $default != null:
return $default(_that.status,_that.editar,_that.nombre,_that.tipo,_that.fechaInicio,_that.ultimoLunes,_that.errorNombre,_that.falloGuardar);case _:
  return null;

}
}

}

/// @nodoc


class _RutinaFormState implements RutinaFormState {
  const _RutinaFormState({this.status = RutinaFormStatus.cargando, this.editar = false, this.nombre = '', this.tipo = TipoRutina.semanal, this.fechaInicio, this.ultimoLunes, this.errorNombre, this.falloGuardar = false});
  

@override@JsonKey() final  RutinaFormStatus status;
/// `true` al editar la rutina actual (el tipo no se puede cambiar).
@override@JsonKey() final  bool editar;
@override@JsonKey() final  String nombre;
@override@JsonKey() final  TipoRutina tipo;
/// Lunes de inicio elegido.
@override final  DateTime? fechaInicio;
/// Último lunes que se puede elegir (el de la semana siguiente).
@override final  DateTime? ultimoLunes;
@override final  ErrorNombre? errorNombre;
@override@JsonKey() final  bool falloGuardar;

/// Create a copy of RutinaFormState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RutinaFormStateCopyWith<_RutinaFormState> get copyWith => __$RutinaFormStateCopyWithImpl<_RutinaFormState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RutinaFormState&&(identical(other.status, status) || other.status == status)&&(identical(other.editar, editar) || other.editar == editar)&&(identical(other.nombre, nombre) || other.nombre == nombre)&&(identical(other.tipo, tipo) || other.tipo == tipo)&&(identical(other.fechaInicio, fechaInicio) || other.fechaInicio == fechaInicio)&&(identical(other.ultimoLunes, ultimoLunes) || other.ultimoLunes == ultimoLunes)&&(identical(other.errorNombre, errorNombre) || other.errorNombre == errorNombre)&&(identical(other.falloGuardar, falloGuardar) || other.falloGuardar == falloGuardar));
}


@override
int get hashCode {
    return Object.hash(runtimeType,status,editar,nombre,tipo,fechaInicio,ultimoLunes,errorNombre,falloGuardar);
}

@override
String toString() {
    return 'RutinaFormState(status: $status, editar: $editar, nombre: $nombre, tipo: $tipo, fechaInicio: $fechaInicio, ultimoLunes: $ultimoLunes, errorNombre: $errorNombre, falloGuardar: $falloGuardar)';
}


}

/// @nodoc
abstract mixin class _$RutinaFormStateCopyWith<$Res> implements $RutinaFormStateCopyWith<$Res> {
  factory _$RutinaFormStateCopyWith(_RutinaFormState value, $Res Function(_RutinaFormState) _then) = __$RutinaFormStateCopyWithImpl;
@override @useResult
$Res call({
 RutinaFormStatus status, bool editar, String nombre, TipoRutina tipo, DateTime? fechaInicio, DateTime? ultimoLunes, ErrorNombre? errorNombre, bool falloGuardar
});




}
/// @nodoc
class __$RutinaFormStateCopyWithImpl<$Res>
    implements _$RutinaFormStateCopyWith<$Res> {
  __$RutinaFormStateCopyWithImpl(this._self, this._then);

  final _RutinaFormState _self;
  final $Res Function(_RutinaFormState) _then;

/// Create a copy of RutinaFormState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? editar = null,Object? nombre = null,Object? tipo = null,Object? fechaInicio = freezed,Object? ultimoLunes = freezed,Object? errorNombre = freezed,Object? falloGuardar = null,}) {
  return _then(_RutinaFormState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as RutinaFormStatus,editar: null == editar ? _self.editar : editar // ignore: cast_nullable_to_non_nullable
as bool,nombre: null == nombre ? _self.nombre : nombre // ignore: cast_nullable_to_non_nullable
as String,tipo: null == tipo ? _self.tipo : tipo // ignore: cast_nullable_to_non_nullable
as TipoRutina,fechaInicio: freezed == fechaInicio ? _self.fechaInicio : fechaInicio // ignore: cast_nullable_to_non_nullable
as DateTime?,ultimoLunes: freezed == ultimoLunes ? _self.ultimoLunes : ultimoLunes // ignore: cast_nullable_to_non_nullable
as DateTime?,errorNombre: freezed == errorNombre ? _self.errorNombre : errorNombre // ignore: cast_nullable_to_non_nullable
as ErrorNombre?,falloGuardar: null == falloGuardar ? _self.falloGuardar : falloGuardar // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
