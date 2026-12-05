// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'rutina.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$EjercicioPlanificado {

 Ejercicio get ejercicio; int get series; int get repsObjetivo;/// Peso objetivo guardado en kg; `null` si no tiene.
 double? get pesoObjetivoKg;
/// Create a copy of EjercicioPlanificado
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EjercicioPlanificadoCopyWith<EjercicioPlanificado> get copyWith => _$EjercicioPlanificadoCopyWithImpl<EjercicioPlanificado>(this as EjercicioPlanificado, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as EjercicioPlanificado;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EjercicioPlanificado&&(identical(other.ejercicio, _this.ejercicio) || other.ejercicio == _this.ejercicio)&&(identical(other.series, _this.series) || other.series == _this.series)&&(identical(other.repsObjetivo, _this.repsObjetivo) || other.repsObjetivo == _this.repsObjetivo)&&(identical(other.pesoObjetivoKg, _this.pesoObjetivoKg) || other.pesoObjetivoKg == _this.pesoObjetivoKg));
}


@override
int get hashCode {
  final _this = this as EjercicioPlanificado;
  return Object.hash(runtimeType,_this.ejercicio,_this.series,_this.repsObjetivo,_this.pesoObjetivoKg);
}

@override
String toString() {
  final _this = this as EjercicioPlanificado;
  return 'EjercicioPlanificado(ejercicio: ${_this.ejercicio}, series: ${_this.series}, repsObjetivo: ${_this.repsObjetivo}, pesoObjetivoKg: ${_this.pesoObjetivoKg})';
}


}

/// @nodoc
abstract mixin class $EjercicioPlanificadoCopyWith<$Res>  {
  factory $EjercicioPlanificadoCopyWith(EjercicioPlanificado value, $Res Function(EjercicioPlanificado) _then) = _$EjercicioPlanificadoCopyWithImpl;
@useResult
$Res call({
 Ejercicio ejercicio, int series, int repsObjetivo, double? pesoObjetivoKg
});


$EjercicioCopyWith<$Res> get ejercicio;

}
/// @nodoc
class _$EjercicioPlanificadoCopyWithImpl<$Res>
    implements $EjercicioPlanificadoCopyWith<$Res> {
  _$EjercicioPlanificadoCopyWithImpl(this._self, this._then);

  final EjercicioPlanificado _self;
  final $Res Function(EjercicioPlanificado) _then;

/// Create a copy of EjercicioPlanificado
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? ejercicio = null,Object? series = null,Object? repsObjetivo = null,Object? pesoObjetivoKg = freezed,}) {
  return _then(EjercicioPlanificado(
ejercicio: null == ejercicio ? _self.ejercicio : ejercicio // ignore: cast_nullable_to_non_nullable
as Ejercicio,series: null == series ? _self.series : series // ignore: cast_nullable_to_non_nullable
as int,repsObjetivo: null == repsObjetivo ? _self.repsObjetivo : repsObjetivo // ignore: cast_nullable_to_non_nullable
as int,pesoObjetivoKg: freezed == pesoObjetivoKg ? _self.pesoObjetivoKg : pesoObjetivoKg // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}
/// Create a copy of EjercicioPlanificado
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EjercicioCopyWith<$Res> get ejercicio {
  
  return $EjercicioCopyWith<$Res>(_self.ejercicio, (value) {
    return _then(_self.copyWith(ejercicio: value));
  });
}
}


/// Adds pattern-matching-related methods to [EjercicioPlanificado].
extension EjercicioPlanificadoPatterns on EjercicioPlanificado {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EjercicioPlanificado value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EjercicioPlanificado() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EjercicioPlanificado value)  $default,){
final _that = this;
switch (_that) {
case _EjercicioPlanificado():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EjercicioPlanificado value)?  $default,){
final _that = this;
switch (_that) {
case _EjercicioPlanificado() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Ejercicio ejercicio,  int series,  int repsObjetivo,  double? pesoObjetivoKg)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EjercicioPlanificado() when $default != null:
return $default(_that.ejercicio,_that.series,_that.repsObjetivo,_that.pesoObjetivoKg);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Ejercicio ejercicio,  int series,  int repsObjetivo,  double? pesoObjetivoKg)  $default,) {final _that = this;
switch (_that) {
case _EjercicioPlanificado():
return $default(_that.ejercicio,_that.series,_that.repsObjetivo,_that.pesoObjetivoKg);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Ejercicio ejercicio,  int series,  int repsObjetivo,  double? pesoObjetivoKg)?  $default,) {final _that = this;
switch (_that) {
case _EjercicioPlanificado() when $default != null:
return $default(_that.ejercicio,_that.series,_that.repsObjetivo,_that.pesoObjetivoKg);case _:
  return null;

}
}

}

