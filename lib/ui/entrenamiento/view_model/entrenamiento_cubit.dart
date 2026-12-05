/// View model de la pestaña Hoy (spec 003): carga el entrenamiento del día
/// mostrado, o lo previsto en la rutina, y cambia de día.
///
/// Las reglas están en `domain/entrenamiento_del_dia.dart`; el Cubit solo
/// las llama y convierte el resultado en estado.
library;

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../data/repositories/entrenamiento_repository.dart';
import '../../../data/repositories/preferencias_repository.dart';
import '../../../data/repositories/rutina_repository.dart';
import '../../../domain/entrenamiento_del_dia.dart';
import '../../../domain/fechas.dart';
import '../../../domain/models/entrenamiento.dart';
import '../../../utils/result.dart';
import 'entrenamiento_state.dart';

/// Cubit de la pestaña Hoy. Recibe el reloj para fijar "hoy" en los tests.
class EntrenamientoCubit extends Cubit<EntrenamientoState> {
  EntrenamientoCubit({
    required EntrenamientoRepository entrenamientoRepository,
    required RutinaRepository rutinaRepository,
    required PreferenciasRepository preferenciasRepository,
    this._ahora = DateTime.now,
  }) : _entrenamientos = entrenamientoRepository,
       _rutinas = rutinaRepository,
       _preferencias = preferenciasRepository,
       super(const EntrenamientoState());

  final EntrenamientoRepository _entrenamientos;
  final RutinaRepository _rutinas;
  final PreferenciasRepository _preferencias;
  final DateTime Function() _ahora;

  /// Carga el día mostrado (hoy en la primera carga) con lo guardado o lo
  /// previsto (RF-7 a RF-10). Recargar conserva el día.
  Future<void> cargar() async {
    final hoy = soloFecha(_ahora());
    final anterior = state.dia;
    final dia = anterior == null || diasEntre(anterior, hoy) < 0
        ? hoy
        : anterior;
    if (state.status != EntrenamientoStatus.listo || state.dia != dia) {
      emit(state.copyWith(status: EntrenamientoStatus.cargando, dia: dia));
    }

    final (guardado, rutina, preferencias) = (
      await _entrenamientos.obtener(dia),
      await _rutinas.obtener(),
      await _preferencias.obtener(),
    );
    if (isClosed) return;
    switch ((guardado, rutina, preferencias)) {
      case (
        Ok(value: final guardado),
        Ok(value: final rutina),
        Ok(value: final preferencias),
      ):
        final previsto = previstoPara(rutina, dia);
        final ejercicios =
            guardado?.ejercicios ??
            (previsto == null
                ? <EjercicioRealizado>[]
                : desdePrevisto(previsto));
        final ultimasVeces = await _ultimasVeces(ejercicios, dia);
        if (isClosed) return;
        emit(
          EntrenamientoState(
            status: EntrenamientoStatus.listo,
            dia: dia,
            hoy: hoy,
            previsto: previsto,
            tipoRutina: rutina?.tipo,
            guardado: guardado != null,
            ejercicios: ejercicios,
            ultimasVeces: ultimasVeces,
            unidadPeso: preferencias.unidadPeso,
          ),
        );
      default:
        emit(state.copyWith(status: EntrenamientoStatus.error, hoy: hoy));
    }
  }

  /// Muestra [fecha], o hoy si [fecha] es posterior (RF-3 a RF-5).
  Future<void> irA(DateTime fecha) async {
    final hoy = soloFecha(_ahora());
    final dia = soloFecha(fecha);
    emit(state.copyWith(dia: diasEntre(dia, hoy) < 0 ? hoy : dia));
    await cargar();
  }

  /// Las últimas veces de [ejercicios]; si fallan, ninguna: no impiden
  /// registrar (plan §4.5).
  Future<Map<int, UltimaVez>> _ultimasVeces(
    List<EjercicioRealizado> ejercicios,
    DateTime dia,
  ) async {
    if (ejercicios.isEmpty) return const {};
    final resultado = await _entrenamientos.ultimasVeces(
      ejercicioIds: [for (final e in ejercicios) e.ejercicio.id],
      antesDe: dia,
    );
    return switch (resultado) {
      Ok(:final value) => value,
      Error() => const {},
    };
  }
}
