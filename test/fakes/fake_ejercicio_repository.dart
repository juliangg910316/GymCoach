import 'package:gym_coach/data/repositories/ejercicio_repository.dart';
import 'package:gym_coach/domain/models/ejercicio.dart';
import 'package:gym_coach/domain/models/grupo_muscular.dart';
import 'package:gym_coach/utils/result.dart';

/// Repositorio de ejercicios en memoria para los tests.
class FakeEjercicioRepository implements EjercicioRepository {
  FakeEjercicioRepository([List<Ejercicio> iniciales = const []])
    : ejercicios = [...iniciales];

  /// Ejercicios guardados (incluidos los archivados).
  final List<Ejercicio> ejercicios;

  /// Ids de los ejercicios que se consideran en uso.
  final Set<int> enUso = {};

  bool fallarListar = false;
  bool fallarGuardar = false;
  bool fallarBorrar = false;

  /// Número de veces que se ha llamado a [listar].
  int vecesListado = 0;

  int _siguienteId = 1000;

  @override
  Future<Result<List<Ejercicio>>> listar() async {
    vecesListado++;
    if (fallarListar) return Result.error(Exception('listar'));
    return Result.ok(ejercicios.where((e) => !e.estaArchivado).toList());
  }

  @override
  Future<Result<Ejercicio>> obtener(int id) async {
    for (final e in ejercicios) {
      if (e.id == id) return Result.ok(e);
    }
    return Result.error(EjercicioNoEncontrado(id));
  }

  @override
  Future<Result<Ejercicio>> crear({
    required String nombre,
    required GrupoMuscular grupo,
  }) async {
    if (fallarGuardar) return Result.error(Exception('crear'));
    final nuevo = Ejercicio.propio(
      id: _siguienteId++,
      nombre: nombre.trim(),
      grupo: grupo,
    );
    ejercicios.add(nuevo);
    return Result.ok(nuevo);
  }

  @override
  Future<Result<Ejercicio>> editar({
    required int id,
    required String nombre,
    required GrupoMuscular grupo,
  }) async {
    if (fallarGuardar) return Result.error(Exception('editar'));
    final i = ejercicios.indexWhere((e) => e.id == id);
    if (i < 0 || ejercicios[i] is! Propio) {
      return Result.error(EjercicioNoEditable(id));
    }
    final editado = Ejercicio.propio(
      id: id,
      nombre: nombre.trim(),
      grupo: grupo,
    );
    ejercicios[i] = editado;
    return Result.ok(editado);
  }

  @override
  Future<Result<bool>> estaEnUso(int id) async => Result.ok(enUso.contains(id));

  @override
  Future<Result<ResultadoBorrado>> borrar(int id) async {
    if (fallarBorrar) return Result.error(Exception('borrar'));
    final i = ejercicios.indexWhere((e) => e.id == id);
    if (i < 0) return Result.error(EjercicioNoEncontrado(id));
    final ejercicio = ejercicios[i];
    if (ejercicio is! Propio) return Result.error(EjercicioNoEditable(id));
    if (enUso.contains(id)) {
      ejercicios[i] = ejercicio.copyWith(archivado: true);
      return const Result.ok(ResultadoBorrado.archivado);
    }
    ejercicios.removeAt(i);
    return const Result.ok(ResultadoBorrado.eliminado);
  }
}
