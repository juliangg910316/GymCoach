// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'dialogo_medida.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AccionMedida {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AccionMedida);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'AccionMedida()';
}


}

/// @nodoc
class $AccionMedidaCopyWith<$Res>  {
$AccionMedidaCopyWith(AccionMedida _, $Res Function(AccionMedida) __);
}


/// Adds pattern-matching-related methods to [AccionMedida].
extension AccionMedidaPatterns on AccionMedida {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( GuardarMedida value)?  guardar,TResult Function( BorrarMedida value)?  borrar,required TResult orElse(),}){
final _that = this;
switch (_that) {
case GuardarMedida() when guardar != null:
return guardar(_that);case BorrarMedida() when borrar != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( GuardarMedida value)  guardar,required TResult Function( BorrarMedida value)  borrar,}){
final _that = this;
switch (_that) {
case GuardarMedida():
return guardar(_that);case BorrarMedida():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( GuardarMedida value)?  guardar,TResult? Function( BorrarMedida value)?  borrar,}){
final _that = this;
switch (_that) {
case GuardarMedida() when guardar != null:
return guardar(_that);case BorrarMedida() when borrar != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( Medida medida,  String texto)?  guardar,TResult Function()?  borrar,required TResult orElse(),}) {final _that = this;
switch (_that) {
case GuardarMedida() when guardar != null:
return guardar(_that.medida,_that.texto);case BorrarMedida() when borrar != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( Medida medida,  String texto)  guardar,required TResult Function()  borrar,}) {final _that = this;
switch (_that) {
case GuardarMedida():
return guardar(_that.medida,_that.texto);case BorrarMedida():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( Medida medida,  String texto)?  guardar,TResult? Function()?  borrar,}) {final _that = this;
switch (_that) {
case GuardarMedida() when guardar != null:
return guardar(_that.medida,_that.texto);case BorrarMedida() when borrar != null:
return borrar();case _:
  return null;

}
}

}

/// @nodoc


class GuardarMedida implements AccionMedida {
  const GuardarMedida({required this.medida, required this.texto});
  

 final  Medida medida;
 final  String texto;

/// Create a copy of AccionMedida
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GuardarMedidaCopyWith<GuardarMedida> get copyWith => _$GuardarMedidaCopyWithImpl<GuardarMedida>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is GuardarMedida&&(identical(other.medida, medida) || other.medida == medida)&&(identical(other.texto, texto) || other.texto == texto));
}


@override
int get hashCode {
    return Object.hash(runtimeType,medida,texto);
}

@override
String toString() {
    return 'AccionMedida.guardar(medida: $medida, texto: $texto)';
}


}

/// @nodoc
abstract mixin class $GuardarMedidaCopyWith<$Res> implements $AccionMedidaCopyWith<$Res> {
  factory $GuardarMedidaCopyWith(GuardarMedida value, $Res Function(GuardarMedida) _then) = _$GuardarMedidaCopyWithImpl;
@useResult
$Res call({
 Medida medida, String texto
});


$MedidaCopyWith<$Res> get medida;

}
/// @nodoc
class _$GuardarMedidaCopyWithImpl<$Res>
    implements $GuardarMedidaCopyWith<$Res> {
  _$GuardarMedidaCopyWithImpl(this._self, this._then);

  final GuardarMedida _self;
  final $Res Function(GuardarMedida) _then;

/// Create a copy of AccionMedida
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? medida = null,Object? texto = null,}) {
  return _then(GuardarMedida(
medida: null == medida ? _self.medida : medida // ignore: cast_nullable_to_non_nullable
as Medida,texto: null == texto ? _self.texto : texto // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

/// Create a copy of AccionMedida
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MedidaCopyWith<$Res> get medida {
  
  return $MedidaCopyWith<$Res>(_self.medida, (value) {
    return _then(_self.copyWith(medida: value));
  });
}
}

/// @nodoc


class BorrarMedida implements AccionMedida {
  const BorrarMedida();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is BorrarMedida);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'AccionMedida.borrar()';
}


}




// dart format on
