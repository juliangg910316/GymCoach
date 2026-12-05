/// View model del formulario de rutina (RF-7 a RF-12 y RF-24).
library;

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../data/repositories/rutina_repository.dart';
import '../../../domain/ciclo.dart';
import '../../../domain/fechas.dart';
import '../../../domain/models/tipo_rutina.dart';
import '../../../domain/validaciones_rutina.dart';
import '../../../utils/result.dart';
import 'rutina_form_state.dart';

/// Crea una rutina nueva o edita el nombre y la fecha de la actual. Las
/// reglas están en `domain/ciclo.dart` y `domain/validaciones_rutina.dart`.
class RutinaFormCubit extends Cubit<RutinaFormState> {
  RutinaFormCubit({
    required RutinaRepository rutinaRepository,
    this._ahora = DateTime.now,
  }) : _repo = rutinaRepository,
       super(const RutinaFormState());

  final RutinaRepository _repo;
  final DateTime Function() _ahora;

  DateTime get _hoy => soloFecha(_ahora());

  /// Prepara el formulario: vacío, o con la rutina actual si [editar].
  Future<void> cargar({required bool editar}) async {
    final hoy = _hoy;
    final base = RutinaFormState(
      status: RutinaFormStatus.listo,
      fechaInicio: fechaInicioPorDefecto(hoy),
      ultimoLunes: ultimoLunesPermitido(hoy),
    );
    if (!editar) return emit(base);

    emit(const RutinaFormState());
    final resultado = await _repo.obtener();
    if (isClosed) return;
    emit(switch (resultado) {
      Ok(value: final rutina?) => base.copyWith(
        editar: true,
        nombre: rutina.nombre,
        tipo: rutina.tipo,
        fechaInicio: rutina.fechaInicio,
      ),
      _ => state.copyWith(status: RutinaFormStatus.error),
    });
  }

  /// Cambia el nombre y borra su error.
  void cambiarNombre(String nombre) =>
      emit(state.copyWith(nombre: nombre, errorNombre: null));

  /// Cambia el tipo (solo al crear: al editar es fijo, RF-11).
  void cambiarTipo(TipoRutina tipo) {
    if (!state.editar) emit(state.copyWith(tipo: tipo));
  }

  /// Cambia la fecha de inicio si es un lunes permitido (RF-8).
  void cambiarFechaInicio(DateTime fecha) {
    final dia = soloFecha(fecha);
    if (esFechaInicioValida(dia, hoy: _hoy)) {
      emit(state.copyWith(fechaInicio: dia));
    }
  }

  /// Valida y guarda: crea la rutina (sustituyendo la actual) o la edita.
  Future<void> guardar() async {
    final errorNombre = validarNombreRutina(state.nombre);
    final fecha = state.fechaInicio;
    if (errorNombre != null || fecha == null) {
      return emit(state.copyWith(errorNombre: errorNombre));
    }
    emit(
      state.copyWith(status: RutinaFormStatus.guardando, falloGuardar: false),
    );
    final resultado = state.editar
        ? await _repo.editar(nombre: state.nombre, fechaInicio: fecha)
        : await _repo.crear(
            nombre: state.nombre,
            tipo: state.tipo,
            fechaInicio: fecha,
          );
    if (isClosed) return;
    emit(switch (resultado) {
      Ok() => state.copyWith(status: RutinaFormStatus.guardado),
      Error() => state.copyWith(
        status: RutinaFormStatus.listo,
        falloGuardar: true,
      ),
    });
  }
}
