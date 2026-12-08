// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'entrenamiento_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$EntrenamientoState {

 EntrenamientoStatus get status;/// Día mostrado (fecha local sin hora); `null` antes de la primera
/// carga.
 DateTime? get dia;/// Hoy, según el reloj, en la última carga.
 DateTime? get hoy;/// Lo previsto en la rutina para el día mostrado; `null` si no hay.
 DiaRutina? get previsto;/// Tipo de la rutina actual; `null` si no hay rutina.
 TipoRutina? get tipoRutina;/// `true` si el día mostrado tiene entrenamiento guardado.
 bool get guardado;/// Ejercicios en pantalla: lo guardado o, si no hay, lo previsto.
 List<EjercicioRealizado> get ejercicios;/// La última vez de cada ejercicio del día, por id de ejercicio.
 Map<int, UltimaVez> get ultimasVeces;/// Sesiones de cada ejercicio del día, por id, para los récords
/// (spec 007, D-3).
 Map<int, List<SesionEjercicio>> get historialRecords;/// `false` si no se pudieron cargar las sesiones: Hoy funciona sin
/// distintivos (RF-19).
 bool get conRecords; UnidadPeso get unidadPeso;/// Clave local estable de cada ejercicio, en el orden de [ejercicios]
/// (no se guarda; sirve para las `Key` de los widgets, D-8).
 List<int> get clavesEjercicio;/// Clave local estable de cada serie, por ejercicio.
 List<List<int>> get clavesSerie;/// Errores de las series con valores no válidos, por clave de serie.
 Map<int, SerieConErrores> get errores;/// `true` si falló el último guardado (RF-30).
 bool get falloGuardar;
/// Create a copy of EntrenamientoState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EntrenamientoStateCopyWith<EntrenamientoState> get copyWith => _$EntrenamientoStateCopyWithImpl<EntrenamientoState>(this as EntrenamientoState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as EntrenamientoState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EntrenamientoState&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.dia, _this.dia) || other.dia == _this.dia)&&(identical(other.hoy, _this.hoy) || other.hoy == _this.hoy)&&(identical(other.previsto, _this.previsto) || other.previsto == _this.previsto)&&(identical(other.tipoRutina, _this.tipoRutina) || other.tipoRutina == _this.tipoRutina)&&(identical(other.guardado, _this.guardado) || other.guardado == _this.guardado)&&const DeepCollectionEquality().equals(other.ejercicios, _this.ejercicios)&&const DeepCollectionEquality().equals(other.ultimasVeces, _this.ultimasVeces)&&const DeepCollectionEquality().equals(other.historialRecords, _this.historialRecords)&&(identical(other.conRecords, _this.conRecords) || other.conRecords == _this.conRecords)&&(identical(other.unidadPeso, _this.unidadPeso) || other.unidadPeso == _this.unidadPeso)&&const DeepCollectionEquality().equals(other.clavesEjercicio, _this.clavesEjercicio)&&const DeepCollectionEquality().equals(other.clavesSerie, _this.clavesSerie)&&const DeepCollectionEquality().equals(other.errores, _this.errores)&&(identical(other.falloGuardar, _this.falloGuardar) || other.falloGuardar == _this.falloGuardar));
}


@override
int get hashCode {
  final _this = this as EntrenamientoState;
  return Object.hash(runtimeType,_this.status,_this.dia,_this.hoy,_this.previsto,_this.tipoRutina,_this.guardado,const DeepCollectionEquality().hash(_this.ejercicios),const DeepCollectionEquality().hash(_this.ultimasVeces),const DeepCollectionEquality().hash(_this.historialRecords),_this.conRecords,_this.unidadPeso,const DeepCollectionEquality().hash(_this.clavesEjercicio),const DeepCollectionEquality().hash(_this.clavesSerie),const DeepCollectionEquality().hash(_this.errores),_this.falloGuardar);
}

@override
String toString() {
  final _this = this as EntrenamientoState;
  return 'EntrenamientoState(status: ${_this.status}, dia: ${_this.dia}, hoy: ${_this.hoy}, previsto: ${_this.previsto}, tipoRutina: ${_this.tipoRutina}, guardado: ${_this.guardado}, ejercicios: ${_this.ejercicios}, ultimasVeces: ${_this.ultimasVeces}, historialRecords: ${_this.historialRecords}, conRecords: ${_this.conRecords}, unidadPeso: ${_this.unidadPeso}, clavesEjercicio: ${_this.clavesEjercicio}, clavesSerie: ${_this.clavesSerie}, errores: ${_this.errores}, falloGuardar: ${_this.falloGuardar})';
}


}

