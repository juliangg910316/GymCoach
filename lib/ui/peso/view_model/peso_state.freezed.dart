// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'peso_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PesoState {

 PesoStatus get status;/// Hoy, según el reloj, en la última carga.
 DateTime? get hoy;/// Todos los registros, del más antiguo al más reciente.
 List<RegistroPeso> get registros; UnidadPeso get unidad;/// Peso objetivo en kg; `null` si no hay.
 double? get objetivoKg;/// Periodo de la gráfica (RF-5; por defecto, 90 días).
 reglas.PeriodoGrafica get periodo;
/// Create a copy of PesoState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PesoStateCopyWith<PesoState> get copyWith => _$PesoStateCopyWithImpl<PesoState>(this as PesoState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as PesoState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PesoState&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.hoy, _this.hoy) || other.hoy == _this.hoy)&&const DeepCollectionEquality().equals(other.registros, _this.registros)&&(identical(other.unidad, _this.unidad) || other.unidad == _this.unidad)&&(identical(other.objetivoKg, _this.objetivoKg) || other.objetivoKg == _this.objetivoKg)&&(identical(other.periodo, _this.periodo) || other.periodo == _this.periodo));
}


@override
int get hashCode {
  final _this = this as PesoState;
  return Object.hash(runtimeType,_this.status,_this.hoy,const DeepCollectionEquality().hash(_this.registros),_this.unidad,_this.objetivoKg,_this.periodo);
}

@override
String toString() {
  final _this = this as PesoState;
  return 'PesoState(status: ${_this.status}, hoy: ${_this.hoy}, registros: ${_this.registros}, unidad: ${_this.unidad}, objetivoKg: ${_this.objetivoKg}, periodo: ${_this.periodo})';
}


}

/// @nodoc
abstract mixin class $PesoStateCopyWith<$Res>  {
  factory $PesoStateCopyWith(PesoState value, $Res Function(PesoState) _then) = _$PesoStateCopyWithImpl;
@useResult
$Res call({
 PesoStatus status, DateTime? hoy, List<RegistroPeso> registros, UnidadPeso unidad, double? objetivoKg, reglas.PeriodoGrafica periodo
});




}
/// @nodoc
class _$PesoStateCopyWithImpl<$Res>
    implements $PesoStateCopyWith<$Res> {
  _$PesoStateCopyWithImpl(this._self, this._then);

  final PesoState _self;
  final $Res Function(PesoState) _then;

/// Create a copy of PesoState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? hoy = freezed,Object? registros = null,Object? unidad = null,Object? objetivoKg = freezed,Object? periodo = null,}) {
  return _then(PesoState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as PesoStatus,hoy: freezed == hoy ? _self.hoy : hoy // ignore: cast_nullable_to_non_nullable
as DateTime?,registros: null == registros ? _self.registros : registros // ignore: cast_nullable_to_non_nullable
as List<RegistroPeso>,unidad: null == unidad ? _self.unidad : unidad // ignore: cast_nullable_to_non_nullable
as UnidadPeso,objetivoKg: freezed == objetivoKg ? _self.objetivoKg : objetivoKg // ignore: cast_nullable_to_non_nullable
as double?,periodo: null == periodo ? _self.periodo : periodo // ignore: cast_nullable_to_non_nullable
as reglas.PeriodoGrafica,
  ));
}

}


