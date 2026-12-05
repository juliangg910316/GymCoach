/// Estado de la pestaña Rutina.
library;

import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../domain/models/rutina.dart';

part 'rutina_state.freezed.dart';

/// Fase de la carga.
enum RutinaStatus { cargando, listo, error }

/// Acción que falló (para mostrar el mensaje adecuado).
enum FalloRutina { copiar, borrar }

/// Estado de la pestaña Rutina.
@freezed
abstract class RutinaState with _$RutinaState {
  const factory RutinaState({
    @Default(RutinaStatus.cargando) RutinaStatus status,

    /// `null` si no hay rutina.
    Rutina? rutina,

    /// Semana que muestra el selector (1 a 4).
    @Default(1) int semanaElegida,

    /// Semana del ciclo de hoy; `null` si la rutina aún no ha empezado.
    int? semanaHoy,

    /// Día de la semana de hoy (1–7); `null` si aún no ha empezado.
    int? diaHoy,
    @Default(false) bool haEmpezado,
    FalloRutina? fallo,
  }) = _RutinaState;
}
