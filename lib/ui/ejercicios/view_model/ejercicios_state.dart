/// Estado de la pantalla del catálogo de ejercicios.
library;

import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../domain/catalogo.dart';
import '../../../domain/models/ejercicio.dart';
import '../../../domain/models/ejercicio_predefinido.dart';
import '../../../domain/models/grupo_muscular.dart';

part 'ejercicios_state.freezed.dart';

/// Fase de carga del catálogo.
enum EjerciciosStatus { loading, ready, error }

/// Estado del catálogo: ejercicios cargados, búsqueda, filtro y las
/// secciones visibles ya calculadas.
@freezed
abstract class EjerciciosState with _$EjerciciosState {
  const factory EjerciciosState({
    @Default(EjerciciosStatus.loading) EjerciciosStatus status,
    @Default(<Ejercicio>[]) List<Ejercicio> ejercicios,
    @Default('') String consulta,

    /// Grupo del filtro; `null` = Todos.
    GrupoMuscular? grupo,

    /// Nombres de los predefinidos en el idioma activo.
    @Default(<EjercicioPredefinido, String>{})
    Map<EjercicioPredefinido, String> nombres,
    @Default(<SeccionCatalogo>[]) List<SeccionCatalogo> secciones,
  }) = _EjerciciosState;
}