/// @nodoc


class _EjercicioPlanificado implements EjercicioPlanificado {
  const _EjercicioPlanificado({required this.ejercicio, required this.series, required this.repsObjetivo, this.pesoObjetivoKg});
  

@override final  Ejercicio ejercicio;
@override final  int series;
@override final  int repsObjetivo;
/// Peso objetivo guardado en kg; `null` si no tiene.
@override final  double? pesoObjetivoKg;

/// Create a copy of EjercicioPlanificado
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EjercicioPlanificadoCopyWith<_EjercicioPlanificado> get copyWith => __$EjercicioPlanificadoCopyWithImpl<_EjercicioPlanificado>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _EjercicioPlanificado&&(identical(other.ejercicio, ejercicio) || other.ejercicio == ejercicio)&&(identical(other.series, series) || other.series == series)&&(identical(other.repsObjetivo, repsObjetivo) || other.repsObjetivo == repsObjetivo)&&(identical(other.pesoObjetivoKg, pesoObjetivoKg) || other.pesoObjetivoKg == pesoObjetivoKg));
}


@override
int get hashCode {
    return Object.hash(runtimeType,ejercicio,series,repsObjetivo,pesoObjetivoKg);
}

@override
String toString() {
    return 'EjercicioPlanificado(ejercicio: $ejercicio, series: $series, repsObjetivo: $repsObjetivo, pesoObjetivoKg: $pesoObjetivoKg)';
}


}

/// @nodoc
abstract mixin class _$EjercicioPlanificadoCopyWith<$Res> implements $EjercicioPlanificadoCopyWith<$Res> {
  factory _$EjercicioPlanificadoCopyWith(_EjercicioPlanificado value, $Res Function(_EjercicioPlanificado) _then) = __$EjercicioPlanificadoCopyWithImpl;
@override @useResult
$Res call({
 Ejercicio ejercicio, int series, int repsObjetivo, double? pesoObjetivoKg
});


@override $EjercicioCopyWith<$Res> get ejercicio;

}
/// @nodoc
class __$EjercicioPlanificadoCopyWithImpl<$Res>
    implements _$EjercicioPlanificadoCopyWith<$Res> {
  __$EjercicioPlanificadoCopyWithImpl(this._self, this._then);

  final _EjercicioPlanificado _self;
  final $Res Function(_EjercicioPlanificado) _then;

/// Create a copy of EjercicioPlanificado
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? ejercicio = null,Object? series = null,Object? repsObjetivo = null,Object? pesoObjetivoKg = freezed,}) {
  return _then(_EjercicioPlanificado(
ejercicio: null == ejercicio ? _self.ejercicio : ejercicio // ignore: cast_nullable_to_non_nullable
as Ejercicio,series: null == series ? _self.series : series // ignore: cast_nullable_to_non_nullable
as int,repsObjetivo: null == repsObjetivo ? _self.repsObjetivo : repsObjetivo // ignore: cast_nullable_to_non_nullable
as int,pesoObjetivoKg: freezed == pesoObjetivoKg ? _self.pesoObjetivoKg : pesoObjetivoKg // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}

/// Create a copy of EjercicioPlanificado
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EjercicioCopyWith<$Res> get ejercicio {
  
  return $EjercicioCopyWith<$Res>(_self.ejercicio, (value) {
    return _then(_self.copyWith(ejercicio: value));
  });
}
}

/// @nodoc
mixin _$DiaRutina {

/// `null` si el día aún no está guardado.
 int? get id;/// Semana del ciclo (1 a 4).
 int get semana;/// Día de la semana: 1 = lunes … 7 = domingo.
 int get diaSemana; String? get nombre; List<EjercicioPlanificado> get ejercicios;
/// Create a copy of DiaRutina
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DiaRutinaCopyWith<DiaRutina> get copyWith => _$DiaRutinaCopyWithImpl<DiaRutina>(this as DiaRutina, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as DiaRutina;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DiaRutina&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.semana, _this.semana) || other.semana == _this.semana)&&(identical(other.diaSemana, _this.diaSemana) || other.diaSemana == _this.diaSemana)&&(identical(other.nombre, _this.nombre) || other.nombre == _this.nombre)&&const DeepCollectionEquality().equals(other.ejercicios, _this.ejercicios));
}


