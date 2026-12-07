// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'zona_medida_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ZonaMedidaState {

 ZonaMedidaStatus get status;/// La zona mostrada (se fija al cargar).
 ZonaMedida? get zona;/// Hoy, según el reloj, en la última carga.
 DateTime? get hoy;/// Las medidas de la zona, de la más antigua a la más reciente.
 List<Medida> get medidas; UnidadMedida get unidad;/// Periodo de la gráfica (RF-7; por defecto, 90 días).
 PeriodoGrafica get periodo;
/// Create a copy of ZonaMedidaState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ZonaMedidaStateCopyWith<ZonaMedidaState> get copyWith => _$ZonaMedidaStateCopyWithImpl<ZonaMedidaState>(this as ZonaMedidaState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ZonaMedidaState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ZonaMedidaState&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.zona, _this.zona) || other.zona == _this.zona)&&(identical(other.hoy, _this.hoy) || other.hoy == _this.hoy)&&const DeepCollectionEquality().equals(other.medidas, _this.medidas)&&(identical(other.unidad, _this.unidad) || other.unidad == _this.unidad)&&(identical(other.periodo, _this.periodo) || other.periodo == _this.periodo));
}


@override
int get hashCode {
  final _this = this as ZonaMedidaState;
  return Object.hash(runtimeType,_this.status,_this.zona,_this.hoy,const DeepCollectionEquality().hash(_this.medidas),_this.unidad,_this.periodo);
}

@override
String toString() {
  final _this = this as ZonaMedidaState;
  return 'ZonaMedidaState(status: ${_this.status}, zona: ${_this.zona}, hoy: ${_this.hoy}, medidas: ${_this.medidas}, unidad: ${_this.unidad}, periodo: ${_this.periodo})';
}


}

/// @nodoc
abstract mixin class $ZonaMedidaStateCopyWith<$Res>  {
  factory $ZonaMedidaStateCopyWith(ZonaMedidaState value, $Res Function(ZonaMedidaState) _then) = _$ZonaMedidaStateCopyWithImpl;
@useResult
$Res call({
 ZonaMedidaStatus status, ZonaMedida? zona, DateTime? hoy, List<Medida> medidas, UnidadMedida unidad, PeriodoGrafica periodo
});




}
/// @nodoc
class _$ZonaMedidaStateCopyWithImpl<$Res>
    implements $ZonaMedidaStateCopyWith<$Res> {
  _$ZonaMedidaStateCopyWithImpl(this._self, this._then);

  final ZonaMedidaState _self;
  final $Res Function(ZonaMedidaState) _then;

/// Create a copy of ZonaMedidaState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? zona = freezed,Object? hoy = freezed,Object? medidas = null,Object? unidad = null,Object? periodo = null,}) {
  return _then(ZonaMedidaState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ZonaMedidaStatus,zona: freezed == zona ? _self.zona : zona // ignore: cast_nullable_to_non_nullable
as ZonaMedida?,hoy: freezed == hoy ? _self.hoy : hoy // ignore: cast_nullable_to_non_nullable
as DateTime?,medidas: null == medidas ? _self.medidas : medidas // ignore: cast_nullable_to_non_nullable
as List<Medida>,unidad: null == unidad ? _self.unidad : unidad // ignore: cast_nullable_to_non_nullable
as UnidadMedida,periodo: null == periodo ? _self.periodo : periodo // ignore: cast_nullable_to_non_nullable
as PeriodoGrafica,
  ));
}

}


/// Adds pattern-matching-related methods to [ZonaMedidaState].
extension ZonaMedidaStatePatterns on ZonaMedidaState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ZonaMedidaState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ZonaMedidaState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ZonaMedidaState value)  $default,){
final _that = this;
switch (_that) {
case _ZonaMedidaState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ZonaMedidaState value)?  $default,){
final _that = this;
switch (_that) {
case _ZonaMedidaState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ZonaMedidaStatus status,  ZonaMedida? zona,  DateTime? hoy,  List<Medida> medidas,  UnidadMedida unidad,  PeriodoGrafica periodo)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ZonaMedidaState() when $default != null:
return $default(_that.status,_that.zona,_that.hoy,_that.medidas,_that.unidad,_that.periodo);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ZonaMedidaStatus status,  ZonaMedida? zona,  DateTime? hoy,  List<Medida> medidas,  UnidadMedida unidad,  PeriodoGrafica periodo)  $default,) {final _that = this;
switch (_that) {
case _ZonaMedidaState():
return $default(_that.status,_that.zona,_that.hoy,_that.medidas,_that.unidad,_that.periodo);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ZonaMedidaStatus status,  ZonaMedida? zona,  DateTime? hoy,  List<Medida> medidas,  UnidadMedida unidad,  PeriodoGrafica periodo)?  $default,) {final _that = this;
switch (_that) {
case _ZonaMedidaState() when $default != null:
return $default(_that.status,_that.zona,_that.hoy,_that.medidas,_that.unidad,_that.periodo);case _:
  return null;

}
}

}