/// Adds pattern-matching-related methods to [PesoState].
extension PesoStatePatterns on PesoState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PesoState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PesoState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PesoState value)  $default,){
final _that = this;
switch (_that) {
case _PesoState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PesoState value)?  $default,){
final _that = this;
switch (_that) {
case _PesoState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( PesoStatus status,  DateTime? hoy,  List<RegistroPeso> registros,  UnidadPeso unidad,  double? objetivoKg,  reglas.PeriodoGrafica periodo)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PesoState() when $default != null:
return $default(_that.status,_that.hoy,_that.registros,_that.unidad,_that.objetivoKg,_that.periodo);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( PesoStatus status,  DateTime? hoy,  List<RegistroPeso> registros,  UnidadPeso unidad,  double? objetivoKg,  reglas.PeriodoGrafica periodo)  $default,) {final _that = this;
switch (_that) {
case _PesoState():
return $default(_that.status,_that.hoy,_that.registros,_that.unidad,_that.objetivoKg,_that.periodo);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( PesoStatus status,  DateTime? hoy,  List<RegistroPeso> registros,  UnidadPeso unidad,  double? objetivoKg,  reglas.PeriodoGrafica periodo)?  $default,) {final _that = this;
switch (_that) {
case _PesoState() when $default != null:
return $default(_that.status,_that.hoy,_that.registros,_that.unidad,_that.objetivoKg,_that.periodo);case _:
  return null;

}
}

}

/// @nodoc


class _PesoState extends PesoState {
  const _PesoState({this.status = PesoStatus.cargando, this.hoy,  List<RegistroPeso> registros = const [], this.unidad = UnidadPeso.kg, this.objetivoKg, this.periodo = PeriodoGrafica.dias90}): _registros = registros,super._();
  

@override@JsonKey() final  PesoStatus status;
/// Hoy, según el reloj, en la última carga.
@override final  DateTime? hoy;
/// Todos los registros, del más antiguo al más reciente.
 final  List<RegistroPeso> _registros;
/// Todos los registros, del más antiguo al más reciente.
@override@JsonKey() List<RegistroPeso> get registros {
  if (_registros is EqualUnmodifiableListView) return _registros;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_registros);
}

@override@JsonKey() final  UnidadPeso unidad;
/// Peso objetivo en kg; `null` si no hay.
@override final  double? objetivoKg;
/// Periodo de la gráfica (RF-5; por defecto, 90 días).
@override@JsonKey() final  reglas.PeriodoGrafica periodo;

/// Create a copy of PesoState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PesoStateCopyWith<_PesoState> get copyWith => __$PesoStateCopyWithImpl<_PesoState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PesoState&&(identical(other.status, status) || other.status == status)&&(identical(other.hoy, hoy) || other.hoy == hoy)&&const DeepCollectionEquality().equals(other.registros, _registros)&&(identical(other.unidad, unidad) || other.unidad == unidad)&&(identical(other.objetivoKg, objetivoKg) || other.objetivoKg == objetivoKg)&&(identical(other.periodo, periodo) || other.periodo == periodo));
}


@override
int get hashCode {
    return Object.hash(runtimeType,status,hoy,const DeepCollectionEquality().hash(_registros),unidad,objetivoKg,periodo);
}

@override
String toString() {
    return 'PesoState(status: $status, hoy: $hoy, registros: $registros, unidad: $unidad, objetivoKg: $objetivoKg, periodo: $periodo)';
}


}

/// @nodoc
abstract mixin class _$PesoStateCopyWith<$Res> implements $PesoStateCopyWith<$Res> {
  factory _$PesoStateCopyWith(_PesoState value, $Res Function(_PesoState) _then) = __$PesoStateCopyWithImpl;
@override @useResult
$Res call({
 PesoStatus status, DateTime? hoy, List<RegistroPeso> registros, UnidadPeso unidad, double? objetivoKg, reglas.PeriodoGrafica periodo
});




}
/// @nodoc
class __$PesoStateCopyWithImpl<$Res>
    implements _$PesoStateCopyWith<$Res> {
  __$PesoStateCopyWithImpl(this._self, this._then);

  final _PesoState _self;
  final $Res Function(_PesoState) _then;

/// Create a copy of PesoState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? hoy = freezed,Object? registros = null,Object? unidad = null,Object? objetivoKg = freezed,Object? periodo = null,}) {
  return _then(_PesoState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as PesoStatus,hoy: freezed == hoy ? _self.hoy : hoy // ignore: cast_nullable_to_non_nullable
as DateTime?,registros: null == registros ? _self._registros : registros // ignore: cast_nullable_to_non_nullable
as List<RegistroPeso>,unidad: null == unidad ? _self.unidad : unidad // ignore: cast_nullable_to_non_nullable
as UnidadPeso,objetivoKg: freezed == objetivoKg ? _self.objetivoKg : objetivoKg // ignore: cast_nullable_to_non_nullable
as double?,periodo: null == periodo ? _self.periodo : periodo // ignore: cast_nullable_to_non_nullable
as reglas.PeriodoGrafica,
  ));
}


}

// dart format on
