// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'progreso_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ProgresoState {

 ProgresoStatus get status;/// El ejercicio mostrado (se fija al cargar).
 Ejercicio? get ejercicio;/// Hoy, según el reloj, en la última carga.
 DateTime? get hoy;/// Sesiones del ejercicio, de la más antigua a la más reciente.
 List<SesionEjercicio> get sesiones; UnidadPeso get unidad;/// Periodo de la gráfica (RF-8; por defecto, 90 días).
 PeriodoGrafica get periodo;
/// Create a copy of ProgresoState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProgresoStateCopyWith<ProgresoState> get copyWith => _$ProgresoStateCopyWithImpl<ProgresoState>(this as ProgresoState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ProgresoState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProgresoState&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.ejercicio, _this.ejercicio) || other.ejercicio == _this.ejercicio)&&(identical(other.hoy, _this.hoy) || other.hoy == _this.hoy)&&const DeepCollectionEquality().equals(other.sesiones, _this.sesiones)&&(identical(other.unidad, _this.unidad) || other.unidad == _this.unidad)&&(identical(other.periodo, _this.periodo) || other.periodo == _this.periodo));
}


@override
int get hashCode {
  final _this = this as ProgresoState;
  return Object.hash(runtimeType,_this.status,_this.ejercicio,_this.hoy,const DeepCollectionEquality().hash(_this.sesiones),_this.unidad,_this.periodo);
}

@override
String toString() {
  final _this = this as ProgresoState;
  return 'ProgresoState(status: ${_this.status}, ejercicio: ${_this.ejercicio}, hoy: ${_this.hoy}, sesiones: ${_this.sesiones}, unidad: ${_this.unidad}, periodo: ${_this.periodo})';
}


}

/// @nodoc
abstract mixin class $ProgresoStateCopyWith<$Res>  {
  factory $ProgresoStateCopyWith(ProgresoState value, $Res Function(ProgresoState) _then) = _$ProgresoStateCopyWithImpl;
@useResult
$Res call({
 ProgresoStatus status, Ejercicio? ejercicio, DateTime? hoy, List<SesionEjercicio> sesiones, UnidadPeso unidad, PeriodoGrafica periodo
});


$EjercicioCopyWith<$Res>? get ejercicio;

}
/// @nodoc
class _$ProgresoStateCopyWithImpl<$Res>
    implements $ProgresoStateCopyWith<$Res> {
  _$ProgresoStateCopyWithImpl(this._self, this._then);

  final ProgresoState _self;
  final $Res Function(ProgresoState) _then;

/// Create a copy of ProgresoState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? ejercicio = freezed,Object? hoy = freezed,Object? sesiones = null,Object? unidad = null,Object? periodo = null,}) {
  return _then(ProgresoState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ProgresoStatus,ejercicio: freezed == ejercicio ? _self.ejercicio : ejercicio // ignore: cast_nullable_to_non_nullable
as Ejercicio?,hoy: freezed == hoy ? _self.hoy : hoy // ignore: cast_nullable_to_non_nullable
as DateTime?,sesiones: null == sesiones ? _self.sesiones : sesiones // ignore: cast_nullable_to_non_nullable
as List<SesionEjercicio>,unidad: null == unidad ? _self.unidad : unidad // ignore: cast_nullable_to_non_nullable
as UnidadPeso,periodo: null == periodo ? _self.periodo : periodo // ignore: cast_nullable_to_non_nullable
as PeriodoGrafica,
  ));
}
/// Create a copy of ProgresoState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EjercicioCopyWith<$Res>? get ejercicio {
    if (_self.ejercicio == null) {
    return null;
  }

  return $EjercicioCopyWith<$Res>(_self.ejercicio!, (value) {
    return _then(_self.copyWith(ejercicio: value));
  });
}
}


/// Adds pattern-matching-related methods to [ProgresoState].
extension ProgresoStatePatterns on ProgresoState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProgresoState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProgresoState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProgresoState value)  $default,){
final _that = this;
switch (_that) {
case _ProgresoState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProgresoState value)?  $default,){
final _that = this;
switch (_that) {
case _ProgresoState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ProgresoStatus status,  Ejercicio? ejercicio,  DateTime? hoy,  List<SesionEjercicio> sesiones,  UnidadPeso unidad,  PeriodoGrafica periodo)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProgresoState() when $default != null:
return $default(_that.status,_that.ejercicio,_that.hoy,_that.sesiones,_that.unidad,_that.periodo);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ProgresoStatus status,  Ejercicio? ejercicio,  DateTime? hoy,  List<SesionEjercicio> sesiones,  UnidadPeso unidad,  PeriodoGrafica periodo)  $default,) {final _that = this;
switch (_that) {
case _ProgresoState():
return $default(_that.status,_that.ejercicio,_that.hoy,_that.sesiones,_that.unidad,_that.periodo);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ProgresoStatus status,  Ejercicio? ejercicio,  DateTime? hoy,  List<SesionEjercicio> sesiones,  UnidadPeso unidad,  PeriodoGrafica periodo)?  $default,) {final _that = this;
switch (_that) {
case _ProgresoState() when $default != null:
return $default(_that.status,_that.ejercicio,_that.hoy,_that.sesiones,_that.unidad,_that.periodo);case _:
  return null;

}
}

}