/// @nodoc
abstract mixin class $EntrenamientoStateCopyWith<$Res>  {
  factory $EntrenamientoStateCopyWith(EntrenamientoState value, $Res Function(EntrenamientoState) _then) = _$EntrenamientoStateCopyWithImpl;
@useResult
$Res call({
 EntrenamientoStatus status, DateTime? dia, DateTime? hoy, DiaRutina? previsto, TipoRutina? tipoRutina, bool guardado, List<EjercicioRealizado> ejercicios, Map<int, UltimaVez> ultimasVeces, Map<int, List<SesionEjercicio>> historialRecords, bool conRecords, UnidadPeso unidadPeso, List<int> clavesEjercicio, List<List<int>> clavesSerie, Map<int, SerieConErrores> errores, bool falloGuardar
});


$DiaRutinaCopyWith<$Res>? get previsto;

}
/// @nodoc
class _$EntrenamientoStateCopyWithImpl<$Res>
    implements $EntrenamientoStateCopyWith<$Res> {
  _$EntrenamientoStateCopyWithImpl(this._self, this._then);

  final EntrenamientoState _self;
  final $Res Function(EntrenamientoState) _then;

/// Create a copy of EntrenamientoState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? dia = freezed,Object? hoy = freezed,Object? previsto = freezed,Object? tipoRutina = freezed,Object? guardado = null,Object? ejercicios = null,Object? ultimasVeces = null,Object? historialRecords = null,Object? conRecords = null,Object? unidadPeso = null,Object? clavesEjercicio = null,Object? clavesSerie = null,Object? errores = null,Object? falloGuardar = null,}) {
  return _then(EntrenamientoState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as EntrenamientoStatus,dia: freezed == dia ? _self.dia : dia // ignore: cast_nullable_to_non_nullable
as DateTime?,hoy: freezed == hoy ? _self.hoy : hoy // ignore: cast_nullable_to_non_nullable
as DateTime?,previsto: freezed == previsto ? _self.previsto : previsto // ignore: cast_nullable_to_non_nullable
as DiaRutina?,tipoRutina: freezed == tipoRutina ? _self.tipoRutina : tipoRutina // ignore: cast_nullable_to_non_nullable
as TipoRutina?,guardado: null == guardado ? _self.guardado : guardado // ignore: cast_nullable_to_non_nullable
as bool,ejercicios: null == ejercicios ? _self.ejercicios : ejercicios // ignore: cast_nullable_to_non_nullable
as List<EjercicioRealizado>,ultimasVeces: null == ultimasVeces ? _self.ultimasVeces : ultimasVeces // ignore: cast_nullable_to_non_nullable
as Map<int, UltimaVez>,historialRecords: null == historialRecords ? _self.historialRecords : historialRecords // ignore: cast_nullable_to_non_nullable
as Map<int, List<SesionEjercicio>>,conRecords: null == conRecords ? _self.conRecords : conRecords // ignore: cast_nullable_to_non_nullable
as bool,unidadPeso: null == unidadPeso ? _self.unidadPeso : unidadPeso // ignore: cast_nullable_to_non_nullable
as UnidadPeso,clavesEjercicio: null == clavesEjercicio ? _self.clavesEjercicio : clavesEjercicio // ignore: cast_nullable_to_non_nullable
as List<int>,clavesSerie: null == clavesSerie ? _self.clavesSerie : clavesSerie // ignore: cast_nullable_to_non_nullable
as List<List<int>>,errores: null == errores ? _self.errores : errores // ignore: cast_nullable_to_non_nullable
as Map<int, SerieConErrores>,falloGuardar: null == falloGuardar ? _self.falloGuardar : falloGuardar // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of EntrenamientoState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DiaRutinaCopyWith<$Res>? get previsto {
    if (_self.previsto == null) {
    return null;
  }

  return $DiaRutinaCopyWith<$Res>(_self.previsto!, (value) {
    return _then(_self.copyWith(previsto: value));
  });
}
}


