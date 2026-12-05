// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'asistencia.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Adherencia {

 int get previstos; int get entrenados;
/// Create a copy of Adherencia
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AdherenciaCopyWith<Adherencia> get copyWith => _$AdherenciaCopyWithImpl<Adherencia>(this as Adherencia, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Adherencia;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Adherencia&&(identical(other.previstos, _this.previstos) || other.previstos == _this.previstos)&&(identical(other.entrenados, _this.entrenados) || other.entrenados == _this.entrenados));
}


@override
int get hashCode {
  final _this = this as Adherencia;
  return Object.hash(runtimeType,_this.previstos,_this.entrenados);
}

@override
String toString() {
  final _this = this as Adherencia;
  return 'Adherencia(previstos: ${_this.previstos}, entrenados: ${_this.entrenados})';
}


}

/// @nodoc
abstract mixin class $AdherenciaCopyWith<$Res>  {
  factory $AdherenciaCopyWith(Adherencia value, $Res Function(Adherencia) _then) = _$AdherenciaCopyWithImpl;
@useResult
$Res call({
 int previstos, int entrenados
});




}
/// @nodoc
class _$AdherenciaCopyWithImpl<$Res>
    implements $AdherenciaCopyWith<$Res> {
  _$AdherenciaCopyWithImpl(this._self, this._then);

  final Adherencia _self;
  final $Res Function(Adherencia) _then;

/// Create a copy of Adherencia
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? previstos = null,Object? entrenados = null,}) {
  return _then(Adherencia(
previstos: null == previstos ? _self.previstos : previstos // ignore: cast_nullable_to_non_nullable
as int,entrenados: null == entrenados ? _self.entrenados : entrenados // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [Adherencia].
extension AdherenciaPatterns on Adherencia {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Adherencia value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Adherencia() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Adherencia value)  $default,){
final _that = this;
switch (_that) {
case _Adherencia():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Adherencia value)?  $default,){
final _that = this;
switch (_that) {
case _Adherencia() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int previstos,  int entrenados)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Adherencia() when $default != null:
return $default(_that.previstos,_that.entrenados);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int previstos,  int entrenados)  $default,) {final _that = this;
switch (_that) {
case _Adherencia():
return $default(_that.previstos,_that.entrenados);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int previstos,  int entrenados)?  $default,) {final _that = this;
switch (_that) {
case _Adherencia() when $default != null:
return $default(_that.previstos,_that.entrenados);case _:
  return null;

}
}

}

/// @nodoc


class _Adherencia extends Adherencia {
  const _Adherencia({required this.previstos, required this.entrenados}): super._();
  

@override final  int previstos;
@override final  int entrenados;

/// Create a copy of Adherencia
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AdherenciaCopyWith<_Adherencia> get copyWith => __$AdherenciaCopyWithImpl<_Adherencia>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Adherencia&&(identical(other.previstos, previstos) || other.previstos == previstos)&&(identical(other.entrenados, entrenados) || other.entrenados == entrenados));
}


@override
int get hashCode {
    return Object.hash(runtimeType,previstos,entrenados);
}

@override
String toString() {
    return 'Adherencia(previstos: $previstos, entrenados: $entrenados)';
}


}

/// @nodoc
abstract mixin class _$AdherenciaCopyWith<$Res> implements $AdherenciaCopyWith<$Res> {
  factory _$AdherenciaCopyWith(_Adherencia value, $Res Function(_Adherencia) _then) = __$AdherenciaCopyWithImpl;
@override @useResult
$Res call({
 int previstos, int entrenados
});




}
/// @nodoc
class __$AdherenciaCopyWithImpl<$Res>
    implements _$AdherenciaCopyWith<$Res> {
  __$AdherenciaCopyWithImpl(this._self, this._then);

  final _Adherencia _self;
  final $Res Function(_Adherencia) _then;

/// Create a copy of Adherencia
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? previstos = null,Object? entrenados = null,}) {
  return _then(_Adherencia(
previstos: null == previstos ? _self.previstos : previstos // ignore: cast_nullable_to_non_nullable
as int,entrenados: null == entrenados ? _self.entrenados : entrenados // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
mixin _$ResumenMes {

 Adherencia get adherencia; int get faltas; int get extras;
/// Create a copy of ResumenMes
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ResumenMesCopyWith<ResumenMes> get copyWith => _$ResumenMesCopyWithImpl<ResumenMes>(this as ResumenMes, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ResumenMes;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ResumenMes&&(identical(other.adherencia, _this.adherencia) || other.adherencia == _this.adherencia)&&(identical(other.faltas, _this.faltas) || other.faltas == _this.faltas)&&(identical(other.extras, _this.extras) || other.extras == _this.extras));
}


@override
int get hashCode {
  final _this = this as ResumenMes;
  return Object.hash(runtimeType,_this.adherencia,_this.faltas,_this.extras);
}

@override
String toString() {
  final _this = this as ResumenMes;
  return 'ResumenMes(adherencia: ${_this.adherencia}, faltas: ${_this.faltas}, extras: ${_this.extras})';
}


}

/// @nodoc
abstract mixin class $ResumenMesCopyWith<$Res>  {
  factory $ResumenMesCopyWith(ResumenMes value, $Res Function(ResumenMes) _then) = _$ResumenMesCopyWithImpl;
@useResult
$Res call({
 Adherencia adherencia, int faltas, int extras
});


$AdherenciaCopyWith<$Res> get adherencia;

}
/// @nodoc
class _$ResumenMesCopyWithImpl<$Res>
    implements $ResumenMesCopyWith<$Res> {
  _$ResumenMesCopyWithImpl(this._self, this._then);

  final ResumenMes _self;
  final $Res Function(ResumenMes) _then;

/// Create a copy of ResumenMes
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? adherencia = null,Object? faltas = null,Object? extras = null,}) {
  return _then(ResumenMes(
adherencia: null == adherencia ? _self.adherencia : adherencia // ignore: cast_nullable_to_non_nullable
as Adherencia,faltas: null == faltas ? _self.faltas : faltas // ignore: cast_nullable_to_non_nullable
as int,extras: null == extras ? _self.extras : extras // ignore: cast_nullable_to_non_nullable
as int,
  ));
}
/// Create a copy of ResumenMes
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AdherenciaCopyWith<$Res> get adherencia {
  
  return $AdherenciaCopyWith<$Res>(_self.adherencia, (value) {
    return _then(_self.copyWith(adherencia: value));
  });
}
}


