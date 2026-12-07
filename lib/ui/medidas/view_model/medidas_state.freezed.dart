// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'medidas_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$MedidasState {

 MedidasStatus get status;/// Hoy, según el reloj, en la última carga.
 DateTime? get hoy;/// Todas las medidas, del día más antiguo al más reciente.
 List<Medida> get medidas; UnidadMedida get unidad;
/// Create a copy of MedidasState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MedidasStateCopyWith<MedidasState> get copyWith => _$MedidasStateCopyWithImpl<MedidasState>(this as MedidasState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as MedidasState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MedidasState&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.hoy, _this.hoy) || other.hoy == _this.hoy)&&const DeepCollectionEquality().equals(other.medidas, _this.medidas)&&(identical(other.unidad, _this.unidad) || other.unidad == _this.unidad));
}


@override
int get hashCode {
  final _this = this as MedidasState;
  return Object.hash(runtimeType,_this.status,_this.hoy,const DeepCollectionEquality().hash(_this.medidas),_this.unidad);
}

@override
String toString() {
  final _this = this as MedidasState;
  return 'MedidasState(status: ${_this.status}, hoy: ${_this.hoy}, medidas: ${_this.medidas}, unidad: ${_this.unidad})';
}


}

/// @nodoc
abstract mixin class $MedidasStateCopyWith<$Res>  {
  factory $MedidasStateCopyWith(MedidasState value, $Res Function(MedidasState) _then) = _$MedidasStateCopyWithImpl;
@useResult
$Res call({
 MedidasStatus status, DateTime? hoy, List<Medida> medidas, UnidadMedida unidad
});




}
/// @nodoc
class _$MedidasStateCopyWithImpl<$Res>
    implements $MedidasStateCopyWith<$Res> {
  _$MedidasStateCopyWithImpl(this._self, this._then);

  final MedidasState _self;
  final $Res Function(MedidasState) _then;

/// Create a copy of MedidasState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? hoy = freezed,Object? medidas = null,Object? unidad = null,}) {
  return _then(MedidasState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as MedidasStatus,hoy: freezed == hoy ? _self.hoy : hoy // ignore: cast_nullable_to_non_nullable
as DateTime?,medidas: null == medidas ? _self.medidas : medidas // ignore: cast_nullable_to_non_nullable
as List<Medida>,unidad: null == unidad ? _self.unidad : unidad // ignore: cast_nullable_to_non_nullable
as UnidadMedida,
  ));
}

}


/// Adds pattern-matching-related methods to [MedidasState].
extension MedidasStatePatterns on MedidasState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MedidasState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MedidasState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MedidasState value)  $default,){
final _that = this;
switch (_that) {
case _MedidasState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MedidasState value)?  $default,){
final _that = this;
switch (_that) {
case _MedidasState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( MedidasStatus status,  DateTime? hoy,  List<Medida> medidas,  UnidadMedida unidad)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MedidasState() when $default != null:
return $default(_that.status,_that.hoy,_that.medidas,_that.unidad);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( MedidasStatus status,  DateTime? hoy,  List<Medida> medidas,  UnidadMedida unidad)  $default,) {final _that = this;
switch (_that) {
case _MedidasState():
return $default(_that.status,_that.hoy,_that.medidas,_that.unidad);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( MedidasStatus status,  DateTime? hoy,  List<Medida> medidas,  UnidadMedida unidad)?  $default,) {final _that = this;
switch (_that) {
case _MedidasState() when $default != null:
return $default(_that.status,_that.hoy,_that.medidas,_that.unidad);case _:
  return null;

}
}

}

/// @nodoc


class _MedidasState extends MedidasState {
  const _MedidasState({this.status = MedidasStatus.cargando, this.hoy,  List<Medida> medidas = const [], this.unidad = UnidadMedida.cm}): _medidas = medidas,super._();
  

@override@JsonKey() final  MedidasStatus status;
/// Hoy, según el reloj, en la última carga.
@override final  DateTime? hoy;
/// Todas las medidas, del día más antiguo al más reciente.
 final  List<Medida> _medidas;
/// Todas las medidas, del día más antiguo al más reciente.
@override@JsonKey() List<Medida> get medidas {
  if (_medidas is EqualUnmodifiableListView) return _medidas;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_medidas);
}

@override@JsonKey() final  UnidadMedida unidad;

/// Create a copy of MedidasState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MedidasStateCopyWith<_MedidasState> get copyWith => __$MedidasStateCopyWithImpl<_MedidasState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MedidasState&&(identical(other.status, status) || other.status == status)&&(identical(other.hoy, hoy) || other.hoy == hoy)&&const DeepCollectionEquality().equals(other.medidas, _medidas)&&(identical(other.unidad, unidad) || other.unidad == unidad));
}


@override
int get hashCode {
    return Object.hash(runtimeType,status,hoy,const DeepCollectionEquality().hash(_medidas),unidad);
}

@override
String toString() {
    return 'MedidasState(status: $status, hoy: $hoy, medidas: $medidas, unidad: $unidad)';
}


}

/// @nodoc
abstract mixin class _$MedidasStateCopyWith<$Res> implements $MedidasStateCopyWith<$Res> {
  factory _$MedidasStateCopyWith(_MedidasState value, $Res Function(_MedidasState) _then) = __$MedidasStateCopyWithImpl;
@override @useResult
$Res call({
 MedidasStatus status, DateTime? hoy, List<Medida> medidas, UnidadMedida unidad
});




}
/// @nodoc
class __$MedidasStateCopyWithImpl<$Res>
    implements _$MedidasStateCopyWith<$Res> {
  __$MedidasStateCopyWithImpl(this._self, this._then);

  final _MedidasState _self;
  final $Res Function(_MedidasState) _then;

/// Create a copy of MedidasState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? hoy = freezed,Object? medidas = null,Object? unidad = null,}) {
  return _then(_MedidasState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as MedidasStatus,hoy: freezed == hoy ? _self.hoy : hoy // ignore: cast_nullable_to_non_nullable
as DateTime?,medidas: null == medidas ? _self._medidas : medidas // ignore: cast_nullable_to_non_nullable
as List<Medida>,unidad: null == unidad ? _self.unidad : unidad // ignore: cast_nullable_to_non_nullable
as UnidadMedida,
  ));
}


}

// dart format on
