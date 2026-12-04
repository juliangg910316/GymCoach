/// View model del formulario de ejercicio propio (RF-13 a RF-26).
library;

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../data/repositories/ejercicio_repository.dart';
import '../../../domain/models/ejercicio.dart';
import '../../../domain/models/ejercicio_predefinido.dart';
import '../../../domain/models/grupo_muscular.dart';
import '../../../domain/validaciones_ejercicio.dart';
import '../../../utils/result.dart';
import 'ejercicio_form_state.dart';

/// Crea, edita y borra ejercicios propios. Las reglas de validación están
/// en `domain/validaciones_ejercicio.dart`.
class EjercicioFormCubit extends Cubit<EjercicioFormState> {
  EjercicioFormCubit({required EjercicioRepository ejercicioRepository})
    : _repo = ejercicioRepository,
      super(const EjercicioFormState());

  final EjercicioRepository _repo;

  /// Prepara el formulario: vacío si [id] es `null`; si no, con los datos
  /// del ejercicio propio [id].
  Future<void> cargar(int? id) async {
    emit(const EjercicioFormState());
    final lista = await _repo.listar();
    if (isClosed) return;
    final ejercicios = switch (lista) {
      Ok(:final value) => value,
      Error() => null,
    };
    if (ejercicios == null) return emit(_error());

    final otros = [
      for (final e in ejercicios)
        if (e case Propio(:final nombre) when e.id != id) nombre,
    ];
    if (id == null) {
      return emit(
        state.copyWith(
          status: EjercicioFormStatus.listo,
          otrosNombresPropios: otros,
        ),
      );
    }

    final (obtenido, enUso) = (
      await _repo.obtener(id),
      await _repo.estaEnUso(id),
    );
    if (isClosed) return;
    switch ((obtenido, enUso)) {
      case (
        Ok(value: Propio(:final nombre, :final grupo)),
        Ok(value: final usado),
      ):
        emit(
          state.copyWith(
            status: EjercicioFormStatus.listo,
            id: id,
            nombre: nombre,
            grupo: grupo,
            enUso: usado,
            otrosNombresPropios: otros,
          ),
        );
      default:
        emit(_error());
    }
  }

  /// Cambia el nombre y borra su error.
  void cambiarNombre(String nombre) =>
      emit(state.copyWith(nombre: nombre, errorNombre: null));

  /// Cambia el grupo muscular y borra su error.
  void cambiarGrupo(GrupoMuscular grupo) =>
      emit(state.copyWith(grupo: grupo, errorGrupo: false));

  /// Valida y guarda. [nombresPredefinidos] son los nombres de los
  /// predefinidos en el idioma activo (RF-18).
  Future<void> guardar(
    Map<EjercicioPredefinido, String> nombresPredefinidos,
  ) async {
    final errorNombre = validarNombreEjercicio(
      state.nombre,
      nombresOcupados: [
        ...state.otrosNombresPropios,
        ...nombresPredefinidos.values,
      ],
    );
    final grupo = state.grupo;
    if (errorNombre != null || grupo == null) {
      return emit(
        state.copyWith(
          errorNombre: errorNombre,
          errorGrupo: !validarGrupo(grupo),
          fallo: null,
        ),
      );
    }

    emit(state.copyWith(status: EjercicioFormStatus.guardando, fallo: null));
    final id = state.id;
    final resultado = id == null
        ? await _repo.crear(nombre: state.nombre, grupo: grupo)
        : await _repo.editar(id: id, nombre: state.nombre, grupo: grupo);
    if (isClosed) return;
    emit(switch (resultado) {
      Ok() => state.copyWith(status: EjercicioFormStatus.guardado),
      Error() => state.copyWith(
        status: EjercicioFormStatus.listo,
        fallo: FalloFormulario.guardar,
      ),
    });
  }

  /// Borra el ejercicio que se edita (lo archiva si está en uso). Se llama
  /// después de que el usuario lo confirme.
  Future<void> borrar() async {
    final id = state.id;
    if (id == null) return;
    emit(state.copyWith(status: EjercicioFormStatus.guardando, fallo: null));
    final resultado = await _repo.borrar(id);
    if (isClosed) return;
    emit(switch (resultado) {
      Ok() => state.copyWith(status: EjercicioFormStatus.borrado),
      Error() => state.copyWith(
        status: EjercicioFormStatus.listo,
        fallo: FalloFormulario.borrar,
      ),
    });
  }

  EjercicioFormState _error() =>
      state.copyWith(status: EjercicioFormStatus.error);
}
