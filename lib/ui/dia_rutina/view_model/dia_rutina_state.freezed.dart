// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'dia_rutina_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$DiaRutinaState {

 DiaRutinaStatus get status; TipoRutina get tipo; int get semana; int get diaSemana; String get nombre; List<EjercicioPlanificado> get ejercicios; UnidadPeso get unidadPeso;/// Si hay cambios sin guardar (para "¿Descartar los cambios?").
 bool get hayCambios; ErrorNombre? get errorNombre; bool get falloGuardar;
/// Create a copy of DiaRutinaState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DiaRutinaStateCopyWith<DiaRutinaState> get copyWith => _$DiaRutinaStateCopyWithImpl<DiaRutinaState>(this as DiaRutinaState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as DiaRutinaState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DiaRutinaState&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.tipo, _this.tipo) || other.tipo == _this.tipo)&&(identical(other.semana, _this.semana) || other.semana == _this.semana)&&(identical(other.diaSemana, _this.diaSemana) || other.diaSemana == _this.diaSemana)&&(identical(other.nombre, _this.nombre) || other.nombre == _this.nombre)&&const DeepCollectionEquality().equals(other.ejercicios, _this.ejercicios)&&(identical(other.unidadPeso, _this.unidadPeso) || other.unidadPeso == _this.unidadPeso)&&(identical(other.hayCambios, _this.hayCambios) || other.hayCambios == _this.hayCambios)&&(identical(other.errorNombre, _this.errorNombre) || other.errorNombre == _this.errorNombre)&&(identical(other.falloGuardar, _this.falloGuardar) || other.falloGuardar == _this.falloGuardar));
}


@override
int get hashCode {
  final _this = this as DiaRutinaState;
  return Object.hash(runtimeType,_this.status,_this.tipo,_this.semana,_this.diaSemana,_this.nombre,const DeepCollectionEquality().hash(_this.ejercicios),_this.unidadPeso,_this.hayCambios,_this.errorNombre,_this.falloGuardar);
}

@override
String toString() {
  final _this = this as DiaRutinaState;
  return 'DiaRutinaState(status: ${_this.status}, tipo: ${_this.tipo}, semana: ${_this.semana}, diaSemana: ${_this.diaSemana}, nombre: ${_this.nombre}, ejercicios: ${_this.ejercicios}, unidadPeso: ${_this.unidadPeso}, hayCambios: ${_this.hayCambios}, errorNombre: ${_this.errorNombre}, falloGuardar: ${_this.falloGuardar})';
}


}

