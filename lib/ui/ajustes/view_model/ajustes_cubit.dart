/// View model de los ajustes de unidades.
library;

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../data/repositories/preferencias_repository.dart';
import '../../../domain/models/unidades.dart';
import '../../../utils/result.dart';
import 'ajustes_state.dart';

/// Carga y cambia las unidades de peso y medida (RF-27 a RF-29).
class AjustesCubit extends Cubit<AjustesState> {
  AjustesCubit({required PreferenciasRepository preferenciasRepository})
    : _repo = preferenciasRepository,
      super(const AjustesState());

  final PreferenciasRepository _repo;

  /// Carga (o recarga) las preferencias.
  Future<void> cargar() async {
    final resultado = await _repo.obtener();
    if (isClosed) return;
    switch (resultado) {
      case Ok(:final value):
        emit(state.copyWith(status: AjustesStatus.ready, preferencias: value));
      case Error():
        emit(state.copyWith(status: AjustesStatus.error));
    }
  }

  /// Guarda la unidad de peso y recarga.
  Future<void> cambiarUnidadPeso(UnidadPeso unidad) =>
      _guardar(() => _repo.guardarUnidadPeso(unidad));

  /// Guarda la unidad de medida y recarga.
  Future<void> cambiarUnidadMedida(UnidadMedida unidad) =>
      _guardar(() => _repo.guardarUnidadMedida(unidad));

  Future<void> _guardar(Future<Result<void>> Function() guardar) async {
    emit(state.copyWith(falloGuardar: false));
    final resultado = await guardar();
    if (isClosed) return;
    switch (resultado) {
      case Ok():
        await cargar();
      case Error():
        emit(state.copyWith(falloGuardar: true));
    }
  }
}
