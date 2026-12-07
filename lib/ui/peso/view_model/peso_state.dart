/// Estado de la pantalla de peso corporal (spec 005).
library;

import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../domain/models/registro_peso.dart';
import '../../../domain/models/unidades.dart';
import '../../../domain/peso_corporal.dart' as reglas;
import '../../../domain/peso_corporal.dart' show PeriodoGrafica;

part 'peso_state.freezed.dart';

/// Fase de la carga.
enum PesoStatus { cargando, listo, error }

/// Estado del peso corporal: los registros, la unidad, el objetivo y el
/// periodo de la gráfica. Lo demás se calcula con las reglas del dominio.
@freezed
abstract class PesoState with _$PesoState {
  const PesoState._();

  const factory PesoState({
    @Default(PesoStatus.cargando) PesoStatus status,

    /// Hoy, según el reloj, en la última carga.
    DateTime? hoy,

    /// Todos los registros, del más antiguo al más reciente.
    @Default([]) List<RegistroPeso> registros,

    @Default(UnidadPeso.kg) UnidadPeso unidad,

    /// Peso objetivo en kg; `null` si no hay.
    double? objetivoKg,

    /// Periodo de la gráfica (RF-5; por defecto, 90 días).
    @Default(PeriodoGrafica.dias90) PeriodoGrafica periodo,
  }) = _PesoState;

  /// El registro más reciente (RF-2).
  RegistroPeso? get actual => reglas.pesoActual(registros);

  /// Cambio a 7 días en kg, o `null` (RF-2).
  double? get cambio7 => reglas.cambioEnDias(registros, 7);

  /// Cambio a 30 días en kg, o `null` (RF-2).
  double? get cambio30 => reglas.cambioEnDias(registros, 30);

  /// Distancia al objetivo en la unidad mostrada, o `null` si no hay
  /// objetivo o registros (RF-3).
  ({double distancia, bool alcanzado})? get distancia =>
      switch ((actual, objetivoKg)) {
        (final actual?, final objetivo?) => reglas.distanciaAlObjetivo(
          actual.pesoKg,
          objetivo,
          unidad,
        ),
        _ => null,
      };

  /// Registros del periodo elegido (RF-5).
  List<RegistroPeso> get delPeriodo => switch (hoy) {
    final hoy? => reglas.registrosDelPeriodo(registros, periodo, hoy: hoy),
    null => registros,
  };

  /// La lista, del más reciente al más antiguo, con las diferencias (RF-9).
  List<({RegistroPeso registro, double? diferenciaKg})> get lista =>
      reglas.conDiferencias(registros);
}
