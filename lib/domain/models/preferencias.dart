/// Preferencias del usuario (unidades de peso y medida).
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
  }) = _Preferencias;
}
