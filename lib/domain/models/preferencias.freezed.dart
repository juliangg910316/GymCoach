// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'preferencias.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Preferencias {

 UnidadPeso get unidadPeso; UnidadMedida get unidadMedida; Idioma get idioma;/// Peso objetivo en kg; `null` si no hay (spec 005, RF-17).
 double? get pesoObjetivoKg;
/// Create a copy of Preferencias
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PreferenciasCopyWith<Preferencias> get copyWith => _$PreferenciasCopyWithImpl<Preferencias>(this as Preferencias, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Preferencias;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Preferencias&&(identical(other.unidadPeso, _this.unidadPeso) || other.unidadPeso == _this.unidadPeso)&&(identical(other.unidadMedida, _this.unidadMedida) || other.unidadMedida == _this.unidadMedida)&&(identical(other.idioma, _this.idioma) || other.idioma == _this.idioma)&&(identical(other.pesoObjetivoKg, _this.pesoObjetivoKg) || other.pesoObjetivoKg == _this.pesoObjetivoKg));
}


@override
int get hashCode {
  final _this = this as Preferencias;
  return Object.hash(runtimeType,_this.unidadPeso,_this.unidadMedida,_this.idioma,_this.pesoObjetivoKg);
}

@override
String toString() {
  final _this = this as Preferencias;
  return 'Preferencias(unidadPeso: ${_this.unidadPeso}, unidadMedida: ${_this.unidadMedida}, idioma: ${_this.idioma}, pesoObjetivoKg: ${_this.pesoObjetivoKg})';
}


}

/// @nodoc
abstract mixin class $PreferenciasCopyWith<$Res>  {
  factory $PreferenciasCopyWith(Preferencias value, $Res Function(Preferencias) _then) = _$PreferenciasCopyWithImpl;
@useResult
$Res call({
 UnidadPeso unidadPeso, UnidadMedida unidadMedida, Idioma idioma, double? pesoObjetivoKg
});




}
/// @nodoc
class _$PreferenciasCopyWithImpl<$Res>
    implements $PreferenciasCopyWith<$Res> {
  _$PreferenciasCopyWithImpl(this._self, this._then);

  final Preferencias _self;
  final $Res Function(Preferencias) _then;

/// Create a copy of Preferencias
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? unidadPeso = null,Object? unidadMedida = null,Object? idioma = null,Object? pesoObjetivoKg = freezed,}) {
  return _then(Preferencias(
unidadPeso: null == unidadPeso ? _self.unidadPeso : unidadPeso // ignore: cast_nullable_to_non_nullable
as UnidadPeso,unidadMedida: null == unidadMedida ? _self.unidadMedida : unidadMedida // ignore: cast_nullable_to_non_nullable
as UnidadMedida,idioma: null == idioma ? _self.idioma : idioma // ignore: cast_nullable_to_non_nullable
as Idioma,pesoObjetivoKg: freezed == pesoObjetivoKg ? _self.pesoObjetivoKg : pesoObjetivoKg // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}

}


/// Adds pattern-matching-related methods to [Preferencias].
extension PreferenciasPatterns on Preferencias {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Preferencias value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Preferencias() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Preferencias value)  $default,){
final _that = this;
switch (_that) {
case _Preferencias():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Preferencias value)?  $default,){
final _that = this;
switch (_that) {
case _Preferencias() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( UnidadPeso unidadPeso,  UnidadMedida unidadMedida,  Idioma idioma,  double? pesoObjetivoKg)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Preferencias() when $default != null:
return $default(_that.unidadPeso,_that.unidadMedida,_that.idioma,_that.pesoObjetivoKg);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( UnidadPeso unidadPeso,  UnidadMedida unidadMedida,  Idioma idioma,  double? pesoObjetivoKg)  $default,) {final _that = this;
switch (_that) {
case _Preferencias():
return $default(_that.unidadPeso,_that.unidadMedida,_that.idioma,_that.pesoObjetivoKg);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( UnidadPeso unidadPeso,  UnidadMedida unidadMedida,  Idioma idioma,  double? pesoObjetivoKg)?  $default,) {final _that = this;
switch (_that) {
case _Preferencias() when $default != null:
return $default(_that.unidadPeso,_that.unidadMedida,_that.idioma,_that.pesoObjetivoKg);case _:
  return null;

}
}

}

/// @nodoc


class _Preferencias implements Preferencias {
  const _Preferencias({this.unidadPeso = UnidadPeso.kg, this.unidadMedida = UnidadMedida.cm, this.idioma = Idioma.sistema, this.pesoObjetivoKg});
  

@override@JsonKey() final  UnidadPeso unidadPeso;
@override@JsonKey() final  UnidadMedida unidadMedida;
@override@JsonKey() final  Idioma idioma;
/// Peso objetivo en kg; `null` si no hay (spec 005, RF-17).
@override final  double? pesoObjetivoKg;

/// Create a copy of Preferencias
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PreferenciasCopyWith<_Preferencias> get copyWith => __$PreferenciasCopyWithImpl<_Preferencias>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Preferencias&&(identical(other.unidadPeso, unidadPeso) || other.unidadPeso == unidadPeso)&&(identical(other.unidadMedida, unidadMedida) || other.unidadMedida == unidadMedida)&&(identical(other.idioma, idioma) || other.idioma == idioma)&&(identical(other.pesoObjetivoKg, pesoObjetivoKg) || other.pesoObjetivoKg == pesoObjetivoKg));
}


@override
int get hashCode {
    return Object.hash(runtimeType,unidadPeso,unidadMedida,idioma,pesoObjetivoKg);
}

@override
String toString() {
    return 'Preferencias(unidadPeso: $unidadPeso, unidadMedida: $unidadMedida, idioma: $idioma, pesoObjetivoKg: $pesoObjetivoKg)';
}


}

/// @nodoc
abstract mixin class _$PreferenciasCopyWith<$Res> implements $PreferenciasCopyWith<$Res> {
  factory _$PreferenciasCopyWith(_Preferencias value, $Res Function(_Preferencias) _then) = __$PreferenciasCopyWithImpl;
@override @useResult
$Res call({
 UnidadPeso unidadPeso, UnidadMedida unidadMedida, Idioma idioma, double? pesoObjetivoKg
});




}
/// @nodoc
class __$PreferenciasCopyWithImpl<$Res>
    implements _$PreferenciasCopyWith<$Res> {
  __$PreferenciasCopyWithImpl(this._self, this._then);

  final _Preferencias _self;
  final $Res Function(_Preferencias) _then;

/// Create a copy of Preferencias
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? unidadPeso = null,Object? unidadMedida = null,Object? idioma = null,Object? pesoObjetivoKg = freezed,}) {
  return _then(_Preferencias(
unidadPeso: null == unidadPeso ? _self.unidadPeso : unidadPeso // ignore: cast_nullable_to_non_nullable
as UnidadPeso,unidadMedida: null == unidadMedida ? _self.unidadMedida : unidadMedida // ignore: cast_nullable_to_non_nullable
as UnidadMedida,idioma: null == idioma ? _self.idioma : idioma // ignore: cast_nullable_to_non_nullable
as Idioma,pesoObjetivoKg: freezed == pesoObjetivoKg ? _self.pesoObjetivoKg : pesoObjetivoKg // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}


}

// dart format on
