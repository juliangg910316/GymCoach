import 'dart:io';

import 'package:drift/drift.dart' show Value, driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gym_coach/data/repositories/ejercicio_repository.dart';
import 'package:gym_coach/data/repositories/ejercicio_repository_drift.dart';
import 'package:gym_coach/data/services/database/app_database.dart';
import 'package:gym_coach/domain/models/ejercicio.dart';
import 'package:gym_coach/domain/models/ejercicio_predefinido.dart';
import 'package:gym_coach/domain/models/grupo_muscular.dart';
import 'package:gym_coach/domain/models/tipo_rutina.dart';
import 'package:gym_coach/utils/result.dart';

T valor<T>(Result<T> resultado) => switch (resultado) {
  Ok(:final value) => value,
  Error(:final error) => throw TestFailure('Se esperaba Ok y llegó $error'),
};

void main() {
  // Los tests abren varias bases de datos a propósito (p. ej. al reabrir).
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;

  late AppDatabase db;
  late EjercicioRepositoryDrift repo;

  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
    repo = EjercicioRepositoryDrift(database: db);
  });

  tearDown(() => db.close());

  test('una base de datos nueva tiene los 35 predefinidos', () async {
    final ejercicios = valor(await repo.listar());
    final predefinidos = ejercicios.whereType<Predefinido>().toList();
    expect(predefinidos, hasLength(35));
    expect(
      predefinidos.map((e) => e.tipo).toSet(),
      EjercicioPredefinido.values.toSet(),
    );
  });

  test('reabrir no duplica y repone un predefinido que falte', () async {
    // Base de datos en un archivo temporal para poder reabrirla.
    final archivo = await _archivoTemporal();
    var conArchivo = AppDatabase(NativeDatabase(archivo));
    expect(
      valor(await EjercicioRepositoryDrift(database: conArchivo).listar()),
      hasLength(35),
    );
    await conArchivo.customStatement(
      "DELETE FROM ejercicios WHERE clave = 'sentadilla'",
    );
    await conArchivo.close();

    conArchivo = AppDatabase(NativeDatabase(archivo));
    final ejercicios = valor(
      await EjercicioRepositoryDrift(database: conArchivo).listar(),
    );
    await conArchivo.close();
    expect(ejercicios, hasLength(35));
    expect(
      ejercicios.whereType<Predefinido>().map((e) => e.tipo),
      contains(EjercicioPredefinido.sentadilla),
    );
  });

  test('crea un propio sin los espacios de los extremos', () async {
    final creado = valor(
      await repo.crear(nombre: '  Remo  T  ', grupo: GrupoMuscular.espalda),
    );
    expect(creado, isA<Propio>());
    final propio = creado as Propio;
    expect(propio.nombre, 'Remo  T');
    expect(propio.grupo, GrupoMuscular.espalda);
    expect(propio.archivado, isFalse);

    expect(valor(await repo.obtener(propio.id)), creado);
    expect(valor(await repo.listar()), hasLength(36));
  });

  test('edita el nombre y el grupo de un propio', () async {
    final creado = valor(
      await repo.crear(nombre: 'Remo T', grupo: GrupoMuscular.espalda),
    );
    final editado = valor(
      await repo.editar(
        id: creado.id,
        nombre: ' Remo T barra ',
        grupo: GrupoMuscular.hombros,
      ),
    );
    expect(
      editado,
      Ejercicio.propio(
        id: creado.id,
        nombre: 'Remo T barra',
        grupo: GrupoMuscular.hombros,
      ),
    );
    expect(valor(await repo.obtener(creado.id)), editado);
  });

  test('listar no devuelve los archivados', () async {
    final creado = valor(
      await repo.crear(nombre: 'Viejo', grupo: GrupoMuscular.pecho),
    );
    await db.customStatement(
      'UPDATE ejercicios SET archivado = 1 WHERE id = ${creado.id}',
    );
    final ids = valor(await repo.listar()).map((e) => e.id);
    expect(ids, isNot(contains(creado.id)));
  });

  test('un propio que no está en uso se elimina al borrarlo', () async {
    final creado = valor(
      await repo.crear(nombre: 'Remo T', grupo: GrupoMuscular.espalda),
    );
    expect(valor(await repo.estaEnUso(creado.id)), isFalse);
    expect(valor(await repo.borrar(creado.id)), ResultadoBorrado.eliminado);
    expect(await repo.obtener(creado.id), isA<Error<Ejercicio>>());
    expect(valor(await repo.listar()), hasLength(35));
  });

  test(
    'un propio usado en la rutina está en uso y se archiva al borrarlo',
    () async {
      final creado = valor(
        await repo.crear(nombre: 'Remo T', grupo: GrupoMuscular.espalda),
      );
      final rutinaId = await db
          .into(db.rutinas)
          .insert(
            RutinasCompanion.insert(
              nombre: 'Fuerza',
              tipo: TipoRutina.semanal,
              fechaInicio: '2026-01-19',
            ),
          );
      final diaId = await db
          .into(db.diasRutina)
          .insert(
            DiasRutinaCompanion.insert(
              rutinaId: rutinaId,
              semana: 1,
              diaSemana: 1,
              nombre: const Value('Espalda'),
            ),
          );
      await db
          .into(db.ejerciciosPlanificados)
          .insert(
            EjerciciosPlanificadosCompanion.insert(
              diaRutinaId: diaId,
              ejercicioId: creado.id,
              orden: 0,
              series: 4,
              repsObjetivo: 8,
            ),
          );

      expect(valor(await repo.estaEnUso(creado.id)), isTrue);
      expect(valor(await repo.borrar(creado.id)), ResultadoBorrado.archivado);
      expect(
        valor(await repo.listar()).map((e) => e.id),
        isNot(contains(creado.id)),
      );
      final archivado = valor(await repo.obtener(creado.id)) as Propio;
      expect(archivado.archivado, isTrue);
    },
  );

  test(
    'un propio usado solo en un entrenamiento se archiva al borrarlo',
    () async {
      final creado = valor(
        await repo.crear(nombre: 'Remo T', grupo: GrupoMuscular.espalda),
      );
      final entrenamientoId = await db
          .into(db.entrenamientos)
          .insert(EntrenamientosCompanion.insert(dia: '2026-01-22'));
      await db
          .into(db.ejerciciosRealizados)
          .insert(
            EjerciciosRealizadosCompanion.insert(
              entrenamientoId: entrenamientoId,
              ejercicioId: creado.id,
              orden: 0,
            ),
          );

      expect(valor(await repo.estaEnUso(creado.id)), isTrue);
      expect(valor(await repo.borrar(creado.id)), ResultadoBorrado.archivado);
      final archivado = valor(await repo.obtener(creado.id)) as Propio;
      expect(archivado.archivado, isTrue);
    },
  );

  test('editar o borrar un predefinido devuelve un error', () async {
    final predefinido = valor(await repo.listar()).first;
    expect(
      await repo.editar(
        id: predefinido.id,
        nombre: 'Otro',
        grupo: GrupoMuscular.pecho,
      ),
      isA<Error<Ejercicio>>(),
    );
    expect(await repo.borrar(predefinido.id), isA<Error<ResultadoBorrado>>());
    expect(valor(await repo.listar()), hasLength(35));
  });

  test('obtener un id que no existe devuelve un error', () async {
    expect(await repo.obtener(9999), isA<Error<Ejercicio>>());
  });

  test('un fallo de la base de datos se convierte en Result.error', () async {
    await repo.listar();
    await db.customStatement('DROP TABLE ejercicios');
    expect(await repo.listar(), isA<Error<List<Ejercicio>>>());
    expect(
      await repo.crear(nombre: 'X', grupo: GrupoMuscular.pecho),
      isA<Error<Ejercicio>>(),
    );
  });
}

Future<File> _archivoTemporal() async {
  final dir = await Directory.systemTemp.createTemp('gym_coach_test');
  return File('${dir.path}/db.sqlite');
}