@override
int get hashCode {
  final _this = this as DiaRutina;
  return Object.hash(runtimeType,_this.id,_this.semana,_this.diaSemana,_this.nombre,const DeepCollectionEquality().hash(_this.ejercicios));
}

@override
String toString() {
  final _this = this as DiaRutina;
  return 'DiaRutina(id: ${_this.id}, semana: ${_this.semana}, diaSemana: ${_this.diaSemana}, nombre: ${_this.nombre}, ejercicios: ${_this.ejercicios})';
}


}

/// @nodoc
abstract mixin class $DiaRutinaCopyWith<$Res>  {
  factory $DiaRutinaCopyWith(DiaRutina value, $Res Function(DiaRutina) _then) = _$DiaRutinaCopyWithImpl;
@useResult
$Res call({
 int? id, int semana, int diaSemana, String? nombre, List<EjercicioPlanificado> ejercicios
});




}
/// @nodoc
class _$DiaRutinaCopyWithImpl<$Res>
    implements $DiaRutinaCopyWith<$Res> {
  _$DiaRutinaCopyWithImpl(this._self, this._then);

  final DiaRutina _self;
  final $Res Function(DiaRutina) _then;

/// Create a copy of DiaRutina
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? semana = null,Object? diaSemana = null,Object? nombre = freezed,Object? ejercicios = null,}) {
  return _then(DiaRutina(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,semana: null == semana ? _self.semana : semana // ignore: cast_nullable_to_non_nullable
as int,diaSemana: null == diaSemana ? _self.diaSemana : diaSemana // ignore: cast_nullable_to_non_nullable
as int,nombre: freezed == nombre ? _self.nombre : nombre // ignore: cast_nullable_to_non_nullable
as String?,ejercicios: null == ejercicios ? _self.ejercicios : ejercicios // ignore: cast_nullable_to_non_nullable
as List<EjercicioPlanificado>,
  ));
}

}


/// Adds pattern-matching-related methods to [DiaRutina].
extension DiaRutinaPatterns on DiaRutina {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DiaRutina value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DiaRutina() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DiaRutina value)  $default,){
final _that = this;
switch (_that) {
case _DiaRutina():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DiaRutina value)?  $default,){
final _that = this;
switch (_that) {
case _DiaRutina() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? id,  int semana,  int diaSemana,  String? nombre,  List<EjercicioPlanificado> ejercicios)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DiaRutina() when $default != null:
return $default(_that.id,_that.semana,_that.diaSemana,_that.nombre,_that.ejercicios);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? id,  int semana,  int diaSemana,  String? nombre,  List<EjercicioPlanificado> ejercicios)  $default,) {final _that = this;
switch (_that) {
case _DiaRutina():
return $default(_that.id,_that.semana,_that.diaSemana,_that.nombre,_that.ejercicios);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? id,  int semana,  int diaSemana,  String? nombre,  List<EjercicioPlanificado> ejercicios)?  $default,) {final _that = this;
switch (_that) {
case _DiaRutina() when $default != null:
return $default(_that.id,_that.semana,_that.diaSemana,_that.nombre,_that.ejercicios);case _:
  return null;

}
}

}

/// @nodoc


class _DiaRutina extends DiaRutina {
  const _DiaRutina({this.id, required this.semana, required this.diaSemana, this.nombre,  List<EjercicioPlanificado> ejercicios = const <EjercicioPlanificado>[]}): _ejercicios = ejercicios,super._();
  

/// `null` si el día aún no está guardado.
@override final  int? id;
/// Semana del ciclo (1 a 4).
@override final  int semana;
/// Día de la semana: 1 = lunes … 7 = domingo.
@override final  int diaSemana;
@override final  String? nombre;
 final  List<EjercicioPlanificado> _ejercicios;
@override@JsonKey() List<EjercicioPlanificado> get ejercicios {
  if (_ejercicios is EqualUnmodifiableListView) return _ejercicios;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_ejercicios);
}


