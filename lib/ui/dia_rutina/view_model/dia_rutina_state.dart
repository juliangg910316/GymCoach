/// Estado de la pantalla de un día de la rutina.
library;

import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../domain/models/rutina.dart';
import '../../../domain/models/tipo_rutina.dart';
import '../../../domain/models/unidades.dart';
import '../../../domain/validaciones_ejercicio.dart';
import '../../../domain/validaciones_rutina.dart';

part 'dia_rutina_state.freezed.dart';

/// Fase de la pantalla.
enum DiaRutinaStatus { cargando, listo, guardando, guardado, error }

/// Estado del día que se edita. Los cambios viven aquí hasta Guardar
/// (decisión D-7 del plan).
@freezed
abstract class DiaRutinaState with _$DiaRutinaState {
  const DiaRutinaState._();

  const factory DiaRutinaState({
    @Default(DiaRutinaStatus.cargando) DiaRutinaStatus status,
    @Default(TipoRutina.semanal) TipoRutina tipo,
    @Default(1) int semana,
    @Default(DateTime.monday) int diaSemana,
    @Default('') String nombre,
    @Default(<EjercicioPlanificado>[]) List<EjercicioPlanificado> ejercicios,
    @Default(UnidadPeso.kg) UnidadPeso unidadPeso,

    /// Si hay cambios sin guardar (para "¿Descartar los cambios?").
    @Default(false) bool hayCambios,
    ErrorNombre? errorNombre,
    @Default(false) bool falloGuardar,
  }) = _DiaRutinaState;

  /// Si se puede añadir otro ejercicio (máximo 20, RF-19).
  bool get puedeAnadir => ejercicios.length < maxEjerciciosPorDia;
}
