/// Implementación con drift del repositorio de entrenamientos.
library;

import 'package:drift/drift.dart';

import '../../domain/entrenamiento_del_dia.dart';
import '../../domain/fechas.dart';
import '../../domain/models/entrenamiento.dart';
import '../../domain/models/sesion_ejercicio.dart';
import '../../utils/result.dart';
import '../services/database/app_database.dart';
import 'ejercicio_repository_drift.dart';
import 'entrenamiento_repository.dart';

/// Entrenamientos guardados en las tablas `entrenamientos`,
/// `ejercicios_realizados` y `series`.
class EntrenamientoRepositoryDrift implements EntrenamientoRepository {
  EntrenamientoRepositoryDrift({required AppDatabase database})
    : _db = database;

  final AppDatabase _db;

  @override
  Future<Result<Entrenamiento?>> obtener(DateTime dia) =>
      _intentar(() => _leer(dia));

  @override
  Future<Result<void>> guardar(Entrenamiento entrenamiento) => _intentar(
    () => _db.transaction(() async {
      final dia = aTextoIso(entrenamiento.dia);
      final existente = await (_db.select(
        _db.entrenamientos,
      )..where((t) => t.dia.equals(dia))).getSingleOrNull();
      final int id;
      if (existente == null) {
        id = await _db
            .into(_db.entrenamientos)
            .insert(EntrenamientosCompanion.insert(dia: dia));
      } else {
        id = existente.id;
        // Cascada: se van también sus series.
        await (_db.delete(
          _db.ejerciciosRealizados,
        )..where((t) => t.entrenamientoId.equals(id))).go();
      }

      for (final (orden, realizado) in entrenamiento.ejercicios.indexed) {
        final realizadoId = await _db
            .into(_db.ejerciciosRealizados)
            .insert(
              EjerciciosRealizadosCompanion.insert(
                entrenamientoId: id,
                ejercicioId: realizado.ejercicio.id,
                orden: orden,
              ),
            );
        await _db.batch((b) {
          b.insertAll(_db.seriesRealizadas, [
            for (final (ordenSerie, serie) in realizado.series.indexed)
              SeriesRealizadasCompanion.insert(
                ejercicioRealizadoId: realizadoId,
                orden: ordenSerie,
                // Peso sin escribir = peso corporal (RF-16, D-4).
                pesoKg: serie.pesoKg ?? 0,
                reps: serie.reps,
                hecha: Value(serie.hecha),
              ),
          ]);
        });
      }
    }),
  );

  @override
  Future<Result<Map<int, UltimaVez>>> ultimasVeces({
    required List<int> ejercicioIds,
    required DateTime antesDe,
  }) => _intentar(() async {
    final resultado = <int, UltimaVez>{};
    final leidos = <String, Entrenamiento?>{};
    for (final id in ejercicioIds.toSet()) {
      // El día se busca en SQL para no cargar todo el historial (D-5); las
      // series que cuentan las elige el dominio.
      final fila = await _db
          .customSelect(
            'SELECT MAX(e.dia) AS dia FROM entrenamientos e '
            'JOIN ejercicios_realizados r ON r.entrenamiento_id = e.id '
            'JOIN series s ON s.ejercicio_realizado_id = r.id '
            'WHERE r.ejercicio_id = ? AND s.hecha = 1 AND e.dia < ?',
            variables: [
              Variable.withInt(id),
              Variable.withString(aTextoIso(antesDe)),
            ],
            readsFrom: {
              _db.entrenamientos,
              _db.ejerciciosRealizados,
              _db.seriesRealizadas,
            },
          )
          .getSingle();
      final dia = fila.read<String?>('dia');
      if (dia == null) continue;
      final entrenamiento = leidos[dia] ??= await _leer(desdeTextoIso(dia));
      if (entrenamiento == null) continue;
      resultado[id] = UltimaVez(
        dia: entrenamiento.dia,
        series: seriesDeUltimaVez(entrenamiento, id),
      );
    }
    return resultado;
  });

