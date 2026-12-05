/// Modelos de dominio del entrenamiento de un día (spec 003): el
/// entrenamiento, sus ejercicios realizados y sus series.
///
/// "Entrenado" y "lo previsto" no se guardan: se calculan (decisión D-1 del
/// plan de la spec 003).
library;

import 'package:freezed_annotation/freezed_annotation.dart';

import 'ejercicio.dart';

part 'entrenamiento.freezed.dart';

/// Una serie: peso, repeticiones y si está hecha.
@freezed
abstract class Serie with _$Serie {
  const factory Serie({
    /// Peso en kg; `null` si aún no se ha escrito (se guarda como 0,
    /// peso corporal; RF-16 y D-4).
    double? pesoKg,
    required int reps,
    @Default(false) bool hecha,
  }) = _Serie;
}

/// Un ejercicio del catálogo dentro del entrenamiento, con sus series.
@freezed
abstract class EjercicioRealizado with _$EjercicioRealizado {
  const factory EjercicioRealizado({
    required Ejercicio ejercicio,
    @Default(<Serie>[]) List<Serie> series,
  }) = _EjercicioRealizado;
}

/// Lo registrado en una fecha local.
@freezed
abstract class Entrenamiento with _$Entrenamiento {
  const factory Entrenamiento({
    /// Fecha local sin hora.
    required DateTime dia,
    @Default(<EjercicioRealizado>[]) List<EjercicioRealizado> ejercicios,
  }) = _Entrenamiento;
}

/// Lo hecho en un ejercicio la última vez (RF-24): el día y sus series
/// hechas, en orden.
@freezed
abstract class UltimaVez with _$UltimaVez {
  const factory UltimaVez({
    required DateTime dia,
    required List<Serie> series,
  }) = _UltimaVez;
}
