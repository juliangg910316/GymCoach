/// Contrato del repositorio de entrenamientos (spec 003).
library;

import '../../domain/models/entrenamiento.dart';
import '../../domain/models/sesion_ejercicio.dart';
import '../../utils/result.dart';

/// Acceso a los entrenamientos registrados.
abstract interface class EntrenamientoRepository {
  /// El entrenamiento guardado en [dia], o `null` si ese día no tiene
  /// (entonces la pantalla muestra lo previsto, RF-9).
  Future<Result<Entrenamiento?>> obtener(DateTime dia);

  /// Guarda [entrenamiento] sustituyendo todo lo de su día (plan §4.3,
  /// D-2). Un entrenamiento sin ejercicios queda guardado y vacío (RF-23).
  Future<Result<void>> guardar(Entrenamiento entrenamiento);

  /// La última vez de cada ejercicio de [ejercicioIds] antes de [antesDe]
  /// (RF-24, RF-25). Los ejercicios sin última vez no aparecen.
  Future<Result<Map<int, UltimaVez>>> ultimasVeces({
    required List<int> ejercicioIds,
    required DateTime antesDe,
  });

  /// Los días hasta [hasta] (incluido) con al menos una serie hecha, para la
  /// asistencia (spec 004, plan §4.5).
  Future<Result<Set<DateTime>>> diasEntrenados({required DateTime hasta});

  /// Las sesiones de cada ejercicio de [ejercicioIds] (spec 007): sus series
  /// hechas agrupadas por día, de la más antigua a la más reciente. Los
  /// ejercicios sin sesiones no aparecen.
  Future<Result<Map<int, List<SesionEjercicio>>>> sesiones({
    required List<int> ejercicioIds,
  });
}
