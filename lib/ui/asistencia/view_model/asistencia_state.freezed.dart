// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'asistencia_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$DiaCalendario {

 DateTime get dia; EstadoDia get estado;
/// Create a copy of DiaCalendario
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DiaCalendarioCopyWith<DiaCalendario> get copyWith => _$DiaCalendarioCopyWithImpl<DiaCalendario>(this as DiaCalendario, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as DiaCalendario;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DiaCalendario&&(identical(other.dia, _this.dia) || other.dia == _this.dia)&&(identical(other.estado, _this.estado) || other.estado == _this.estado));
}


@override
int get hashCode {
  final _this = this as DiaCalendario;
  return Object.hash(runtimeType,_this.dia,_this.estado);
}

@override
String toString() {
  final _this = this as DiaCalendario;
  return 'DiaCalendario(dia: ${_this.dia}, estado: ${_this.estado})';
}


}

/// @nodoc
abstract mixin class $DiaCalendarioCopyWith<$Res>  {
  factory $DiaCalendarioCopyWith(DiaCalendario value, $Res Function(DiaCalendario) _then) = _$DiaCalendarioCopyWithImpl;
@useResult
$Res call({
 DateTime dia, EstadoDia estado
});




}
/// @nodoc
class _$DiaCalendarioCopyWithImpl<$Res>
    implements $DiaCalendarioCopyWith<$Res> {
  _$DiaCalendarioCopyWithImpl(this._self, this._then);

  final DiaCalendario _self;
  final $Res Function(DiaCalendario) _then;

/// Create a copy of DiaCalendario
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? dia = null,Object? estado = null,}) {
  return _then(DiaCalendario(
dia: null == dia ? _self.dia : dia // ignore: cast_nullable_to_non_nullable
as DateTime,estado: null == estado ? _self.estado : estado // ignore: cast_nullable_to_non_nullable
as EstadoDia,
  ));
}

}


/// Adds pattern-matching-related methods to [DiaCalendario].
extension DiaCalendarioPatterns on DiaCalendario {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DiaCalendario value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DiaCalendario() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DiaCalendario value)  $default,){
final _that = this;
switch (_that) {
case _DiaCalendario():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DiaCalendario value)?  $default,){
final _that = this;
switch (_that) {
case _DiaCalendario() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( DateTime dia,  EstadoDia estado)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DiaCalendario() when $default != null:
return $default(_that.dia,_that.estado);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( DateTime dia,  EstadoDia estado)  $default,) {final _that = this;
switch (_that) {
case _DiaCalendario():
return $default(_that.dia,_that.estado);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( DateTime dia,  EstadoDia estado)?  $default,) {final _that = this;
switch (_that) {
case _DiaCalendario() when $default != null:
return $default(_that.dia,_that.estado);case _:
  return null;

}
}

}

/// @nodoc


class _DiaCalendario implements DiaCalendario {
  const _DiaCalendario({required this.dia, required this.estado});
  

@override final  DateTime dia;
@override final  EstadoDia estado;

/// Create a copy of DiaCalendario
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DiaCalendarioCopyWith<_DiaCalendario> get copyWith => __$DiaCalendarioCopyWithImpl<_DiaCalendario>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DiaCalendario&&(identical(other.dia, dia) || other.dia == dia)&&(identical(other.estado, estado) || other.estado == estado));
}


@override
int get hashCode {
    return Object.hash(runtimeType,dia,estado);
}

@override
String toString() {
    return 'DiaCalendario(dia: $dia, estado: $estado)';
}


}

/// @nodoc
abstract mixin class _$DiaCalendarioCopyWith<$Res> implements $DiaCalendarioCopyWith<$Res> {
  factory _$DiaCalendarioCopyWith(_DiaCalendario value, $Res Function(_DiaCalendario) _then) = __$DiaCalendarioCopyWithImpl;
@override @useResult
$Res call({
 DateTime dia, EstadoDia estado
});




}
/// @nodoc
class __$DiaCalendarioCopyWithImpl<$Res>
    implements _$DiaCalendarioCopyWith<$Res> {
  __$DiaCalendarioCopyWithImpl(this._self, this._then);

  final _DiaCalendario _self;
  final $Res Function(_DiaCalendario) _then;

/// Create a copy of DiaCalendario
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? dia = null,Object? estado = null,}) {
  return _then(_DiaCalendario(
dia: null == dia ? _self.dia : dia // ignore: cast_nullable_to_non_nullable
as DateTime,estado: null == estado ? _self.estado : estado // ignore: cast_nullable_to_non_nullable
as EstadoDia,
  ));
}


}

