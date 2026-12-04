/// Implementación con drift del repositorio de ejercicios.
library;

import 'package:drift/drift.dart';

import '../../domain/models/ejercicio.dart';
import '../../domain/models/ejercicio_predefinido.dart';
import '../../domain/models/grupo_muscular.dart';
import '../../utils/result.dart';
import '../services/database/app_database.dart';
import 'ejercicio_repository.dart';

/// Repositorio de ejercicios sobre la base de datos local.
class EjercicioRepositoryDrift implements EjercicioRepository {
  EjercicioRepositoryDrift({required AppDatabase database}) : _db = database;

  final AppDatabase _db;

  @override
  Future<Result<List<Ejercicio>>> listar() => _intentar(() async {
    final filas = await (_db.select(
      _db.ejercicios,
    )..where((t) => t.archivado.equals(false))).get();
    return [for (final fila in filas) ?_aDominio(fila)];
  });

  @override
  Future<Result<Ejercicio>> obtener(int id) => _intentar(() async {
    final fila = await _fila(id);
    return _aDominio(fila) ?? (throw EjercicioNoEncontrado(id));
  });

  @override
  Future<Result<Ejercicio>> crear({
    required String nombre,
    required GrupoMuscular grupo,
  }) => _intentar(() async {
    final fila = await _db
        .into(_db.ejercicios)
        .insertReturning(
          EjerciciosCompanion.insert(
            nombre: Value(nombre.trim()),
            grupo: grupo,
          ),
        );
    return _aDominio(fila)!;
  });

  @override
  Future<Result<Ejercicio>> editar({
    required int id,
    required String nombre,
    required GrupoMuscular grupo,
  }) => _intentar(
    () => _db.transaction(() async {
      await _filaPropia(id);
      await (_db.update(_db.ejercicios)..where((t) => t.id.equals(id))).write(
        EjerciciosCompanion(nombre: Value(nombre.trim()), grupo: Value(grupo)),
      );
      return _aDominio(await _fila(id))!;
    }),
  );

  @override
  Future<Result<bool>> estaEnUso(int id) => _intentar(() => _usado(id));

  @override
  Future<Result<ResultadoBorrado>> borrar(int id) => _intentar(
    () => _db.transaction(() async {
      await _filaPropia(id);
      final consulta = _db.ejercicios.update()..where((t) => t.id.equals(id));
      if (await _usado(id)) {
        await consulta.write(const EjerciciosCompanion(archivado: Value(true)));
        return ResultadoBorrado.archivado;
      }
      await (_db.delete(_db.ejercicios)..where((t) => t.id.equals(id))).go();
      return ResultadoBorrado.eliminado;
    }),
  );

  /// Si el ejercicio aparece en otras tablas. En la spec 001 todavía no
  /// hay rutinas ni entrenamientos: las specs 002 y 003 añaden aquí sus
  /// consultas.
  Future<bool> _usado(int id) async => false;

  Future<EjercicioRow> _fila(int id) async {
    final fila = await (_db.select(
      _db.ejercicios,
    )..where((t) => t.id.equals(id))).getSingleOrNull();
    return fila ?? (throw EjercicioNoEncontrado(id));
  }

  Future<EjercicioRow> _filaPropia(int id) async {
    final fila = await _fila(id);
    if (fila.clave != null) throw EjercicioNoEditable(id);
    return fila;
  }

  /// Convierte una fila en un ejercicio de dominio. Devuelve `null` si la
  /// clave de un predefinido no existe en esta versión de la app.
  Ejercicio? _aDominio(EjercicioRow fila) {
    if (fila.clave case final clave?) {
      final tipo = EjercicioPredefinido.values.asNameMap()[clave];
      return tipo == null
          ? null
          : Ejercicio.predefinido(id: fila.id, tipo: tipo);
    }
    return Ejercicio.propio(
      id: fila.id,
      nombre: fila.nombre ?? '',
      grupo: fila.grupo,
      archivado: fila.archivado,
    );
  }

  Future<Result<T>> _intentar<T>(Future<T> Function() accion) async {
    try {
      return Result.ok(await accion());
    } on Exception catch (e) {
      return Result.error(e);
    }
  }
}
