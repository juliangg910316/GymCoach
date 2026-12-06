// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'registro_peso.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$RegistroPeso {

 DateTime get dia;/// Peso guardado en kg (2 decimales).
 double get pesoKg;
/// Create a copy of RegistroPeso
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RegistroPesoCopyWith<RegistroPeso> get copyWith => _$RegistroPesoCopyWithImpl<RegistroPeso>(this as RegistroPeso, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as RegistroPeso;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RegistroPeso&&(identical(other.dia, _this.dia) || other.dia == _this.dia)&&(identical(other.pesoKg, _this.pesoKg) || other.pesoKg == _this.pesoKg));
}


@override
int get hashCode {
  final _this = this as RegistroPeso;
  return Object.hash(runtimeType,_this.dia,_this.pesoKg);
}

@override
String toString() {
  final _this = this as RegistroPeso;
  return 'RegistroPeso(dia: ${_this.dia}, pesoKg: ${_this.pesoKg})';
}


}

/// @nodoc
abstract mixin class $RegistroPesoCopyWith<$Res>  {
  factory $RegistroPesoCopyWith(RegistroPeso value, $Res Function(RegistroPeso) _then) = _$RegistroPesoCopyWithImpl;
@useResult
$Res call({
 DateTime dia, double pesoKg
});




}
/// @nodoc
class _$RegistroPesoCopyWithImpl<$Res>
    implements $RegistroPesoCopyWith<$Res> {
  _$RegistroPesoCopyWithImpl(this._self, this._then);

  final RegistroPeso _self;
  final $Res Function(RegistroPeso) _then;

/// Create a copy of RegistroPeso
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? dia = null,Object? pesoKg = null,}) {
  return _then(RegistroPeso(
dia: null == dia ? _self.dia : dia // ignore: cast_nullable_to_non_nullable
as DateTime,pesoKg: null == pesoKg ? _self.pesoKg : pesoKg // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [RegistroPeso].
extension RegistroPesoPatterns on RegistroPeso {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RegistroPeso value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RegistroPeso() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RegistroPeso value)  $default,){
final _that = this;
switch (_that) {
case _RegistroPeso():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RegistroPeso value)?  $default,){
final _that = this;
switch (_that) {
case _RegistroPeso() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( DateTime dia,  double pesoKg)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RegistroPeso() when $default != null:
return $default(_that.dia,_that.pesoKg);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( DateTime dia,  double pesoKg)  $default,) {final _that = this;
switch (_that) {
case _RegistroPeso():
return $default(_that.dia,_that.pesoKg);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( DateTime dia,  double pesoKg)?  $default,) {final _that = this;
switch (_that) {
case _RegistroPeso() when $default != null:
return $default(_that.dia,_that.pesoKg);case _:
  return null;

}
}

}

/// @nodoc


class _RegistroPeso implements RegistroPeso {
  const _RegistroPeso({required this.dia, required this.pesoKg});
  

@override final  DateTime dia;
/// Peso guardado en kg (2 decimales).
@override final  double pesoKg;

/// Create a copy of RegistroPeso
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RegistroPesoCopyWith<_RegistroPeso> get copyWith => __$RegistroPesoCopyWithImpl<_RegistroPeso>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RegistroPeso&&(identical(other.dia, dia) || other.dia == dia)&&(identical(other.pesoKg, pesoKg) || other.pesoKg == pesoKg));
}


@override
int get hashCode {
    return Object.hash(runtimeType,dia,pesoKg);
}

@override
String toString() {
    return 'RegistroPeso(dia: $dia, pesoKg: $pesoKg)';
}


}

/// @nodoc
abstract mixin class _$RegistroPesoCopyWith<$Res> implements $RegistroPesoCopyWith<$Res> {
  factory _$RegistroPesoCopyWith(_RegistroPeso value, $Res Function(_RegistroPeso) _then) = __$RegistroPesoCopyWithImpl;
@override @useResult
$Res call({
 DateTime dia, double pesoKg
});




}
/// @nodoc
class __$RegistroPesoCopyWithImpl<$Res>
    implements _$RegistroPesoCopyWith<$Res> {
  __$RegistroPesoCopyWithImpl(this._self, this._then);

  final _RegistroPeso _self;
  final $Res Function(_RegistroPeso) _then;

/// Create a copy of RegistroPeso
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? dia = null,Object? pesoKg = null,}) {
  return _then(_RegistroPeso(
dia: null == dia ? _self.dia : dia // ignore: cast_nullable_to_non_nullable
as DateTime,pesoKg: null == pesoKg ? _self.pesoKg : pesoKg // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

// dart format on