/// @nodoc
mixin _$AsistenciaState {

 AsistenciaStatus get status;/// Hoy, según el reloj, en la última carga.
 DateTime? get hoy;/// Día 1 del mes mostrado.
 DateTime? get mes;/// Semanas del mes (lunes a domingo), con `null` fuera del mes (RF-3).
 List<List<DiaCalendario?>> get semanas;/// Adherencia, faltas y extras del mes mostrado (RF-7, RF-9).
 ResumenMes get resumenMes;/// Adherencia de las últimas 4 semanas, fija al cambiar de mes (RF-8).
 Adherencia get adherencia4Semanas;/// Racha actual en semanas (RF-12).
 int get racha;/// Sin rutina y sin ningún día entrenado (RF-13).
 bool get sinDatos;/// `false` en el mes de hoy (RF-6).
 bool get puedeAvanzarMes;
/// Create a copy of AsistenciaState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AsistenciaStateCopyWith<AsistenciaState> get copyWith => _$AsistenciaStateCopyWithImpl<AsistenciaState>(this as AsistenciaState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as AsistenciaState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AsistenciaState&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.hoy, _this.hoy) || other.hoy == _this.hoy)&&(identical(other.mes, _this.mes) || other.mes == _this.mes)&&const DeepCollectionEquality().equals(other.semanas, _this.semanas)&&(identical(other.resumenMes, _this.resumenMes) || other.resumenMes == _this.resumenMes)&&(identical(other.adherencia4Semanas, _this.adherencia4Semanas) || other.adherencia4Semanas == _this.adherencia4Semanas)&&(identical(other.racha, _this.racha) || other.racha == _this.racha)&&(identical(other.sinDatos, _this.sinDatos) || other.sinDatos == _this.sinDatos)&&(identical(other.puedeAvanzarMes, _this.puedeAvanzarMes) || other.puedeAvanzarMes == _this.puedeAvanzarMes));
}


@override
int get hashCode {
  final _this = this as AsistenciaState;
  return Object.hash(runtimeType,_this.status,_this.hoy,_this.mes,const DeepCollectionEquality().hash(_this.semanas),_this.resumenMes,_this.adherencia4Semanas,_this.racha,_this.sinDatos,_this.puedeAvanzarMes);
}

@override
String toString() {
  final _this = this as AsistenciaState;
  return 'AsistenciaState(status: ${_this.status}, hoy: ${_this.hoy}, mes: ${_this.mes}, semanas: ${_this.semanas}, resumenMes: ${_this.resumenMes}, adherencia4Semanas: ${_this.adherencia4Semanas}, racha: ${_this.racha}, sinDatos: ${_this.sinDatos}, puedeAvanzarMes: ${_this.puedeAvanzarMes})';
}


}

/// @nodoc
abstract mixin class $AsistenciaStateCopyWith<$Res>  {
  factory $AsistenciaStateCopyWith(AsistenciaState value, $Res Function(AsistenciaState) _then) = _$AsistenciaStateCopyWithImpl;
@useResult
$Res call({
 AsistenciaStatus status, DateTime? hoy, DateTime? mes, List<List<DiaCalendario?>> semanas, ResumenMes resumenMes, Adherencia adherencia4Semanas, int racha, bool sinDatos, bool puedeAvanzarMes
});


$ResumenMesCopyWith<$Res> get resumenMes;$AdherenciaCopyWith<$Res> get adherencia4Semanas;

}
/// @nodoc
class _$AsistenciaStateCopyWithImpl<$Res>
    implements $AsistenciaStateCopyWith<$Res> {
  _$AsistenciaStateCopyWithImpl(this._self, this._then);

  final AsistenciaState _self;
  final $Res Function(AsistenciaState) _then;

/// Create a copy of AsistenciaState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? hoy = freezed,Object? mes = freezed,Object? semanas = null,Object? resumenMes = null,Object? adherencia4Semanas = null,Object? racha = null,Object? sinDatos = null,Object? puedeAvanzarMes = null,}) {
  return _then(AsistenciaState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as AsistenciaStatus,hoy: freezed == hoy ? _self.hoy : hoy // ignore: cast_nullable_to_non_nullable
as DateTime?,mes: freezed == mes ? _self.mes : mes // ignore: cast_nullable_to_non_nullable
as DateTime?,semanas: null == semanas ? _self.semanas : semanas // ignore: cast_nullable_to_non_nullable
as List<List<DiaCalendario?>>,resumenMes: null == resumenMes ? _self.resumenMes : resumenMes // ignore: cast_nullable_to_non_nullable
as ResumenMes,adherencia4Semanas: null == adherencia4Semanas ? _self.adherencia4Semanas : adherencia4Semanas // ignore: cast_nullable_to_non_nullable
as Adherencia,racha: null == racha ? _self.racha : racha // ignore: cast_nullable_to_non_nullable
as int,sinDatos: null == sinDatos ? _self.sinDatos : sinDatos // ignore: cast_nullable_to_non_nullable
as bool,puedeAvanzarMes: null == puedeAvanzarMes ? _self.puedeAvanzarMes : puedeAvanzarMes // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of AsistenciaState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ResumenMesCopyWith<$Res> get resumenMes {
  
  return $ResumenMesCopyWith<$Res>(_self.resumenMes, (value) {
    return _then(_self.copyWith(resumenMes: value));
  });
}/// Create a copy of AsistenciaState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AdherenciaCopyWith<$Res> get adherencia4Semanas {
  
  return $AdherenciaCopyWith<$Res>(_self.adherencia4Semanas, (value) {
    return _then(_self.copyWith(adherencia4Semanas: value));
  });
}
}


