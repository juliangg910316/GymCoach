// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'validaciones_entrenamiento.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ValidacionSerie {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ValidacionSerie);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ValidacionSerie()';
}


}

/// @nodoc
class $ValidacionSerieCopyWith<$Res>  {
$ValidacionSerieCopyWith(ValidacionSerie _, $Res Function(ValidacionSerie) __);
}


/// Adds pattern-matching-related methods to [ValidacionSerie].
extension ValidacionSeriePatterns on ValidacionSerie {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( SerieValida value)?  valida,TResult Function( SerieConErrores value)?  conErrores,required TResult orElse(),}){
final _that = this;
switch (_that) {
case SerieValida() when valida != null:
return valida(_that);case SerieConErrores() when conErrores != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( SerieValida value)  valida,required TResult Function( SerieConErrores value)  conErrores,}){
final _that = this;
switch (_that) {
case SerieValida():
return valida(_that);case SerieConErrores():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( SerieValida value)?  valida,TResult? Function( SerieConErrores value)?  conErrores,}){
final _that = this;
switch (_that) {
case SerieValida() when valida != null:
return valida(_that);case SerieConErrores() when conErrores != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( double pesoKg,  int reps)?  valida,TResult Function( bool errorPeso,  bool errorReps)?  conErrores,required TResult orElse(),}) {final _that = this;
switch (_that) {
case SerieValida() when valida != null:
return valida(_that.pesoKg,_that.reps);case SerieConErrores() when conErrores != null:
return conErrores(_that.errorPeso,_that.errorReps);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( double pesoKg,  int reps)  valida,required TResult Function( bool errorPeso,  bool errorReps)  conErrores,}) {final _that = this;
switch (_that) {
case SerieValida():
return valida(_that.pesoKg,_that.reps);case SerieConErrores():
return conErrores(_that.errorPeso,_that.errorReps);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( double pesoKg,  int reps)?  valida,TResult? Function( bool errorPeso,  bool errorReps)?  conErrores,}) {final _that = this;
switch (_that) {
case SerieValida() when valida != null:
return valida(_that.pesoKg,_that.reps);case SerieConErrores() when conErrores != null:
return conErrores(_that.errorPeso,_that.errorReps);case _:
  return null;

}
}

}

/// @nodoc


class SerieValida implements ValidacionSerie {
  const SerieValida({required this.pesoKg, required this.reps});
  

 final  double pesoKg;
 final  int reps;

/// Create a copy of ValidacionSerie
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SerieValidaCopyWith<SerieValida> get copyWith => _$SerieValidaCopyWithImpl<SerieValida>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SerieValida&&(identical(other.pesoKg, pesoKg) || other.pesoKg == pesoKg)&&(identical(other.reps, reps) || other.reps == reps));
}


@override
int get hashCode {
    return Object.hash(runtimeType,pesoKg,reps);
}

@override
String toString() {
    return 'ValidacionSerie.valida(pesoKg: $pesoKg, reps: $reps)';
}


}

/// @nodoc
abstract mixin class $SerieValidaCopyWith<$Res> implements $ValidacionSerieCopyWith<$Res> {
  factory $SerieValidaCopyWith(SerieValida value, $Res Function(SerieValida) _then) = _$SerieValidaCopyWithImpl;
@useResult
$Res call({
 double pesoKg, int reps
});




}
/// @nodoc
class _$SerieValidaCopyWithImpl<$Res>
    implements $SerieValidaCopyWith<$Res> {
  _$SerieValidaCopyWithImpl(this._self, this._then);

  final SerieValida _self;
  final $Res Function(SerieValida) _then;

/// Create a copy of ValidacionSerie
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? pesoKg = null,Object? reps = null,}) {
  return _then(SerieValida(
pesoKg: null == pesoKg ? _self.pesoKg : pesoKg // ignore: cast_nullable_to_non_nullable
as double,reps: null == reps ? _self.reps : reps // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class SerieConErrores implements ValidacionSerie {
  const SerieConErrores({this.errorPeso = false, this.errorReps = false});
  

@JsonKey() final  bool errorPeso;
@JsonKey() final  bool errorReps;

/// Create a copy of ValidacionSerie
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SerieConErroresCopyWith<SerieConErrores> get copyWith => _$SerieConErroresCopyWithImpl<SerieConErrores>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SerieConErrores&&(identical(other.errorPeso, errorPeso) || other.errorPeso == errorPeso)&&(identical(other.errorReps, errorReps) || other.errorReps == errorReps));
}


@override
int get hashCode {
    return Object.hash(runtimeType,errorPeso,errorReps);
}

@override
String toString() {
    return 'ValidacionSerie.conErrores(errorPeso: $errorPeso, errorReps: $errorReps)';
}


}

/// @nodoc
abstract mixin class $SerieConErroresCopyWith<$Res> implements $ValidacionSerieCopyWith<$Res> {
  factory $SerieConErroresCopyWith(SerieConErrores value, $Res Function(SerieConErrores) _then) = _$SerieConErroresCopyWithImpl;
@useResult
$Res call({
 bool errorPeso, bool errorReps
});




}
/// @nodoc
class _$SerieConErroresCopyWithImpl<$Res>
    implements $SerieConErroresCopyWith<$Res> {
  _$SerieConErroresCopyWithImpl(this._self, this._then);

  final SerieConErrores _self;
  final $Res Function(SerieConErrores) _then;

/// Create a copy of ValidacionSerie
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? errorPeso = null,Object? errorReps = null,}) {
  return _then(SerieConErrores(
errorPeso: null == errorPeso ? _self.errorPeso : errorPeso // ignore: cast_nullable_to_non_nullable
as bool,errorReps: null == errorReps ? _self.errorReps : errorReps // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
