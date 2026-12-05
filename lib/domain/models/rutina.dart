/// Modelos de dominio de la rutina: rutina, día y ejercicio planificado.
///
/// Solo los días de entrenamiento forman parte de `Rutina.dias`; cualquier
/// otro día es de descanso (decisión D-1 del plan de la spec 002).
library;

import 'package:freezed_annotation/freezed_annotation.dart';

import 'ejercicio.dart';
import 'tipo_rutina.dart';

part 'rutina.freezed.dart';

/// Ejercicio del catálogo dentro de un día, con sus objetivos.
@freezed
abstract class EjercicioPlanificado with _$EjercicioPlanificado {
  const factory EjercicioPlanificado({
    required Ejercicio ejercicio,
    required int series,
    required int repsObjetivo,

    /// Peso objetivo guardado en kg; `null` si no tiene.
    double? pesoObjetivoKg,
  }) = _EjercicioPlanificado;
}

/// Un día de una semana del ciclo.
@freezed
abstract class DiaRutina with _$DiaRutina {
  const DiaRutina._();

  const factory DiaRutina({
    /// `null` si el día aún no está guardado.
    int? id,

    /// Semana del ciclo (1 a 4).
    required int semana,

    /// Día de la semana: 1 = lunes … 7 = domingo.
    required int diaSemana,
    String? nombre,
    @Default(<EjercicioPlanificado>[]) List<EjercicioPlanificado> ejercicios,
  }) = _DiaRutina;

  /// Un día sin ejercicios es de descanso.
  bool get esDescanso => ejercicios.isEmpty;
}

/// La rutina del usuario (solo hay una).
@freezed
abstract class Rutina with _$Rutina {
  const Rutina._();

  const factory Rutina({
    required int id,
    required String nombre,
    required TipoRutina tipo,

    /// Lunes en que empieza la semana 1 del ciclo (fecha local sin hora).
    required DateTime fechaInicio,

    /// Días de entrenamiento.
    @Default(<DiaRutina>[]) List<DiaRutina> dias,
  }) = _Rutina;

  /// El día ([semana], [diaSemana]); uno de descanso si no tiene ejercicios.
  DiaRutina dia(int semana, int diaSemana) => dias.firstWhere(
    (d) => d.semana == semana && d.diaSemana == diaSemana,
    orElse: () => DiaRutina(semana: semana, diaSemana: diaSemana),
  );
}
