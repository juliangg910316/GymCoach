/// Estado del formulario de ejercicio propio (crear y editar).
library;

import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../domain/models/grupo_muscular.dart';
import '../../../domain/validaciones_ejercicio.dart';

part 'ejercicio_form_state.freezed.dart';

/// Fase del formulario.
enum EjercicioFormStatus {
  /// Cargando el ejercicio y los nombres ocupados.
  cargando,

  /// Listo para editar.
  listo,

  /// Guardando o borrando.
  guardando,

  /// Guardado con éxito: la pantalla se cierra.
  guardado,

  /// Borrado (eliminado o archivado) con éxito: la pantalla se cierra.
  borrado,

  /// No se pudo cargar.
  error,
}

/// Operación que falló (para mostrar el mensaje adecuado).
enum FalloFormulario { guardar, borrar }

/// Estado del formulario.
@freezed
abstract class EjercicioFormState with _$EjercicioFormState {
  const factory EjercicioFormState({
    @Default(EjercicioFormStatus.cargando) EjercicioFormStatus status,

    /// `null` al crear un ejercicio nuevo.
    int? id,
    @Default('') String nombre,
    GrupoMuscular? grupo,

    /// Si el ejercicio está en uso (se archivará al borrarlo).
    @Default(false) bool enUso,
    ErrorNombre? errorNombre,
    @Default(false) bool errorGrupo,
    FalloFormulario? fallo,

    /// Nombres de los otros ejercicios propios no archivados.
    @Default(<String>[]) List<String> otrosNombresPropios,
  }) = _EjercicioFormState;
}
