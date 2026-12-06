// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'peso_corporal.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ValidacionPeso {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ValidacionPeso);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ValidacionPeso()';
}


}

/// @nodoc
class $ValidacionPesoCopyWith<$Res>  {
$ValidacionPesoCopyWith(ValidacionPeso _, $Res Function(ValidacionPeso) __);
}


/// Adds pattern-matching-related methods to [ValidacionPeso].
extension ValidacionPesoPatterns on ValidacionPeso {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( PesoValido value)?  valido,TResult Function( PesoNoValido value)?  noValido,required TResult orElse(),}){
final _that = this;
switch (_that) {
case PesoValido() when valido != null:
return valido(_that);case PesoNoValido() when noValido != null:
return noValido(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( PesoValido value)  valido,required TResult Function( PesoNoValido value)  noValido,}){
final _that = this;
switch (_that) {
case PesoValido():
return valido(_that);case PesoNoValido():
return noValido(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( PesoValido value)?  valido,TResult? Function( PesoNoValido value)?  noValido,}){
final _that = this;
switch (_that) {
case PesoValido() when valido != null:
return valido(_that);case PesoNoValido() when noValido != null:
return noValido(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( double pesoKg)?  valido,TResult Function( double min,  double max)?  noValido,required TResult orElse(),}) {final _that = this;
switch (_that) {
case PesoValido() when valido != null:
return valido(_that.pesoKg);case PesoNoValido() when noValido != null:
return noValido(_that.min,_that.max);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( double pesoKg)  valido,required TResult Function( double min,  double max)  noValido,}) {final _that = this;
switch (_that) {
case PesoValido():
return valido(_that.pesoKg);case PesoNoValido():
return noValido(_that.min,_that.max);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( double pesoKg)?  valido,TResult? Function( double min,  double max)?  noValido,}) {final _that = this;
switch (_that) {
case PesoValido() when valido != null:
return valido(_that.pesoKg);case PesoNoValido() when noValido != null:
return noValido(_that.min,_that.max);case _:
  return null;

}
}

}

/// @nodoc


class PesoValido implements ValidacionPeso {
  const PesoValido({required this.pesoKg});
  

 final  double pesoKg;

/// Create a copy of ValidacionPeso
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PesoValidoCopyWith<PesoValido> get copyWith => _$PesoValidoCopyWithImpl<PesoValido>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PesoValido&&(identical(other.pesoKg, pesoKg) || other.pesoKg == pesoKg));
}


@override
int get hashCode {
    return Object.hash(runtimeType,pesoKg);
}

@override
String toString() {
    return 'ValidacionPeso.valido(pesoKg: $pesoKg)';
}


}

/// @nodoc
abstract mixin class $PesoValidoCopyWith<$Res> implements $ValidacionPesoCopyWith<$Res> {
  factory $PesoValidoCopyWith(PesoValido value, $Res Function(PesoValido) _then) = _$PesoValidoCopyWithImpl;
@useResult
$Res call({
 double pesoKg
});




}
/// @nodoc
class _$PesoValidoCopyWithImpl<$Res>
    implements $PesoValidoCopyWith<$Res> {
  _$PesoValidoCopyWithImpl(this._self, this._then);

  final PesoValido _self;
  final $Res Function(PesoValido) _then;

/// Create a copy of ValidacionPeso
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? pesoKg = null,}) {
  return _then(PesoValido(
pesoKg: null == pesoKg ? _self.pesoKg : pesoKg // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

/// @nodoc


class PesoNoValido implements ValidacionPeso {
  const PesoNoValido({required this.min, required this.max});
  

 final  double min;
 final  double max;

/// Create a copy of ValidacionPeso
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PesoNoValidoCopyWith<PesoNoValido> get copyWith => _$PesoNoValidoCopyWithImpl<PesoNoValido>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PesoNoValido&&(identical(other.min, min) || other.min == min)&&(identical(other.max, max) || other.max == max));
}


@override
int get hashCode {
    return Object.hash(runtimeType,min,max);
}

@override
String toString() {
    return 'ValidacionPeso.noValido(min: $min, max: $max)';
}


}

/// @nodoc
abstract mixin class $PesoNoValidoCopyWith<$Res> implements $ValidacionPesoCopyWith<$Res> {
  factory $PesoNoValidoCopyWith(PesoNoValido value, $Res Function(PesoNoValido) _then) = _$PesoNoValidoCopyWithImpl;
@useResult
$Res call({
 double min, double max
});




}
/// @nodoc
class _$PesoNoValidoCopyWithImpl<$Res>
    implements $PesoNoValidoCopyWith<$Res> {
  _$PesoNoValidoCopyWithImpl(this._self, this._then);

  final PesoNoValido _self;
  final $Res Function(PesoNoValido) _then;

/// Create a copy of ValidacionPeso
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? min = null,Object? max = null,}) {
  return _then(PesoNoValido(
min: null == min ? _self.min : min // ignore: cast_nullable_to_non_nullable
as double,max: null == max ? _self.max : max // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

// dart format on