  @override
  Future<Result<Set<DateTime>>> diasEntrenados({required DateTime hasta}) =>
      _intentar(() async {
        // Solo las fechas, filtradas en SQL (spec 004, D-2): la misma regla
        // que esDiaEntrenado del dominio.
        final filas = await _db
            .customSelect(
              'SELECT DISTINCT e.dia AS dia FROM entrenamientos e '
              'JOIN ejercicios_realizados r ON r.entrenamiento_id = e.id '
              'JOIN series s ON s.ejercicio_realizado_id = r.id '
              'WHERE s.hecha = 1 AND e.dia <= ?',
              variables: [Variable.withString(aTextoIso(hasta))],
              readsFrom: {
                _db.entrenamientos,
                _db.ejerciciosRealizados,
                _db.seriesRealizadas,
              },
            )
            .get();
        return {for (final f in filas) desdeTextoIso(f.read<String>('dia'))};
      });

  @override
  Future<Result<Map<int, List<SesionEjercicio>>>> sesiones({
    required List<int> ejercicioIds,
  }) => _intentar(() async {
    final ids = ejercicioIds.toSet().toList();
    if (ids.isEmpty) return <int, List<SesionEjercicio>>{};
    // Una sola consulta con las series hechas, ya ordenadas (plan §4.1,
    // D-2); los récords los calcula el dominio.
    final filas = await _db
        .customSelect(
          'SELECT e.dia AS dia, r.ejercicio_id AS ejercicio, '
          's.peso_kg AS peso, s.reps AS reps '
          'FROM entrenamientos e '
          'JOIN ejercicios_realizados r ON r.entrenamiento_id = e.id '
          'JOIN series s ON s.ejercicio_realizado_id = r.id '
          'WHERE s.hecha = 1 AND r.ejercicio_id IN '
          '(${List.filled(ids.length, '?').join(', ')}) '
          'ORDER BY e.dia, r.orden, s.orden',
          variables: [for (final id in ids) Variable.withInt(id)],
          readsFrom: {
            _db.entrenamientos,
            _db.ejerciciosRealizados,
            _db.seriesRealizadas,
          },
        )
        .get();

    final series = <int, Map<String, List<Serie>>>{};
    for (final fila in filas) {
      (series[fila.read<int>('ejercicio')] ??= {})
          .putIfAbsent(fila.read<String>('dia'), () => [])
          .add(
            Serie(
              pesoKg: fila.read<double>('peso'),
              reps: fila.read<int>('reps'),
              hecha: true,
            ),
          );
    }
    return {
      for (final MapEntry(key: id, value: porDia) in series.entries)
        id: [
          for (final MapEntry(key: dia, value: lista) in porDia.entries)
            SesionEjercicio(dia: desdeTextoIso(dia), series: lista),
        ],
    };
  });

  /// Lee el entrenamiento de [dia] con sus ejercicios (también los
  /// archivados) y series, en orden.
  Future<Entrenamiento?> _leer(DateTime dia) async {
    final fila = await (_db.select(
      _db.entrenamientos,
    )..where((t) => t.dia.equals(aTextoIso(dia)))).getSingleOrNull();
    if (fila == null) return null;

    final realizados =
        await (_db.select(_db.ejerciciosRealizados)
              ..where((t) => t.entrenamientoId.equals(fila.id))
              ..orderBy([(t) => OrderingTerm(expression: t.orden)]))
            .get();
    final series =
        await (_db.select(_db.seriesRealizadas)
              ..where(
                (t) => t.ejercicioRealizadoId.isIn(realizados.map((r) => r.id)),
              )
              ..orderBy([(t) => OrderingTerm(expression: t.orden)]))
            .get();
    final filasEjercicio = await (_db.select(
      _db.ejercicios,
    )..where((t) => t.id.isIn(realizados.map((r) => r.ejercicioId)))).get();
    final ejercicios = {
      for (final f in filasEjercicio) f.id: ejercicioDesdeFila(f),
    };

    return Entrenamiento(
      dia: desdeTextoIso(fila.dia),
      ejercicios: [
        for (final r in realizados)
          if (ejercicios[r.ejercicioId] case final ejercicio?)
            EjercicioRealizado(
              ejercicio: ejercicio,
              series: [
                for (final s in series)
                  if (s.ejercicioRealizadoId == r.id)
                    Serie(pesoKg: s.pesoKg, reps: s.reps, hecha: s.hecha),
              ],
            ),
      ],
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
