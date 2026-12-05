// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'rutina_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$RutinaState {

 RutinaStatus get status;/// `null` si no hay rutina.
 Rutina? get rutina;/// Semana que muestra el selector (1 a 4).
 int get semanaElegida;/// Semana del ciclo de hoy; `null` si la rutina aún no ha empezado.
 int? get semanaHoy;/// Día de la semana de hoy (1–7); `null` si aún no ha empezado.
 int? get diaHoy; bool get haEmpezado; FalloRutina? get fallo;
/// Create a copy of RutinaState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RutinaStateCopyWith<RutinaState> get copyWith => _$RutinaStateCopyWithImpl<RutinaState>(this as RutinaState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as RutinaState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RutinaState&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.rutina, _this.rutina) || other.rutina == _this.rutina)&&(identical(other.semanaElegida, _this.semanaElegida) || other.semanaElegida == _this.semanaElegida)&&(identical(other.semanaHoy, _this.semanaHoy) || other.semanaHoy == _this.semanaHoy)&&(identical(other.diaHoy, _this.diaHoy) || other.diaHoy == _this.diaHoy)&&(identical(other.haEmpezado, _this.haEmpezado) || other.haEmpezado == _this.haEmpezado)&&(identical(other.fallo, _this.fallo) || other.fallo == _this.fallo));
}


@override
int get hashCode {
  final _this = this as RutinaState;
  return Object.hash(runtimeType,_this.status,_this.rutina,_this.semanaElegida,_this.semanaHoy,_this.diaHoy,_this.haEmpezado,_this.fallo);
}

@override
String toString() {
  final _this = this as RutinaState;
  return 'RutinaState(status: ${_this.status}, rutina: ${_this.rutina}, semanaElegida: ${_this.semanaElegida}, semanaHoy: ${_this.semanaHoy}, diaHoy: ${_this.diaHoy}, haEmpezado: ${_this.haEmpezado}, fallo: ${_this.fallo})';
}


}

/// @nodoc
abstract mixin class $RutinaStateCopyWith<$Res>  {
  factory $RutinaStateCopyWith(RutinaState value, $Res Function(RutinaState) _then) = _$RutinaStateCopyWithImpl;
@useResult
$Res call({
 RutinaStatus status, Rutina? rutina, int semanaElegida, int? semanaHoy, int? diaHoy, bool haEmpezado, FalloRutina? fallo
});


$RutinaCopyWith<$Res>? get rutina;

}
/// @nodoc
class _$RutinaStateCopyWithImpl<$Res>
    implements $RutinaStateCopyWith<$Res> {
  _$RutinaStateCopyWithImpl(this._self, this._then);

  final RutinaState _self;
  final $Res Function(RutinaState) _then;

/// Create a copy of RutinaState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? rutina = freezed,Object? semanaElegida = null,Object? semanaHoy = freezed,Object? diaHoy = freezed,Object? haEmpezado = null,Object? fallo = freezed,}) {
  return _then(RutinaState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as RutinaStatus,rutina: freezed == rutina ? _self.rutina : rutina // ignore: cast_nullable_to_non_nullable
as Rutina?,semanaElegida: null == semanaElegida ? _self.semanaElegida : semanaElegida // ignore: cast_nullable_to_non_nullable
as int,semanaHoy: freezed == semanaHoy ? _self.semanaHoy : semanaHoy // ignore: cast_nullable_to_non_nullable
as int?,diaHoy: freezed == diaHoy ? _self.diaHoy : diaHoy // ignore: cast_nullable_to_non_nullable
as int?,haEmpezado: null == haEmpezado ? _self.haEmpezado : haEmpezado // ignore: cast_nullable_to_non_nullable
as bool,fallo: freezed == fallo ? _self.fallo : fallo // ignore: cast_nullable_to_non_nullable
as FalloRutina?,
  ));
}
/// Create a copy of RutinaState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RutinaCopyWith<$Res>? get rutina {
    if (_self.rutina == null) {
    return null;
  }

  return $RutinaCopyWith<$Res>(_self.rutina!, (value) {
    return _then(_self.copyWith(rutina: value));
  });
}
}


