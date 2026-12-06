/// Preferencias del usuario (unidades de peso y medida, idioma y peso
/// objetivo).
library;

import 'package:freezed_annotation/freezed_annotation.dart';

import 'idioma.dart';
import 'unidades.dart';

part 'preferencias.freezed.dart';

/// Preferencias del usuario. Por defecto, kg, cm (RF-28) e Idioma del
/// sistema (RF-37).
@freezed
abstract class Preferencias with _$Preferencias {
  const factory Preferencias({
    @Default(UnidadPeso.kg) UnidadPeso unidadPeso,
    @Default(UnidadMedida.cm) UnidadMedida unidadMedida,
    @Default(Idioma.sistema) Idioma idioma,

    /// Peso objetivo en kg; `null` si no hay (spec 005, RF-17).
    double? pesoObjetivoKg,
  }) = _Preferencias;
}
