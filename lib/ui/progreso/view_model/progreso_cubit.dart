/// View model de la pantalla de progreso (spec 007): carga las sesiones de
/// un ejercicio y cambia el periodo de la gráfica. Es solo de consulta.
library;

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../data/repositories/entrenamiento_repository.dart';
import '../../../data/repositories/preferencias_repository.dart';
import '../../../domain/fechas.dart';
import '../../../domain/models/ejercicio.dart';
import '../../../domain/periodo_grafica.dart';
import '../../../utils/result.dart';
import 'progreso_state.dart';

/// Cubit del progreso de un ejercicio. Recibe el reloj para fijar "hoy" en
/// los tests.
class ProgresoCubit extends Cubit<ProgresoState> {
  ProgresoCubit({
    required EntrenamientoRepository entrenamientoRepository,
    required PreferenciasRepository preferenciasRepository,
    this._ahora = DateTime.now,
  }) : _entrenamientos = entrenamientoRepository,
       _preferencias = preferenciasRepository,
       super(const ProgresoState());

  final EntrenamientoRepository _entrenamientos;
  final PreferenciasRepository _preferencias;
  final DateTime Function() _ahora;

  /// Carga las sesiones de [ejercicio] y la unidad de peso, conservando el
  /// periodo (RF-5 a RF-12, RF-18).
  Future<void> cargar(Ejercicio ejercicio) async {
    emit(state.copyWith(status: ProgresoStatus.cargando, ejercicio: ejercicio));
    final (sesiones, preferencias) = (
      await _entrenamientos.sesiones(ejercicioIds: [ejercicio.id]),
      await _preferencias.obtener(),
    );
    if (isClosed) return;
    switch ((sesiones, preferencias)) {
      case (Ok(value: final sesiones), Ok(value: final preferencias)):
        emit(
          state.copyWith(
            status: ProgresoStatus.listo,
            hoy: soloFecha(_ahora()),
            sesiones: sesiones[ejercicio.id] ?? const [],
            unidad: preferencias.unidadPeso,
          ),
        );
      case _:
        emit(state.copyWith(status: ProgresoStatus.error));
    }
  }

  /// Cambia el periodo de la gráfica sin volver a leer (RF-8).
  void cambiarPeriodo(PeriodoGrafica periodo) =>
      emit(state.copyWith(periodo: periodo));
}