/// Adds pattern-matching-related methods to [AsistenciaState].
extension AsistenciaStatePatterns on AsistenciaState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AsistenciaState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AsistenciaState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AsistenciaState value)  $default,){
final _that = this;
switch (_that) {
case _AsistenciaState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AsistenciaState value)?  $default,){
final _that = this;
switch (_that) {
case _AsistenciaState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( AsistenciaStatus status,  DateTime? hoy,  DateTime? mes,  List<List<DiaCalendario?>> semanas,  ResumenMes resumenMes,  Adherencia adherencia4Semanas,  int racha,  bool sinDatos,  bool puedeAvanzarMes)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AsistenciaState() when $default != null:
return $default(_that.status,_that.hoy,_that.mes,_that.semanas,_that.resumenMes,_that.adherencia4Semanas,_that.racha,_that.sinDatos,_that.puedeAvanzarMes);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( AsistenciaStatus status,  DateTime? hoy,  DateTime? mes,  List<List<DiaCalendario?>> semanas,  ResumenMes resumenMes,  Adherencia adherencia4Semanas,  int racha,  bool sinDatos,  bool puedeAvanzarMes)  $default,) {final _that = this;
switch (_that) {
case _AsistenciaState():
return $default(_that.status,_that.hoy,_that.mes,_that.semanas,_that.resumenMes,_that.adherencia4Semanas,_that.racha,_that.sinDatos,_that.puedeAvanzarMes);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( AsistenciaStatus status,  DateTime? hoy,  DateTime? mes,  List<List<DiaCalendario?>> semanas,  ResumenMes resumenMes,  Adherencia adherencia4Semanas,  int racha,  bool sinDatos,  bool puedeAvanzarMes)?  $default,) {final _that = this;
switch (_that) {
case _AsistenciaState() when $default != null:
return $default(_that.status,_that.hoy,_that.mes,_that.semanas,_that.resumenMes,_that.adherencia4Semanas,_that.racha,_that.sinDatos,_that.puedeAvanzarMes);case _:
  return null;

}
}

}

/// @nodoc


class _AsistenciaState implements AsistenciaState {
  const _AsistenciaState({this.status = AsistenciaStatus.cargando, this.hoy, this.mes,  List<List<DiaCalendario?>> semanas = const [], this.resumenMes = const ResumenMes(adherencia: Adherencia(previstos: 0, entrenados: 0), faltas: 0, extras: 0), this.adherencia4Semanas = const Adherencia(previstos: 0, entrenados: 0), this.racha = 0, this.sinDatos = false, this.puedeAvanzarMes = false}): _semanas = semanas;
  

@override@JsonKey() final  AsistenciaStatus status;
/// Hoy, según el reloj, en la última carga.
@override final  DateTime? hoy;
/// Día 1 del mes mostrado.
@override final  DateTime? mes;
/// Semanas del mes (lunes a domingo), con `null` fuera del mes (RF-3).
 final  List<List<DiaCalendario?>> _semanas;
/// Semanas del mes (lunes a domingo), con `null` fuera del mes (RF-3).
@override@JsonKey() List<List<DiaCalendario?>> get semanas {
  if (_semanas is EqualUnmodifiableListView) return _semanas;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_semanas);
}

/// Adherencia, faltas y extras del mes mostrado (RF-7, RF-9).
@override@JsonKey() final  ResumenMes resumenMes;
/// Adherencia de las últimas 4 semanas, fija al cambiar de mes (RF-8).
@override@JsonKey() final  Adherencia adherencia4Semanas;
/// Racha actual en semanas (RF-12).
@override@JsonKey() final  int racha;
/// Sin rutina y sin ningún día entrenado (RF-13).
@override@JsonKey() final  bool sinDatos;
/// `false` en el mes de hoy (RF-6).
@override@JsonKey() final  bool puedeAvanzarMes;

/// Create a copy of AsistenciaState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AsistenciaStateCopyWith<_AsistenciaState> get copyWith => __$AsistenciaStateCopyWithImpl<_AsistenciaState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AsistenciaState&&(identical(other.status, status) || other.status == status)&&(identical(other.hoy, hoy) || other.hoy == hoy)&&(identical(other.mes, mes) || other.mes == mes)&&const DeepCollectionEquality().equals(other.semanas, _semanas)&&(identical(other.resumenMes, resumenMes) || other.resumenMes == resumenMes)&&(identical(other.adherencia4Semanas, adherencia4Semanas) || other.adherencia4Semanas == adherencia4Semanas)&&(identical(other.racha, racha) || other.racha == racha)&&(identical(other.sinDatos, sinDatos) || other.sinDatos == sinDatos)&&(identical(other.puedeAvanzarMes, puedeAvanzarMes) || other.puedeAvanzarMes == puedeAvanzarMes));
}


