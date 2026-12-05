// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'validaciones_rutina.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ValidacionPlanificado {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ValidacionPlanificado);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ValidacionPlanificado()';
}


}

/// @nodoc
class $ValidacionPlanificadoCopyWith<$Res>  {
$ValidacionPlanificadoCopyWith(ValidacionPlanificado _, $Res Function(ValidacionPlanificado) __);
}


/// Adds pattern-matching-related methods to [ValidacionPlanificado].
extension ValidacionPlanificadoPatterns on ValidacionPlanificado {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( Valido value)?  valido,TResult Function( ConErrores value)?  conErrores,required TResult orElse(),}){
final _that = this;
switch (_that) {
case Valido() when valido != null:
return valido(_that);case ConErrores() when conErrores != null:
return conErrores(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( Valido value)  valido,required TResult Function( ConErrores value)  conErrores,}){
final _that = this;
switch (_that) {
case Valido():
return valido(_that);case ConErrores():
return conErrores(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( Valido value)?  valido,TResult? Function( ConErrores value)?  conErrores,}){
final _that = this;
switch (_that) {
case Valido() when valido != null:
return valido(_that);case ConErrores() when conErrores != null:
return conErrores(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( int series,  int reps,  double? pesoKg)?  valido,TResult Function( bool errorSeries,  bool errorReps,  bool errorPeso)?  conErrores,required TResult orElse(),}) {final _that = this;
switch (_that) {
case Valido() when valido != null:
return valido(_that.series,_that.reps,_that.pesoKg);case ConErrores() when conErrores != null:
return conErrores(_that.errorSeries,_that.errorReps,_that.errorPeso);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( int series,  int reps,  double? pesoKg)  valido,required TResult Function( bool errorSeries,  bool errorReps,  bool errorPeso)  conErrores,}) {final _that = this;
switch (_that) {
case Valido():
return valido(_that.series,_that.reps,_that.pesoKg);case ConErrores():
return conErrores(_that.errorSeries,_that.errorReps,_that.errorPeso);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( int series,  int reps,  double? pesoKg)?  valido,TResult? Function( bool errorSeries,  bool errorReps,  bool errorPeso)?  conErrores,}) {final _that = this;
switch (_that) {
case Valido() when valido != null:
return valido(_that.series,_that.reps,_that.pesoKg);case ConErrores() when conErrores != null:
return conErrores(_that.errorSeries,_that.errorReps,_that.errorPeso);case _:
  return null;

}
}

}

/// @nodoc


class Valido implements ValidacionPlanificado {
  const Valido({required this.series, required this.reps, this.pesoKg});
  

 final  int series;
 final  int reps;
 final  double? pesoKg;

/// Create a copy of ValidacionPlanificado
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ValidoCopyWith<Valido> get copyWith => _$ValidoCopyWithImpl<Valido>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is Valido&&(identical(other.series, series) || other.series == series)&&(identical(other.reps, reps) || other.reps == reps)&&(identical(other.pesoKg, pesoKg) || other.pesoKg == pesoKg));
}


@override
int get hashCode {
    return Object.hash(runtimeType,series,reps,pesoKg);
}

@override
String toString() {
    return 'ValidacionPlanificado.valido(series: $series, reps: $reps, pesoKg: $pesoKg)';
}


}

/// @nodoc
abstract mixin class $ValidoCopyWith<$Res> implements $ValidacionPlanificadoCopyWith<$Res> {
  factory $ValidoCopyWith(Valido value, $Res Function(Valido) _then) = _$ValidoCopyWithImpl;
@useResult
$Res call({
 int series, int reps, double? pesoKg
});




}
/// @nodoc
class _$ValidoCopyWithImpl<$Res>
    implements $ValidoCopyWith<$Res> {
  _$ValidoCopyWithImpl(this._self, this._then);

  final Valido _self;
  final $Res Function(Valido) _then;

/// Create a copy of ValidacionPlanificado
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? series = null,Object? reps = null,Object? pesoKg = freezed,}) {
  return _then(Valido(
series: null == series ? _self.series : series // ignore: cast_nullable_to_non_nullable
as int,reps: null == reps ? _self.reps : reps // ignore: cast_nullable_to_non_nullable
as int,pesoKg: freezed == pesoKg ? _self.pesoKg : pesoKg // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}


}

/// @nodoc


class ConErrores implements ValidacionPlanificado {
  const ConErrores({this.errorSeries = false, this.errorReps = false, this.errorPeso = false});
  

@JsonKey() final  bool errorSeries;
@JsonKey() final  bool errorReps;
@JsonKey() final  bool errorPeso;

/// Create a copy of ValidacionPlanificado
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ConErroresCopyWith<ConErrores> get copyWith => _$ConErroresCopyWithImpl<ConErrores>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ConErrores&&(identical(other.errorSeries, errorSeries) || other.errorSeries == errorSeries)&&(identical(other.errorReps, errorReps) || other.errorReps == errorReps)&&(identical(other.errorPeso, errorPeso) || other.errorPeso == errorPeso));
}


@override
int get hashCode {
    return Object.hash(runtimeType,errorSeries,errorReps,errorPeso);
}

@override
String toString() {
    return 'ValidacionPlanificado.conErrores(errorSeries: $errorSeries, errorReps: $errorReps, errorPeso: $errorPeso)';
}


}

/// @nodoc
abstract mixin class $ConErroresCopyWith<$Res> implements $ValidacionPlanificadoCopyWith<$Res> {
  factory $ConErroresCopyWith(ConErrores value, $Res Function(ConErrores) _then) = _$ConErroresCopyWithImpl;
@useResult
$Res call({
 bool errorSeries, bool errorReps, bool errorPeso
});




}
/// @nodoc
class _$ConErroresCopyWithImpl<$Res>
    implements $ConErroresCopyWith<$Res> {
  _$ConErroresCopyWithImpl(this._self, this._then);

  final ConErrores _self;
  final $Res Function(ConErrores) _then;

/// Create a copy of ValidacionPlanificado
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? errorSeries = null,Object? errorReps = null,Object? errorPeso = null,}) {
  return _then(ConErrores(
errorSeries: null == errorSeries ? _self.errorSeries : errorSeries // ignore: cast_nullable_to_non_nullable
as bool,errorReps: null == errorReps ? _self.errorReps : errorReps // ignore: cast_nullable_to_non_nullable
as bool,errorPeso: null == errorPeso ? _self.errorPeso : errorPeso // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
