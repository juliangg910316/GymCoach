// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'medidas_corporales.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ValidacionMedida {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ValidacionMedida);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ValidacionMedida()';
}


}

/// @nodoc
class $ValidacionMedidaCopyWith<$Res>  {
$ValidacionMedidaCopyWith(ValidacionMedida _, $Res Function(ValidacionMedida) __);
}


/// Adds pattern-matching-related methods to [ValidacionMedida].
extension ValidacionMedidaPatterns on ValidacionMedida {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( MedidaValida value)?  valida,TResult Function( MedidaNoValida value)?  noValida,required TResult orElse(),}){
final _that = this;
switch (_that) {
case MedidaValida() when valida != null:
return valida(_that);case MedidaNoValida() when noValida != null:
return noValida(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( MedidaValida value)  valida,required TResult Function( MedidaNoValida value)  noValida,}){
final _that = this;
switch (_that) {
case MedidaValida():
return valida(_that);case MedidaNoValida():
return noValida(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( MedidaValida value)?  valida,TResult? Function( MedidaNoValida value)?  noValida,}){
final _that = this;
switch (_that) {
case MedidaValida() when valida != null:
return valida(_that);case MedidaNoValida() when noValida != null:
return noValida(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( double valorCm)?  valida,TResult Function( double min,  double max)?  noValida,required TResult orElse(),}) {final _that = this;
switch (_that) {
case MedidaValida() when valida != null:
return valida(_that.valorCm);case MedidaNoValida() when noValida != null:
return noValida(_that.min,_that.max);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( double valorCm)  valida,required TResult Function( double min,  double max)  noValida,}) {final _that = this;
switch (_that) {
case MedidaValida():
return valida(_that.valorCm);case MedidaNoValida():
return noValida(_that.min,_that.max);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( double valorCm)?  valida,TResult? Function( double min,  double max)?  noValida,}) {final _that = this;
switch (_that) {
case MedidaValida() when valida != null:
return valida(_that.valorCm);case MedidaNoValida() when noValida != null:
return noValida(_that.min,_that.max);case _:
  return null;

}
}

}

/// @nodoc


class MedidaValida implements ValidacionMedida {
  const MedidaValida({required this.valorCm});
  

 final  double valorCm;

/// Create a copy of ValidacionMedida
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MedidaValidaCopyWith<MedidaValida> get copyWith => _$MedidaValidaCopyWithImpl<MedidaValida>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is MedidaValida&&(identical(other.valorCm, valorCm) || other.valorCm == valorCm));
}


@override
int get hashCode {
    return Object.hash(runtimeType,valorCm);
}

@override
String toString() {
    return 'ValidacionMedida.valida(valorCm: $valorCm)';
}


}

