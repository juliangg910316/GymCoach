/// Contrato del repositorio del catálogo de ejercicios.
library;

import '../../domain/models/ejercicio.dart';
import '../../domain/models/grupo_muscular.dart';
import '../../utils/result.dart';

/// Qué ha pasado al borrar un ejercicio propio.
enum ResultadoBorrado {
  /// No estaba en uso y se ha eliminado.
  eliminado,

  /// Estaba en uso y se ha archivado para conservar el historial.
  archivado,
}

/// El ejercicio pedido no existe.
final class EjercicioNoEncontrado implements Exception {
  const EjercicioNoEncontrado(this.id);

  final int id;

  @override
  String toString() => 'EjercicioNoEncontrado($id)';
}

/// Se ha intentado editar o borrar un ejercicio predefinido.
final class EjercicioNoEditable implements Exception {
  const EjercicioNoEditable(this.id);

  final int id;

  @override
  String toString() => 'EjercicioNoEditable($id)';
}

/// Acceso al catálogo de ejercicios (predefinidos y propios).
abstract interface class EjercicioRepository {
  /// Todos los ejercicios no archivados.
  Future<Result<List<Ejercicio>>> listar();

  /// El ejercicio con [id] (aunque esté archivado).
  Future<Result<Ejercicio>> obtener(int id);

  /// Crea un ejercicio propio. El nombre se guarda sin los espacios de los
  /// extremos.
  Future<Result<Ejercicio>> crear({
    required String nombre,
    required GrupoMuscular grupo,
  });

  /// Cambia el nombre y el grupo de un ejercicio propio.
  Future<Result<Ejercicio>> editar({
    required int id,
    required String nombre,
    required GrupoMuscular grupo,
  });

  /// `true` si el ejercicio aparece en una rutina o en un entrenamiento.
  Future<Result<bool>> estaEnUso(int id);

  /// Borra un ejercicio propio: lo archiva si está en uso y, si no, lo
  /// elimina.
  Future<Result<ResultadoBorrado>> borrar(int id);
}
