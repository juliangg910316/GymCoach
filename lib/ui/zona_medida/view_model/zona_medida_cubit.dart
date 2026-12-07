/// View model del detalle de una zona (spec 006): carga sus medidas, cambia
/// el periodo de la gráfica y edita o borra medidas, recargando después.
library;

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../data/repositories/medida_repository.dart';
import '../../../data/repositories/preferencias_repository.dart';
import '../../../domain/fechas.dart';
import '../../../domain/models/medida.dart';
import '../../../domain/models/zona_medida.dart';
import '../../../domain/periodo_grafica.dart';
import '../../../utils/result.dart';
import 'zona_medida_state.dart';

/// Cubit del detalle de una zona. Recibe el reloj para fijar "hoy" en los
/// tests.
class ZonaMedidaCubit extends Cubit<ZonaMedidaState> {
  ZonaMedidaCubit({
    required MedidaRepository medidaRepository,
    required PreferenciasRepository preferenciasRepository,
    this._ahora = DateTime.now,
  }) : _medidas = medidaRepository,
       _preferencias = preferenciasRepository,
       super(const ZonaMedidaState());

  final MedidaRepository _medidas;
  final PreferenciasRepository _preferencias;
  final DateTime Function() _ahora;

  /// Carga las medidas de [zona] y la unidad, conservando el periodo. Si la
  /// zona no tiene medidas, `sinMedidas` (RF-7 a RF-9, RF-17, RF-20).
  Future<void> cargar(ZonaMedida zona) async {
    if (state.status != ZonaMedidaStatus.listo) {
      emit(state.copyWith(status: ZonaMedidaStatus.cargando, zona: zona));
    }
    final (medidas, preferencias) = (
      await _medidas.listar(),
      await _preferencias.obtener(),
    );
    if (isClosed) return;
    switch ((medidas, preferencias)) {
      case (Ok(value: final medidas), Ok(value: final preferencias)):
        final deZona = [
          for (final m in medidas)
            if (m.zona == zona) m,
        ];
        emit(
          state.copyWith(
            status: deZona.isEmpty
                ? ZonaMedidaStatus.sinMedidas
                : ZonaMedidaStatus.listo,
            zona: zona,
            hoy: soloFecha(_ahora()),
            medidas: deZona,
            unidad: preferencias.unidadMedida,
          ),
        );
      case _:
        emit(state.copyWith(status: ZonaMedidaStatus.error, zona: zona));
    }
  }

  /// Cambia el periodo de la gráfica sin volver a leer (RF-7).
  void cambiarPeriodo(PeriodoGrafica periodo) =>
      emit(state.copyWith(periodo: periodo));

  /// Guarda [medida]; [sustituye] es el día original si se editó la fecha
  /// (RF-15). Devuelve `false` si falla, sin cambiar nada (RF-21).
  Future<bool> guardar(Medida medida, {DateTime? sustituye}) =>
      _yRecargar(_medidas.guardar(medida, sustituye: sustituye));

  /// Borra la medida de la zona en [dia] (RF-16, RF-17).
  Future<bool> borrar(DateTime dia) => switch (state.zona) {
    final zona? => _yRecargar(_medidas.borrar(zona, dia)),
    null => Future.value(false),
  };

  Future<bool> _yRecargar(Future<Result<void>> accion) async {
    switch ((await accion, state.zona)) {
      case (Ok(), final zona?):
        await cargar(zona);
        return true;
      case _:
        return false;
    }
  }
}
