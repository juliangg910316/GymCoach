/// View model de la pestaña Rutina (RF-2 a RF-6 y RF-22 a RF-29).
library;

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../data/repositories/rutina_repository.dart';
import '../../../domain/ciclo.dart';
import '../../../domain/fechas.dart';
import '../../../utils/result.dart';
import 'rutina_state.dart';

/// Carga la rutina y calcula la semana y el día de hoy con `domain/ciclo`.
class RutinaCubit extends Cubit<RutinaState> {
  RutinaCubit({
    required RutinaRepository rutinaRepository,
    this._ahora = DateTime.now,
  }) : _repo = rutinaRepository,
       super(const RutinaState());

  final RutinaRepository _repo;
  final DateTime Function() _ahora;

  /// Semana elegida a mano; se conserva al recargar.
  int? _semanaManual;

  /// Carga (o recarga) la rutina.
  Future<void> cargar() async {
    if (state.status == RutinaStatus.error) {
      emit(state.copyWith(status: RutinaStatus.cargando));
    }
    final resultado = await _repo.obtener();
    if (isClosed) return;
    switch (resultado) {
      case Error():
        emit(state.copyWith(status: RutinaStatus.error));
      case Ok(value: null):
        _semanaManual = null;
        emit(const RutinaState(status: RutinaStatus.listo));
      case Ok(value: final rutina?):
        final hoy = soloFecha(_ahora());
        final inicio = rutina.fechaInicio;
        final empezada = haEmpezado(inicio: inicio, hoy: hoy);
        final manual = _semanaManual;
        emit(
          RutinaState(
            status: RutinaStatus.listo,
            rutina: rutina,
            semanaElegida: manual != null && manual <= rutina.tipo.semanas
                ? manual
                : semanaInicialDelSelector(
                    inicio: inicio,
                    tipo: rutina.tipo,
                    hoy: hoy,
                  ),
            semanaHoy: semanaDelCiclo(
              inicio: inicio,
              tipo: rutina.tipo,
              hoy: hoy,
            ),
            diaHoy: empezada ? hoy.weekday : null,
            haEmpezado: empezada,
          ),
        );
    }
  }

  /// Muestra la [semana] en el selector.
  void elegirSemana(int semana) {
    _semanaManual = semana;
    emit(state.copyWith(semanaElegida: semana, fallo: null));
  }

  /// Sustituye la semana elegida por una copia de la anterior. La pantalla
  /// ya ha pedido confirmación si hacía falta (RF-23).
  Future<void> copiarSemanaAnterior() async {
    emit(state.copyWith(fallo: null));
    final resultado = await _repo.copiarSemanaAnterior(state.semanaElegida);
    if (isClosed) return;
    switch (resultado) {
      case Ok():
        await cargar();
      case Error():
        emit(state.copyWith(fallo: FalloRutina.copiar));
    }
  }

  /// Borra la rutina (ya confirmado por el usuario).
  Future<void> borrar() async {
    emit(state.copyWith(fallo: null));
    final resultado = await _repo.borrar();
    if (isClosed) return;
    switch (resultado) {
      case Ok():
        await cargar();
      case Error():
        emit(state.copyWith(fallo: FalloRutina.borrar));
    }
  }
}