/// @nodoc
abstract mixin class $MedidaValidaCopyWith<$Res> implements $ValidacionMedidaCopyWith<$Res> {
  factory $MedidaValidaCopyWith(MedidaValida value, $Res Function(MedidaValida) _then) = _$MedidaValidaCopyWithImpl;
@useResult
$Res call({
 double valorCm
});




}
/// @nodoc
class _$MedidaValidaCopyWithImpl<$Res>
    implements $MedidaValidaCopyWith<$Res> {
  _$MedidaValidaCopyWithImpl(this._self, this._then);

  final MedidaValida _self;
  final $Res Function(MedidaValida) _then;

/// Create a copy of ValidacionMedida
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? valorCm = null,}) {
  return _then(MedidaValida(
valorCm: null == valorCm ? _self.valorCm : valorCm // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

/// @nodoc


class MedidaNoValida implements ValidacionMedida {
  const MedidaNoValida({required this.min, required this.max});
  

 final  double min;
 final  double max;

/// Create a copy of ValidacionMedida
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MedidaNoValidaCopyWith<MedidaNoValida> get copyWith => _$MedidaNoValidaCopyWithImpl<MedidaNoValida>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is MedidaNoValida&&(identical(other.min, min) || other.min == min)&&(identical(other.max, max) || other.max == max));
}


@override
int get hashCode {
    return Object.hash(runtimeType,min,max);
}

@override
String toString() {
    return 'ValidacionMedida.noValida(min: $min, max: $max)';
}


}

/// @nodoc
abstract mixin class $MedidaNoValidaCopyWith<$Res> implements $ValidacionMedidaCopyWith<$Res> {
  factory $MedidaNoValidaCopyWith(MedidaNoValida value, $Res Function(MedidaNoValida) _then) = _$MedidaNoValidaCopyWithImpl;
@useResult
$Res call({
 double min, double max
});




}
/// @nodoc
class _$MedidaNoValidaCopyWithImpl<$Res>
    implements $MedidaNoValidaCopyWith<$Res> {
  _$MedidaNoValidaCopyWithImpl(this._self, this._then);

  final MedidaNoValida _self;
  final $Res Function(MedidaNoValida) _then;

/// Create a copy of ValidacionMedida
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? min = null,Object? max = null,}) {
  return _then(MedidaNoValida(
min: null == min ? _self.min : min // ignore: cast_nullable_to_non_nullable
as double,max: null == max ? _self.max : max // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

/// @nodoc
mixin _$ValidacionSesion {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ValidacionSesion);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ValidacionSesion()';
}


}

/// @nodoc
class $ValidacionSesionCopyWith<$Res>  {
$ValidacionSesionCopyWith(ValidacionSesion _, $Res Function(ValidacionSesion) __);
}


/// Adds pattern-matching-related methods to [ValidacionSesion].
extension ValidacionSesionPatterns on ValidacionSesion {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( SesionVacia value)?  vacia,TResult Function( SesionConErrores value)?  conErrores,TResult Function( SesionValida value)?  valida,required TResult orElse(),}){
final _that = this;
switch (_that) {
case SesionVacia() when vacia != null:
return vacia(_that);case SesionConErrores() when conErrores != null:
return conErrores(_that);case SesionValida() when valida != null:
return valida(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( SesionVacia value)  vacia,required TResult Function( SesionConErrores value)  conErrores,required TResult Function( SesionValida value)  valida,}){
final _that = this;
switch (_that) {
case SesionVacia():
return vacia(_that);case SesionConErrores():
return conErrores(_that);case SesionValida():
return valida(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( SesionVacia value)?  vacia,TResult? Function( SesionConErrores value)?  conErrores,TResult? Function( SesionValida value)?  valida,}){
final _that = this;
switch (_that) {
case SesionVacia() when vacia != null:
return vacia(_that);case SesionConErrores() when conErrores != null:
return conErrores(_that);case SesionValida() when valida != null:
return valida(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  vacia,TResult Function( Map<ZonaMedida, MedidaNoValida> errores)?  conErrores,TResult Function( Map<ZonaMedida, double> valoresCm)?  valida,required TResult orElse(),}) {final _that = this;
switch (_that) {
case SesionVacia() when vacia != null:
return vacia();case SesionConErrores() when conErrores != null:
return conErrores(_that.errores);case SesionValida() when valida != null:
return valida(_that.valoresCm);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  vacia,required TResult Function( Map<ZonaMedida, MedidaNoValida> errores)  conErrores,required TResult Function( Map<ZonaMedida, double> valoresCm)  valida,}) {final _that = this;
switch (_that) {
case SesionVacia():
return vacia();case SesionConErrores():
return conErrores(_that.errores);case SesionValida():
return valida(_that.valoresCm);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  vacia,TResult? Function( Map<ZonaMedida, MedidaNoValida> errores)?  conErrores,TResult? Function( Map<ZonaMedida, double> valoresCm)?  valida,}) {final _that = this;
switch (_that) {
case SesionVacia() when vacia != null:
return vacia();case SesionConErrores() when conErrores != null:
return conErrores(_that.errores);case SesionValida() when valida != null:
return valida(_that.valoresCm);case _:
  return null;

}
}

}

/// @nodoc


class SesionVacia implements ValidacionSesion {
  const SesionVacia();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SesionVacia);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ValidacionSesion.vacia()';
}


}




/// @nodoc


class SesionConErrores implements ValidacionSesion {
  const SesionConErrores({required  Map<ZonaMedida, MedidaNoValida> errores}): _errores = errores;
  

