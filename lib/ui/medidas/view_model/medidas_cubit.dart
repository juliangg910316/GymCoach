/// View model de la pestaña Medidas (spec 006): carga las medidas y la
/// unidad y guarda una sesión, recargando después.
///
/// Las reglas están en `domain/medidas_corporales.dart`.
library;

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../data/repositories/medida_repository.dart';
import '../../../data/repositories/preferencias_repository.dart';
import '../../../domain/fechas.dart';
import '../../../domain/models/zona_medida.dart';
import '../../../utils/result.dart';
import 'medidas_state.dart';

/// Cubit de la pestaña Medidas. Recibe el reloj para fijar "hoy" en los
/// tests.
class MedidasCubit extends Cubit<MedidasState> {
  MedidasCubit({
    required MedidaRepository medidaRepository,
    required PreferenciasRepository preferenciasRepository,
    this._ahora = DateTime.now,
  }) : _medidas = medidaRepository,
       _preferencias = preferenciasRepository,
       super(const MedidasState());

  final MedidaRepository _medidas;
  final PreferenciasRepository _preferencias;
  final DateTime Function() _ahora;

  /// Carga las medidas y la unidad (RF-5, RF-19, RF-20).
  Future<void> cargar() async {
    if (state.status != MedidasStatus.listo) {
      emit(state.copyWith(status: MedidasStatus.cargando));
    }
    final (medidas, preferencias) = (
      await _medidas.listar(),
      await _preferencias.obtener(),
    );
    if (isClosed) return;
    switch ((medidas, preferencias)) {
      case (Ok(value: final medidas), Ok(value: final preferencias)):
        emit(
          state.copyWith(
            status: MedidasStatus.listo,
            hoy: soloFecha(_ahora()),
            medidas: medidas,
            unidad: preferencias.unidadMedida,
          ),
        );
      case _:
        emit(state.copyWith(status: MedidasStatus.error));
    }
  }

  /// Guarda las medidas de una sesión, ya validadas y en cm (RF-13, RF-14).
  /// Devuelve `false` si falla, sin cambiar nada (RF-21).
  Future<bool> guardarSesion(
    DateTime dia,
    Map<ZonaMedida, double> valoresCm,
  ) async {
    switch (await _medidas.guardarSesion(dia, valoresCm)) {
      case Ok():
        await cargar();
        return true;
      case Error():
        return false;
    }
  }
}
