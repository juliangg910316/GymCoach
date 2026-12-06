import 'package:gym_coach/data/repositories/peso_repository.dart';
import 'package:gym_coach/domain/fechas.dart';
import 'package:gym_coach/domain/models/registro_peso.dart';
import 'package:gym_coach/utils/result.dart';

/// Repositorio del peso corporal en memoria para los tests.
class FakePesoRepository implements PesoRepository {
  FakePesoRepository([List<RegistroPeso> iniciales = const []]) {
    for (final r in iniciales) {
      guardados[aTextoIso(r.dia)] = r;
    }
  }

  /// Registros guardados, por fecha `yyyy-MM-dd`.
  final Map<String, RegistroPeso> guardados = {};

  bool fallarListar = false;
  bool fallarGuardar = false;
  bool fallarBorrar = false;

  /// Veces que se ha llamado a [listar].
  int llamadasListar = 0;

  @override
  Future<Result<List<RegistroPeso>>> listar() async {
    llamadasListar++;
    if (fallarListar) return Result.error(Exception('listar'));
    final claves = guardados.keys.toList()..sort();
    return Result.ok([for (final c in claves) guardados[c]!]);
  }

  @override
  Future<Result<void>> guardar(
    RegistroPeso registro, {
    DateTime? sustituye,
  }) async {
    if (fallarGuardar) return Result.error(Exception('guardar'));
    if (sustituye != null) guardados.remove(aTextoIso(sustituye));
    guardados[aTextoIso(registro.dia)] = registro;
    return const Result.ok(null);
  }

  @override
  Future<Result<void>> borrar(DateTime dia) async {
    if (fallarBorrar) return Result.error(Exception('borrar'));
    guardados.remove(aTextoIso(dia));
    return const Result.ok(null);
  }
}