/// Adds pattern-matching-related methods to [EntrenamientoState].
extension EntrenamientoStatePatterns on EntrenamientoState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EntrenamientoState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EntrenamientoState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EntrenamientoState value)  $default,){
final _that = this;
switch (_that) {
case _EntrenamientoState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EntrenamientoState value)?  $default,){
final _that = this;
switch (_that) {
case _EntrenamientoState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( EntrenamientoStatus status,  DateTime? dia,  DateTime? hoy,  DiaRutina? previsto,  TipoRutina? tipoRutina,  bool guardado,  List<EjercicioRealizado> ejercicios,  Map<int, UltimaVez> ultimasVeces,  Map<int, List<SesionEjercicio>> historialRecords,  bool conRecords,  UnidadPeso unidadPeso,  List<int> clavesEjercicio,  List<List<int>> clavesSerie,  Map<int, SerieConErrores> errores,  bool falloGuardar)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EntrenamientoState() when $default != null:
return $default(_that.status,_that.dia,_that.hoy,_that.previsto,_that.tipoRutina,_that.guardado,_that.ejercicios,_that.ultimasVeces,_that.historialRecords,_that.conRecords,_that.unidadPeso,_that.clavesEjercicio,_that.clavesSerie,_that.errores,_that.falloGuardar);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( EntrenamientoStatus status,  DateTime? dia,  DateTime? hoy,  DiaRutina? previsto,  TipoRutina? tipoRutina,  bool guardado,  List<EjercicioRealizado> ejercicios,  Map<int, UltimaVez> ultimasVeces,  Map<int, List<SesionEjercicio>> historialRecords,  bool conRecords,  UnidadPeso unidadPeso,  List<int> clavesEjercicio,  List<List<int>> clavesSerie,  Map<int, SerieConErrores> errores,  bool falloGuardar)  $default,) {final _that = this;
switch (_that) {
case _EntrenamientoState():
return $default(_that.status,_that.dia,_that.hoy,_that.previsto,_that.tipoRutina,_that.guardado,_that.ejercicios,_that.ultimasVeces,_that.historialRecords,_that.conRecords,_that.unidadPeso,_that.clavesEjercicio,_that.clavesSerie,_that.errores,_that.falloGuardar);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( EntrenamientoStatus status,  DateTime? dia,  DateTime? hoy,  DiaRutina? previsto,  TipoRutina? tipoRutina,  bool guardado,  List<EjercicioRealizado> ejercicios,  Map<int, UltimaVez> ultimasVeces,  Map<int, List<SesionEjercicio>> historialRecords,  bool conRecords,  UnidadPeso unidadPeso,  List<int> clavesEjercicio,  List<List<int>> clavesSerie,  Map<int, SerieConErrores> errores,  bool falloGuardar)?  $default,) {final _that = this;
switch (_that) {
case _EntrenamientoState() when $default != null:
return $default(_that.status,_that.dia,_that.hoy,_that.previsto,_that.tipoRutina,_that.guardado,_that.ejercicios,_that.ultimasVeces,_that.historialRecords,_that.conRecords,_that.unidadPeso,_that.clavesEjercicio,_that.clavesSerie,_that.errores,_that.falloGuardar);case _:
  return null;

}
}

}

/// @nodoc


class _EntrenamientoState extends EntrenamientoState {
  const _EntrenamientoState({this.status = EntrenamientoStatus.cargando, this.dia, this.hoy, this.previsto, this.tipoRutina, this.guardado = false,  List<EjercicioRealizado> ejercicios = const <EjercicioRealizado>[],  Map<int, UltimaVez> ultimasVeces = const <int, UltimaVez>{},  Map<int, List<SesionEjercicio>> historialRecords = const <int, List<SesionEjercicio>>{}, this.conRecords = false, this.unidadPeso = UnidadPeso.kg,  List<int> clavesEjercicio = const <int>[],  List<List<int>> clavesSerie = const <List<int>>[],  Map<int, SerieConErrores> errores = const <int, SerieConErrores>{}, this.falloGuardar = false}): _ejercicios = ejercicios,_ultimasVeces = ultimasVeces,_historialRecords = historialRecords,_clavesEjercicio = clavesEjercicio,_clavesSerie = clavesSerie,_errores = errores,super._();
  

@override@JsonKey() final  EntrenamientoStatus status;
/// Día mostrado (fecha local sin hora); `null` antes de la primera
/// carga.
@override final  DateTime? dia;
/// Hoy, según el reloj, en la última carga.
@override final  DateTime? hoy;
/// Lo previsto en la rutina para el día mostrado; `null` si no hay.
@override final  DiaRutina? previsto;
/// Tipo de la rutina actual; `null` si no hay rutina.
@override final  TipoRutina? tipoRutina;
/// `true` si el día mostrado tiene entrenamiento guardado.
@override@JsonKey() final  bool guardado;
/// Ejercicios en pantalla: lo guardado o, si no hay, lo previsto.
 final  List<EjercicioRealizado> _ejercicios;
/// Ejercicios en pantalla: lo guardado o, si no hay, lo previsto.
@override@JsonKey() List<EjercicioRealizado> get ejercicios {
  if (_ejercicios is EqualUnmodifiableListView) return _ejercicios;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_ejercicios);
}

/// La última vez de cada ejercicio del día, por id de ejercicio.
 final  Map<int, UltimaVez> _ultimasVeces;
/// La última vez de cada ejercicio del día, por id de ejercicio.
@override@JsonKey() Map<int, UltimaVez> get ultimasVeces {
  if (_ultimasVeces is EqualUnmodifiableMapView) return _ultimasVeces;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_ultimasVeces);
}

