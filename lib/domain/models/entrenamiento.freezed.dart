// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'entrenamiento.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Serie {

/// Peso en kg; `null` si aún no se ha escrito (se guarda como 0,
/// peso corporal; RF-16 y D-4).
 double? get pesoKg; int get reps; bool get hecha;
/// Create a copy of Serie
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SerieCopyWith<Serie> get copyWith => _$SerieCopyWithImpl<Serie>(this as Serie, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Serie;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Serie&&(identical(other.pesoKg, _this.pesoKg) || other.pesoKg == _this.pesoKg)&&(identical(other.reps, _this.reps) || other.reps == _this.reps)&&(identical(other.hecha, _this.hecha) || other.hecha == _this.hecha));
}


@override
int get hashCode {
  final _this = this as Serie;
  return Object.hash(runtimeType,_this.pesoKg,_this.reps,_this.hecha);
}

@override
String toString() {
  final _this = this as Serie;
  return 'Serie(pesoKg: ${_this.pesoKg}, reps: ${_this.reps}, hecha: ${_this.hecha})';
}


}

/// @nodoc
abstract mixin class $SerieCopyWith<$Res>  {
  factory $SerieCopyWith(Serie value, $Res Function(Serie) _then) = _$SerieCopyWithImpl;
@useResult
$Res call({
 double? pesoKg, int reps, bool hecha
});




}
/// @nodoc
class _$SerieCopyWithImpl<$Res>
    implements $SerieCopyWith<$Res> {
  _$SerieCopyWithImpl(this._self, this._then);

  final Serie _self;
  final $Res Function(Serie) _then;

/// Create a copy of Serie
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? pesoKg = freezed,Object? reps = null,Object? hecha = null,}) {
  return _then(Serie(
pesoKg: freezed == pesoKg ? _self.pesoKg : pesoKg // ignore: cast_nullable_to_non_nullable
as double?,reps: null == reps ? _self.reps : reps // ignore: cast_nullable_to_non_nullable
as int,hecha: null == hecha ? _self.hecha : hecha // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [Serie].
extension SeriePatterns on Serie {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Serie value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Serie() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Serie value)  $default,){
final _that = this;
switch (_that) {
case _Serie():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Serie value)?  $default,){
final _that = this;
switch (_that) {
case _Serie() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( double? pesoKg,  int reps,  bool hecha)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Serie() when $default != null:
return $default(_that.pesoKg,_that.reps,_that.hecha);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( double? pesoKg,  int reps,  bool hecha)  $default,) {final _that = this;
switch (_that) {
case _Serie():
return $default(_that.pesoKg,_that.reps,_that.hecha);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( double? pesoKg,  int reps,  bool hecha)?  $default,) {final _that = this;
switch (_that) {
case _Serie() when $default != null:
return $default(_that.pesoKg,_that.reps,_that.hecha);case _:
  return null;

}
}

}

/// @nodoc


class _Serie implements Serie {
  const _Serie({this.pesoKg, required this.reps, this.hecha = false});
  

/// Peso en kg; `null` si aún no se ha escrito (se guarda como 0,
/// peso corporal; RF-16 y D-4).
@override final  double? pesoKg;
@override final  int reps;
@override@JsonKey() final  bool hecha;

/// Create a copy of Serie
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SerieCopyWith<_Serie> get copyWith => __$SerieCopyWithImpl<_Serie>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Serie&&(identical(other.pesoKg, pesoKg) || other.pesoKg == pesoKg)&&(identical(other.reps, reps) || other.reps == reps)&&(identical(other.hecha, hecha) || other.hecha == hecha));
}


@override
int get hashCode {
    return Object.hash(runtimeType,pesoKg,reps,hecha);
}

@override
String toString() {
    return 'Serie(pesoKg: $pesoKg, reps: $reps, hecha: $hecha)';
}


}

/// @nodoc
abstract mixin class _$SerieCopyWith<$Res> implements $SerieCopyWith<$Res> {
  factory _$SerieCopyWith(_Serie value, $Res Function(_Serie) _then) = __$SerieCopyWithImpl;
@override @useResult
$Res call({
 double? pesoKg, int reps, bool hecha
});




}
/// @nodoc
class __$SerieCopyWithImpl<$Res>
    implements _$SerieCopyWith<$Res> {
  __$SerieCopyWithImpl(this._self, this._then);

  final _Serie _self;
  final $Res Function(_Serie) _then;

/// Create a copy of Serie
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? pesoKg = freezed,Object? reps = null,Object? hecha = null,}) {
  return _then(_Serie(
pesoKg: freezed == pesoKg ? _self.pesoKg : pesoKg // ignore: cast_nullable_to_non_nullable
as double?,reps: null == reps ? _self.reps : reps // ignore: cast_nullable_to_non_nullable
as int,hecha: null == hecha ? _self.hecha : hecha // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc
mixin _$EjercicioRealizado {

 Ejercicio get ejercicio; List<Serie> get series;
/// Create a copy of EjercicioRealizado
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EjercicioRealizadoCopyWith<EjercicioRealizado> get copyWith => _$EjercicioRealizadoCopyWithImpl<EjercicioRealizado>(this as EjercicioRealizado, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as EjercicioRealizado;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EjercicioRealizado&&(identical(other.ejercicio, _this.ejercicio) || other.ejercicio == _this.ejercicio)&&const DeepCollectionEquality().equals(other.series, _this.series));
}


@override
int get hashCode {
  final _this = this as EjercicioRealizado;
  return Object.hash(runtimeType,_this.ejercicio,const DeepCollectionEquality().hash(_this.series));
}

@override
String toString() {
  final _this = this as EjercicioRealizado;
  return 'EjercicioRealizado(ejercicio: ${_this.ejercicio}, series: ${_this.series})';
}


}

/// @nodoc
abstract mixin class $EjercicioRealizadoCopyWith<$Res>  {
  factory $EjercicioRealizadoCopyWith(EjercicioRealizado value, $Res Function(EjercicioRealizado) _then) = _$EjercicioRealizadoCopyWithImpl;
@useResult
$Res call({
 Ejercicio ejercicio, List<Serie> series
});


$EjercicioCopyWith<$Res> get ejercicio;

}
/// @nodoc
class _$EjercicioRealizadoCopyWithImpl<$Res>
    implements $EjercicioRealizadoCopyWith<$Res> {
  _$EjercicioRealizadoCopyWithImpl(this._self, this._then);

  final EjercicioRealizado _self;
  final $Res Function(EjercicioRealizado) _then;

/// Create a copy of EjercicioRealizado
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? ejercicio = null,Object? series = null,}) {
  return _then(EjercicioRealizado(
ejercicio: null == ejercicio ? _self.ejercicio : ejercicio // ignore: cast_nullable_to_non_nullable
as Ejercicio,series: null == series ? _self.series : series // ignore: cast_nullable_to_non_nullable
as List<Serie>,
  ));
}
/// Create a copy of EjercicioRealizado
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EjercicioCopyWith<$Res> get ejercicio {
  
  return $EjercicioCopyWith<$Res>(_self.ejercicio, (value) {
    return _then(_self.copyWith(ejercicio: value));
  });
}
}