/// Adds pattern-matching-related methods to [ResumenMes].
extension ResumenMesPatterns on ResumenMes {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ResumenMes value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ResumenMes() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ResumenMes value)  $default,){
final _that = this;
switch (_that) {
case _ResumenMes():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ResumenMes value)?  $default,){
final _that = this;
switch (_that) {
case _ResumenMes() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Adherencia adherencia,  int faltas,  int extras)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ResumenMes() when $default != null:
return $default(_that.adherencia,_that.faltas,_that.extras);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Adherencia adherencia,  int faltas,  int extras)  $default,) {final _that = this;
switch (_that) {
case _ResumenMes():
return $default(_that.adherencia,_that.faltas,_that.extras);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Adherencia adherencia,  int faltas,  int extras)?  $default,) {final _that = this;
switch (_that) {
case _ResumenMes() when $default != null:
return $default(_that.adherencia,_that.faltas,_that.extras);case _:
  return null;

}
}

}

/// @nodoc


class _ResumenMes implements ResumenMes {
  const _ResumenMes({required this.adherencia, required this.faltas, required this.extras});
  

@override final  Adherencia adherencia;
@override final  int faltas;
@override final  int extras;

/// Create a copy of ResumenMes
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ResumenMesCopyWith<_ResumenMes> get copyWith => __$ResumenMesCopyWithImpl<_ResumenMes>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ResumenMes&&(identical(other.adherencia, adherencia) || other.adherencia == adherencia)&&(identical(other.faltas, faltas) || other.faltas == faltas)&&(identical(other.extras, extras) || other.extras == extras));
}


@override
int get hashCode {
    return Object.hash(runtimeType,adherencia,faltas,extras);
}

@override
String toString() {
    return 'ResumenMes(adherencia: $adherencia, faltas: $faltas, extras: $extras)';
}


}

/// @nodoc
abstract mixin class _$ResumenMesCopyWith<$Res> implements $ResumenMesCopyWith<$Res> {
  factory _$ResumenMesCopyWith(_ResumenMes value, $Res Function(_ResumenMes) _then) = __$ResumenMesCopyWithImpl;
@override @useResult
$Res call({
 Adherencia adherencia, int faltas, int extras
});


@override $AdherenciaCopyWith<$Res> get adherencia;

}
/// @nodoc
class __$ResumenMesCopyWithImpl<$Res>
    implements _$ResumenMesCopyWith<$Res> {
  __$ResumenMesCopyWithImpl(this._self, this._then);

  final _ResumenMes _self;
  final $Res Function(_ResumenMes) _then;

/// Create a copy of ResumenMes
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? adherencia = null,Object? faltas = null,Object? extras = null,}) {
  return _then(_ResumenMes(
adherencia: null == adherencia ? _self.adherencia : adherencia // ignore: cast_nullable_to_non_nullable
as Adherencia,faltas: null == faltas ? _self.faltas : faltas // ignore: cast_nullable_to_non_nullable
as int,extras: null == extras ? _self.extras : extras // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

/// Create a copy of ResumenMes
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AdherenciaCopyWith<$Res> get adherencia {
  
  return $AdherenciaCopyWith<$Res>(_self.adherencia, (value) {
    return _then(_self.copyWith(adherencia: value));
  });
}
}

// dart format on
