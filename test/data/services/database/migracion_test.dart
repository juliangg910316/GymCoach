import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:drift_dev/api/migrations_native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gym_coach/data/repositories/ejercicio_repository_drift.dart';
import 'package:gym_coach/data/repositories/preferencias_repository_drift.dart';
import 'package:gym_coach/data/services/database/app_database.dart';
import 'package:gym_coach/domain/models/ejercicio.dart';
import 'package:gym_coach/domain/models/grupo_muscular.dart';
import 'package:gym_coach/domain/models/preferencias.dart';
import 'package:gym_coach/domain/models/unidades.dart';
import 'package:gym_coach/utils/result.dart';

import '../../../generated_migrations/schema.dart';
import '../../../generated_migrations/schema_v1.dart' as v1;

T valor<T>(Result<T> resultado) => switch (resultado) {
  Ok(:final value) => value,
  Error(:final error) => throw TestFailure('Se esperaba Ok y llegó $error'),
};

void main() {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
  late SchemaVerifier verificador;

  setUpAll(() => verificador = SchemaVerifier(GeneratedHelper()));

  test('v1 → v2 conserva los ejercicios propios y las preferencias', () async {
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
    await verificador.migrateAndValidate(db, 2);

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
      ),
    );
    await db.close();
  });
}