/// Adds pattern-matching-related methods to [EjercicioRealizado].
extension EjercicioRealizadoPatterns on EjercicioRealizado {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EjercicioRealizado value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EjercicioRealizado() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EjercicioRealizado value)  $default,){
final _that = this;
switch (_that) {
case _EjercicioRealizado():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EjercicioRealizado value)?  $default,){
final _that = this;
switch (_that) {
case _EjercicioRealizado() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Ejercicio ejercicio,  List<Serie> series)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EjercicioRealizado() when $default != null:
return $default(_that.ejercicio,_that.series);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Ejercicio ejercicio,  List<Serie> series)  $default,) {final _that = this;
switch (_that) {
case _EjercicioRealizado():
return $default(_that.ejercicio,_that.series);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Ejercicio ejercicio,  List<Serie> series)?  $default,) {final _that = this;
switch (_that) {
case _EjercicioRealizado() when $default != null:
return $default(_that.ejercicio,_that.series);case _:
  return null;

}
}

}

/// @nodoc


class _EjercicioRealizado implements EjercicioRealizado {
  const _EjercicioRealizado({required this.ejercicio,  List<Serie> series = const <Serie>[]}): _series = series;
  

@override final  Ejercicio ejercicio;
 final  List<Serie> _series;
@override@JsonKey() List<Serie> get series {
  if (_series is EqualUnmodifiableListView) return _series;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_series);
}