 final  Map<ZonaMedida, MedidaNoValida> _errores;
 Map<ZonaMedida, MedidaNoValida> get errores {
  if (_errores is EqualUnmodifiableMapView) return _errores;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_errores);
}


/// Create a copy of ValidacionSesion
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SesionConErroresCopyWith<SesionConErrores> get copyWith => _$SesionConErroresCopyWithImpl<SesionConErrores>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SesionConErrores&&const DeepCollectionEquality().equals(other.errores, _errores));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_errores));
}

@override
String toString() {
    return 'ValidacionSesion.conErrores(errores: $errores)';
}


}

/// @nodoc
abstract mixin class $SesionConErroresCopyWith<$Res> implements $ValidacionSesionCopyWith<$Res> {
  factory $SesionConErroresCopyWith(SesionConErrores value, $Res Function(SesionConErrores) _then) = _$SesionConErroresCopyWithImpl;
@useResult
$Res call({
 Map<ZonaMedida, MedidaNoValida> errores
});




}
/// @nodoc
class _$SesionConErroresCopyWithImpl<$Res>
    implements $SesionConErroresCopyWith<$Res> {
  _$SesionConErroresCopyWithImpl(this._self, this._then);

  final SesionConErrores _self;
  final $Res Function(SesionConErrores) _then;

/// Create a copy of ValidacionSesion
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? errores = null,}) {
  return _then(SesionConErrores(
errores: null == errores ? _self._errores : errores // ignore: cast_nullable_to_non_nullable
as Map<ZonaMedida, MedidaNoValida>,
  ));
}


}

/// @nodoc


class SesionValida implements ValidacionSesion {
  const SesionValida({required  Map<ZonaMedida, double> valoresCm}): _valoresCm = valoresCm;
  

 final  Map<ZonaMedida, double> _valoresCm;
 Map<ZonaMedida, double> get valoresCm {
  if (_valoresCm is EqualUnmodifiableMapView) return _valoresCm;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_valoresCm);
}


/// Create a copy of ValidacionSesion
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SesionValidaCopyWith<SesionValida> get copyWith => _$SesionValidaCopyWithImpl<SesionValida>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SesionValida&&const DeepCollectionEquality().equals(other.valoresCm, _valoresCm));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_valoresCm));
}

@override
String toString() {
    return 'ValidacionSesion.valida(valoresCm: $valoresCm)';
}


}

/// @nodoc
abstract mixin class $SesionValidaCopyWith<$Res> implements $ValidacionSesionCopyWith<$Res> {
  factory $SesionValidaCopyWith(SesionValida value, $Res Function(SesionValida) _then) = _$SesionValidaCopyWithImpl;
@useResult
$Res call({
 Map<ZonaMedida, double> valoresCm
});




}
/// @nodoc
class _$SesionValidaCopyWithImpl<$Res>
    implements $SesionValidaCopyWith<$Res> {
  _$SesionValidaCopyWithImpl(this._self, this._then);

  final SesionValida _self;
  final $Res Function(SesionValida) _then;

/// Create a copy of ValidacionSesion
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? valoresCm = null,}) {
  return _then(SesionValida(
valoresCm: null == valoresCm ? _self._valoresCm : valoresCm // ignore: cast_nullable_to_non_nullable
as Map<ZonaMedida, double>,
  ));
}


}

/// @nodoc
mixin _$ResumenZona {

 ZonaMedida get zona; Medida get ultima;/// Última menos la anterior, en cm; `null` con una sola medida.
 double? get cambioAnteriorCm;/// Última menos la primera, en cm; `null` si la primera es también la
/// anterior o no hay más de una.
 double? get cambioPrimeraCm;/// Día de la primera medida, cuando hay [cambioPrimeraCm].
 DateTime? get diaPrimera;
/// Create a copy of ResumenZona
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ResumenZonaCopyWith<ResumenZona> get copyWith => _$ResumenZonaCopyWithImpl<ResumenZona>(this as ResumenZona, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ResumenZona;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ResumenZona&&(identical(other.zona, _this.zona) || other.zona == _this.zona)&&(identical(other.ultima, _this.ultima) || other.ultima == _this.ultima)&&(identical(other.cambioAnteriorCm, _this.cambioAnteriorCm) || other.cambioAnteriorCm == _this.cambioAnteriorCm)&&(identical(other.cambioPrimeraCm, _this.cambioPrimeraCm) || other.cambioPrimeraCm == _this.cambioPrimeraCm)&&(identical(other.diaPrimera, _this.diaPrimera) || other.diaPrimera == _this.diaPrimera));
}


