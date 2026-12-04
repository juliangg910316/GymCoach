/// View model del catálogo de ejercicios.
library;

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../data/repositories/ejercicio_repository.dart';
import '../../../domain/catalogo.dart';
import '../../../domain/models/ejercicio.dart';
import '../../../domain/models/ejercicio_predefinido.dart';
import '../../../domain/models/grupo_muscular.dart';
import '../../../utils/result.dart';
import 'ejercicios_state.dart';

/// Carga el catálogo y aplica la búsqueda y el filtro (RF-5 a RF-11).
class EjerciciosCubit extends Cubit<EjerciciosState> {
  EjerciciosCubit({required EjercicioRepository ejercicioRepository})
    : _repo = ejercicioRepository,
      super(const EjerciciosState());

  final EjercicioRepository _repo;

  /// Carga (o recarga) los ejercicios. Solo muestra el indicador de carga
  /// si venía de un error; una recarga normal conserva la lista visible.
  Future<void> cargar() async {
    if (state.status == EjerciciosStatus.error) {
      emit(state.copyWith(status: EjerciciosStatus.loading));
    }
    final resultado = await _repo.listar();
    if (isClosed) return;
    switch (resultado) {
      case Ok(:final value):
        _emitir(
          state.copyWith(status: EjerciciosStatus.ready, ejercicios: value),
        );
      case Error():
        emit(state.copyWith(status: EjerciciosStatus.error));
    }
  }

  /// Filtra por nombre.
  void buscar(String texto) => _emitir(state.copyWith(consulta: texto));

  /// Filtra por grupo muscular; `null` quita el filtro.
  void filtrar(GrupoMuscular? grupo) => _emitir(state.copyWith(grupo: grupo));

  /// Cambia los nombres de los predefinidos (al cambiar el idioma).
  void actualizarNombres(Map<EjercicioPredefinido, String> nombres) =>
      _emitir(state.copyWith(nombres: nombres));

  void _emitir(EjerciciosState nuevo) {
    emit(
      nuevo.copyWith(
        secciones: catalogoVisible(
          ejercicios: nuevo.ejercicios,
          nombreDe: (ejercicio) => switch (ejercicio) {
            Predefinido(:final tipo) => nuevo.nombres[tipo] ?? tipo.name,
            Propio(:final nombre) => nombre,
          },
          consulta: nuevo.consulta,
          grupo: nuevo.grupo,
        ),
      ),
    );
  }
}
