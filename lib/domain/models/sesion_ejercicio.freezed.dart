// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'sesion_ejercicio.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SesionEjercicio {

/// Fecha local sin hora.
 DateTime get dia;/// Solo las series hechas, en orden.
 List<Serie> get series;
/// Create a copy of SesionEjercicio
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SesionEjercicioCopyWith<SesionEjercicio> get copyWith => _$SesionEjercicioCopyWithImpl<SesionEjercicio>(this as SesionEjercicio, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as SesionEjercicio;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SesionEjercicio&&(identical(other.dia, _this.dia) || other.dia == _this.dia)&&const DeepCollectionEquality().equals(other.series, _this.series));
}


@override
int get hashCode {
  final _this = this as SesionEjercicio;
  return Object.hash(runtimeType,_this.dia,const DeepCollectionEquality().hash(_this.series));
}

@override
String toString() {
  final _this = this as SesionEjercicio;
  return 'SesionEjercicio(dia: ${_this.dia}, series: ${_this.series})';
}


}

/// @nodoc
abstract mixin class $SesionEjercicioCopyWith<$Res>  {
  factory $SesionEjercicioCopyWith(SesionEjercicio value, $Res Function(SesionEjercicio) _then) = _$SesionEjercicioCopyWithImpl;
@useResult
$Res call({
 DateTime dia, List<Serie> series
});




}
/// @nodoc
class _$SesionEjercicioCopyWithImpl<$Res>
    implements $SesionEjercicioCopyWith<$Res> {
  _$SesionEjercicioCopyWithImpl(this._self, this._then);

  final SesionEjercicio _self;
  final $Res Function(SesionEjercicio) _then;

/// Create a copy of SesionEjercicio
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? dia = null,Object? series = null,}) {
  return _then(SesionEjercicio(
dia: null == dia ? _self.dia : dia // ignore: cast_nullable_to_non_nullable
as DateTime,series: null == series ? _self.series : series // ignore: cast_nullable_to_non_nullable
as List<Serie>,
  ));
}

}


/// Adds pattern-matching-related methods to [SesionEjercicio].
extension SesionEjercicioPatterns on SesionEjercicio {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SesionEjercicio value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SesionEjercicio() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SesionEjercicio value)  $default,){
final _that = this;
switch (_that) {
case _SesionEjercicio():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SesionEjercicio value)?  $default,){
final _that = this;
switch (_that) {
case _SesionEjercicio() when $default != null:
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
case _SesionEjercicio() when $default != null:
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
case _SesionEjercicio():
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
case _SesionEjercicio() when $default != null:
return $default(_that.dia,_that.series);case _:
  return null;

}
}

}

/// @nodoc


class _SesionEjercicio implements SesionEjercicio {
  const _SesionEjercicio({required this.dia, required  List<Serie> series}): _series = series;
  

/// Fecha local sin hora.
@override final  DateTime dia;
/// Solo las series hechas, en orden.
 final  List<Serie> _series;
/// Solo las series hechas, en orden.
@override List<Serie> get series {
  if (_series is EqualUnmodifiableListView) return _series;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_series);
}


/// Create a copy of SesionEjercicio
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SesionEjercicioCopyWith<_SesionEjercicio> get copyWith => __$SesionEjercicioCopyWithImpl<_SesionEjercicio>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SesionEjercicio&&(identical(other.dia, dia) || other.dia == dia)&&const DeepCollectionEquality().equals(other.series, _series));
}


@override
int get hashCode {
    return Object.hash(runtimeType,dia,const DeepCollectionEquality().hash(_series));
}

@override
String toString() {
    return 'SesionEjercicio(dia: $dia, series: $series)';
}


}

/// @nodoc
abstract mixin class _$SesionEjercicioCopyWith<$Res> implements $SesionEjercicioCopyWith<$Res> {
  factory _$SesionEjercicioCopyWith(_SesionEjercicio value, $Res Function(_SesionEjercicio) _then) = __$SesionEjercicioCopyWithImpl;
@override @useResult
$Res call({
 DateTime dia, List<Serie> series
});




}
/// @nodoc
class __$SesionEjercicioCopyWithImpl<$Res>
    implements _$SesionEjercicioCopyWith<$Res> {
  __$SesionEjercicioCopyWithImpl(this._self, this._then);

  final _SesionEjercicio _self;
  final $Res Function(_SesionEjercicio) _then;

/// Create a copy of SesionEjercicio
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? dia = null,Object? series = null,}) {
  return _then(_SesionEjercicio(
dia: null == dia ? _self.dia : dia // ignore: cast_nullable_to_non_nullable
as DateTime,series: null == series ? _self._series : series // ignore: cast_nullable_to_non_nullable
as List<Serie>,
  ));
}


}

// dart format on
