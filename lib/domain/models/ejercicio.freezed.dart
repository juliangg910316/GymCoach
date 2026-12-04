// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'ejercicio.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Ejercicio {

 int get id;
/// Create a copy of Ejercicio
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EjercicioCopyWith<Ejercicio> get copyWith => _$EjercicioCopyWithImpl<Ejercicio>(this as Ejercicio, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Ejercicio;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Ejercicio&&(identical(other.id, _this.id) || other.id == _this.id));
}


@override
int get hashCode {
  final _this = this as Ejercicio;
  return Object.hash(runtimeType,_this.id);
}

@override
String toString() {
  final _this = this as Ejercicio;
  return 'Ejercicio(id: ${_this.id})';
}


}

/// @nodoc
abstract mixin class $EjercicioCopyWith<$Res>  {
  factory $EjercicioCopyWith(Ejercicio value, $Res Function(Ejercicio) _then) = _$EjercicioCopyWithImpl;
@useResult
$Res call({
 int id
});




}
/// @nodoc
class _$EjercicioCopyWithImpl<$Res>
    implements $EjercicioCopyWith<$Res> {
  _$EjercicioCopyWithImpl(this._self, this._then);

  final Ejercicio _self;
  final $Res Function(Ejercicio) _then;

/// Create a copy of Ejercicio
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [Ejercicio].
extension EjercicioPatterns on Ejercicio {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( Predefinido value)?  predefinido,TResult Function( Propio value)?  propio,required TResult orElse(),}){
final _that = this;
switch (_that) {
case Predefinido() when predefinido != null:
return predefinido(_that);case Propio() when propio != null:
return propio(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( Predefinido value)  predefinido,required TResult Function( Propio value)  propio,}){
final _that = this;
switch (_that) {
case Predefinido():
return predefinido(_that);case Propio():
return propio(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( Predefinido value)?  predefinido,TResult? Function( Propio value)?  propio,}){
final _that = this;
switch (_that) {
case Predefinido() when predefinido != null:
return predefinido(_that);case Propio() when propio != null:
return propio(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( int id,  EjercicioPredefinido tipo)?  predefinido,TResult Function( int id,  String nombre,  GrupoMuscular grupo,  bool archivado)?  propio,required TResult orElse(),}) {final _that = this;
switch (_that) {
case Predefinido() when predefinido != null:
return predefinido(_that.id,_that.tipo);case Propio() when propio != null:
return propio(_that.id,_that.nombre,_that.grupo,_that.archivado);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( int id,  EjercicioPredefinido tipo)  predefinido,required TResult Function( int id,  String nombre,  GrupoMuscular grupo,  bool archivado)  propio,}) {final _that = this;
switch (_that) {
case Predefinido():
return predefinido(_that.id,_that.tipo);case Propio():
return propio(_that.id,_that.nombre,_that.grupo,_that.archivado);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( int id,  EjercicioPredefinido tipo)?  predefinido,TResult? Function( int id,  String nombre,  GrupoMuscular grupo,  bool archivado)?  propio,}) {final _that = this;
switch (_that) {
case Predefinido() when predefinido != null:
return predefinido(_that.id,_that.tipo);case Propio() when propio != null:
return propio(_that.id,_that.nombre,_that.grupo,_that.archivado);case _:
  return null;

}
}

}

/// @nodoc


class Predefinido extends Ejercicio {
  const Predefinido({required this.id, required this.tipo}): super._();
  

@override final  int id;
 final  EjercicioPredefinido tipo;

/// Create a copy of Ejercicio
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PredefinidoCopyWith<Predefinido> get copyWith => _$PredefinidoCopyWithImpl<Predefinido>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is Predefinido&&(identical(other.id, id) || other.id == id)&&(identical(other.tipo, tipo) || other.tipo == tipo));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,tipo);
}

@override
String toString() {
    return 'Ejercicio.predefinido(id: $id, tipo: $tipo)';
}


}

/// @nodoc
abstract mixin class $PredefinidoCopyWith<$Res> implements $EjercicioCopyWith<$Res> {
  factory $PredefinidoCopyWith(Predefinido value, $Res Function(Predefinido) _then) = _$PredefinidoCopyWithImpl;
@override @useResult
$Res call({
 int id, EjercicioPredefinido tipo
});




}
/// @nodoc
class _$PredefinidoCopyWithImpl<$Res>
    implements $PredefinidoCopyWith<$Res> {
  _$PredefinidoCopyWithImpl(this._self, this._then);

  final Predefinido _self;
  final $Res Function(Predefinido) _then;

/// Create a copy of Ejercicio
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? tipo = null,}) {
  return _then(Predefinido(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,tipo: null == tipo ? _self.tipo : tipo // ignore: cast_nullable_to_non_nullable
as EjercicioPredefinido,
  ));
}


}

/// @nodoc


class Propio extends Ejercicio {
  const Propio({required this.id, required this.nombre, required this.grupo, this.archivado = false}): super._();
  

@override final  int id;
 final  String nombre;
 final  GrupoMuscular grupo;
@JsonKey() final  bool archivado;

/// Create a copy of Ejercicio
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PropioCopyWith<Propio> get copyWith => _$PropioCopyWithImpl<Propio>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is Propio&&(identical(other.id, id) || other.id == id)&&(identical(other.nombre, nombre) || other.nombre == nombre)&&(identical(other.grupo, grupo) || other.grupo == grupo)&&(identical(other.archivado, archivado) || other.archivado == archivado));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,nombre,grupo,archivado);
}

@override
String toString() {
    return 'Ejercicio.propio(id: $id, nombre: $nombre, grupo: $grupo, archivado: $archivado)';
}


}

/// @nodoc
abstract mixin class $PropioCopyWith<$Res> implements $EjercicioCopyWith<$Res> {
  factory $PropioCopyWith(Propio value, $Res Function(Propio) _then) = _$PropioCopyWithImpl;
@override @useResult
$Res call({
 int id, String nombre, GrupoMuscular grupo, bool archivado
});




}
/// @nodoc
class _$PropioCopyWithImpl<$Res>
    implements $PropioCopyWith<$Res> {
  _$PropioCopyWithImpl(this._self, this._then);

  final Propio _self;
  final $Res Function(Propio) _then;

/// Create a copy of Ejercicio
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? nombre = null,Object? grupo = null,Object? archivado = null,}) {
  return _then(Propio(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,nombre: null == nombre ? _self.nombre : nombre // ignore: cast_nullable_to_non_nullable
as String,grupo: null == grupo ? _self.grupo : grupo // ignore: cast_nullable_to_non_nullable
as GrupoMuscular,archivado: null == archivado ? _self.archivado : archivado // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