/// Create a copy of DiaRutina
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DiaRutinaCopyWith<_DiaRutina> get copyWith => __$DiaRutinaCopyWithImpl<_DiaRutina>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DiaRutina&&(identical(other.id, id) || other.id == id)&&(identical(other.semana, semana) || other.semana == semana)&&(identical(other.diaSemana, diaSemana) || other.diaSemana == diaSemana)&&(identical(other.nombre, nombre) || other.nombre == nombre)&&const DeepCollectionEquality().equals(other.ejercicios, _ejercicios));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,semana,diaSemana,nombre,const DeepCollectionEquality().hash(_ejercicios));
}

@override
String toString() {
    return 'DiaRutina(id: $id, semana: $semana, diaSemana: $diaSemana, nombre: $nombre, ejercicios: $ejercicios)';
}


}

/// @nodoc
abstract mixin class _$DiaRutinaCopyWith<$Res> implements $DiaRutinaCopyWith<$Res> {
  factory _$DiaRutinaCopyWith(_DiaRutina value, $Res Function(_DiaRutina) _then) = __$DiaRutinaCopyWithImpl;
@override @useResult
$Res call({
 int? id, int semana, int diaSemana, String? nombre, List<EjercicioPlanificado> ejercicios
});




}
/// @nodoc
class __$DiaRutinaCopyWithImpl<$Res>
    implements _$DiaRutinaCopyWith<$Res> {
  __$DiaRutinaCopyWithImpl(this._self, this._then);

  final _DiaRutina _self;
  final $Res Function(_DiaRutina) _then;

/// Create a copy of DiaRutina
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? semana = null,Object? diaSemana = null,Object? nombre = freezed,Object? ejercicios = null,}) {
  return _then(_DiaRutina(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,semana: null == semana ? _self.semana : semana // ignore: cast_nullable_to_non_nullable
as int,diaSemana: null == diaSemana ? _self.diaSemana : diaSemana // ignore: cast_nullable_to_non_nullable
as int,nombre: freezed == nombre ? _self.nombre : nombre // ignore: cast_nullable_to_non_nullable
as String?,ejercicios: null == ejercicios ? _self._ejercicios : ejercicios // ignore: cast_nullable_to_non_nullable
as List<EjercicioPlanificado>,
  ));
}


}

/// @nodoc
mixin _$Rutina {

 int get id; String get nombre; TipoRutina get tipo;/// Lunes en que empieza la semana 1 del ciclo (fecha local sin hora).
 DateTime get fechaInicio;/// Días de entrenamiento.
 List<DiaRutina> get dias;
/// Create a copy of Rutina
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RutinaCopyWith<Rutina> get copyWith => _$RutinaCopyWithImpl<Rutina>(this as Rutina, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Rutina;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Rutina&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.nombre, _this.nombre) || other.nombre == _this.nombre)&&(identical(other.tipo, _this.tipo) || other.tipo == _this.tipo)&&(identical(other.fechaInicio, _this.fechaInicio) || other.fechaInicio == _this.fechaInicio)&&const DeepCollectionEquality().equals(other.dias, _this.dias));
}


@override
int get hashCode {
  final _this = this as Rutina;
  return Object.hash(runtimeType,_this.id,_this.nombre,_this.tipo,_this.fechaInicio,const DeepCollectionEquality().hash(_this.dias));
}

@override
String toString() {
  final _this = this as Rutina;
  return 'Rutina(id: ${_this.id}, nombre: ${_this.nombre}, tipo: ${_this.tipo}, fechaInicio: ${_this.fechaInicio}, dias: ${_this.dias})';
}


}

/// @nodoc
abstract mixin class $RutinaCopyWith<$Res>  {
  factory $RutinaCopyWith(Rutina value, $Res Function(Rutina) _then) = _$RutinaCopyWithImpl;
@useResult
$Res call({
 int id, String nombre, TipoRutina tipo, DateTime fechaInicio, List<DiaRutina> dias
});




}
/// @nodoc
class _$RutinaCopyWithImpl<$Res>
    implements $RutinaCopyWith<$Res> {
  _$RutinaCopyWithImpl(this._self, this._then);

  final Rutina _self;
  final $Res Function(Rutina) _then;

/// Create a copy of Rutina
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? nombre = null,Object? tipo = null,Object? fechaInicio = null,Object? dias = null,}) {
  return _then(Rutina(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,nombre: null == nombre ? _self.nombre : nombre // ignore: cast_nullable_to_non_nullable
as String,tipo: null == tipo ? _self.tipo : tipo // ignore: cast_nullable_to_non_nullable
as TipoRutina,fechaInicio: null == fechaInicio ? _self.fechaInicio : fechaInicio // ignore: cast_nullable_to_non_nullable
as DateTime,dias: null == dias ? _self.dias : dias // ignore: cast_nullable_to_non_nullable
as List<DiaRutina>,
  ));
}

}