/// @nodoc
abstract mixin class $DiaRutinaStateCopyWith<$Res>  {
  factory $DiaRutinaStateCopyWith(DiaRutinaState value, $Res Function(DiaRutinaState) _then) = _$DiaRutinaStateCopyWithImpl;
@useResult
$Res call({
 DiaRutinaStatus status, TipoRutina tipo, int semana, int diaSemana, String nombre, List<EjercicioPlanificado> ejercicios, UnidadPeso unidadPeso, bool hayCambios, ErrorNombre? errorNombre, bool falloGuardar
});




}
/// @nodoc
class _$DiaRutinaStateCopyWithImpl<$Res>
    implements $DiaRutinaStateCopyWith<$Res> {
  _$DiaRutinaStateCopyWithImpl(this._self, this._then);

  final DiaRutinaState _self;
  final $Res Function(DiaRutinaState) _then;

/// Create a copy of DiaRutinaState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? tipo = null,Object? semana = null,Object? diaSemana = null,Object? nombre = null,Object? ejercicios = null,Object? unidadPeso = null,Object? hayCambios = null,Object? errorNombre = freezed,Object? falloGuardar = null,}) {
  return _then(DiaRutinaState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as DiaRutinaStatus,tipo: null == tipo ? _self.tipo : tipo // ignore: cast_nullable_to_non_nullable
as TipoRutina,semana: null == semana ? _self.semana : semana // ignore: cast_nullable_to_non_nullable
as int,diaSemana: null == diaSemana ? _self.diaSemana : diaSemana // ignore: cast_nullable_to_non_nullable
as int,nombre: null == nombre ? _self.nombre : nombre // ignore: cast_nullable_to_non_nullable
as String,ejercicios: null == ejercicios ? _self.ejercicios : ejercicios // ignore: cast_nullable_to_non_nullable
as List<EjercicioPlanificado>,unidadPeso: null == unidadPeso ? _self.unidadPeso : unidadPeso // ignore: cast_nullable_to_non_nullable
as UnidadPeso,hayCambios: null == hayCambios ? _self.hayCambios : hayCambios // ignore: cast_nullable_to_non_nullable
as bool,errorNombre: freezed == errorNombre ? _self.errorNombre : errorNombre // ignore: cast_nullable_to_non_nullable
as ErrorNombre?,falloGuardar: null == falloGuardar ? _self.falloGuardar : falloGuardar // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [DiaRutinaState].
extension DiaRutinaStatePatterns on DiaRutinaState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DiaRutinaState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DiaRutinaState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DiaRutinaState value)  $default,){
final _that = this;
switch (_that) {
case _DiaRutinaState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DiaRutinaState value)?  $default,){
final _that = this;
switch (_that) {
case _DiaRutinaState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( DiaRutinaStatus status,  TipoRutina tipo,  int semana,  int diaSemana,  String nombre,  List<EjercicioPlanificado> ejercicios,  UnidadPeso unidadPeso,  bool hayCambios,  ErrorNombre? errorNombre,  bool falloGuardar)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DiaRutinaState() when $default != null:
return $default(_that.status,_that.tipo,_that.semana,_that.diaSemana,_that.nombre,_that.ejercicios,_that.unidadPeso,_that.hayCambios,_that.errorNombre,_that.falloGuardar);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( DiaRutinaStatus status,  TipoRutina tipo,  int semana,  int diaSemana,  String nombre,  List<EjercicioPlanificado> ejercicios,  UnidadPeso unidadPeso,  bool hayCambios,  ErrorNombre? errorNombre,  bool falloGuardar)  $default,) {final _that = this;
switch (_that) {
case _DiaRutinaState():
return $default(_that.status,_that.tipo,_that.semana,_that.diaSemana,_that.nombre,_that.ejercicios,_that.unidadPeso,_that.hayCambios,_that.errorNombre,_that.falloGuardar);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( DiaRutinaStatus status,  TipoRutina tipo,  int semana,  int diaSemana,  String nombre,  List<EjercicioPlanificado> ejercicios,  UnidadPeso unidadPeso,  bool hayCambios,  ErrorNombre? errorNombre,  bool falloGuardar)?  $default,) {final _that = this;
switch (_that) {
case _DiaRutinaState() when $default != null:
return $default(_that.status,_that.tipo,_that.semana,_that.diaSemana,_that.nombre,_that.ejercicios,_that.unidadPeso,_that.hayCambios,_that.errorNombre,_that.falloGuardar);case _:
  return null;

}
}

}

/// @nodoc


class _DiaRutinaState extends DiaRutinaState {
  const _DiaRutinaState({this.status = DiaRutinaStatus.cargando, this.tipo = TipoRutina.semanal, this.semana = 1, this.diaSemana = DateTime.monday, this.nombre = '',  List<EjercicioPlanificado> ejercicios = const <EjercicioPlanificado>[], this.unidadPeso = UnidadPeso.kg, this.hayCambios = false, this.errorNombre, this.falloGuardar = false}): _ejercicios = ejercicios,super._();
  

@override@JsonKey() final  DiaRutinaStatus status;
@override@JsonKey() final  TipoRutina tipo;
@override@JsonKey() final  int semana;
@override@JsonKey() final  int diaSemana;
@override@JsonKey() final  String nombre;
 final  List<EjercicioPlanificado> _ejercicios;
@override@JsonKey() List<EjercicioPlanificado> get ejercicios {
  if (_ejercicios is EqualUnmodifiableListView) return _ejercicios;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_ejercicios);
}

@override@JsonKey() final  UnidadPeso unidadPeso;
/// Si hay cambios sin guardar (para "¿Descartar los cambios?").
@override@JsonKey() final  bool hayCambios;
@override final  ErrorNombre? errorNombre;
@override@JsonKey() final  bool falloGuardar;

/// Create a copy of DiaRutinaState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DiaRutinaStateCopyWith<_DiaRutinaState> get copyWith => __$DiaRutinaStateCopyWithImpl<_DiaRutinaState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DiaRutinaState&&(identical(other.status, status) || other.status == status)&&(identical(other.tipo, tipo) || other.tipo == tipo)&&(identical(other.semana, semana) || other.semana == semana)&&(identical(other.diaSemana, diaSemana) || other.diaSemana == diaSemana)&&(identical(other.nombre, nombre) || other.nombre == nombre)&&const DeepCollectionEquality().equals(other.ejercicios, _ejercicios)&&(identical(other.unidadPeso, unidadPeso) || other.unidadPeso == unidadPeso)&&(identical(other.hayCambios, hayCambios) || other.hayCambios == hayCambios)&&(identical(other.errorNombre, errorNombre) || other.errorNombre == errorNombre)&&(identical(other.falloGuardar, falloGuardar) || other.falloGuardar == falloGuardar));
}


