// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'medida.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Medida {

 ZonaMedida get zona; DateTime get dia;/// Valor guardado en cm (2 decimales).
 double get valorCm;
/// Create a copy of Medida
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MedidaCopyWith<Medida> get copyWith => _$MedidaCopyWithImpl<Medida>(this as Medida, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Medida;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Medida&&(identical(other.zona, _this.zona) || other.zona == _this.zona)&&(identical(other.dia, _this.dia) || other.dia == _this.dia)&&(identical(other.valorCm, _this.valorCm) || other.valorCm == _this.valorCm));
}


@override
int get hashCode {
  final _this = this as Medida;
  return Object.hash(runtimeType,_this.zona,_this.dia,_this.valorCm);
}

@override
String toString() {
  final _this = this as Medida;
  return 'Medida(zona: ${_this.zona}, dia: ${_this.dia}, valorCm: ${_this.valorCm})';
}


}

/// @nodoc
abstract mixin class $MedidaCopyWith<$Res>  {
  factory $MedidaCopyWith(Medida value, $Res Function(Medida) _then) = _$MedidaCopyWithImpl;
@useResult
$Res call({
 ZonaMedida zona, DateTime dia, double valorCm
});




}
/// @nodoc
class _$MedidaCopyWithImpl<$Res>
    implements $MedidaCopyWith<$Res> {
  _$MedidaCopyWithImpl(this._self, this._then);

  final Medida _self;
  final $Res Function(Medida) _then;

/// Create a copy of Medida
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? zona = null,Object? dia = null,Object? valorCm = null,}) {
  return _then(Medida(
zona: null == zona ? _self.zona : zona // ignore: cast_nullable_to_non_nullable
as ZonaMedida,dia: null == dia ? _self.dia : dia // ignore: cast_nullable_to_non_nullable
as DateTime,valorCm: null == valorCm ? _self.valorCm : valorCm // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [Medida].
extension MedidaPatterns on Medida {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Medida value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Medida() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Medida value)  $default,){
final _that = this;
switch (_that) {
case _Medida():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Medida value)?  $default,){
final _that = this;
switch (_that) {
case _Medida() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ZonaMedida zona,  DateTime dia,  double valorCm)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Medida() when $default != null:
return $default(_that.zona,_that.dia,_that.valorCm);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ZonaMedida zona,  DateTime dia,  double valorCm)  $default,) {final _that = this;
switch (_that) {
case _Medida():
return $default(_that.zona,_that.dia,_that.valorCm);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ZonaMedida zona,  DateTime dia,  double valorCm)?  $default,) {final _that = this;
switch (_that) {
case _Medida() when $default != null:
return $default(_that.zona,_that.dia,_that.valorCm);case _:
  return null;

}
}

}

/// @nodoc


class _Medida implements Medida {
  const _Medida({required this.zona, required this.dia, required this.valorCm});
  

@override final  ZonaMedida zona;
@override final  DateTime dia;
/// Valor guardado en cm (2 decimales).
@override final  double valorCm;

/// Create a copy of Medida
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MedidaCopyWith<_Medida> get copyWith => __$MedidaCopyWithImpl<_Medida>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Medida&&(identical(other.zona, zona) || other.zona == zona)&&(identical(other.dia, dia) || other.dia == dia)&&(identical(other.valorCm, valorCm) || other.valorCm == valorCm));
}


@override
int get hashCode {
    return Object.hash(runtimeType,zona,dia,valorCm);
}

@override
String toString() {
    return 'Medida(zona: $zona, dia: $dia, valorCm: $valorCm)';
}


}

/// @nodoc
abstract mixin class _$MedidaCopyWith<$Res> implements $MedidaCopyWith<$Res> {
  factory _$MedidaCopyWith(_Medida value, $Res Function(_Medida) _then) = __$MedidaCopyWithImpl;
@override @useResult
$Res call({
 ZonaMedida zona, DateTime dia, double valorCm
});




}
/// @nodoc
class __$MedidaCopyWithImpl<$Res>
    implements _$MedidaCopyWith<$Res> {
  __$MedidaCopyWithImpl(this._self, this._then);

  final _Medida _self;
  final $Res Function(_Medida) _then;

/// Create a copy of Medida
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? zona = null,Object? dia = null,Object? valorCm = null,}) {
  return _then(_Medida(
zona: null == zona ? _self.zona : zona // ignore: cast_nullable_to_non_nullable
as ZonaMedida,dia: null == dia ? _self.dia : dia // ignore: cast_nullable_to_non_nullable
as DateTime,valorCm: null == valorCm ? _self.valorCm : valorCm // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

// dart format on