@override
int get hashCode {
  final _this = this as ResumenZona;
  return Object.hash(runtimeType,_this.zona,_this.ultima,_this.cambioAnteriorCm,_this.cambioPrimeraCm,_this.diaPrimera);
}

@override
String toString() {
  final _this = this as ResumenZona;
  return 'ResumenZona(zona: ${_this.zona}, ultima: ${_this.ultima}, cambioAnteriorCm: ${_this.cambioAnteriorCm}, cambioPrimeraCm: ${_this.cambioPrimeraCm}, diaPrimera: ${_this.diaPrimera})';
}


}

/// @nodoc
abstract mixin class $ResumenZonaCopyWith<$Res>  {
  factory $ResumenZonaCopyWith(ResumenZona value, $Res Function(ResumenZona) _then) = _$ResumenZonaCopyWithImpl;
@useResult
$Res call({
 ZonaMedida zona, Medida ultima, double? cambioAnteriorCm, double? cambioPrimeraCm, DateTime? diaPrimera
});


$MedidaCopyWith<$Res> get ultima;

}
/// @nodoc
class _$ResumenZonaCopyWithImpl<$Res>
    implements $ResumenZonaCopyWith<$Res> {
  _$ResumenZonaCopyWithImpl(this._self, this._then);

  final ResumenZona _self;
  final $Res Function(ResumenZona) _then;

/// Create a copy of ResumenZona
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? zona = null,Object? ultima = null,Object? cambioAnteriorCm = freezed,Object? cambioPrimeraCm = freezed,Object? diaPrimera = freezed,}) {
  return _then(ResumenZona(
zona: null == zona ? _self.zona : zona // ignore: cast_nullable_to_non_nullable
as ZonaMedida,ultima: null == ultima ? _self.ultima : ultima // ignore: cast_nullable_to_non_nullable
as Medida,cambioAnteriorCm: freezed == cambioAnteriorCm ? _self.cambioAnteriorCm : cambioAnteriorCm // ignore: cast_nullable_to_non_nullable
as double?,cambioPrimeraCm: freezed == cambioPrimeraCm ? _self.cambioPrimeraCm : cambioPrimeraCm // ignore: cast_nullable_to_non_nullable
as double?,diaPrimera: freezed == diaPrimera ? _self.diaPrimera : diaPrimera // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}
/// Create a copy of ResumenZona
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MedidaCopyWith<$Res> get ultima {
  
  return $MedidaCopyWith<$Res>(_self.ultima, (value) {
    return _then(_self.copyWith(ultima: value));
  });
}
}


/// Adds pattern-matching-related methods to [ResumenZona].
extension ResumenZonaPatterns on ResumenZona {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ResumenZona value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ResumenZona() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ResumenZona value)  $default,){
final _that = this;
switch (_that) {
case _ResumenZona():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ResumenZona value)?  $default,){
final _that = this;
switch (_that) {
case _ResumenZona() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ZonaMedida zona,  Medida ultima,  double? cambioAnteriorCm,  double? cambioPrimeraCm,  DateTime? diaPrimera)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ResumenZona() when $default != null:
return $default(_that.zona,_that.ultima,_that.cambioAnteriorCm,_that.cambioPrimeraCm,_that.diaPrimera);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ZonaMedida zona,  Medida ultima,  double? cambioAnteriorCm,  double? cambioPrimeraCm,  DateTime? diaPrimera)  $default,) {final _that = this;
switch (_that) {
case _ResumenZona():
return $default(_that.zona,_that.ultima,_that.cambioAnteriorCm,_that.cambioPrimeraCm,_that.diaPrimera);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ZonaMedida zona,  Medida ultima,  double? cambioAnteriorCm,  double? cambioPrimeraCm,  DateTime? diaPrimera)?  $default,) {final _that = this;
switch (_that) {
case _ResumenZona() when $default != null:
return $default(_that.zona,_that.ultima,_that.cambioAnteriorCm,_that.cambioPrimeraCm,_that.diaPrimera);case _:
  return null;

}
}

}

