/// Implementación con drift del repositorio de preferencias.
library;

import 'package:drift/drift.dart';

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
      final fila = await _leer();
      return Result.ok(
        fila == null
            ? const Preferencias()
            : Preferencias(
                unidadPeso: fila.unidadPeso,
                unidadMedida: fila.unidadMedida,
              ),
      );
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

  Future<PreferenciaRow?> _leer() => (_db.select(
    _db.tablaPreferencias,
  )..where((t) => t.id.equals(_id))).getSingleOrNull();

  Future<Result<void>> _guardar(
    Preferencias Function(Preferencias actual) cambiar,
  ) async {
    try {
      await _db.transaction(() async {
        final fila = await _leer();
        final actual = fila == null
            ? const Preferencias()
            : Preferencias(
                unidadPeso: fila.unidadPeso,
                unidadMedida: fila.unidadMedida,
              );
        final nuevas = cambiar(actual);
        await _db
            .into(_db.tablaPreferencias)
            .insertOnConflictUpdate(
              TablaPreferenciasCompanion.insert(
                id: const Value(_id),
                unidadPeso: nuevas.unidadPeso,
                unidadMedida: nuevas.unidadMedida,
              ),
            );
      });
      return const Result.ok(null);
    } on Exception catch (e) {
      return Result.error(e);
    }
  }
}
