/// Estado de la pantalla de asistencia (spec 004).
library;

import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../domain/asistencia.dart';

part 'asistencia_state.freezed.dart';

/// Fase de la carga.
enum AsistenciaStatus { cargando, listo, error }

/// Un día del calendario con su estado (RF-4).
@freezed
abstract class DiaCalendario with _$DiaCalendario {
  const factory DiaCalendario({
    required DateTime dia,
    required EstadoDia estado,
  }) = _DiaCalendario;
}

/// Estado de la asistencia: el mes mostrado, sus días y los resúmenes.
@freezed
abstract class AsistenciaState with _$AsistenciaState {
  const factory AsistenciaState({
    @Default(AsistenciaStatus.cargando) AsistenciaStatus status,

    /// Hoy, según el reloj, en la última carga.
    DateTime? hoy,

    /// Día 1 del mes mostrado.
    DateTime? mes,

    /// Semanas del mes (lunes a domingo), con `null` fuera del mes (RF-3).
    @Default([]) List<List<DiaCalendario?>> semanas,

    /// Adherencia, faltas y extras del mes mostrado (RF-7, RF-9).
    @Default(
      ResumenMes(
        adherencia: Adherencia(previstos: 0, entrenados: 0),
        faltas: 0,
        extras: 0,
      ),
    )
    ResumenMes resumenMes,

    /// Adherencia de las últimas 4 semanas, fija al cambiar de mes (RF-8).
    @Default(Adherencia(previstos: 0, entrenados: 0))
    Adherencia adherencia4Semanas,

    /// Racha actual en semanas (RF-12).
    @Default(0) int racha,

    /// Sin rutina y sin ningún día entrenado (RF-13).
    @Default(false) bool sinDatos,

    /// `false` en el mes de hoy (RF-6).
    @Default(false) bool puedeAvanzarMes,
  }) = _AsistenciaState;
}
