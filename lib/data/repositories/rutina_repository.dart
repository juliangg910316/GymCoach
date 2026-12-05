/// Contrato del repositorio de la rutina.
library;

import '../../domain/models/rutina.dart';
import '../../domain/models/tipo_rutina.dart';
import '../../utils/result.dart';

/// Se ha intentado modificar la rutina cuando no hay ninguna.
final class SinRutina implements Exception {
  const SinRutina();

  @override
  String toString() => 'SinRutina';
}

/// La semana pedida no existe en la rutina o no se puede copiar.
final class SemanaNoValida implements Exception {
  const SemanaNoValida(this.semana);

  final int semana;

  @override
  String toString() => 'SemanaNoValida($semana)';
}

/// Acceso a la rutina del usuario (solo hay una).
abstract interface class RutinaRepository {
  /// La rutina actual, o `null` si no hay.
  Future<Result<Rutina?>> obtener();

  /// Crea una rutina sin días de entrenamiento. Si ya había una, la
  /// sustituye en la misma operación (con sus días).
  Future<Result<Rutina>> crear({
    required String nombre,
    required TipoRutina tipo,
    required DateTime fechaInicio,
  });

  /// Cambia el nombre y la fecha de inicio sin tocar los días.
  Future<Result<Rutina>> editar({
    required String nombre,
    required DateTime fechaInicio,
  });

  /// Guarda un día: su nombre y sus ejercicios en orden. Sin ejercicios, el
  /// día queda de descanso y sin nombre.
  Future<Result<void>> guardarDia({
    required int semana,
    required int diaSemana,
    String? nombre,
    required List<EjercicioPlanificado> ejercicios,
  });

  /// Sustituye la [semana] (2 a 4) por una copia de la anterior.
  Future<Result<void>> copiarSemanaAnterior(int semana);

  /// Quita la rutina y sus días.
  Future<Result<void>> borrar();
}
