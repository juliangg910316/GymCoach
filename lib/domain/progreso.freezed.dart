// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'progreso.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$RecordSerie {

 DateTime get dia; int get indice; Serie get serie; double get valor;
/// Create a copy of RecordSerie
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RecordSerieCopyWith<RecordSerie> get copyWith => _$RecordSerieCopyWithImpl<RecordSerie>(this as RecordSerie, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as RecordSerie;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RecordSerie&&(identical(other.dia, _this.dia) || other.dia == _this.dia)&&(identical(other.indice, _this.indice) || other.indice == _this.indice)&&(identical(other.serie, _this.serie) || other.serie == _this.serie)&&(identical(other.valor, _this.valor) || other.valor == _this.valor));
}


@override
int get hashCode {
  final _this = this as RecordSerie;
  return Object.hash(runtimeType,_this.dia,_this.indice,_this.serie,_this.valor);
}

@override
String toString() {
  final _this = this as RecordSerie;
  return 'RecordSerie(dia: ${_this.dia}, indice: ${_this.indice}, serie: ${_this.serie}, valor: ${_this.valor})';
}


}

/// @nodoc
abstract mixin class $RecordSerieCopyWith<$Res>  {
  factory $RecordSerieCopyWith(RecordSerie value, $Res Function(RecordSerie) _then) = _$RecordSerieCopyWithImpl;
@useResult
$Res call({
 DateTime dia, int indice, Serie serie, double valor
});


$SerieCopyWith<$Res> get serie;

}
/// @nodoc
class _$RecordSerieCopyWithImpl<$Res>
    implements $RecordSerieCopyWith<$Res> {
  _$RecordSerieCopyWithImpl(this._self, this._then);

  final RecordSerie _self;
  final $Res Function(RecordSerie) _then;

/// Create a copy of RecordSerie
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? dia = null,Object? indice = null,Object? serie = null,Object? valor = null,}) {
  return _then(RecordSerie(
dia: null == dia ? _self.dia : dia // ignore: cast_nullable_to_non_nullable
as DateTime,indice: null == indice ? _self.indice : indice // ignore: cast_nullable_to_non_nullable
as int,serie: null == serie ? _self.serie : serie // ignore: cast_nullable_to_non_nullable
as Serie,valor: null == valor ? _self.valor : valor // ignore: cast_nullable_to_non_nullable
as double,
  ));
}
/// Create a copy of RecordSerie
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SerieCopyWith<$Res> get serie {
  
  return $SerieCopyWith<$Res>(_self.serie, (value) {
    return _then(_self.copyWith(serie: value));
  });
}
}


/// Adds pattern-matching-related methods to [RecordSerie].
extension RecordSeriePatterns on RecordSerie {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RecordSerie value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RecordSerie() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RecordSerie value)  $default,){
final _that = this;
switch (_that) {
case _RecordSerie():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RecordSerie value)?  $default,){
final _that = this;
switch (_that) {
case _RecordSerie() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( DateTime dia,  int indice,  Serie serie,  double valor)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RecordSerie() when $default != null:
return $default(_that.dia,_that.indice,_that.serie,_that.valor);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( DateTime dia,  int indice,  Serie serie,  double valor)  $default,) {final _that = this;
switch (_that) {
case _RecordSerie():
return $default(_that.dia,_that.indice,_that.serie,_that.valor);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( DateTime dia,  int indice,  Serie serie,  double valor)?  $default,) {final _that = this;
switch (_that) {
case _RecordSerie() when $default != null:
return $default(_that.dia,_that.indice,_that.serie,_that.valor);case _:
  return null;

}
}

}

/// @nodoc


class _RecordSerie implements RecordSerie {
  const _RecordSerie({required this.dia, required this.indice, required this.serie, required this.valor});
  

@override final  DateTime dia;
@override final  int indice;
@override final  Serie serie;
@override final  double valor;

/// Create a copy of RecordSerie
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RecordSerieCopyWith<_RecordSerie> get copyWith => __$RecordSerieCopyWithImpl<_RecordSerie>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RecordSerie&&(identical(other.dia, dia) || other.dia == dia)&&(identical(other.indice, indice) || other.indice == indice)&&(identical(other.serie, serie) || other.serie == serie)&&(identical(other.valor, valor) || other.valor == valor));
}