/// @nodoc


class _ProgresoState extends ProgresoState {
  const _ProgresoState({this.status = ProgresoStatus.cargando, this.ejercicio, this.hoy,  List<SesionEjercicio> sesiones = const <SesionEjercicio>[], this.unidad = UnidadPeso.kg, this.periodo = PeriodoGrafica.dias90}): _sesiones = sesiones,super._();
  

@override@JsonKey() final  ProgresoStatus status;
/// El ejercicio mostrado (se fija al cargar).
@override final  Ejercicio? ejercicio;
/// Hoy, según el reloj, en la última carga.
@override final  DateTime? hoy;
/// Sesiones del ejercicio, de la más antigua a la más reciente.
 final  List<SesionEjercicio> _sesiones;
/// Sesiones del ejercicio, de la más antigua a la más reciente.
@override@JsonKey() List<SesionEjercicio> get sesiones {
  if (_sesiones is EqualUnmodifiableListView) return _sesiones;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_sesiones);
}

@override@JsonKey() final  UnidadPeso unidad;
/// Periodo de la gráfica (RF-8; por defecto, 90 días).
@override@JsonKey() final  PeriodoGrafica periodo;

/// Create a copy of ProgresoState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProgresoStateCopyWith<_ProgresoState> get copyWith => __$ProgresoStateCopyWithImpl<_ProgresoState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProgresoState&&(identical(other.status, status) || other.status == status)&&(identical(other.ejercicio, ejercicio) || other.ejercicio == ejercicio)&&(identical(other.hoy, hoy) || other.hoy == hoy)&&const DeepCollectionEquality().equals(other.sesiones, _sesiones)&&(identical(other.unidad, unidad) || other.unidad == unidad)&&(identical(other.periodo, periodo) || other.periodo == periodo));
}


@override
int get hashCode {
    return Object.hash(runtimeType,status,ejercicio,hoy,const DeepCollectionEquality().hash(_sesiones),unidad,periodo);
}

@override
String toString() {
    return 'ProgresoState(status: $status, ejercicio: $ejercicio, hoy: $hoy, sesiones: $sesiones, unidad: $unidad, periodo: $periodo)';
}


}

/// @nodoc
abstract mixin class _$ProgresoStateCopyWith<$Res> implements $ProgresoStateCopyWith<$Res> {
  factory _$ProgresoStateCopyWith(_ProgresoState value, $Res Function(_ProgresoState) _then) = __$ProgresoStateCopyWithImpl;
@override @useResult
$Res call({
 ProgresoStatus status, Ejercicio? ejercicio, DateTime? hoy, List<SesionEjercicio> sesiones, UnidadPeso unidad, PeriodoGrafica periodo
});


@override $EjercicioCopyWith<$Res>? get ejercicio;

}
/// @nodoc
class __$ProgresoStateCopyWithImpl<$Res>
    implements _$ProgresoStateCopyWith<$Res> {
  __$ProgresoStateCopyWithImpl(this._self, this._then);

  final _ProgresoState _self;
  final $Res Function(_ProgresoState) _then;

/// Create a copy of ProgresoState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? ejercicio = freezed,Object? hoy = freezed,Object? sesiones = null,Object? unidad = null,Object? periodo = null,}) {
  return _then(_ProgresoState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ProgresoStatus,ejercicio: freezed == ejercicio ? _self.ejercicio : ejercicio // ignore: cast_nullable_to_non_nullable
as Ejercicio?,hoy: freezed == hoy ? _self.hoy : hoy // ignore: cast_nullable_to_non_nullable
as DateTime?,sesiones: null == sesiones ? _self._sesiones : sesiones // ignore: cast_nullable_to_non_nullable
as List<SesionEjercicio>,unidad: null == unidad ? _self.unidad : unidad // ignore: cast_nullable_to_non_nullable
as UnidadPeso,periodo: null == periodo ? _self.periodo : periodo // ignore: cast_nullable_to_non_nullable
as PeriodoGrafica,
  ));
}

/// Create a copy of ProgresoState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EjercicioCopyWith<$Res>? get ejercicio {
    if (_self.ejercicio == null) {
    return null;
  }

  return $EjercicioCopyWith<$Res>(_self.ejercicio!, (value) {
    return _then(_self.copyWith(ejercicio: value));
  });
}
}

// dart format on
