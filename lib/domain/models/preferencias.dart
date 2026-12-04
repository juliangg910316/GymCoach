/// Preferencias del usuario (unidades de peso y medida).
library;

import 'package:freezed_annotation/freezed_annotation.dart';

import 'unidades.dart';

part 'preferencias.freezed.dart';

/// Preferencias del usuario. Por defecto, kg y cm (RF-28).
@freezed
abstract class Preferencias with _$Preferencias {
  const factory Preferencias({
    @Default(UnidadPeso.kg) UnidadPeso unidadPeso,
    @Default(UnidadMedida.cm) UnidadMedida unidadMedida,
  }) = _Preferencias;
}