@override
int get hashCode {
    return Object.hash(runtimeType,status,tipo,semana,diaSemana,nombre,const DeepCollectionEquality().hash(_ejercicios),unidadPeso,hayCambios,errorNombre,falloGuardar);
}

@override
String toString() {
    return 'DiaRutinaState(status: $status, tipo: $tipo, semana: $semana, diaSemana: $diaSemana, nombre: $nombre, ejercicios: $ejercicios, unidadPeso: $unidadPeso, hayCambios: $hayCambios, errorNombre: $errorNombre, falloGuardar: $falloGuardar)';
}


}

/// @nodoc
abstract mixin class _$DiaRutinaStateCopyWith<$Res> implements $DiaRutinaStateCopyWith<$Res> {
  factory _$DiaRutinaStateCopyWith(_DiaRutinaState value, $Res Function(_DiaRutinaState) _then) = __$DiaRutinaStateCopyWithImpl;
@override @useResult
$Res call({
 DiaRutinaStatus status, TipoRutina tipo, int semana, int diaSemana, String nombre, List<EjercicioPlanificado> ejercicios, UnidadPeso unidadPeso, bool hayCambios, ErrorNombre? errorNombre, bool falloGuardar
});




}
/// @nodoc
class __$DiaRutinaStateCopyWithImpl<$Res>
    implements _$DiaRutinaStateCopyWith<$Res> {
  __$DiaRutinaStateCopyWithImpl(this._self, this._then);

  final _DiaRutinaState _self;
  final $Res Function(_DiaRutinaState) _then;

/// Create a copy of DiaRutinaState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? tipo = null,Object? semana = null,Object? diaSemana = null,Object? nombre = null,Object? ejercicios = null,Object? unidadPeso = null,Object? hayCambios = null,Object? errorNombre = freezed,Object? falloGuardar = null,}) {
  return _then(_DiaRutinaState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as DiaRutinaStatus,tipo: null == tipo ? _self.tipo : tipo // ignore: cast_nullable_to_non_nullable
as TipoRutina,semana: null == semana ? _self.semana : semana // ignore: cast_nullable_to_non_nullable
as int,diaSemana: null == diaSemana ? _self.diaSemana : diaSemana // ignore: cast_nullable_to_non_nullable
as int,nombre: null == nombre ? _self.nombre : nombre // ignore: cast_nullable_to_non_nullable
as String,ejercicios: null == ejercicios ? _self._ejercicios : ejercicios // ignore: cast_nullable_to_non_nullable
as List<EjercicioPlanificado>,unidadPeso: null == unidadPeso ? _self.unidadPeso : unidadPeso // ignore: cast_nullable_to_non_nullable
as UnidadPeso,hayCambios: null == hayCambios ? _self.hayCambios : hayCambios // ignore: cast_nullable_to_non_nullable
as bool,errorNombre: freezed == errorNombre ? _self.errorNombre : errorNombre // ignore: cast_nullable_to_non_nullable
as ErrorNombre?,falloGuardar: null == falloGuardar ? _self.falloGuardar : falloGuardar // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
