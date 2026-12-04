// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'ejercicios_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$EjerciciosState {

 EjerciciosStatus get status; List<Ejercicio> get ejercicios; String get consulta;/// Grupo del filtro; `null` = Todos.
 GrupoMuscular? get grupo;/// Nombres de los predefinidos en el idioma activo.
 Map<EjercicioPredefinido, String> get nombres; List<SeccionCatalogo> get secciones;
/// Create a copy of EjerciciosState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EjerciciosStateCopyWith<EjerciciosState> get copyWith => _$EjerciciosStateCopyWithImpl<EjerciciosState>(this as EjerciciosState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as EjerciciosState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EjerciciosState&&(identical(other.status, _this.status) || other.status == _this.status)&&const DeepCollectionEquality().equals(other.ejercicios, _this.ejercicios)&&(identical(other.consulta, _this.consulta) || other.consulta == _this.consulta)&&(identical(other.grupo, _this.grupo) || other.grupo == _this.grupo)&&const DeepCollectionEquality().equals(other.nombres, _this.nombres)&&const DeepCollectionEquality().equals(other.secciones, _this.secciones));
}


@override
int get hashCode {
  final _this = this as EjerciciosState;
  return Object.hash(runtimeType,_this.status,const DeepCollectionEquality().hash(_this.ejercicios),_this.consulta,_this.grupo,const DeepCollectionEquality().hash(_this.nombres),const DeepCollectionEquality().hash(_this.secciones));
}

@override
String toString() {
  final _this = this as EjerciciosState;
  return 'EjerciciosState(status: ${_this.status}, ejercicios: ${_this.ejercicios}, consulta: ${_this.consulta}, grupo: ${_this.grupo}, nombres: ${_this.nombres}, secciones: ${_this.secciones})';
}


}

/// @nodoc
abstract mixin class $EjerciciosStateCopyWith<$Res>  {
  factory $EjerciciosStateCopyWith(EjerciciosState value, $Res Function(EjerciciosState) _then) = _$EjerciciosStateCopyWithImpl;
@useResult
$Res call({
 EjerciciosStatus status, List<Ejercicio> ejercicios, String consulta, GrupoMuscular? grupo, Map<EjercicioPredefinido, String> nombres, List<SeccionCatalogo> secciones
});




}
/// @nodoc
class _$EjerciciosStateCopyWithImpl<$Res>
    implements $EjerciciosStateCopyWith<$Res> {
  _$EjerciciosStateCopyWithImpl(this._self, this._then);

  final EjerciciosState _self;
  final $Res Function(EjerciciosState) _then;

/// Create a copy of EjerciciosState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? ejercicios = null,Object? consulta = null,Object? grupo = freezed,Object? nombres = null,Object? secciones = null,}) {
  return _then(EjerciciosState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as EjerciciosStatus,ejercicios: null == ejercicios ? _self.ejercicios : ejercicios // ignore: cast_nullable_to_non_nullable
as List<Ejercicio>,consulta: null == consulta ? _self.consulta : consulta // ignore: cast_nullable_to_non_nullable
as String,grupo: freezed == grupo ? _self.grupo : grupo // ignore: cast_nullable_to_non_nullable
as GrupoMuscular?,nombres: null == nombres ? _self.nombres : nombres // ignore: cast_nullable_to_non_nullable
as Map<EjercicioPredefinido, String>,secciones: null == secciones ? _self.secciones : secciones // ignore: cast_nullable_to_non_nullable
as List<SeccionCatalogo>,
  ));
}

}