/// Adds pattern-matching-related methods to [RutinaState].
extension RutinaStatePatterns on RutinaState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RutinaState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RutinaState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RutinaState value)  $default,){
final _that = this;
switch (_that) {
case _RutinaState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RutinaState value)?  $default,){
final _that = this;
switch (_that) {
case _RutinaState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( RutinaStatus status,  Rutina? rutina,  int semanaElegida,  int? semanaHoy,  int? diaHoy,  bool haEmpezado,  FalloRutina? fallo)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RutinaState() when $default != null:
return $default(_that.status,_that.rutina,_that.semanaElegida,_that.semanaHoy,_that.diaHoy,_that.haEmpezado,_that.fallo);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( RutinaStatus status,  Rutina? rutina,  int semanaElegida,  int? semanaHoy,  int? diaHoy,  bool haEmpezado,  FalloRutina? fallo)  $default,) {final _that = this;
switch (_that) {
case _RutinaState():
return $default(_that.status,_that.rutina,_that.semanaElegida,_that.semanaHoy,_that.diaHoy,_that.haEmpezado,_that.fallo);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( RutinaStatus status,  Rutina? rutina,  int semanaElegida,  int? semanaHoy,  int? diaHoy,  bool haEmpezado,  FalloRutina? fallo)?  $default,) {final _that = this;
switch (_that) {
case _RutinaState() when $default != null:
return $default(_that.status,_that.rutina,_that.semanaElegida,_that.semanaHoy,_that.diaHoy,_that.haEmpezado,_that.fallo);case _:
  return null;

}
}

}

/// @nodoc


class _RutinaState implements RutinaState {
  const _RutinaState({this.status = RutinaStatus.cargando, this.rutina, this.semanaElegida = 1, this.semanaHoy, this.diaHoy, this.haEmpezado = false, this.fallo});
  

@override@JsonKey() final  RutinaStatus status;
/// `null` si no hay rutina.
@override final  Rutina? rutina;
/// Semana que muestra el selector (1 a 4).
@override@JsonKey() final  int semanaElegida;
/// Semana del ciclo de hoy; `null` si la rutina aún no ha empezado.
@override final  int? semanaHoy;
/// Día de la semana de hoy (1–7); `null` si aún no ha empezado.
@override final  int? diaHoy;
@override@JsonKey() final  bool haEmpezado;
@override final  FalloRutina? fallo;

/// Create a copy of RutinaState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RutinaStateCopyWith<_RutinaState> get copyWith => __$RutinaStateCopyWithImpl<_RutinaState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RutinaState&&(identical(other.status, status) || other.status == status)&&(identical(other.rutina, rutina) || other.rutina == rutina)&&(identical(other.semanaElegida, semanaElegida) || other.semanaElegida == semanaElegida)&&(identical(other.semanaHoy, semanaHoy) || other.semanaHoy == semanaHoy)&&(identical(other.diaHoy, diaHoy) || other.diaHoy == diaHoy)&&(identical(other.haEmpezado, haEmpezado) || other.haEmpezado == haEmpezado)&&(identical(other.fallo, fallo) || other.fallo == fallo));
}


@override
int get hashCode {
    return Object.hash(runtimeType,status,rutina,semanaElegida,semanaHoy,diaHoy,haEmpezado,fallo);
}

@override
String toString() {
    return 'RutinaState(status: $status, rutina: $rutina, semanaElegida: $semanaElegida, semanaHoy: $semanaHoy, diaHoy: $diaHoy, haEmpezado: $haEmpezado, fallo: $fallo)';
}


}

/// @nodoc
abstract mixin class _$RutinaStateCopyWith<$Res> implements $RutinaStateCopyWith<$Res> {
  factory _$RutinaStateCopyWith(_RutinaState value, $Res Function(_RutinaState) _then) = __$RutinaStateCopyWithImpl;
@override @useResult
$Res call({
 RutinaStatus status, Rutina? rutina, int semanaElegida, int? semanaHoy, int? diaHoy, bool haEmpezado, FalloRutina? fallo
});


@override $RutinaCopyWith<$Res>? get rutina;

}
/// @nodoc
class __$RutinaStateCopyWithImpl<$Res>
    implements _$RutinaStateCopyWith<$Res> {
  __$RutinaStateCopyWithImpl(this._self, this._then);

  final _RutinaState _self;
  final $Res Function(_RutinaState) _then;

/// Create a copy of RutinaState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? rutina = freezed,Object? semanaElegida = null,Object? semanaHoy = freezed,Object? diaHoy = freezed,Object? haEmpezado = null,Object? fallo = freezed,}) {
  return _then(_RutinaState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as RutinaStatus,rutina: freezed == rutina ? _self.rutina : rutina // ignore: cast_nullable_to_non_nullable
as Rutina?,semanaElegida: null == semanaElegida ? _self.semanaElegida : semanaElegida // ignore: cast_nullable_to_non_nullable
as int,semanaHoy: freezed == semanaHoy ? _self.semanaHoy : semanaHoy // ignore: cast_nullable_to_non_nullable
as int?,diaHoy: freezed == diaHoy ? _self.diaHoy : diaHoy // ignore: cast_nullable_to_non_nullable
as int?,haEmpezado: null == haEmpezado ? _self.haEmpezado : haEmpezado // ignore: cast_nullable_to_non_nullable
as bool,fallo: freezed == fallo ? _self.fallo : fallo // ignore: cast_nullable_to_non_nullable
as FalloRutina?,
  ));
}

/// Create a copy of RutinaState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RutinaCopyWith<$Res>? get rutina {
    if (_self.rutina == null) {
    return null;
  }

  return $RutinaCopyWith<$Res>(_self.rutina!, (value) {
    return _then(_self.copyWith(rutina: value));
  });
}
}

// dart format on