@override
int get hashCode {
    return Object.hash(runtimeType,dia,indice,serie,valor);
}

@override
String toString() {
    return 'RecordSerie(dia: $dia, indice: $indice, serie: $serie, valor: $valor)';
}


}

/// @nodoc
abstract mixin class _$RecordSerieCopyWith<$Res> implements $RecordSerieCopyWith<$Res> {
  factory _$RecordSerieCopyWith(_RecordSerie value, $Res Function(_RecordSerie) _then) = __$RecordSerieCopyWithImpl;
@override @useResult
$Res call({
 DateTime dia, int indice, Serie serie, double valor
});


@override $SerieCopyWith<$Res> get serie;

}
/// @nodoc
class __$RecordSerieCopyWithImpl<$Res>
    implements _$RecordSerieCopyWith<$Res> {
  __$RecordSerieCopyWithImpl(this._self, this._then);

  final _RecordSerie _self;
  final $Res Function(_RecordSerie) _then;

/// Create a copy of RecordSerie
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? dia = null,Object? indice = null,Object? serie = null,Object? valor = null,}) {
  return _then(_RecordSerie(
dia: null == dia ? _self.dia : dia // ignore: cast_nullable_to_non_nullable
as DateTime,indice: null == indice ? _self.indice : indice // ignore: cast_nullable_to_non_nullable
as int,serie: null == serie ? _self.serie : serie // ignore: cast_nullable_to_non_nullable
as Serie,valor: null == valor ? _self.valor : valor // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

/// Create a copy of RecordSerie
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SerieCopyWith<$Res> get serie {
  
  return $SerieCopyWith<$Res>(_self.serie, (value) {
    return _then(_self.copyWith(serie: value));
  });
}
}

/// @nodoc
mixin _$RecordSesion {

 DateTime get dia; double get valor;
/// Create a copy of RecordSesion
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RecordSesionCopyWith<RecordSesion> get copyWith => _$RecordSesionCopyWithImpl<RecordSesion>(this as RecordSesion, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as RecordSesion;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RecordSesion&&(identical(other.dia, _this.dia) || other.dia == _this.dia)&&(identical(other.valor, _this.valor) || other.valor == _this.valor));
}


@override
int get hashCode {
  final _this = this as RecordSesion;
  return Object.hash(runtimeType,_this.dia,_this.valor);
}

@override
String toString() {
  final _this = this as RecordSesion;
  return 'RecordSesion(dia: ${_this.dia}, valor: ${_this.valor})';
}


}

/// @nodoc
abstract mixin class $RecordSesionCopyWith<$Res>  {
  factory $RecordSesionCopyWith(RecordSesion value, $Res Function(RecordSesion) _then) = _$RecordSesionCopyWithImpl;
@useResult
$Res call({
 DateTime dia, double valor
});




}
/// @nodoc
class _$RecordSesionCopyWithImpl<$Res>
    implements $RecordSesionCopyWith<$Res> {
  _$RecordSesionCopyWithImpl(this._self, this._then);

  final RecordSesion _self;
  final $Res Function(RecordSesion) _then;

/// Create a copy of RecordSesion
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? dia = null,Object? valor = null,}) {
  return _then(RecordSesion(
dia: null == dia ? _self.dia : dia // ignore: cast_nullable_to_non_nullable
as DateTime,valor: null == valor ? _self.valor : valor // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [RecordSesion].
extension RecordSesionPatterns on RecordSesion {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RecordSesion value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RecordSesion() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RecordSesion value)  $default,){
final _that = this;
switch (_that) {
case _RecordSesion():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RecordSesion value)?  $default,){
final _that = this;
switch (_that) {
case _RecordSesion() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( DateTime dia,  double valor)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RecordSesion() when $default != null:
return $default(_that.dia,_that.valor);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( DateTime dia,  double valor)  $default,) {final _that = this;
switch (_that) {
case _RecordSesion():
return $default(_that.dia,_that.valor);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( DateTime dia,  double valor)?  $default,) {final _that = this;
switch (_that) {
case _RecordSesion() when $default != null:
return $default(_that.dia,_that.valor);case _:
  return null;

}
}

}

/// @nodoc


class _RecordSesion implements RecordSesion {
  const _RecordSesion({required this.dia, required this.valor});
  

@override final  DateTime dia;
@override final  double valor;

/// Create a copy of RecordSesion
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RecordSesionCopyWith<_RecordSesion> get copyWith => __$RecordSesionCopyWithImpl<_RecordSesion>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RecordSesion&&(identical(other.dia, dia) || other.dia == dia)&&(identical(other.valor, valor) || other.valor == valor));
}


@override
int get hashCode {
    return Object.hash(runtimeType,dia,valor);
}

@override
String toString() {
    return 'RecordSesion(dia: $dia, valor: $valor)';
}


}

/// @nodoc
abstract mixin class _$RecordSesionCopyWith<$Res> implements $RecordSesionCopyWith<$Res> {
  factory _$RecordSesionCopyWith(_RecordSesion value, $Res Function(_RecordSesion) _then) = __$RecordSesionCopyWithImpl;
@override @useResult
$Res call({
 DateTime dia, double valor
});




}
/// @nodoc
class __$RecordSesionCopyWithImpl<$Res>
    implements _$RecordSesionCopyWith<$Res> {
  __$RecordSesionCopyWithImpl(this._self, this._then);

  final _RecordSesion _self;
  final $Res Function(_RecordSesion) _then;

/// Create a copy of RecordSesion
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? dia = null,Object? valor = null,}) {
  return _then(_RecordSesion(
dia: null == dia ? _self.dia : dia // ignore: cast_nullable_to_non_nullable
as DateTime,valor: null == valor ? _self.valor : valor // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

/// @nodoc
mixin _$Records {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is Records);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'Records()';
}


}

/// @nodoc
class $RecordsCopyWith<$Res>  {
$RecordsCopyWith(Records _, $Res Function(Records) __);
}


/// Adds pattern-matching-related methods to [Records].
extension RecordsPatterns on Records {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( RecordsConPeso value)?  conPeso,TResult Function( RecordsPesoCorporal value)?  pesoCorporal,required TResult orElse(),}){
final _that = this;
switch (_that) {
case RecordsConPeso() when conPeso != null:
return conPeso(_that);case RecordsPesoCorporal() when pesoCorporal != null:
return pesoCorporal(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( RecordsConPeso value)  conPeso,required TResult Function( RecordsPesoCorporal value)  pesoCorporal,}){
final _that = this;
switch (_that) {
case RecordsConPeso():
return conPeso(_that);case RecordsPesoCorporal():
return pesoCorporal(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( RecordsConPeso value)?  conPeso,TResult? Function( RecordsPesoCorporal value)?  pesoCorporal,}){
final _that = this;
switch (_that) {
case RecordsConPeso() when conPeso != null:
return conPeso(_that);case RecordsPesoCorporal() when pesoCorporal != null:
return pesoCorporal(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( RecordSerie pesoMaximo,  RecordSerie mejor1Rm,  RecordSesion mayorVolumen)?  conPeso,TResult Function( RecordSerie maxReps,  RecordSesion masRepsSesion)?  pesoCorporal,required TResult orElse(),}) {final _that = this;
switch (_that) {
case RecordsConPeso() when conPeso != null:
return conPeso(_that.pesoMaximo,_that.mejor1Rm,_that.mayorVolumen);case RecordsPesoCorporal() when pesoCorporal != null:
return pesoCorporal(_that.maxReps,_that.masRepsSesion);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( RecordSerie pesoMaximo,  RecordSerie mejor1Rm,  RecordSesion mayorVolumen)  conPeso,required TResult Function( RecordSerie maxReps,  RecordSesion masRepsSesion)  pesoCorporal,}) {final _that = this;
switch (_that) {
case RecordsConPeso():
return conPeso(_that.pesoMaximo,_that.mejor1Rm,_that.mayorVolumen);case RecordsPesoCorporal():
return pesoCorporal(_that.maxReps,_that.masRepsSesion);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( RecordSerie pesoMaximo,  RecordSerie mejor1Rm,  RecordSesion mayorVolumen)?  conPeso,TResult? Function( RecordSerie maxReps,  RecordSesion masRepsSesion)?  pesoCorporal,}) {final _that = this;
switch (_that) {
case RecordsConPeso() when conPeso != null:
return conPeso(_that.pesoMaximo,_that.mejor1Rm,_that.mayorVolumen);case RecordsPesoCorporal() when pesoCorporal != null:
return pesoCorporal(_that.maxReps,_that.masRepsSesion);case _:
  return null;

}
}

}

/// @nodoc


class RecordsConPeso implements Records {
  const RecordsConPeso({required this.pesoMaximo, required this.mejor1Rm, required this.mayorVolumen});
  

 final  RecordSerie pesoMaximo;
 final  RecordSerie mejor1Rm;
 final  RecordSesion mayorVolumen;

/// Create a copy of Records
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RecordsConPesoCopyWith<RecordsConPeso> get copyWith => _$RecordsConPesoCopyWithImpl<RecordsConPeso>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is RecordsConPeso&&(identical(other.pesoMaximo, pesoMaximo) || other.pesoMaximo == pesoMaximo)&&(identical(other.mejor1Rm, mejor1Rm) || other.mejor1Rm == mejor1Rm)&&(identical(other.mayorVolumen, mayorVolumen) || other.mayorVolumen == mayorVolumen));
}


@override
int get hashCode {
    return Object.hash(runtimeType,pesoMaximo,mejor1Rm,mayorVolumen);
}

@override
String toString() {
    return 'Records.conPeso(pesoMaximo: $pesoMaximo, mejor1Rm: $mejor1Rm, mayorVolumen: $mayorVolumen)';
}


}

