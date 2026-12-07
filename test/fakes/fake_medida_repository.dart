import 'package:gym_coach/data/repositories/medida_repository.dart';
import 'package:gym_coach/domain/fechas.dart';
import 'package:gym_coach/domain/models/medida.dart';
import 'package:gym_coach/domain/models/zona_medida.dart';
import 'package:gym_coach/utils/result.dart';

/// Repositorio de medidas en memoria para los tests.
class FakeMedidaRepository implements MedidaRepository {
  FakeMedidaRepository([List<Medida> iniciales = const []]) {
    for (final m in iniciales) {
      guardadas[_clave(m.zona, m.dia)] = m;
    }
  }

  /// Medidas guardadas, por `yyyy-MM-dd` y zona.
  final Map<(String, ZonaMedida), Medida> guardadas = {};

  bool fallarListar = false;
  bool fallarGuardar = false;
  bool fallarBorrar = false;

  /// Veces que se ha llamado a [listar].
  int llamadasListar = 0;

  (String, ZonaMedida) _clave(ZonaMedida zona, DateTime dia) =>
      (aTextoIso(dia), zona);

  @override
  Future<Result<List<Medida>>> listar() async {
    llamadasListar++;
    if (fallarListar) return Result.error(Exception('listar'));
    final claves = guardadas.keys.toList()
      ..sort(
        (a, b) => switch (a.$1.compareTo(b.$1)) {
          0 => a.$2.index - b.$2.index,
          final c => c,
        },
      );
    return Result.ok([for (final c in claves) guardadas[c]!]);
  }

  @override
  Future<Result<void>> guardarSesion(
    DateTime dia,
    Map<ZonaMedida, double> valoresCm,
  ) async {
    if (fallarGuardar) return Result.error(Exception('guardar'));
    for (final MapEntry(key: zona, value: cm) in valoresCm.entries) {
      guardadas[_clave(zona, dia)] = Medida(zona: zona, dia: dia, valorCm: cm);
    }
    return const Result.ok(null);
  }

  @override
  Future<Result<void>> guardar(Medida medida, {DateTime? sustituye}) async {
    if (fallarGuardar) return Result.error(Exception('guardar'));
    if (sustituye != null) guardadas.remove(_clave(medida.zona, sustituye));
    guardadas[_clave(medida.zona, medida.dia)] = medida;
    return const Result.ok(null);
  }

  @override
  Future<Result<void>> borrar(ZonaMedida zona, DateTime dia) async {
    if (fallarBorrar) return Result.error(Exception('borrar'));
    guardadas.remove(_clave(zona, dia));
    return const Result.ok(null);
  }
}
