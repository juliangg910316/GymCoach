/// Modelo de dominio de una sesión de un ejercicio (spec 007): las series
/// hechas de ese ejercicio en un día.
library;

import 'package:freezed_annotation/freezed_annotation.dart';

import 'entrenamiento.dart';

part 'sesion_ejercicio.freezed.dart';

/// Un día con al menos una serie hecha de un ejercicio. Si el ejercicio
/// aparece dos veces ese día, reúne las series hechas de ambos, en el orden
/// del día.
@freezed
abstract class SesionEjercicio with _$SesionEjercicio {
  const factory SesionEjercicio({
    /// Fecha local sin hora.
    required DateTime dia,

    /// Solo las series hechas, en orden.
    required List<Serie> series,
  }) = _SesionEjercicio;
}
