/// Estado del formulario de rutina (crear y editar).
library;

import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../domain/models/tipo_rutina.dart';
import '../../../domain/validaciones_ejercicio.dart';

part 'rutina_form_state.freezed.dart';

/// Fase del formulario.
enum RutinaFormStatus { cargando, listo, guardando, guardado, error }

/// Estado del formulario de rutina.
@freezed
abstract class RutinaFormState with _$RutinaFormState {
  const factory RutinaFormState({
    @Default(RutinaFormStatus.cargando) RutinaFormStatus status,

    /// `true` al editar la rutina actual (el tipo no se puede cambiar).
    @Default(false) bool editar,
    @Default('') String nombre,
    @Default(TipoRutina.semanal) TipoRutina tipo,

    /// Lunes de inicio elegido.
    DateTime? fechaInicio,

    /// Último lunes que se puede elegir (el de la semana siguiente).
    DateTime? ultimoLunes,
    ErrorNombre? errorNombre,
    @Default(false) bool falloGuardar,
  }) = _RutinaFormState;
}
