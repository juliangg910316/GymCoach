// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'ejercicio_form_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$EjercicioFormState {

 EjercicioFormStatus get status;/// `null` al crear un ejercicio nuevo.
 int? get id; String get nombre; GrupoMuscular? get grupo;/// Si el ejercicio está en uso (se archivará al borrarlo).
 bool get enUso; ErrorNombre? get errorNombre; bool get errorGrupo; FalloFormulario? get fallo;/// Nombres de los otros ejercicios propios no archivados.
 List<String> get otrosNombresPropios;
/// Create a copy of EjercicioFormState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EjercicioFormStateCopyWith<EjercicioFormState> get copyWith => _$EjercicioFormStateCopyWithImpl<EjercicioFormState>(this as EjercicioFormState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as EjercicioFormState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EjercicioFormState&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.nombre, _this.nombre) || other.nombre == _this.nombre)&&(identical(other.grupo, _this.grupo) || other.grupo == _this.grupo)&&(identical(other.enUso, _this.enUso) || other.enUso == _this.enUso)&&(identical(other.errorNombre, _this.errorNombre) || other.errorNombre == _this.errorNombre)&&(identical(other.errorGrupo, _this.errorGrupo) || other.errorGrupo == _this.errorGrupo)&&(identical(other.fallo, _this.fallo) || other.fallo == _this.fallo)&&const DeepCollectionEquality().equals(other.otrosNombresPropios, _this.otrosNombresPropios));
}


@override
int get hashCode {
  final _this = this as EjercicioFormState;
  return Object.hash(runtimeType,_this.status,_this.id,_this.nombre,_this.grupo,_this.enUso,_this.errorNombre,_this.errorGrupo,_this.fallo,const DeepCollectionEquality().hash(_this.otrosNombresPropios));
}

@override
String toString() {
  final _this = this as EjercicioFormState;
  return 'EjercicioFormState(status: ${_this.status}, id: ${_this.id}, nombre: ${_this.nombre}, grupo: ${_this.grupo}, enUso: ${_this.enUso}, errorNombre: ${_this.errorNombre}, errorGrupo: ${_this.errorGrupo}, fallo: ${_this.fallo}, otrosNombresPropios: ${_this.otrosNombresPropios})';
}


}

/// @nodoc
abstract mixin class $EjercicioFormStateCopyWith<$Res>  {
  factory $EjercicioFormStateCopyWith(EjercicioFormState value, $Res Function(EjercicioFormState) _then) = _$EjercicioFormStateCopyWithImpl;
@useResult
$Res call({
 EjercicioFormStatus status, int? id, String nombre, GrupoMuscular? grupo, bool enUso, ErrorNombre? errorNombre, bool errorGrupo, FalloFormulario? fallo, List<String> otrosNombresPropios
});




}
/// @nodoc
class _$EjercicioFormStateCopyWithImpl<$Res>
    implements $EjercicioFormStateCopyWith<$Res> {
  _$EjercicioFormStateCopyWithImpl(this._self, this._then);

  final EjercicioFormState _self;
  final $Res Function(EjercicioFormState) _then;

/// Create a copy of EjercicioFormState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? id = freezed,Object? nombre = null,Object? grupo = freezed,Object? enUso = null,Object? errorNombre = freezed,Object? errorGrupo = null,Object? fallo = freezed,Object? otrosNombresPropios = null,}) {
  return _then(EjercicioFormState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as EjercicioFormStatus,id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,nombre: null == nombre ? _self.nombre : nombre // ignore: cast_nullable_to_non_nullable
as String,grupo: freezed == grupo ? _self.grupo : grupo // ignore: cast_nullable_to_non_nullable
as GrupoMuscular?,enUso: null == enUso ? _self.enUso : enUso // ignore: cast_nullable_to_non_nullable
as bool,errorNombre: freezed == errorNombre ? _self.errorNombre : errorNombre // ignore: cast_nullable_to_non_nullable
as ErrorNombre?,errorGrupo: null == errorGrupo ? _self.errorGrupo : errorGrupo // ignore: cast_nullable_to_non_nullable
as bool,fallo: freezed == fallo ? _self.fallo : fallo // ignore: cast_nullable_to_non_nullable
as FalloFormulario?,otrosNombresPropios: null == otrosNombresPropios ? _self.otrosNombresPropios : otrosNombresPropios // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [EjercicioFormState].
extension EjercicioFormStatePatterns on EjercicioFormState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EjercicioFormState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EjercicioFormState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EjercicioFormState value)  $default,){
final _that = this;
switch (_that) {
case _EjercicioFormState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EjercicioFormState value)?  $default,){
final _that = this;
switch (_that) {
case _EjercicioFormState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( EjercicioFormStatus status,  int? id,  String nombre,  GrupoMuscular? grupo,  bool enUso,  ErrorNombre? errorNombre,  bool errorGrupo,  FalloFormulario? fallo,  List<String> otrosNombresPropios)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EjercicioFormState() when $default != null:
return $default(_that.status,_that.id,_that.nombre,_that.grupo,_that.enUso,_that.errorNombre,_that.errorGrupo,_that.fallo,_that.otrosNombresPropios);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( EjercicioFormStatus status,  int? id,  String nombre,  GrupoMuscular? grupo,  bool enUso,  ErrorNombre? errorNombre,  bool errorGrupo,  FalloFormulario? fallo,  List<String> otrosNombresPropios)  $default,) {final _that = this;
switch (_that) {
case _EjercicioFormState():
return $default(_that.status,_that.id,_that.nombre,_that.grupo,_that.enUso,_that.errorNombre,_that.errorGrupo,_that.fallo,_that.otrosNombresPropios);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( EjercicioFormStatus status,  int? id,  String nombre,  GrupoMuscular? grupo,  bool enUso,  ErrorNombre? errorNombre,  bool errorGrupo,  FalloFormulario? fallo,  List<String> otrosNombresPropios)?  $default,) {final _that = this;
switch (_that) {
case _EjercicioFormState() when $default != null:
return $default(_that.status,_that.id,_that.nombre,_that.grupo,_that.enUso,_that.errorNombre,_that.errorGrupo,_that.fallo,_that.otrosNombresPropios);case _:
  return null;

}
}

}

/// @nodoc


class _EjercicioFormState implements EjercicioFormState {
  const _EjercicioFormState({this.status = EjercicioFormStatus.cargando, this.id, this.nombre = '', this.grupo, this.enUso = false, this.errorNombre, this.errorGrupo = false, this.fallo,  List<String> otrosNombresPropios = const <String>[]}): _otrosNombresPropios = otrosNombresPropios;
  

@override@JsonKey() final  EjercicioFormStatus status;
/// `null` al crear un ejercicio nuevo.
@override final  int? id;
@override@JsonKey() final  String nombre;
@override final  GrupoMuscular? grupo;
/// Si el ejercicio está en uso (se archivará al borrarlo).
@override@JsonKey() final  bool enUso;
@override final  ErrorNombre? errorNombre;
@override@JsonKey() final  bool errorGrupo;
@override final  FalloFormulario? fallo;
/// Nombres de los otros ejercicios propios no archivados.
 final  List<String> _otrosNombresPropios;
/// Nombres de los otros ejercicios propios no archivados.
@override@JsonKey() List<String> get otrosNombresPropios {
  if (_otrosNombresPropios is EqualUnmodifiableListView) return _otrosNombresPropios;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_otrosNombresPropios);
}


/// Create a copy of EjercicioFormState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EjercicioFormStateCopyWith<_EjercicioFormState> get copyWith => __$EjercicioFormStateCopyWithImpl<_EjercicioFormState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _EjercicioFormState&&(identical(other.status, status) || other.status == status)&&(identical(other.id, id) || other.id == id)&&(identical(other.nombre, nombre) || other.nombre == nombre)&&(identical(other.grupo, grupo) || other.grupo == grupo)&&(identical(other.enUso, enUso) || other.enUso == enUso)&&(identical(other.errorNombre, errorNombre) || other.errorNombre == errorNombre)&&(identical(other.errorGrupo, errorGrupo) || other.errorGrupo == errorGrupo)&&(identical(other.fallo, fallo) || other.fallo == fallo)&&const DeepCollectionEquality().equals(other.otrosNombresPropios, _otrosNombresPropios));
}


