/// Estado de la pestaña Medidas de la pantalla Cuerpo (spec 006).
library;

import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../domain/medidas_corporales.dart';
import '../../../domain/models/medida.dart';
import '../../../domain/models/unidades.dart';

part 'medidas_state.freezed.dart';

/// Fase de la carga.
enum MedidasStatus { cargando, listo, error }

/// Todas las medidas y la unidad; el resumen por zona se calcula con las
/// reglas del dominio.
@freezed
abstract class MedidasState with _$MedidasState {
  const MedidasState._();

  const factory MedidasState({
    @Default(MedidasStatus.cargando) MedidasStatus status,

    /// Hoy, según el reloj, en la última carga.
    DateTime? hoy,

    /// Todas las medidas, del día más antiguo al más reciente.
    @Default([]) List<Medida> medidas,

    @Default(UnidadMedida.cm) UnidadMedida unidad,
  }) = _MedidasState;

  /// Una entrada por zona con medidas, en el orden fijo (RF-5).
  List<ResumenZona> get resumen => resumenPorZona(medidas);
}
