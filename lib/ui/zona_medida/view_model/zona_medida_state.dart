/// Estado del detalle de una zona (spec 006).
library;

import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../domain/medidas_corporales.dart';
import '../../../domain/models/medida.dart';
import '../../../domain/models/unidades.dart';
import '../../../domain/models/zona_medida.dart';
import '../../../domain/periodo_grafica.dart';

part 'zona_medida_state.freezed.dart';

/// Fase de la carga. `sinMedidas`: la zona se ha quedado sin medidas y el
/// detalle debe cerrarse (RF-17, D-10).
enum ZonaMedidaStatus { cargando, listo, error, sinMedidas }

/// Las medidas de una zona, la unidad y el periodo de la gráfica.
@freezed
abstract class ZonaMedidaState with _$ZonaMedidaState {
  const ZonaMedidaState._();

  const factory ZonaMedidaState({
    @Default(ZonaMedidaStatus.cargando) ZonaMedidaStatus status,

    /// La zona mostrada (se fija al cargar).
    ZonaMedida? zona,

    /// Hoy, según el reloj, en la última carga.
    DateTime? hoy,

    /// Las medidas de la zona, de la más antigua a la más reciente.
    @Default([]) List<Medida> medidas,

    @Default(UnidadMedida.cm) UnidadMedida unidad,

    /// Periodo de la gráfica (RF-7; por defecto, 90 días).
    @Default(PeriodoGrafica.dias90) PeriodoGrafica periodo,
  }) = _ZonaMedidaState;

  /// Medidas del periodo elegido (RF-7).
  List<Medida> get delPeriodo => switch (hoy) {
    final hoy? => enPeriodo(medidas, (m) => m.dia, periodo, hoy: hoy),
    null => medidas,
  };

  /// Historial, de la más reciente a la más antigua, con las diferencias
  /// (RF-9).
  List<({Medida medida, double? diferenciaCm})> get historial =>
      historialDeZona(medidas);
}
