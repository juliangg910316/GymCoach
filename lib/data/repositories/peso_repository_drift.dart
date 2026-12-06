/// Implementación con drift del repositorio del peso corporal.
library;

import 'package:drift/drift.dart';

import '../../domain/fechas.dart';
import '../../domain/models/registro_peso.dart';
import '../../utils/result.dart';
import '../services/database/app_database.dart';
import 'peso_repository.dart';

/// Registros de peso en la tabla `registros_peso` (`dia` único, D-1).
class PesoRepositoryDrift implements PesoRepository {
  PesoRepositoryDrift({required AppDatabase database}) : _db = database;

  final AppDatabase _db;

  @override
  Future<Result<List<RegistroPeso>>> listar() => _intentar(() async {
    final filas = await (_db.select(
      _db.registrosPeso,
    )..orderBy([(t) => OrderingTerm(expression: t.dia)])).get();
    return [
      for (final f in filas)
        RegistroPeso(dia: desdeTextoIso(f.dia), pesoKg: f.pesoKg),
    ];
  });

  @override
  Future<Result<void>> guardar(RegistroPeso registro, {DateTime? sustituye}) =>
      _intentar(
        () => _db.transaction(() async {
          final dia = aTextoIso(registro.dia);
          if (sustituye != null && aTextoIso(sustituye) != dia) {
            await _borrar(sustituye);
          }
          await _db
              .into(_db.registrosPeso)
              .insert(
                RegistrosPesoCompanion.insert(
                  dia: dia,
                  pesoKg: registro.pesoKg,
                ),
                onConflict: DoUpdate(
                  (_) => RegistrosPesoCompanion(pesoKg: Value(registro.pesoKg)),
                  target: [_db.registrosPeso.dia],
                ),
              );
        }),
      );

  @override
  Future<Result<void>> borrar(DateTime dia) => _intentar(() => _borrar(dia));

  Future<void> _borrar(DateTime dia) => (_db.delete(
    _db.registrosPeso,
  )..where((t) => t.dia.equals(aTextoIso(dia)))).go();

  Future<Result<T>> _intentar<T>(Future<T> Function() accion) async {
    try {
      return Result.ok(await accion());
    } on Exception catch (e) {
      return Result.error(e);
    }
  }
}