/// Adds pattern-matching-related methods to [EjerciciosState].
extension EjerciciosStatePatterns on EjerciciosState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EjerciciosState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EjerciciosState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EjerciciosState value)  $default,){
final _that = this;
switch (_that) {
case _EjerciciosState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EjerciciosState value)?  $default,){
final _that = this;
switch (_that) {
case _EjerciciosState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( EjerciciosStatus status,  List<Ejercicio> ejercicios,  String consulta,  GrupoMuscular? grupo,  Map<EjercicioPredefinido, String> nombres,  List<SeccionCatalogo> secciones)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EjerciciosState() when $default != null:
return $default(_that.status,_that.ejercicios,_that.consulta,_that.grupo,_that.nombres,_that.secciones);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( EjerciciosStatus status,  List<Ejercicio> ejercicios,  String consulta,  GrupoMuscular? grupo,  Map<EjercicioPredefinido, String> nombres,  List<SeccionCatalogo> secciones)  $default,) {final _that = this;
switch (_that) {
case _EjerciciosState():
return $default(_that.status,_that.ejercicios,_that.consulta,_that.grupo,_that.nombres,_that.secciones);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( EjerciciosStatus status,  List<Ejercicio> ejercicios,  String consulta,  GrupoMuscular? grupo,  Map<EjercicioPredefinido, String> nombres,  List<SeccionCatalogo> secciones)?  $default,) {final _that = this;
switch (_that) {
case _EjerciciosState() when $default != null:
return $default(_that.status,_that.ejercicios,_that.consulta,_that.grupo,_that.nombres,_that.secciones);case _:
  return null;

}
}

}

/// @nodoc


class _EjerciciosState implements EjerciciosState {
  const _EjerciciosState({this.status = EjerciciosStatus.loading,  List<Ejercicio> ejercicios = const <Ejercicio>[], this.consulta = '', this.grupo,  Map<EjercicioPredefinido, String> nombres = const <EjercicioPredefinido, String>{},  List<SeccionCatalogo> secciones = const <SeccionCatalogo>[]}): _ejercicios = ejercicios,_nombres = nombres,_secciones = secciones;
  

@override@JsonKey() final  EjerciciosStatus status;
 final  List<Ejercicio> _ejercicios;
@override@JsonKey() List<Ejercicio> get ejercicios {
  if (_ejercicios is EqualUnmodifiableListView) return _ejercicios;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_ejercicios);
}

@override@JsonKey() final  String consulta;
/// Grupo del filtro; `null` = Todos.
@override final  GrupoMuscular? grupo;
/// Nombres de los predefinidos en el idioma activo.
 final  Map<EjercicioPredefinido, String> _nombres;
/// Nombres de los predefinidos en el idioma activo.
@override@JsonKey() Map<EjercicioPredefinido, String> get nombres {
  if (_nombres is EqualUnmodifiableMapView) return _nombres;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_nombres);
}

 final  List<SeccionCatalogo> _secciones;
@override@JsonKey() List<SeccionCatalogo> get secciones {
  if (_secciones is EqualUnmodifiableListView) return _secciones;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_secciones);
}


/// Create a copy of EjerciciosState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EjerciciosStateCopyWith<_EjerciciosState> get copyWith => __$EjerciciosStateCopyWithImpl<_EjerciciosState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _EjerciciosState&&(identical(other.status, status) || other.status == status)&&const DeepCollectionEquality().equals(other.ejercicios, _ejercicios)&&(identical(other.consulta, consulta) || other.consulta == consulta)&&(identical(other.grupo, grupo) || other.grupo == grupo)&&const DeepCollectionEquality().equals(other.nombres, _nombres)&&const DeepCollectionEquality().equals(other.secciones, _secciones));
}


@override
int get hashCode {
    return Object.hash(runtimeType,status,const DeepCollectionEquality().hash(_ejercicios),consulta,grupo,const DeepCollectionEquality().hash(_nombres),const DeepCollectionEquality().hash(_secciones));
}

@override
String toString() {
    return 'EjerciciosState(status: $status, ejercicios: $ejercicios, consulta: $consulta, grupo: $grupo, nombres: $nombres, secciones: $secciones)';
}


}

/// @nodoc
abstract mixin class _$EjerciciosStateCopyWith<$Res> implements $EjerciciosStateCopyWith<$Res> {
  factory _$EjerciciosStateCopyWith(_EjerciciosState value, $Res Function(_EjerciciosState) _then) = __$EjerciciosStateCopyWithImpl;
@override @useResult
$Res call({
 EjerciciosStatus status, List<Ejercicio> ejercicios, String consulta, GrupoMuscular? grupo, Map<EjercicioPredefinido, String> nombres, List<SeccionCatalogo> secciones
});




}
/// @nodoc
class __$EjerciciosStateCopyWithImpl<$Res>
    implements _$EjerciciosStateCopyWith<$Res> {
  __$EjerciciosStateCopyWithImpl(this._self, this._then);

  final _EjerciciosState _self;
  final $Res Function(_EjerciciosState) _then;

/// Create a copy of EjerciciosState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? ejercicios = null,Object? consulta = null,Object? grupo = freezed,Object? nombres = null,Object? secciones = null,}) {
  return _then(_EjerciciosState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as EjerciciosStatus,ejercicios: null == ejercicios ? _self._ejercicios : ejercicios // ignore: cast_nullable_to_non_nullable
as List<Ejercicio>,consulta: null == consulta ? _self.consulta : consulta // ignore: cast_nullable_to_non_nullable
as String,grupo: freezed == grupo ? _self.grupo : grupo // ignore: cast_nullable_to_non_nullable
as GrupoMuscular?,nombres: null == nombres ? _self._nombres : nombres // ignore: cast_nullable_to_non_nullable
as Map<EjercicioPredefinido, String>,secciones: null == secciones ? _self._secciones : secciones // ignore: cast_nullable_to_non_nullable
as List<SeccionCatalogo>,
  ));
}


}

// dart format on
