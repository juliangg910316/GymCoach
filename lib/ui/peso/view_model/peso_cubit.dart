/// View model de la pantalla de peso corporal (spec 005): carga los
/// registros y las preferencias, cambia el periodo de la gráfica y guarda o
/// borra registros y el objetivo, recargando después.
///
/// Las reglas están en `domain/peso_corporal.dart`.
library;

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../data/repositories/peso_repository.dart';
import '../../../data/repositories/preferencias_repository.dart';
import '../../../domain/fechas.dart';
import '../../../domain/models/registro_peso.dart';
import '../../../domain/peso_corporal.dart';
import '../../../utils/result.dart';
import 'peso_state.dart';

/// Cubit del peso corporal. Recibe el reloj para fijar "hoy" en los tests.
class PesoCubit extends Cubit<PesoState> {
  PesoCubit({
    required PesoRepository pesoRepository,
    required PreferenciasRepository preferenciasRepository,
    this._ahora = DateTime.now,
  }) : _pesos = pesoRepository,
       _preferencias = preferenciasRepository,
       super(const PesoState());

  final PesoRepository _pesos;
  final PreferenciasRepository _preferencias;
  final DateTime Function() _ahora;

  /// Carga los registros, la unidad y el objetivo, conservando el periodo
  /// (RF-2 a RF-9, RF-21).
  Future<void> cargar() async {
    if (state.status != PesoStatus.listo) {
      emit(state.copyWith(status: PesoStatus.cargando));
    }
    final (registros, preferencias) = (
      await _pesos.listar(),
      await _preferencias.obtener(),
    );
    if (isClosed) return;
    switch ((registros, preferencias)) {
      case (Ok(value: final registros), Ok(value: final preferencias)):
        emit(
          state.copyWith(
            status: PesoStatus.listo,
            hoy: soloFecha(_ahora()),
            registros: registros,
            unidad: preferencias.unidadPeso,
            objetivoKg: preferencias.pesoObjetivoKg,
          ),
        );
      case _:
        emit(state.copyWith(status: PesoStatus.error));
    }
  }

  /// Cambia el periodo de la gráfica sin volver a leer (RF-5, D-7).
  void cambiarPeriodo(PeriodoGrafica periodo) =>
      emit(state.copyWith(periodo: periodo));

  /// Guarda [registro]; [sustituye] es el día original si se editó la fecha
  /// (RF-13 a RF-15). Devuelve `false` si falla, sin cambiar nada (RF-22).
  Future<bool> guardar(RegistroPeso registro, {DateTime? sustituye}) =>
      _yRecargar(_pesos.guardar(registro, sustituye: sustituye));

  /// Borra el registro de [dia] (RF-16).
  Future<bool> borrar(DateTime dia) => _yRecargar(_pesos.borrar(dia));

  /// Guarda el objetivo en kg, o lo quita con `null` (RF-18).
  Future<bool> guardarObjetivo(double? kg) =>
      _yRecargar(_preferencias.guardarPesoObjetivo(kg));

  Future<bool> _yRecargar(Future<Result<void>> accion) async {
    switch (await accion) {
      case Ok():
        await cargar();
        return true;
      case Error():
        return false;
    }
  }
}