/// @nodoc
abstract mixin class $RecordsConPesoCopyWith<$Res> implements $RecordsCopyWith<$Res> {
  factory $RecordsConPesoCopyWith(RecordsConPeso value, $Res Function(RecordsConPeso) _then) = _$RecordsConPesoCopyWithImpl;
@useResult
$Res call({
 RecordSerie pesoMaximo, RecordSerie mejor1Rm, RecordSesion mayorVolumen
});


$RecordSerieCopyWith<$Res> get pesoMaximo;$RecordSerieCopyWith<$Res> get mejor1Rm;$RecordSesionCopyWith<$Res> get mayorVolumen;

}
/// @nodoc
class _$RecordsConPesoCopyWithImpl<$Res>
    implements $RecordsConPesoCopyWith<$Res> {
  _$RecordsConPesoCopyWithImpl(this._self, this._then);

  final RecordsConPeso _self;
  final $Res Function(RecordsConPeso) _then;

/// Create a copy of Records
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? pesoMaximo = null,Object? mejor1Rm = null,Object? mayorVolumen = null,}) {
  return _then(RecordsConPeso(
pesoMaximo: null == pesoMaximo ? _self.pesoMaximo : pesoMaximo // ignore: cast_nullable_to_non_nullable
as RecordSerie,mejor1Rm: null == mejor1Rm ? _self.mejor1Rm : mejor1Rm // ignore: cast_nullable_to_non_nullable
as RecordSerie,mayorVolumen: null == mayorVolumen ? _self.mayorVolumen : mayorVolumen // ignore: cast_nullable_to_non_nullable
as RecordSesion,
  ));
}

