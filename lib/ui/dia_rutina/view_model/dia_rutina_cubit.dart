/// View model de la pantalla de un día de la rutina (RF-13 a RF-21).
library;

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../data/repositories/preferencias_repository.dart';
import '../../../data/repositories/rutina_repository.dart';
import '../../../domain/models/ejercicio.dart';
import '../../../domain/models/rutina.dart';
import '../../../domain/validaciones_rutina.dart';
import '../../../utils/result.dart';
import 'dia_rutina_state.dart';

/// Edita en memoria el nombre y los ejercicios de un día y los guarda al
/// pulsar Guardar. Las validaciones están en `domain/validaciones_rutina`.
class DiaRutinaCubit extends Cubit<DiaRutinaState> {
  DiaRutinaCubit({
    required RutinaRepository rutinaRepository,
    required PreferenciasRepository preferenciasRepository,
  }) : _rutinas = rutinaRepository,
       _preferencias = preferenciasRepository,
       super(const DiaRutinaState());

  final RutinaRepository _rutinas;
  final PreferenciasRepository _preferencias;

  /// Carga el día ([semana], [diaSemana]) y la unidad de peso.
  Future<void> cargar({required int semana, required int diaSemana}) async {
    emit(DiaRutinaState(semana: semana, diaSemana: diaSemana));
    final (rutina, preferencias) = (
      await _rutinas.obtener(),
      await _preferencias.obtener(),
    );
    if (isClosed) return;
    switch ((rutina, preferencias)) {
      case (Ok(value: final rutina?), Ok(value: final preferencias)):
        final dia = rutina.dia(semana, diaSemana);
        emit(
          state.copyWith(
            status: DiaRutinaStatus.listo,
            tipo: rutina.tipo,
            nombre: dia.nombre ?? '',
            ejercicios: dia.ejercicios,
            unidadPeso: preferencias.unidadPeso,
          ),
        );
      default:
        emit(state.copyWith(status: DiaRutinaStatus.error));
    }
  }

  /// Cambia el nombre del día y borra su error.
  void cambiarNombre(String nombre) =>
      emit(state.copyWith(nombre: nombre, errorNombre: null, hayCambios: true));

  /// Valida lo que escribió el usuario en el diálogo, en su unidad.
  ValidacionPlanificado validarEjercicio({
    required String series,
    required String reps,
    required String peso,
  }) => validarEjercicioPlanificado(
    series: series,
    reps: reps,
    peso: peso,
    unidad: state.unidadPeso,
  );

  /// Añade [ejercicio] al final con los datos ya validados (RF-15).
  void anadir(Ejercicio ejercicio, Valido datos) {
    if (!state.puedeAnadir) return;
    _cambiarLista([
      ...state.ejercicios,
      EjercicioPlanificado(
        ejercicio: ejercicio,
        series: datos.series,
        repsObjetivo: datos.reps,
        pesoObjetivoKg: datos.pesoKg,
      ),
    ]);
  }

  /// Cambia los datos del ejercicio en la posición [indice] (RF-16).
  void editar(int indice, Valido datos) => _cambiarLista([
    for (final (i, e) in state.ejercicios.indexed)
      i == indice
          ? e.copyWith(
              series: datos.series,
              repsObjetivo: datos.reps,
              pesoObjetivoKg: datos.pesoKg,
            )
          : e,
  ]);

  /// Quita el ejercicio de la posición [indice] (RF-16).
  void quitar(int indice) =>
      _cambiarLista([...state.ejercicios]..removeAt(indice));

  /// Mueve el ejercicio de [desde] a la posición final [hasta] (RF-16).
  void mover(int desde, int hasta) {
    final lista = [...state.ejercicios];
    lista.insert(hasta, lista.removeAt(desde));
    _cambiarLista(lista);
  }

  /// Guarda el día; sin ejercicios queda de descanso (RF-20).
  Future<void> guardar() async {
    final errorNombre = validarNombreDia(state.nombre);
    if (errorNombre != null) {
      return emit(state.copyWith(errorNombre: errorNombre));
    }
    emit(
      state.copyWith(status: DiaRutinaStatus.guardando, falloGuardar: false),
    );
    final resultado = await _rutinas.guardarDia(
      semana: state.semana,
      diaSemana: state.diaSemana,
      nombre: limpiarNombreDia(state.nombre),
      ejercicios: state.ejercicios,
    );
    if (isClosed) return;
    emit(switch (resultado) {
      Ok() => state.copyWith(status: DiaRutinaStatus.guardado),
      Error() => state.copyWith(
        status: DiaRutinaStatus.listo,
        falloGuardar: true,
      ),
    });
  }

  void _cambiarLista(List<EjercicioPlanificado> ejercicios) => emit(
    state.copyWith(
      ejercicios: ejercicios,
      hayCambios: true,
      falloGuardar: false,
    ),
  );
}
