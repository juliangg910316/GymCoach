/// View model del idioma de toda la app (RF-36 a RF-38 de la spec 001).
///
/// Es el único Cubit de app, no de pantalla: vive por encima del
/// `MaterialApp` para que el idioma cambie al momento (plan §13, D-12).
library;

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../data/repositories/preferencias_repository.dart';
import '../../../domain/models/idioma.dart';
import '../../../utils/result.dart';
import 'idioma_state.dart';

/// Carga y cambia el idioma elegido en Ajustes.
class IdiomaCubit extends Cubit<IdiomaState> {
  IdiomaCubit({required PreferenciasRepository preferenciasRepository})
    : _repo = preferenciasRepository,
      super(const IdiomaState());

  final PreferenciasRepository _repo;

  /// Carga el idioma guardado. Si falla, usa Idioma del sistema para que
  /// la app abra igual (RF-37).
  Future<void> cargar() async {
    final resultado = await _repo.obtener();
    if (isClosed) return;
    emit(
      IdiomaState(
        status: IdiomaStatus.listo,
        idioma: switch (resultado) {
          Ok(:final value) => value.idioma,
          Error() => Idioma.sistema,
        },
      ),
    );
  }

  /// Guarda y aplica [idioma]; si falla, sigue con el anterior (RF-38).
  Future<void> cambiar(Idioma idioma) async {
    emit(state.copyWith(falloGuardar: false));
    final resultado = await _repo.guardarIdioma(idioma);
    if (isClosed) return;
    emit(switch (resultado) {
      Ok() => state.copyWith(idioma: idioma),
      Error() => state.copyWith(falloGuardar: true),
    });
  }
}