/// Sesiones de cada ejercicio del día, por id, para los récords
/// (spec 007, D-3).
 final  Map<int, List<SesionEjercicio>> _historialRecords;
/// Sesiones de cada ejercicio del día, por id, para los récords
/// (spec 007, D-3).
@override@JsonKey() Map<int, List<SesionEjercicio>> get historialRecords {
  if (_historialRecords is EqualUnmodifiableMapView) return _historialRecords;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_historialRecords);
}

/// `false` si no se pudieron cargar las sesiones: Hoy funciona sin
/// distintivos (RF-19).
@override@JsonKey() final  bool conRecords;
@override@JsonKey() final  UnidadPeso unidadPeso;
/// Clave local estable de cada ejercicio, en el orden de [ejercicios]
/// (no se guarda; sirve para las `Key` de los widgets, D-8).
 final  List<int> _clavesEjercicio;
/// Clave local estable de cada ejercicio, en el orden de [ejercicios]
/// (no se guarda; sirve para las `Key` de los widgets, D-8).
@override@JsonKey() List<int> get clavesEjercicio {
  if (_clavesEjercicio is EqualUnmodifiableListView) return _clavesEjercicio;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_clavesEjercicio);
}

/// Clave local estable de cada serie, por ejercicio.
 final  List<List<int>> _clavesSerie;
/// Clave local estable de cada serie, por ejercicio.
@override@JsonKey() List<List<int>> get clavesSerie {
  if (_clavesSerie is EqualUnmodifiableListView) return _clavesSerie;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_clavesSerie);
}

/// Errores de las series con valores no válidos, por clave de serie.
 final  Map<int, SerieConErrores> _errores;
/// Errores de las series con valores no válidos, por clave de serie.
@override@JsonKey() Map<int, SerieConErrores> get errores {
  if (_errores is EqualUnmodifiableMapView) return _errores;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_errores);
}

/// `true` si falló el último guardado (RF-30).
@override@JsonKey() final  bool falloGuardar;

/// Create a copy of EntrenamientoState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EntrenamientoStateCopyWith<_EntrenamientoState> get copyWith => __$EntrenamientoStateCopyWithImpl<_EntrenamientoState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _EntrenamientoState&&(identical(other.status, status) || other.status == status)&&(identical(other.dia, dia) || other.dia == dia)&&(identical(other.hoy, hoy) || other.hoy == hoy)&&(identical(other.previsto, previsto) || other.previsto == previsto)&&(identical(other.tipoRutina, tipoRutina) || other.tipoRutina == tipoRutina)&&(identical(other.guardado, guardado) || other.guardado == guardado)&&const DeepCollectionEquality().equals(other.ejercicios, _ejercicios)&&const DeepCollectionEquality().equals(other.ultimasVeces, _ultimasVeces)&&const DeepCollectionEquality().equals(other.historialRecords, _historialRecords)&&(identical(other.conRecords, conRecords) || other.conRecords == conRecords)&&(identical(other.unidadPeso, unidadPeso) || other.unidadPeso == unidadPeso)&&const DeepCollectionEquality().equals(other.clavesEjercicio, _clavesEjercicio)&&const DeepCollectionEquality().equals(other.clavesSerie, _clavesSerie)&&const DeepCollectionEquality().equals(other.errores, _errores)&&(identical(other.falloGuardar, falloGuardar) || other.falloGuardar == falloGuardar));
}


@override
int get hashCode {
    return Object.hash(runtimeType,status,dia,hoy,previsto,tipoRutina,guardado,const DeepCollectionEquality().hash(_ejercicios),const DeepCollectionEquality().hash(_ultimasVeces),const DeepCollectionEquality().hash(_historialRecords),conRecords,unidadPeso,const DeepCollectionEquality().hash(_clavesEjercicio),const DeepCollectionEquality().hash(_clavesSerie),const DeepCollectionEquality().hash(_errores),falloGuardar);
}