/// Create a copy of Records
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RecordSerieCopyWith<$Res> get pesoMaximo {
  
  return $RecordSerieCopyWith<$Res>(_self.pesoMaximo, (value) {
    return _then(_self.copyWith(pesoMaximo: value));
  });
}/// Create a copy of Records
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RecordSerieCopyWith<$Res> get mejor1Rm {
  
  return $RecordSerieCopyWith<$Res>(_self.mejor1Rm, (value) {
    return _then(_self.copyWith(mejor1Rm: value));
  });
}/// Create a copy of Records
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RecordSesionCopyWith<$Res> get mayorVolumen {
  
  return $RecordSesionCopyWith<$Res>(_self.mayorVolumen, (value) {
    return _then(_self.copyWith(mayorVolumen: value));
  });
}
}

/// @nodoc


class RecordsPesoCorporal implements Records {
  const RecordsPesoCorporal({required this.maxReps, required this.masRepsSesion});
  

 final  RecordSerie maxReps;
 final  RecordSesion masRepsSesion;

/// Create a copy of Records
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RecordsPesoCorporalCopyWith<RecordsPesoCorporal> get copyWith => _$RecordsPesoCorporalCopyWithImpl<RecordsPesoCorporal>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is RecordsPesoCorporal&&(identical(other.maxReps, maxReps) || other.maxReps == maxReps)&&(identical(other.masRepsSesion, masRepsSesion) || other.masRepsSesion == masRepsSesion));
}