/// Adds pattern-matching-related methods to [Rutina].
extension RutinaPatterns on Rutina {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Rutina value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Rutina() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Rutina value)  $default,){
final _that = this;
switch (_that) {
case _Rutina():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Rutina value)?  $default,){
final _that = this;
switch (_that) {
case _Rutina() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String nombre,  TipoRutina tipo,  DateTime fechaInicio,  List<DiaRutina> dias)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Rutina() when $default != null:
return $default(_that.id,_that.nombre,_that.tipo,_that.fechaInicio,_that.dias);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String nombre,  TipoRutina tipo,  DateTime fechaInicio,  List<DiaRutina> dias)  $default,) {final _that = this;
switch (_that) {
case _Rutina():
return $default(_that.id,_that.nombre,_that.tipo,_that.fechaInicio,_that.dias);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String nombre,  TipoRutina tipo,  DateTime fechaInicio,  List<DiaRutina> dias)?  $default,) {final _that = this;
switch (_that) {
case _Rutina() when $default != null:
return $default(_that.id,_that.nombre,_that.tipo,_that.fechaInicio,_that.dias);case _:
  return null;

}
}

}

/// @nodoc


class _Rutina extends Rutina {
  const _Rutina({required this.id, required this.nombre, required this.tipo, required this.fechaInicio,  List<DiaRutina> dias = const <DiaRutina>[]}): _dias = dias,super._();
  

@override final  int id;
@override final  String nombre;
@override final  TipoRutina tipo;
/// Lunes en que empieza la semana 1 del ciclo (fecha local sin hora).
@override final  DateTime fechaInicio;
/// Días de entrenamiento.
 final  List<DiaRutina> _dias;
/// Días de entrenamiento.
@override@JsonKey() List<DiaRutina> get dias {
  if (_dias is EqualUnmodifiableListView) return _dias;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_dias);
}


/// Create a copy of Rutina
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RutinaCopyWith<_Rutina> get copyWith => __$RutinaCopyWithImpl<_Rutina>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Rutina&&(identical(other.id, id) || other.id == id)&&(identical(other.nombre, nombre) || other.nombre == nombre)&&(identical(other.tipo, tipo) || other.tipo == tipo)&&(identical(other.fechaInicio, fechaInicio) || other.fechaInicio == fechaInicio)&&const DeepCollectionEquality().equals(other.dias, _dias));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,nombre,tipo,fechaInicio,const DeepCollectionEquality().hash(_dias));
}

@override
String toString() {
    return 'Rutina(id: $id, nombre: $nombre, tipo: $tipo, fechaInicio: $fechaInicio, dias: $dias)';
}


}

/// @nodoc
abstract mixin class _$RutinaCopyWith<$Res> implements $RutinaCopyWith<$Res> {
  factory _$RutinaCopyWith(_Rutina value, $Res Function(_Rutina) _then) = __$RutinaCopyWithImpl;
@override @useResult
$Res call({
 int id, String nombre, TipoRutina tipo, DateTime fechaInicio, List<DiaRutina> dias
});




}
/// @nodoc
class __$RutinaCopyWithImpl<$Res>
    implements _$RutinaCopyWith<$Res> {
  __$RutinaCopyWithImpl(this._self, this._then);

  final _Rutina _self;
  final $Res Function(_Rutina) _then;

/// Create a copy of Rutina
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? nombre = null,Object? tipo = null,Object? fechaInicio = null,Object? dias = null,}) {
  return _then(_Rutina(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,nombre: null == nombre ? _self.nombre : nombre // ignore: cast_nullable_to_non_nullable
as String,tipo: null == tipo ? _self.tipo : tipo // ignore: cast_nullable_to_non_nullable
as TipoRutina,fechaInicio: null == fechaInicio ? _self.fechaInicio : fechaInicio // ignore: cast_nullable_to_non_nullable
as DateTime,dias: null == dias ? _self._dias : dias // ignore: cast_nullable_to_non_nullable
as List<DiaRutina>,
  ));
}


}

// dart format on