@override
String toString() {
    return 'EntrenamientoState(status: $status, dia: $dia, hoy: $hoy, previsto: $previsto, tipoRutina: $tipoRutina, guardado: $guardado, ejercicios: $ejercicios, ultimasVeces: $ultimasVeces, historialRecords: $historialRecords, conRecords: $conRecords, unidadPeso: $unidadPeso, clavesEjercicio: $clavesEjercicio, clavesSerie: $clavesSerie, errores: $errores, falloGuardar: $falloGuardar)';
}


}

/// @nodoc
abstract mixin class _$EntrenamientoStateCopyWith<$Res> implements $EntrenamientoStateCopyWith<$Res> {
  factory _$EntrenamientoStateCopyWith(_EntrenamientoState value, $Res Function(_EntrenamientoState) _then) = __$EntrenamientoStateCopyWithImpl;
@override @useResult
$Res call({
 EntrenamientoStatus status, DateTime? dia, DateTime? hoy, DiaRutina? previsto, TipoRutina? tipoRutina, bool guardado, List<EjercicioRealizado> ejercicios, Map<int, UltimaVez> ultimasVeces, Map<int, List<SesionEjercicio>> historialRecords, bool conRecords, UnidadPeso unidadPeso, List<int> clavesEjercicio, List<List<int>> clavesSerie, Map<int, SerieConErrores> errores, bool falloGuardar
});


@override $DiaRutinaCopyWith<$Res>? get previsto;

}
/// @nodoc
class __$EntrenamientoStateCopyWithImpl<$Res>
    implements _$EntrenamientoStateCopyWith<$Res> {
  __$EntrenamientoStateCopyWithImpl(this._self, this._then);

  final _EntrenamientoState _self;
  final $Res Function(_EntrenamientoState) _then;

/// Create a copy of EntrenamientoState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? dia = freezed,Object? hoy = freezed,Object? previsto = freezed,Object? tipoRutina = freezed,Object? guardado = null,Object? ejercicios = null,Object? ultimasVeces = null,Object? historialRecords = null,Object? conRecords = null,Object? unidadPeso = null,Object? clavesEjercicio = null,Object? clavesSerie = null,Object? errores = null,Object? falloGuardar = null,}) {
  return _then(_EntrenamientoState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as EntrenamientoStatus,dia: freezed == dia ? _self.dia : dia // ignore: cast_nullable_to_non_nullable
as DateTime?,hoy: freezed == hoy ? _self.hoy : hoy // ignore: cast_nullable_to_non_nullable
as DateTime?,previsto: freezed == previsto ? _self.previsto : previsto // ignore: cast_nullable_to_non_nullable
as DiaRutina?,tipoRutina: freezed == tipoRutina ? _self.tipoRutina : tipoRutina // ignore: cast_nullable_to_non_nullable
as TipoRutina?,guardado: null == guardado ? _self.guardado : guardado // ignore: cast_nullable_to_non_nullable
as bool,ejercicios: null == ejercicios ? _self._ejercicios : ejercicios // ignore: cast_nullable_to_non_nullable
as List<EjercicioRealizado>,ultimasVeces: null == ultimasVeces ? _self._ultimasVeces : ultimasVeces // ignore: cast_nullable_to_non_nullable
as Map<int, UltimaVez>,historialRecords: null == historialRecords ? _self._historialRecords : historialRecords // ignore: cast_nullable_to_non_nullable
as Map<int, List<SesionEjercicio>>,conRecords: null == conRecords ? _self.conRecords : conRecords // ignore: cast_nullable_to_non_nullable
as bool,unidadPeso: null == unidadPeso ? _self.unidadPeso : unidadPeso // ignore: cast_nullable_to_non_nullable
as UnidadPeso,clavesEjercicio: null == clavesEjercicio ? _self._clavesEjercicio : clavesEjercicio // ignore: cast_nullable_to_non_nullable
as List<int>,clavesSerie: null == clavesSerie ? _self._clavesSerie : clavesSerie // ignore: cast_nullable_to_non_nullable
as List<List<int>>,errores: null == errores ? _self._errores : errores // ignore: cast_nullable_to_non_nullable
as Map<int, SerieConErrores>,falloGuardar: null == falloGuardar ? _self.falloGuardar : falloGuardar // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of EntrenamientoState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DiaRutinaCopyWith<$Res>? get previsto {
    if (_self.previsto == null) {
    return null;
  }

  return $DiaRutinaCopyWith<$Res>(_self.previsto!, (value) {
    return _then(_self.copyWith(previsto: value));
  });
}
}

// dart format on