@override
int get hashCode {
    return Object.hash(runtimeType,status,hoy,mes,const DeepCollectionEquality().hash(_semanas),resumenMes,adherencia4Semanas,racha,sinDatos,puedeAvanzarMes);
}

@override
String toString() {
    return 'AsistenciaState(status: $status, hoy: $hoy, mes: $mes, semanas: $semanas, resumenMes: $resumenMes, adherencia4Semanas: $adherencia4Semanas, racha: $racha, sinDatos: $sinDatos, puedeAvanzarMes: $puedeAvanzarMes)';
}


}

/// @nodoc
abstract mixin class _$AsistenciaStateCopyWith<$Res> implements $AsistenciaStateCopyWith<$Res> {
  factory _$AsistenciaStateCopyWith(_AsistenciaState value, $Res Function(_AsistenciaState) _then) = __$AsistenciaStateCopyWithImpl;
@override @useResult
$Res call({
 AsistenciaStatus status, DateTime? hoy, DateTime? mes, List<List<DiaCalendario?>> semanas, ResumenMes resumenMes, Adherencia adherencia4Semanas, int racha, bool sinDatos, bool puedeAvanzarMes
});


@override $ResumenMesCopyWith<$Res> get resumenMes;@override $AdherenciaCopyWith<$Res> get adherencia4Semanas;

}
/// @nodoc
class __$AsistenciaStateCopyWithImpl<$Res>
    implements _$AsistenciaStateCopyWith<$Res> {
  __$AsistenciaStateCopyWithImpl(this._self, this._then);

  final _AsistenciaState _self;
  final $Res Function(_AsistenciaState) _then;

/// Create a copy of AsistenciaState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? hoy = freezed,Object? mes = freezed,Object? semanas = null,Object? resumenMes = null,Object? adherencia4Semanas = null,Object? racha = null,Object? sinDatos = null,Object? puedeAvanzarMes = null,}) {
  return _then(_AsistenciaState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as AsistenciaStatus,hoy: freezed == hoy ? _self.hoy : hoy // ignore: cast_nullable_to_non_nullable
as DateTime?,mes: freezed == mes ? _self.mes : mes // ignore: cast_nullable_to_non_nullable
as DateTime?,semanas: null == semanas ? _self._semanas : semanas // ignore: cast_nullable_to_non_nullable
as List<List<DiaCalendario?>>,resumenMes: null == resumenMes ? _self.resumenMes : resumenMes // ignore: cast_nullable_to_non_nullable
as ResumenMes,adherencia4Semanas: null == adherencia4Semanas ? _self.adherencia4Semanas : adherencia4Semanas // ignore: cast_nullable_to_non_nullable
as Adherencia,racha: null == racha ? _self.racha : racha // ignore: cast_nullable_to_non_nullable
as int,sinDatos: null == sinDatos ? _self.sinDatos : sinDatos // ignore: cast_nullable_to_non_nullable
as bool,puedeAvanzarMes: null == puedeAvanzarMes ? _self.puedeAvanzarMes : puedeAvanzarMes // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of AsistenciaState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ResumenMesCopyWith<$Res> get resumenMes {
  
  return $ResumenMesCopyWith<$Res>(_self.resumenMes, (value) {
    return _then(_self.copyWith(resumenMes: value));
  });
}/// Create a copy of AsistenciaState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AdherenciaCopyWith<$Res> get adherencia4Semanas {
  
  return $AdherenciaCopyWith<$Res>(_self.adherencia4Semanas, (value) {
    return _then(_self.copyWith(adherencia4Semanas: value));
  });
}
}

// dart format on
