/// View model de la pantalla de asistencia (spec 004): lee una vez la rutina
/// actual y los días entrenados, y calcula el mes mostrado en memoria (D-1).
///
/// Las reglas están en `domain/asistencia.dart`; el Cubit solo las llama.
library;

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../data/repositories/entrenamiento_repository.dart';
import '../../../data/repositories/rutina_repository.dart';
import '../../../domain/asistencia.dart';
import '../../../domain/fechas.dart';
import '../../../domain/models/rutina.dart';
import '../../../utils/result.dart';
import 'asistencia_state.dart';

/// Cubit de la asistencia. Recibe el reloj para fijar "hoy" en los tests.
class AsistenciaCubit extends Cubit<AsistenciaState> {
  AsistenciaCubit({
    required RutinaRepository rutinaRepository,
    required EntrenamientoRepository entrenamientoRepository,
    this._ahora = DateTime.now,
  }) : _rutinas = rutinaRepository,
       _entrenamientos = entrenamientoRepository,
       super(const AsistenciaState());

  final RutinaRepository _rutinas;
  final EntrenamientoRepository _entrenamientos;
  final DateTime Function() _ahora;

  Rutina? _rutina;
  Set<DateTime> _entrenados = const {};

  /// Carga la rutina actual y los días entrenados, y muestra el mes de
  /// [mes] (RF-1, RF-11, RF-14).
  Future<void> cargar({required DateTime mes}) async {
    final hoy = soloFecha(_ahora());
    if (state.status != AsistenciaStatus.cargando) {
      emit(state.copyWith(status: AsistenciaStatus.cargando));
    }
    final (rutina, entrenados) = (
      await _rutinas.obtener(),
      await _entrenamientos.diasEntrenados(hasta: hoy),
    );
    if (isClosed) return;
    switch ((rutina, entrenados)) {
      case (Ok(value: final rutina), Ok(value: final entrenados)):
        _rutina = rutina;
        _entrenados = entrenados;
        _calcular(primeroDeMes(mes), hoy);
      case _:
        // Se guarda el mes pedido para que Reintentar vuelva a él.
        emit(
          state.copyWith(
            status: AsistenciaStatus.error,
            hoy: hoy,
            mes: primeroDeMes(mes),
          ),
        );
    }
  }

  /// Muestra el mes anterior (RF-6).
  void mesAnterior() => _cambiarMes(-1);

  /// Muestra el mes siguiente, nunca después del de hoy (RF-6).
  void mesSiguiente() {
    if (state.puedeAvanzarMes) _cambiarMes(1);
  }

  void _cambiarMes(int meses) {
    final (mes, hoy) = (state.mes, state.hoy);
    if (state.status != AsistenciaStatus.listo || mes == null || hoy == null) {
      return;
    }
    _calcular(sumarMeses(mes, meses), hoy);
  }

  void _calcular(DateTime mes, DateTime hoy) {
    final rutina = _rutina;
    final entrenados = _entrenados;
    emit(
      AsistenciaState(
        status: AsistenciaStatus.listo,
        hoy: hoy,
        mes: mes,
        semanas: [
          for (final semana in semanasDelMes(mes))
            [
              for (final dia in semana)
                if (dia == null)
                  null
                else
                  DiaCalendario(
                    dia: dia,
                    estado: estadoDia(
                      dia,
                      rutina: rutina,
                      entrenados: entrenados,
                      hoy: hoy,
                    ),
                  ),
            ],
        ],
        resumenMes: resumenMes(
          mes,
          rutina: rutina,
          entrenados: entrenados,
          hoy: hoy,
        ),
        adherencia4Semanas: ultimas4Semanas(
          rutina: rutina,
          entrenados: entrenados,
          hoy: hoy,
        ),
        racha: racha(rutina: rutina, entrenados: entrenados, hoy: hoy),
        sinDatos: rutina == null && entrenados.isEmpty,
        puedeAvanzarMes: puedeAvanzarMes(mes, hoy: hoy),
      ),
    );
  }
}
