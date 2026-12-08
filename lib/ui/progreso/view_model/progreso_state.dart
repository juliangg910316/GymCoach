/// Estado de la pantalla de progreso de un ejercicio (spec 007).
library;

import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../domain/models/ejercicio.dart';
import '../../../domain/models/sesion_ejercicio.dart';
import '../../../domain/models/unidades.dart';
import '../../../domain/periodo_grafica.dart';
import '../../../domain/progreso.dart' as reglas;
import '../../../domain/unidades.dart';

part 'progreso_state.freezed.dart';

/// Fase de la carga.
enum ProgresoStatus { cargando, listo, error }

/// Las sesiones de un ejercicio, la unidad y el periodo de la gráfica.
@freezed
abstract class ProgresoState with _$ProgresoState {
  const ProgresoState._();

  const factory ProgresoState({
    @Default(ProgresoStatus.cargando) ProgresoStatus status,

    /// El ejercicio mostrado (se fija al cargar).
    Ejercicio? ejercicio,

    /// Hoy, según el reloj, en la última carga.
    DateTime? hoy,

    /// Sesiones del ejercicio, de la más antigua a la más reciente.
    @Default(<SesionEjercicio>[]) List<SesionEjercicio> sesiones,

    @Default(UnidadPeso.kg) UnidadPeso unidad,

    /// Periodo de la gráfica (RF-8; por defecto, 90 días).
    @Default(PeriodoGrafica.dias90) PeriodoGrafica periodo,
  }) = _ProgresoState;

  /// Récords del ejercicio, o `null` sin sesiones (RF-6, RF-7, RF-12).
  reglas.Records? get records => reglas.calcularRecords(sesiones);

  /// `true` si el ejercicio se mide en repeticiones (RF-7).
  bool get esDePesoCorporal => reglas.esDePesoCorporal(sesiones);

  /// Sesiones del periodo elegido (RF-8, RF-9).
  List<SesionEjercicio> get delPeriodo => switch (hoy) {
    final hoy? => enPeriodo(sesiones, (s) => s.dia, periodo, hoy: hoy),
    null => sesiones,
  };

  /// Puntos de la gráfica del periodo: peso máximo en la unidad elegida o,
  /// en peso corporal, repeticiones (RF-8, RF-17). La regla de peso
  /// corporal se decide con todas las sesiones, no solo las del periodo.
  List<({DateTime dia, double valor})> get puntos {
    final corporal = esDePesoCorporal;
    return [
      for (final p in reglas.puntosDeProgreso(delPeriodo))
        (dia: p.dia, valor: corporal ? p.valor : desdeKg(p.valor, unidad)),
    ];
  }

  /// Sesiones de la más reciente a la más antigua (RF-11).
  List<SesionEjercicio> get historial => reglas.historialDeProgreso(sesiones);
}
