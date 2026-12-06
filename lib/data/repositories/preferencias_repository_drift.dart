/// Implementación con drift del repositorio de preferencias.
library;

import 'package:drift/drift.dart';

import '../../domain/models/idioma.dart';
import '../../domain/models/preferencias.dart';
import '../../domain/models/unidades.dart';
import '../../utils/result.dart';
import '../services/database/app_database.dart';
import 'preferencias_repository.dart';

/// Preferencias guardadas en una sola fila (`id = 1`).
class PreferenciasRepositoryDrift implements PreferenciasRepository {
  PreferenciasRepositoryDrift({required AppDatabase database}) : _db = database;

  static const _id = 1;

  final AppDatabase _db;

  @override
  Future<Result<Preferencias>> obtener() async {
    try {
      return Result.ok(_aDominio(await _leer()));
    } on Exception catch (e) {
      return Result.error(e);
    }
  }

  @override
  Future<Result<void>> guardarUnidadPeso(UnidadPeso unidad) =>
      _guardar((actual) => actual.copyWith(unidadPeso: unidad));

  @override
  Future<Result<void>> guardarUnidadMedida(UnidadMedida unidad) =>
      _guardar((actual) => actual.copyWith(unidadMedida: unidad));

  @override
  Future<Result<void>> guardarIdioma(Idioma idioma) =>
      _guardar((actual) => actual.copyWith(idioma: idioma));

  @override
  Future<Result<void>> guardarPesoObjetivo(double? kg) =>
      _guardar((actual) => actual.copyWith(pesoObjetivoKg: kg));

  Preferencias _aDominio(PreferenciaRow? fila) => fila == null
      ? const Preferencias()
      : Preferencias(
          unidadPeso: fila.unidadPeso,
          unidadMedida: fila.unidadMedida,
          idioma: fila.idioma,
          pesoObjetivoKg: fila.pesoObjetivoKg,
        );

  Future<PreferenciaRow?> _leer() => (_db.select(
    _db.tablaPreferencias,
  )..where((t) => t.id.equals(_id))).getSingleOrNull();

  Future<Result<void>> _guardar(
    Preferencias Function(Preferencias actual) cambiar,
  ) async {
    try {
      await _db.transaction(() async {
        final nuevas = cambiar(_aDominio(await _leer()));
        await _db
            .into(_db.tablaPreferencias)
            .insertOnConflictUpdate(
              TablaPreferenciasCompanion.insert(
                id: const Value(_id),
                unidadPeso: nuevas.unidadPeso,
                unidadMedida: nuevas.unidadMedida,
                idioma: Value(nuevas.idioma),
                pesoObjetivoKg: Value(nuevas.pesoObjetivoKg),
              ),
            );
      });
      return const Result.ok(null);
    } on Exception catch (e) {
      return Result.error(e);
    }
  }
}