/// @nodoc


class _ZonaMedidaState extends ZonaMedidaState {
  const _ZonaMedidaState({this.status = ZonaMedidaStatus.cargando, this.zona, this.hoy,  List<Medida> medidas = const [], this.unidad = UnidadMedida.cm, this.periodo = PeriodoGrafica.dias90}): _medidas = medidas,super._();
  

@override@JsonKey() final  ZonaMedidaStatus status;
/// La zona mostrada (se fija al cargar).
@override final  ZonaMedida? zona;
/// Hoy, según el reloj, en la última carga.
@override final  DateTime? hoy;
/// Las medidas de la zona, de la más antigua a la más reciente.
 final  List<Medida> _medidas;
/// Las medidas de la zona, de la más antigua a la más reciente.
@override@JsonKey() List<Medida> get medidas {
  if (_medidas is EqualUnmodifiableListView) return _medidas;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_medidas);
}

@override@JsonKey() final  UnidadMedida unidad;
/// Periodo de la gráfica (RF-7; por defecto, 90 días).
@override@JsonKey() final  PeriodoGrafica periodo;

/// Create a copy of ZonaMedidaState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ZonaMedidaStateCopyWith<_ZonaMedidaState> get copyWith => __$ZonaMedidaStateCopyWithImpl<_ZonaMedidaState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ZonaMedidaState&&(identical(other.status, status) || other.status == status)&&(identical(other.zona, zona) || other.zona == zona)&&(identical(other.hoy, hoy) || other.hoy == hoy)&&const DeepCollectionEquality().equals(other.medidas, _medidas)&&(identical(other.unidad, unidad) || other.unidad == unidad)&&(identical(other.periodo, periodo) || other.periodo == periodo));
}


@override
int get hashCode {
    return Object.hash(runtimeType,status,zona,hoy,const DeepCollectionEquality().hash(_medidas),unidad,periodo);
}

@override
String toString() {
    return 'ZonaMedidaState(status: $status, zona: $zona, hoy: $hoy, medidas: $medidas, unidad: $unidad, periodo: $periodo)';
}


}

/// @nodoc
abstract mixin class _$ZonaMedidaStateCopyWith<$Res> implements $ZonaMedidaStateCopyWith<$Res> {
  factory _$ZonaMedidaStateCopyWith(_ZonaMedidaState value, $Res Function(_ZonaMedidaState) _then) = __$ZonaMedidaStateCopyWithImpl;
@override @useResult
$Res call({
 ZonaMedidaStatus status, ZonaMedida? zona, DateTime? hoy, List<Medida> medidas, UnidadMedida unidad, PeriodoGrafica periodo
});




}
/// @nodoc
class __$ZonaMedidaStateCopyWithImpl<$Res>
    implements _$ZonaMedidaStateCopyWith<$Res> {
  __$ZonaMedidaStateCopyWithImpl(this._self, this._then);

  final _ZonaMedidaState _self;
  final $Res Function(_ZonaMedidaState) _then;

/// Create a copy of ZonaMedidaState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? zona = freezed,Object? hoy = freezed,Object? medidas = null,Object? unidad = null,Object? periodo = null,}) {
  return _then(_ZonaMedidaState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ZonaMedidaStatus,zona: freezed == zona ? _self.zona : zona // ignore: cast_nullable_to_non_nullable
as ZonaMedida?,hoy: freezed == hoy ? _self.hoy : hoy // ignore: cast_nullable_to_non_nullable
as DateTime?,medidas: null == medidas ? _self._medidas : medidas // ignore: cast_nullable_to_non_nullable
as List<Medida>,unidad: null == unidad ? _self.unidad : unidad // ignore: cast_nullable_to_non_nullable
as UnidadMedida,periodo: null == periodo ? _self.periodo : periodo // ignore: cast_nullable_to_non_nullable
as PeriodoGrafica,
  ));
}


}

// dart format on
