// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'dialogo_peso.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AccionPeso {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AccionPeso);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'AccionPeso()';
}


}

/// @nodoc
class $AccionPesoCopyWith<$Res>  {
$AccionPesoCopyWith(AccionPeso _, $Res Function(AccionPeso) __);
}


/// Adds pattern-matching-related methods to [AccionPeso].
extension AccionPesoPatterns on AccionPeso {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( GuardarPeso value)?  guardar,TResult Function( BorrarPeso value)?  borrar,required TResult orElse(),}){
final _that = this;
switch (_that) {
case GuardarPeso() when guardar != null:
return guardar(_that);case BorrarPeso() when borrar != null:
return borrar(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( GuardarPeso value)  guardar,required TResult Function( BorrarPeso value)  borrar,}){
final _that = this;
switch (_that) {
case GuardarPeso():
return guardar(_that);case BorrarPeso():
return borrar(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( GuardarPeso value)?  guardar,TResult? Function( BorrarPeso value)?  borrar,}){
final _that = this;
switch (_that) {
case GuardarPeso() when guardar != null:
return guardar(_that);case BorrarPeso() when borrar != null:
return borrar(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( RegistroPeso registro,  String texto)?  guardar,TResult Function()?  borrar,required TResult orElse(),}) {final _that = this;
switch (_that) {
case GuardarPeso() when guardar != null:
return guardar(_that.registro,_that.texto);case BorrarPeso() when borrar != null:
return borrar();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( RegistroPeso registro,  String texto)  guardar,required TResult Function()  borrar,}) {final _that = this;
switch (_that) {
case GuardarPeso():
return guardar(_that.registro,_that.texto);case BorrarPeso():
return borrar();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( RegistroPeso registro,  String texto)?  guardar,TResult? Function()?  borrar,}) {final _that = this;
switch (_that) {
case GuardarPeso() when guardar != null:
return guardar(_that.registro,_that.texto);case BorrarPeso() when borrar != null:
return borrar();case _:
  return null;

}
}

}

/// @nodoc


class GuardarPeso implements AccionPeso {
  const GuardarPeso({required this.registro, required this.texto});
  

 final  RegistroPeso registro;
 final  String texto;

/// Create a copy of AccionPeso
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GuardarPesoCopyWith<GuardarPeso> get copyWith => _$GuardarPesoCopyWithImpl<GuardarPeso>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is GuardarPeso&&(identical(other.registro, registro) || other.registro == registro)&&(identical(other.texto, texto) || other.texto == texto));
}


@override
int get hashCode {
    return Object.hash(runtimeType,registro,texto);
}

@override
String toString() {
    return 'AccionPeso.guardar(registro: $registro, texto: $texto)';
}


}

/// @nodoc
abstract mixin class $GuardarPesoCopyWith<$Res> implements $AccionPesoCopyWith<$Res> {
  factory $GuardarPesoCopyWith(GuardarPeso value, $Res Function(GuardarPeso) _then) = _$GuardarPesoCopyWithImpl;
@useResult
$Res call({
 RegistroPeso registro, String texto
});


$RegistroPesoCopyWith<$Res> get registro;

}
/// @nodoc
class _$GuardarPesoCopyWithImpl<$Res>
    implements $GuardarPesoCopyWith<$Res> {
  _$GuardarPesoCopyWithImpl(this._self, this._then);

  final GuardarPeso _self;
  final $Res Function(GuardarPeso) _then;

/// Create a copy of AccionPeso
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? registro = null,Object? texto = null,}) {
  return _then(GuardarPeso(
registro: null == registro ? _self.registro : registro // ignore: cast_nullable_to_non_nullable
as RegistroPeso,texto: null == texto ? _self.texto : texto // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

/// Create a copy of AccionPeso
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RegistroPesoCopyWith<$Res> get registro {
  
  return $RegistroPesoCopyWith<$Res>(_self.registro, (value) {
    return _then(_self.copyWith(registro: value));
  });
}
}

/// @nodoc


class BorrarPeso implements AccionPeso {
  const BorrarPeso();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is BorrarPeso);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'AccionPeso.borrar()';
}


}




// dart format on