/// @nodoc


class _ResumenZona implements ResumenZona {
  const _ResumenZona({required this.zona, required this.ultima, this.cambioAnteriorCm, this.cambioPrimeraCm, this.diaPrimera});
  

@override final  ZonaMedida zona;
@override final  Medida ultima;
/// Última menos la anterior, en cm; `null` con una sola medida.
@override final  double? cambioAnteriorCm;
/// Última menos la primera, en cm; `null` si la primera es también la
/// anterior o no hay más de una.
@override final  double? cambioPrimeraCm;
/// Día de la primera medida, cuando hay [cambioPrimeraCm].
@override final  DateTime? diaPrimera;

/// Create a copy of ResumenZona
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ResumenZonaCopyWith<_ResumenZona> get copyWith => __$ResumenZonaCopyWithImpl<_ResumenZona>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ResumenZona&&(identical(other.zona, zona) || other.zona == zona)&&(identical(other.ultima, ultima) || other.ultima == ultima)&&(identical(other.cambioAnteriorCm, cambioAnteriorCm) || other.cambioAnteriorCm == cambioAnteriorCm)&&(identical(other.cambioPrimeraCm, cambioPrimeraCm) || other.cambioPrimeraCm == cambioPrimeraCm)&&(identical(other.diaPrimera, diaPrimera) || other.diaPrimera == diaPrimera));
}


@override
int get hashCode {
    return Object.hash(runtimeType,zona,ultima,cambioAnteriorCm,cambioPrimeraCm,diaPrimera);
}

@override
String toString() {
    return 'ResumenZona(zona: $zona, ultima: $ultima, cambioAnteriorCm: $cambioAnteriorCm, cambioPrimeraCm: $cambioPrimeraCm, diaPrimera: $diaPrimera)';
}


}

/// @nodoc
abstract mixin class _$ResumenZonaCopyWith<$Res> implements $ResumenZonaCopyWith<$Res> {
  factory _$ResumenZonaCopyWith(_ResumenZona value, $Res Function(_ResumenZona) _then) = __$ResumenZonaCopyWithImpl;
@override @useResult
$Res call({
 ZonaMedida zona, Medida ultima, double? cambioAnteriorCm, double? cambioPrimeraCm, DateTime? diaPrimera
});


@override $MedidaCopyWith<$Res> get ultima;

}
/// @nodoc
class __$ResumenZonaCopyWithImpl<$Res>
    implements _$ResumenZonaCopyWith<$Res> {
  __$ResumenZonaCopyWithImpl(this._self, this._then);

  final _ResumenZona _self;
  final $Res Function(_ResumenZona) _then;

/// Create a copy of ResumenZona
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? zona = null,Object? ultima = null,Object? cambioAnteriorCm = freezed,Object? cambioPrimeraCm = freezed,Object? diaPrimera = freezed,}) {
  return _then(_ResumenZona(
zona: null == zona ? _self.zona : zona // ignore: cast_nullable_to_non_nullable
as ZonaMedida,ultima: null == ultima ? _self.ultima : ultima // ignore: cast_nullable_to_non_nullable
as Medida,cambioAnteriorCm: freezed == cambioAnteriorCm ? _self.cambioAnteriorCm : cambioAnteriorCm // ignore: cast_nullable_to_non_nullable
as double?,cambioPrimeraCm: freezed == cambioPrimeraCm ? _self.cambioPrimeraCm : cambioPrimeraCm // ignore: cast_nullable_to_non_nullable
as double?,diaPrimera: freezed == diaPrimera ? _self.diaPrimera : diaPrimera // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

/// Create a copy of ResumenZona
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MedidaCopyWith<$Res> get ultima {
  
  return $MedidaCopyWith<$Res>(_self.ultima, (value) {
    return _then(_self.copyWith(ultima: value));
  });
}
}

// dart format on
