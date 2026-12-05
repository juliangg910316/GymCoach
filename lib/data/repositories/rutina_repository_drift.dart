/// Implementación con drift del repositorio de la rutina.
library;

import 'package:drift/drift.dart';

import '../../domain/copiar_semana.dart';
import '../../domain/fechas.dart';
import '../../domain/models/rutina.dart';
import '../../domain/models/tipo_rutina.dart';
import '../../utils/result.dart';
import '../services/database/app_database.dart';
import 'ejercicio_repository_drift.dart';
import 'rutina_repository.dart';

/// Rutina guardada en las tablas `rutinas`, `dias_rutina` y
/// `ejercicios_planificados`.
class RutinaRepositoryDrift implements RutinaRepository {
  RutinaRepositoryDrift({required AppDatabase database}) : _db = database;

  final AppDatabase _db;

  @override
  Future<Result<Rutina?>> obtener() => _intentar(_leer);

  @override
  Future<Result<Rutina>> crear({
    required String nombre,
    required TipoRutina tipo,
    required DateTime fechaInicio,
  }) => _intentar(
    () => _db.transaction(() async {
      // Una sola rutina: la anterior se elimina con sus días (cascada).
      await _db.delete(_db.rutinas).go();
      await _db
          .into(_db.rutinas)
          .insert(
            RutinasCompanion.insert(
              nombre: nombre.trim(),
              tipo: tipo,
              fechaInicio: aTextoIso(fechaInicio),
            ),
          );
      return (await _leer())!;
    }),
  );

  @override
  Future<Result<Rutina>> editar({
    required String nombre,
    required DateTime fechaInicio,
  }) => _intentar(
    () => _db.transaction(() async {
      final fila = await _filaRutina();
      await (_db.update(_db.rutinas)..where((t) => t.id.equals(fila.id))).write(
        RutinasCompanion(
          nombre: Value(nombre.trim()),
          fechaInicio: Value(aTextoIso(fechaInicio)),
        ),
      );
      return (await _leer())!;
    }),
  );

  @override
  Future<Result<void>> guardarDia({
    required int semana,
    required int diaSemana,
    String? nombre,
    required List<EjercicioPlanificado> ejercicios,
  }) => _intentar(
    () => _db.transaction(() async {
      final rutina = await _filaRutina();
      await _guardarDia(rutina.id, semana, diaSemana, nombre, ejercicios);
    }),
  );

  @override
  Future<Result<void>> copiarSemanaAnterior(int semana) => _intentar(
    () => _db.transaction(() async {
      final rutina = await _leer() ?? (throw const SinRutina());
      if (semana < 2 || semana > rutina.tipo.semanas) {
        throw SemanaNoValida(semana);
      }
      final nuevos = copiarSemana(
        rutina.dias,
        origen: semana - 1,
        destino: semana,
      );
      for (var dia = DateTime.monday; dia <= DateTime.sunday; dia++) {
        final copia = nuevos.where((d) => d.diaSemana == dia).firstOrNull;
        await _guardarDia(
          rutina.id,
          semana,
          dia,
          copia?.nombre,
          copia?.ejercicios ?? const [],
        );
      }
    }),
  );

  @override
  Future<Result<void>> borrar() =>
      _intentar(() => _db.delete(_db.rutinas).go());

  /// Guarda un día conservando su `id` si ya existía (decisión D-2).
  Future<void> _guardarDia(
    int rutinaId,
    int semana,
    int diaSemana,
    String? nombre,
    List<EjercicioPlanificado> ejercicios,
  ) async {
    final existente =
        await (_db.select(_db.diasRutina)..where(
              (t) =>
                  t.rutinaId.equals(rutinaId) &
                  t.semana.equals(semana) &
                  t.diaSemana.equals(diaSemana),
            ))
            .getSingleOrNull();

    if (ejercicios.isEmpty) {
      // Descanso: el día no tiene fila (decisión D-1).
      if (existente != null) {
        await (_db.delete(
          _db.diasRutina,
        )..where((t) => t.id.equals(existente.id))).go();
      }
      return;
    }

    final nombreLimpio = nombre?.trim();
    final nombreFinal = nombreLimpio == null || nombreLimpio.isEmpty
        ? null
        : nombreLimpio;
    final int diaId;
    if (existente == null) {
      diaId = await _db
          .into(_db.diasRutina)
          .insert(
            DiasRutinaCompanion.insert(
              rutinaId: rutinaId,
              semana: semana,
              diaSemana: diaSemana,
              nombre: Value(nombreFinal),
            ),
          );
    } else {
      diaId = existente.id;
      await (_db.update(_db.diasRutina)..where((t) => t.id.equals(diaId)))
          .write(DiasRutinaCompanion(nombre: Value(nombreFinal)));
      await (_db.delete(
        _db.ejerciciosPlanificados,
      )..where((t) => t.diaRutinaId.equals(diaId))).go();
    }

    await _db.batch((b) {
      b.insertAll(_db.ejerciciosPlanificados, [
        for (final (orden, e) in ejercicios.indexed)
          EjerciciosPlanificadosCompanion.insert(
            diaRutinaId: diaId,
            ejercicioId: e.ejercicio.id,
            orden: orden,
            series: e.series,
            repsObjetivo: e.repsObjetivo,
            pesoObjetivoKg: Value(e.pesoObjetivoKg),
          ),
      ]);
    });
  }

  Future<RutinaRow> _filaRutina() async =>
      await (_db.select(_db.rutinas)..limit(1)).getSingleOrNull() ??
      (throw const SinRutina());

  /// Lee la rutina con sus días y ejercicios (también los archivados).
  Future<Rutina?> _leer() async {
    final fila = await (_db.select(_db.rutinas)..limit(1)).getSingleOrNull();
    if (fila == null) return null;

    final dias =
        await (_db.select(_db.diasRutina)
              ..where((t) => t.rutinaId.equals(fila.id))
              ..orderBy([
                (t) => OrderingTerm(expression: t.semana),
                (t) => OrderingTerm(expression: t.diaSemana),
              ]))
            .get();
    final planificados =
        await (_db.select(_db.ejerciciosPlanificados)
              ..where((t) => t.diaRutinaId.isIn(dias.map((d) => d.id)))
              ..orderBy([(t) => OrderingTerm(expression: t.orden)]))
            .get();
    final filasEjercicio = await (_db.select(
      _db.ejercicios,
    )..where((t) => t.id.isIn(planificados.map((p) => p.ejercicioId)))).get();
    final ejercicios = {
      for (final f in filasEjercicio) f.id: ejercicioDesdeFila(f),
    };

    return Rutina(
      id: fila.id,
      nombre: fila.nombre,
      tipo: fila.tipo,
      fechaInicio: desdeTextoIso(fila.fechaInicio),
      dias: [
        for (final dia in dias)
          DiaRutina(
            id: dia.id,
            semana: dia.semana,
            diaSemana: dia.diaSemana,
            nombre: dia.nombre,
            ejercicios: [
              for (final p in planificados)
                if (p.diaRutinaId == dia.id)
                  if (ejercicios[p.ejercicioId] case final ejercicio?)
                    EjercicioPlanificado(
                      ejercicio: ejercicio,
                      series: p.series,
                      repsObjetivo: p.repsObjetivo,
                      pesoObjetivoKg: p.pesoObjetivoKg,
                    ),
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