@override
int get hashCode {
    return Object.hash(runtimeType,status,id,nombre,grupo,enUso,errorNombre,errorGrupo,fallo,const DeepCollectionEquality().hash(_otrosNombresPropios));
}

@override
String toString() {
    return 'EjercicioFormState(status: $status, id: $id, nombre: $nombre, grupo: $grupo, enUso: $enUso, errorNombre: $errorNombre, errorGrupo: $errorGrupo, fallo: $fallo, otrosNombresPropios: $otrosNombresPropios)';
}


}

/// @nodoc
abstract mixin class _$EjercicioFormStateCopyWith<$Res> implements $EjercicioFormStateCopyWith<$Res> {
  factory _$EjercicioFormStateCopyWith(_EjercicioFormState value, $Res Function(_EjercicioFormState) _then) = __$EjercicioFormStateCopyWithImpl;
@override @useResult
$Res call({
 EjercicioFormStatus status, int? id, String nombre, GrupoMuscular? grupo, bool enUso, ErrorNombre? errorNombre, bool errorGrupo, FalloFormulario? fallo, List<String> otrosNombresPropios
});




}
/// @nodoc
class __$EjercicioFormStateCopyWithImpl<$Res>
    implements _$EjercicioFormStateCopyWith<$Res> {
  __$EjercicioFormStateCopyWithImpl(this._self, this._then);

  final _EjercicioFormState _self;
  final $Res Function(_EjercicioFormState) _then;

/// Create a copy of EjercicioFormState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? id = freezed,Object? nombre = null,Object? grupo = freezed,Object? enUso = null,Object? errorNombre = freezed,Object? errorGrupo = null,Object? fallo = freezed,Object? otrosNombresPropios = null,}) {
  return _then(_EjercicioFormState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as EjercicioFormStatus,id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,nombre: null == nombre ? _self.nombre : nombre // ignore: cast_nullable_to_non_nullable
as String,grupo: freezed == grupo ? _self.grupo : grupo // ignore: cast_nullable_to_non_nullable
as GrupoMuscular?,enUso: null == enUso ? _self.enUso : enUso // ignore: cast_nullable_to_non_nullable
as bool,errorNombre: freezed == errorNombre ? _self.errorNombre : errorNombre // ignore: cast_nullable_to_non_nullable
as ErrorNombre?,errorGrupo: null == errorGrupo ? _self.errorGrupo : errorGrupo // ignore: cast_nullable_to_non_nullable
as bool,fallo: freezed == fallo ? _self.fallo : fallo // ignore: cast_nullable_to_non_nullable
as FalloFormulario?,otrosNombresPropios: null == otrosNombresPropios ? _self._otrosNombresPropios : otrosNombresPropios // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}

// dart format on