/// Create a copy of EjercicioRealizado
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EjercicioRealizadoCopyWith<_EjercicioRealizado> get copyWith => __$EjercicioRealizadoCopyWithImpl<_EjercicioRealizado>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _EjercicioRealizado&&(identical(other.ejercicio, ejercicio) || other.ejercicio == ejercicio)&&const DeepCollectionEquality().equals(other.series, _series));
}


@override
int get hashCode {
    return Object.hash(runtimeType,ejercicio,const DeepCollectionEquality().hash(_series));
}

@override
String toString() {
    return 'EjercicioRealizado(ejercicio: $ejercicio, series: $series)';
}


}

/// @nodoc
abstract mixin class _$EjercicioRealizadoCopyWith<$Res> implements $EjercicioRealizadoCopyWith<$Res> {
  factory _$EjercicioRealizadoCopyWith(_EjercicioRealizado value, $Res Function(_EjercicioRealizado) _then) = __$EjercicioRealizadoCopyWithImpl;
@override @useResult
$Res call({
 Ejercicio ejercicio, List<Serie> series
});


@override $EjercicioCopyWith<$Res> get ejercicio;

}
/// @nodoc
class __$EjercicioRealizadoCopyWithImpl<$Res>
    implements _$EjercicioRealizadoCopyWith<$Res> {
  __$EjercicioRealizadoCopyWithImpl(this._self, this._then);

  final _EjercicioRealizado _self;
  final $Res Function(_EjercicioRealizado) _then;

/// Create a copy of EjercicioRealizado
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? ejercicio = null,Object? series = null,}) {
  return _then(_EjercicioRealizado(
ejercicio: null == ejercicio ? _self.ejercicio : ejercicio // ignore: cast_nullable_to_non_nullable
as Ejercicio,series: null == series ? _self._series : series // ignore: cast_nullable_to_non_nullable
as List<Serie>,
  ));
}

/// Create a copy of EjercicioRealizado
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
mixin _$Entrenamiento {

/// Fecha local sin hora.
 DateTime get dia; List<EjercicioRealizado> get ejercicios;
/// Create a copy of Entrenamiento
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EntrenamientoCopyWith<Entrenamiento> get copyWith => _$EntrenamientoCopyWithImpl<Entrenamiento>(this as Entrenamiento, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Entrenamiento;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Entrenamiento&&(identical(other.dia, _this.dia) || other.dia == _this.dia)&&const DeepCollectionEquality().equals(other.ejercicios, _this.ejercicios));
}


@override
int get hashCode {
  final _this = this as Entrenamiento;
  return Object.hash(runtimeType,_this.dia,const DeepCollectionEquality().hash(_this.ejercicios));
}

@override
String toString() {
  final _this = this as Entrenamiento;
  return 'Entrenamiento(dia: ${_this.dia}, ejercicios: ${_this.ejercicios})';
}


}

/// @nodoc
abstract mixin class $EntrenamientoCopyWith<$Res>  {
  factory $EntrenamientoCopyWith(Entrenamiento value, $Res Function(Entrenamiento) _then) = _$EntrenamientoCopyWithImpl;
@useResult
$Res call({
 DateTime dia, List<EjercicioRealizado> ejercicios
});




}
/// @nodoc
class _$EntrenamientoCopyWithImpl<$Res>
    implements $EntrenamientoCopyWith<$Res> {
  _$EntrenamientoCopyWithImpl(this._self, this._then);

  final Entrenamiento _self;
  final $Res Function(Entrenamiento) _then;

/// Create a copy of Entrenamiento
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? dia = null,Object? ejercicios = null,}) {
  return _then(Entrenamiento(
dia: null == dia ? _self.dia : dia // ignore: cast_nullable_to_non_nullable
as DateTime,ejercicios: null == ejercicios ? _self.ejercicios : ejercicios // ignore: cast_nullable_to_non_nullable
as List<EjercicioRealizado>,
  ));
}

}


