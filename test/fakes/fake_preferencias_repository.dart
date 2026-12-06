import 'package:gym_coach/data/repositories/preferencias_repository.dart';
import 'package:gym_coach/domain/models/idioma.dart';
import 'package:gym_coach/domain/models/preferencias.dart';
import 'package:gym_coach/domain/models/unidades.dart';
import 'package:gym_coach/utils/result.dart';

/// Repositorio de preferencias en memoria para los tests.
class FakePreferenciasRepository implements PreferenciasRepository {
  FakePreferenciasRepository([this.preferencias = const Preferencias()]);

  Preferencias preferencias;
  bool fallarObtener = false;
  bool fallarGuardar = false;

  @override
  Future<Result<Preferencias>> obtener() async => fallarObtener
      ? Result.error(Exception('obtener'))
      : Result.ok(preferencias);

  @override
  Future<Result<void>> guardarUnidadPeso(UnidadPeso unidad) async {
    if (fallarGuardar) return Result.error(Exception('guardar'));
    preferencias = preferencias.copyWith(unidadPeso: unidad);
    return const Result.ok(null);
  }

  @override
  Future<Result<void>> guardarUnidadMedida(UnidadMedida unidad) async {
    if (fallarGuardar) return Result.error(Exception('guardar'));
    preferencias = preferencias.copyWith(unidadMedida: unidad);
    return const Result.ok(null);
  }

  @override
  Future<Result<void>> guardarIdioma(Idioma idioma) async {
    if (fallarGuardar) return Result.error(Exception('guardar'));
    preferencias = preferencias.copyWith(idioma: idioma);
    return const Result.ok(null);
  }

  @override
  Future<Result<void>> guardarPesoObjetivo(double? kg) async {
    if (fallarGuardar) return Result.error(Exception('guardar'));
    preferencias = preferencias.copyWith(pesoObjetivoKg: kg);
    return const Result.ok(null);
  }
}
