/// Implementación con drift del repositorio de las medidas corporales.
library;

import 'package:drift/drift.dart';

import '../../domain/fechas.dart';
import '../../domain/models/medida.dart';
import '../../domain/models/zona_medida.dart';
import '../../utils/result.dart';
import '../services/database/app_database.dart';
import 'medida_repository.dart';

/// Medidas en la tabla `medidas` (`UNIQUE(zona, dia)`, D-1).
class MedidaRepositoryDrift implements MedidaRepository {
  MedidaRepositoryDrift({required AppDatabase database}) : _db = database;

  final AppDatabase _db;

  @override
  Future<Result<List<Medida>>> listar() => _intentar(() async {
    final filas = await _db.select(_db.medidas).get();
    final medidas = [
      for (final f in filas)
        Medida(zona: f.zona, dia: desdeTextoIso(f.dia), valorCm: f.valorCm),
    ];
    // La zona se guarda por su nombre: el orden fijo se aplica aquí.
    return medidas..sort(
      (a, b) => switch (a.dia.compareTo(b.dia)) {
        0 => a.zona.index - b.zona.index,
        final c => c,
      },
    );
  });

  @override
  Future<Result<void>> guardarSesion(
    DateTime dia,
    Map<ZonaMedida, double> valoresCm,
  ) => _intentar(
    () => _db.transaction(() async {
      for (final MapEntry(key: zona, value: cm) in valoresCm.entries) {
        await _insertar(zona, dia, cm);
      }
    }),
  );

  @override
  Future<Result<void>> guardar(Medida medida, {DateTime? sustituye}) =>
      _intentar(
        () => _db.transaction(() async {
          if (sustituye != null &&
              aTextoIso(sustituye) != aTextoIso(medida.dia)) {
            await _borrar(medida.zona, sustituye);
          }
          await _insertar(medida.zona, medida.dia, medida.valorCm);
        }),
      );

  @override
  Future<Result<void>> borrar(ZonaMedida zona, DateTime dia) =>
      _intentar(() => _borrar(zona, dia));

  Future<void> _insertar(ZonaMedida zona, DateTime dia, double cm) => _db
      .into(_db.medidas)
      .insert(
        MedidasCompanion.insert(zona: zona, dia: aTextoIso(dia), valorCm: cm),
        onConflict: DoUpdate(
          (_) => MedidasCompanion(valorCm: Value(cm)),
          target: [_db.medidas.zona, _db.medidas.dia],
        ),
      );

  Future<void> _borrar(ZonaMedida zona, DateTime dia) =>
      (_db.delete(_db.medidas)..where(
            (t) => t.zona.equalsValue(zona) & t.dia.equals(aTextoIso(dia)),
          ))
          .go();

  Future<Result<T>> _intentar<T>(Future<T> Function() accion) async {
    try {
      return Result.ok(await accion());
    } on Exception catch (e) {
      return Result.error(e);
    }
  }
}