@override
int get hashCode {
    return Object.hash(runtimeType,maxReps,masRepsSesion);
}

@override
String toString() {
    return 'Records.pesoCorporal(maxReps: $maxReps, masRepsSesion: $masRepsSesion)';
}


}

/// @nodoc
abstract mixin class $RecordsPesoCorporalCopyWith<$Res> implements $RecordsCopyWith<$Res> {
  factory $RecordsPesoCorporalCopyWith(RecordsPesoCorporal value, $Res Function(RecordsPesoCorporal) _then) = _$RecordsPesoCorporalCopyWithImpl;
@useResult
$Res call({
 RecordSerie maxReps, RecordSesion masRepsSesion
});


$RecordSerieCopyWith<$Res> get maxReps;$RecordSesionCopyWith<$Res> get masRepsSesion;

}
/// @nodoc
class _$RecordsPesoCorporalCopyWithImpl<$Res>
    implements $RecordsPesoCorporalCopyWith<$Res> {
  _$RecordsPesoCorporalCopyWithImpl(this._self, this._then);

  final RecordsPesoCorporal _self;
  final $Res Function(RecordsPesoCorporal) _then;

/// Create a copy of Records
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? maxReps = null,Object? masRepsSesion = null,}) {
  return _then(RecordsPesoCorporal(
maxReps: null == maxReps ? _self.maxReps : maxReps // ignore: cast_nullable_to_non_nullable
as RecordSerie,masRepsSesion: null == masRepsSesion ? _self.masRepsSesion : masRepsSesion // ignore: cast_nullable_to_non_nullable
as RecordSesion,
  ));
}

/// Create a copy of Records
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RecordSerieCopyWith<$Res> get maxReps {
  
  return $RecordSerieCopyWith<$Res>(_self.maxReps, (value) {
    return _then(_self.copyWith(maxReps: value));
  });
}/// Create a copy of Records
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RecordSesionCopyWith<$Res> get masRepsSesion {
  
  return $RecordSesionCopyWith<$Res>(_self.masRepsSesion, (value) {
    return _then(_self.copyWith(masRepsSesion: value));
  });
}
}

// dart format on