/// Adds pattern-matching-related methods to [Entrenamiento].
extension EntrenamientoPatterns on Entrenamiento {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Entrenamiento value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Entrenamiento() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Entrenamiento value)  $default,){
final _that = this;
switch (_that) {
case _Entrenamiento():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Entrenamiento value)?  $default,){
final _that = this;
switch (_that) {
case _Entrenamiento() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( DateTime dia,  List<EjercicioRealizado> ejercicios)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Entrenamiento() when $default != null:
return $default(_that.dia,_that.ejercicios);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( DateTime dia,  List<EjercicioRealizado> ejercicios)  $default,) {final _that = this;
switch (_that) {
case _Entrenamiento():
return $default(_that.dia,_that.ejercicios);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( DateTime dia,  List<EjercicioRealizado> ejercicios)?  $default,) {final _that = this;
switch (_that) {
case _Entrenamiento() when $default != null:
return $default(_that.dia,_that.ejercicios);case _:
  return null;

}
}

}

/// @nodoc


class _Entrenamiento implements Entrenamiento {
  const _Entrenamiento({required this.dia,  List<EjercicioRealizado> ejercicios = const <EjercicioRealizado>[]}): _ejercicios = ejercicios;
  

/// Fecha local sin hora.
@override final  DateTime dia;
 final  List<EjercicioRealizado> _ejercicios;
@override@JsonKey() List<EjercicioRealizado> get ejercicios {
  if (_ejercicios is EqualUnmodifiableListView) return _ejercicios;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_ejercicios);
}


/// Create a copy of Entrenamiento
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EntrenamientoCopyWith<_Entrenamiento> get copyWith => __$EntrenamientoCopyWithImpl<_Entrenamiento>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Entrenamiento&&(identical(other.dia, dia) || other.dia == dia)&&const DeepCollectionEquality().equals(other.ejercicios, _ejercicios));
}


@override
int get hashCode {
    return Object.hash(runtimeType,dia,const DeepCollectionEquality().hash(_ejercicios));
}

@override
String toString() {
    return 'Entrenamiento(dia: $dia, ejercicios: $ejercicios)';
}


}

/// @nodoc
abstract mixin class _$EntrenamientoCopyWith<$Res> implements $EntrenamientoCopyWith<$Res> {
  factory _$EntrenamientoCopyWith(_Entrenamiento value, $Res Function(_Entrenamiento) _then) = __$EntrenamientoCopyWithImpl;
@override @useResult
$Res call({
 DateTime dia, List<EjercicioRealizado> ejercicios
});




}
/// @nodoc
class __$EntrenamientoCopyWithImpl<$Res>
    implements _$EntrenamientoCopyWith<$Res> {
  __$EntrenamientoCopyWithImpl(this._self, this._then);

  final _Entrenamiento _self;
  final $Res Function(_Entrenamiento) _then;

/// Create a copy of Entrenamiento
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? dia = null,Object? ejercicios = null,}) {
  return _then(_Entrenamiento(
dia: null == dia ? _self.dia : dia // ignore: cast_nullable_to_non_nullable
as DateTime,ejercicios: null == ejercicios ? _self._ejercicios : ejercicios // ignore: cast_nullable_to_non_nullable
as List<EjercicioRealizado>,
  ));
}


}

/// @nodoc
mixin _$UltimaVez {

 DateTime get dia; List<Serie> get series;
/// Create a copy of UltimaVez
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UltimaVezCopyWith<UltimaVez> get copyWith => _$UltimaVezCopyWithImpl<UltimaVez>(this as UltimaVez, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as UltimaVez;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UltimaVez&&(identical(other.dia, _this.dia) || other.dia == _this.dia)&&const DeepCollectionEquality().equals(other.series, _this.series));
}


