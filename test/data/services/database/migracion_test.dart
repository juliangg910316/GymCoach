import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:drift_dev/api/migrations_native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gym_coach/data/repositories/ejercicio_repository_drift.dart';
import 'package:gym_coach/data/repositories/preferencias_repository_drift.dart';
import 'package:gym_coach/data/repositories/rutina_repository_drift.dart';
import 'package:gym_coach/data/services/database/app_database.dart';
import 'package:gym_coach/domain/models/ejercicio.dart';
import 'package:gym_coach/domain/models/grupo_muscular.dart';
import 'package:gym_coach/domain/models/idioma.dart';
import 'package:gym_coach/domain/models/tipo_rutina.dart';
import 'package:gym_coach/domain/models/preferencias.dart';
import 'package:gym_coach/domain/models/unidades.dart';
import 'package:gym_coach/utils/result.dart';

import '../../../generated_migrations/schema.dart';
import '../../../generated_migrations/schema_v1.dart' as v1;
import '../../../generated_migrations/schema_v2.dart' as v2;

T valor<T>(Result<T> resultado) => switch (resultado) {
  Ok(:final value) => value,
  Error(:final error) => throw TestFailure('Se esperaba Ok y llegó $error'),
};

void main() {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
  late SchemaVerifier verificador;

  setUpAll(() => verificador = SchemaVerifier(GeneratedHelper()));

  test('v1 → v3 conserva los ejercicios propios y las preferencias', () async {
    final esquema = await verificador.schemaAt(1);

    // Datos de la versión 1 (spec 001).
    final antigua = v1.DatabaseAtV1(esquema.newConnection());
    await antigua.customStatement(
      "INSERT INTO ejercicios (nombre, grupo, archivado) VALUES ('Remo T', 'espalda', 0)",
    );
    await antigua.customStatement(
      "INSERT INTO ejercicios (nombre, grupo, archivado) VALUES ('Viejo', 'pecho', 1)",
    );
    await antigua.customStatement(
      "INSERT INTO preferencias (id, unidad_peso, unidad_medida) VALUES (1, 'lb', 'inch')",
    );
    await antigua.close();

    // Migración a la versión actual y comprobación del esquema.
    final db = AppDatabase(esquema.newConnection());
    await verificador.migrateAndValidate(db, 3);

    final ejercicios = valor(
      await EjercicioRepositoryDrift(database: db).listar(),
    );
    expect(
      ejercicios,
      contains(
        isA<Propio>()
            .having((e) => e.nombre, 'nombre', 'Remo T')
            .having((e) => e.grupo, 'grupo', GrupoMuscular.espalda),
      ),
    );
    expect(ejercicios.whereType<Predefinido>(), hasLength(35));

    final archivados = await db
        .customSelect(
          "SELECT COUNT(*) AS n FROM ejercicios WHERE nombre = 'Viejo' AND archivado = 1",
        )
        .getSingle();
    expect(archivados.read<int>('n'), 1);

    expect(
      valor(await PreferenciasRepositoryDrift(database: db).obtener()),
      const Preferencias(
        unidadPeso: UnidadPeso.lb,
        unidadMedida: UnidadMedida.inch,
        idioma: Idioma.sistema,
      ),
    );
    await db.close();
  });

  test('v2 → v3 conserva la rutina, los ejercicios y las unidades', () async {
    final esquema = await verificador.schemaAt(2);

    // Datos de la versión 2 (spec 002).
    final antigua = v2.DatabaseAtV2(esquema.newConnection());
    for (final sql in [
      "INSERT INTO ejercicios (id, nombre, grupo, archivado) VALUES (100, 'Remo T', 'espalda', 0)",
      "INSERT INTO preferencias (id, unidad_peso, unidad_medida) VALUES (1, 'lb', 'inch')",
      "INSERT INTO rutinas (id, nombre, tipo, fecha_inicio) VALUES (1, 'Fuerza', 'mensual', '2025-12-29')",
      "INSERT INTO dias_rutina (id, rutina_id, semana, dia_semana, nombre) VALUES (1, 1, 1, 1, 'Espalda')",
      'INSERT INTO ejercicios_planificados (dia_rutina_id, ejercicio_id, orden, series, reps_objetivo, peso_objetivo_kg) VALUES (1, 100, 0, 4, 8, 45.36)',
    ]) {
      await antigua.customStatement(sql);
    }
    await antigua.close();

    final db = AppDatabase(esquema.newConnection());
    await verificador.migrateAndValidate(db, 3);

    expect(
      valor(await PreferenciasRepositoryDrift(database: db).obtener()),
      const Preferencias(
        unidadPeso: UnidadPeso.lb,
        unidadMedida: UnidadMedida.inch,
      ),
    );
    final rutina = valor(await RutinaRepositoryDrift(database: db).obtener());
    expect(rutina?.nombre, 'Fuerza');
    expect(rutina?.tipo, TipoRutina.mensual);
    expect(rutina?.fechaInicio, DateTime(2025, 12, 29));
    final lunes = rutina!.dia(1, 1);
    expect(lunes.nombre, 'Espalda');
    expect(lunes.ejercicios.single.ejercicio, isA<Propio>());
    expect(lunes.ejercicios.single.series, 4);
    expect(lunes.ejercicios.single.pesoObjetivoKg, 45.36);
    await db.close();
  });
}
