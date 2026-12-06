import 'dart:io';

import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gym_coach/data/repositories/ejercicio_repository_drift.dart';
import 'package:gym_coach/data/repositories/preferencias_repository_drift.dart';
import 'package:gym_coach/data/services/database/app_database.dart';
import 'package:gym_coach/domain/models/idioma.dart';
import 'package:gym_coach/domain/models/preferencias.dart';
import 'package:gym_coach/domain/models/unidades.dart';
import 'package:gym_coach/utils/result.dart';

T valor<T>(Result<T> resultado) => switch (resultado) {
  Ok(:final value) => value,
  Error(:final error) => throw TestFailure('Se esperaba Ok y llegó $error'),
};

void main() {
  // Los tests abren varias bases de datos a propósito (p. ej. al reabrir).
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;

  test('por defecto, kg, cm e Idioma del sistema', () async {
    final db = AppDatabase(NativeDatabase.memory());
    final repo = PreferenciasRepositoryDrift(database: db);
    expect(valor(await repo.obtener()), const Preferencias());
    expect(valor(await repo.obtener()).idioma, Idioma.sistema);
    await db.close();
  });

  test('el idioma y las unidades se guardan sin pisarse', () async {
    final db = AppDatabase(NativeDatabase.memory());
    final repo = PreferenciasRepositoryDrift(database: db);

    valor(await repo.guardarUnidadPeso(UnidadPeso.lb));
    valor(await repo.guardarIdioma(Idioma.pt));
    expect(
      valor(await repo.obtener()),
      const Preferencias(unidadPeso: UnidadPeso.lb, idioma: Idioma.pt),
    );

    valor(await repo.guardarUnidadMedida(UnidadMedida.inch));
    expect(
      valor(await repo.obtener()),
      const Preferencias(
        unidadPeso: UnidadPeso.lb,
        unidadMedida: UnidadMedida.inch,
        idioma: Idioma.pt,
      ),
    );

    valor(await repo.guardarIdioma(Idioma.sistema));
    expect(
      valor(await repo.obtener()),
      const Preferencias(
        unidadPeso: UnidadPeso.lb,
        unidadMedida: UnidadMedida.inch,
      ),
    );
    await db.close();
  });

  test('peso objetivo: fijar, leer y quitar sin tocar lo demás', () async {
    final db = AppDatabase(NativeDatabase.memory());
    final repo = PreferenciasRepositoryDrift(database: db);
    valor(await repo.guardarUnidadPeso(UnidadPeso.lb));

    valor(await repo.guardarPesoObjetivo(74.84));
    expect(
      valor(await repo.obtener()),
      const Preferencias(unidadPeso: UnidadPeso.lb, pesoObjetivoKg: 74.84),
    );
    // Cambiar otra preferencia conserva el objetivo.
    valor(await repo.guardarIdioma(Idioma.en));
    expect(valor(await repo.obtener()).pesoObjetivoKg, 74.84);

    valor(await repo.guardarPesoObjetivo(null));
    expect(valor(await repo.obtener()).pesoObjetivoKg, isNull);
    expect(valor(await repo.obtener()).unidadPeso, UnidadPeso.lb);
    await db.close();
  });

  test('guarda cada unidad por separado', () async {
    final db = AppDatabase(NativeDatabase.memory());
    final repo = PreferenciasRepositoryDrift(database: db);

    valor(await repo.guardarUnidadPeso(UnidadPeso.lb));
    expect(
      valor(await repo.obtener()),
      const Preferencias(unidadPeso: UnidadPeso.lb),
    );

    valor(await repo.guardarUnidadMedida(UnidadMedida.inch));
    expect(
      valor(await repo.obtener()),
      const Preferencias(
        unidadPeso: UnidadPeso.lb,
        unidadMedida: UnidadMedida.inch,
      ),
    );

    valor(await repo.guardarUnidadPeso(UnidadPeso.kg));
    expect(
      valor(await repo.obtener()),
      const Preferencias(unidadMedida: UnidadMedida.inch),
    );
    await db.close();
  });

  test(
    'las unidades se conservan al cerrar y reabrir la base de datos',
    () async {
      final dir = await Directory.systemTemp.createTemp('gym_coach_test');
      final archivo = File('${dir.path}/db.sqlite');

      var db = AppDatabase(NativeDatabase(archivo));
      await PreferenciasRepositoryDrift(database: db)
          .guardarUnidadPeso(UnidadPeso.lb);
      await PreferenciasRepositoryDrift(database: db)
          .guardarUnidadMedida(UnidadMedida.inch);
      await PreferenciasRepositoryDrift(database: db).guardarIdioma(Idioma.en);
      await db.close();

      db = AppDatabase(NativeDatabase(archivo));
      expect(
        valor(await PreferenciasRepositoryDrift(database: db).obtener()),
        const Preferencias(
          unidadPeso: UnidadPeso.lb,
          unidadMedida: UnidadMedida.inch,
          idioma: Idioma.en,
        ),
      );
      await db.close();
    },
  );

  test('cambiar las unidades no toca los ejercicios guardados', () async {
    final db = AppDatabase(NativeDatabase.memory());
    final ejercicios = EjercicioRepositoryDrift(database: db);
    final antes = valor(await ejercicios.listar());

    await PreferenciasRepositoryDrift(database: db)
        .guardarUnidadPeso(UnidadPeso.lb);
    await PreferenciasRepositoryDrift(database: db).guardarIdioma(Idioma.pt);
    expect(valor(await ejercicios.listar()), antes);
    await db.close();
  });

  test('un fallo de la base de datos se convierte en Result.error', () async {
    final db = AppDatabase(NativeDatabase.memory());
    final repo = PreferenciasRepositoryDrift(database: db);
    await repo.obtener();
    await db.customStatement('DROP TABLE preferencias');
    expect(await repo.obtener(), isA<Error<Preferencias>>());
    expect(await repo.guardarUnidadPeso(UnidadPeso.lb), isA<Error<void>>());
    expect(await repo.guardarIdioma(Idioma.en), isA<Error<void>>());
    await db.close();
  });
}