@override
int get hashCode {
  final _this = this as UltimaVez;
  return Object.hash(runtimeType,_this.dia,const DeepCollectionEquality().hash(_this.series));
}

@override
String toString() {
  final _this = this as UltimaVez;
  return 'UltimaVez(dia: ${_this.dia}, series: ${_this.series})';
}


}

/// @nodoc
abstract mixin class $UltimaVezCopyWith<$Res>  {
  factory $UltimaVezCopyWith(UltimaVez value, $Res Function(UltimaVez) _then) = _$UltimaVezCopyWithImpl;
@useResult
$Res call({
 DateTime dia, List<Serie> series
});




}
/// @nodoc
class _$UltimaVezCopyWithImpl<$Res>
    implements $UltimaVezCopyWith<$Res> {
  _$UltimaVezCopyWithImpl(this._self, this._then);

  final UltimaVez _self;
  final $Res Function(UltimaVez) _then;

/// Create a copy of UltimaVez
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? dia = null,Object? series = null,}) {
  return _then(UltimaVez(
dia: null == dia ? _self.dia : dia // ignore: cast_nullable_to_non_nullable
as DateTime,series: null == series ? _self.series : series // ignore: cast_nullable_to_non_nullable
as List<Serie>,
  ));
}

}


/// Adds pattern-matching-related methods to [UltimaVez].
extension UltimaVezPatterns on UltimaVez {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UltimaVez value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UltimaVez() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UltimaVez value)  $default,){
final _that = this;
switch (_that) {
case _UltimaVez():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UltimaVez value)?  $default,){
final _that = this;
switch (_that) {
case _UltimaVez() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( DateTime dia,  List<Serie> series)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UltimaVez() when $default != null:
return $default(_that.dia,_that.series);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( DateTime dia,  List<Serie> series)  $default,) {final _that = this;
switch (_that) {
case _UltimaVez():
return $default(_that.dia,_that.series);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( DateTime dia,  List<Serie> series)?  $default,) {final _that = this;
switch (_that) {
case _UltimaVez() when $default != null:
return $default(_that.dia,_that.series);case _:
  return null;

}
}

}

/// @nodoc


class _UltimaVez implements UltimaVez {
  const _UltimaVez({required this.dia, required  List<Serie> series}): _series = series;
  

@override final  DateTime dia;
 final  List<Serie> _series;
@override List<Serie> get series {
  if (_series is EqualUnmodifiableListView) return _series;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_series);
}


/// Create a copy of UltimaVez
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UltimaVezCopyWith<_UltimaVez> get copyWith => __$UltimaVezCopyWithImpl<_UltimaVez>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _UltimaVez&&(identical(other.dia, dia) || other.dia == dia)&&const DeepCollectionEquality().equals(other.series, _series));
}


@override
int get hashCode {
    return Object.hash(runtimeType,dia,const DeepCollectionEquality().hash(_series));
}

@override
String toString() {
    return 'UltimaVez(dia: $dia, series: $series)';
}


}

/// @nodoc
abstract mixin class _$UltimaVezCopyWith<$Res> implements $UltimaVezCopyWith<$Res> {
  factory _$UltimaVezCopyWith(_UltimaVez value, $Res Function(_UltimaVez) _then) = __$UltimaVezCopyWithImpl;
@override @useResult
$Res call({
 DateTime dia, List<Serie> series
});




}
/// @nodoc
class __$UltimaVezCopyWithImpl<$Res>
    implements _$UltimaVezCopyWith<$Res> {
  __$UltimaVezCopyWithImpl(this._self, this._then);

  final _UltimaVez _self;
  final $Res Function(_UltimaVez) _then;

/// Create a copy of UltimaVez
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? dia = null,Object? series = null,}) {
  return _then(_UltimaVez(
dia: null == dia ? _self.dia : dia // ignore: cast_nullable_to_non_nullable
as DateTime,series: null == series ? _self._series : series // ignore: cast_nullable_to_non_nullable
as List<Serie>,
  ));
}


}

// dart format on
