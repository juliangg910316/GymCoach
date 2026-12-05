import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gym_coach/data/repositories/ejercicio_repository.dart';
import 'package:gym_coach/data/repositories/ejercicio_repository_drift.dart';
import 'package:gym_coach/data/repositories/rutina_repository_drift.dart';
import 'package:gym_coach/data/services/database/app_database.dart';
import 'package:gym_coach/domain/models/ejercicio.dart';
import 'package:gym_coach/domain/models/grupo_muscular.dart';
import 'package:gym_coach/domain/models/rutina.dart';
import 'package:gym_coach/domain/models/tipo_rutina.dart';
import 'package:gym_coach/utils/result.dart';

T valor<T>(Result<T> resultado) => switch (resultado) {
  Ok(:final value) => value,
  Error(:final error) => throw TestFailure('Se esperaba Ok y llegó $error'),
};

void main() {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;

  late AppDatabase db;
  late RutinaRepositoryDrift repo;
  late EjercicioRepositoryDrift ejercicios;
  late Ejercicio banca;
  late Ejercicio sentadilla;

  setUp(() async {
    db = AppDatabase(NativeDatabase.memory());
    repo = RutinaRepositoryDrift(database: db);
    ejercicios = EjercicioRepositoryDrift(database: db);
    final catalogo = valor(await ejercicios.listar());
    banca = catalogo[0];
    sentadilla = catalogo[1];
  });

  tearDown(() => db.close());

  Future<Rutina> crearMensual() async => valor(
    await repo.crear(
      nombre: '  Fuerza  ',
      tipo: TipoRutina.mensual,
      fechaInicio: DateTime(2025, 12, 29),
    ),
  );

  Future<Rutina> rutina() async =>
      valor<Rutina?>(await repo.obtener()) ?? (throw TestFailure('Sin rutina'));

  test('sin rutina devuelve null', () async {
    expect(valor(await repo.obtener()), isNull);
  });

  test(
    'crear guarda nombre (sin espacios), tipo, fecha y ningún día',
    () async {
      final creada = await crearMensual();
      expect(creada.nombre, 'Fuerza');
      expect(creada.tipo, TipoRutina.mensual);
      expect(creada.fechaInicio, DateTime(2025, 12, 29));
      expect(creada.dias, isEmpty);
      expect(await rutina(), creada);
    },
  );

  test(
    'guardarDia guarda nombre, ejercicios en orden y peso opcional',
    () async {
      await crearMensual();
      valor(
        await repo.guardarDia(
          semana: 1,
          diaSemana: 1,
          nombre: 'Pecho',
          ejercicios: [
            EjercicioPlanificado(
              ejercicio: sentadilla,
              series: 3,
              repsObjetivo: 10,
            ),
            EjercicioPlanificado(
              ejercicio: banca,
              series: 4,
              repsObjetivo: 8,
              pesoObjetivoKg: 45.36,
            ),
          ],
        ),
      );
      final lunes = (await rutina()).dia(1, 1);
      expect(lunes.id, isNotNull);
      expect(lunes.nombre, 'Pecho');
      expect(lunes.ejercicios, [
        EjercicioPlanificado(
          ejercicio: sentadilla,
          series: 3,
          repsObjetivo: 10,
        ),
        EjercicioPlanificado(
          ejercicio: banca,
          series: 4,
          repsObjetivo: 8,
          pesoObjetivoKg: 45.36,
        ),
      ]);
    },
  );

  test('guardar de nuevo un día conserva su id', () async {
    await crearMensual();
    await repo.guardarDia(
      semana: 1,
      diaSemana: 3,
      nombre: 'A',
      ejercicios: [
        EjercicioPlanificado(ejercicio: banca, series: 3, repsObjetivo: 10),
      ],
    );
    final id = (await rutina()).dia(1, 3).id;
    await repo.guardarDia(
      semana: 1,
      diaSemana: 3,
      nombre: 'B',
      ejercicios: [
        EjercicioPlanificado(ejercicio: sentadilla, series: 5, repsObjetivo: 5),
      ],
    );
    final miercoles = (await rutina()).dia(1, 3);
    expect(miercoles.id, id);
    expect(miercoles.nombre, 'B');
    expect(miercoles.ejercicios.single.ejercicio, sentadilla);
  });

  test(
    'un día guardado sin ejercicios queda de descanso y sin nombre',
    () async {
      await crearMensual();
      await repo.guardarDia(
        semana: 1,
        diaSemana: 1,
        nombre: 'Pecho',
        ejercicios: [
          EjercicioPlanificado(ejercicio: banca, series: 3, repsObjetivo: 10),
        ],
      );
      await repo.guardarDia(
        semana: 1,
        diaSemana: 1,
        nombre: 'Pecho',
        ejercicios: [],
      );
      final r = await rutina();
      expect(r.dias, isEmpty);
      expect(r.dia(1, 1).nombre, isNull);
    },
  );

  test('copiar la semana anterior sustituye la semana elegida', () async {
    await crearMensual();
    await repo.guardarDia(
      semana: 1,
      diaSemana: 1,
      nombre: 'Pecho',
      ejercicios: [
        EjercicioPlanificado(
          ejercicio: banca,
          series: 4,
          repsObjetivo: 8,
          pesoObjetivoKg: 60,
        ),
      ],
    );
    await repo.guardarDia(
      semana: 2,
      diaSemana: 5,
      nombre: 'Viejo',
      ejercicios: [
        EjercicioPlanificado(ejercicio: sentadilla, series: 1, repsObjetivo: 1),
      ],
    );

    valor(await repo.copiarSemanaAnterior(2));
    final r = await rutina();
    expect(r.dia(2, 1).nombre, 'Pecho');
    expect(r.dia(2, 1).ejercicios, r.dia(1, 1).ejercicios);
    expect(r.dia(2, 5).esDescanso, isTrue);
    expect(r.dia(1, 1).nombre, 'Pecho');
  });

  test('copiar la semana anterior de la semana 1 es un error', () async {
    await crearMensual();
    expect(await repo.copiarSemanaAnterior(1), isA<Error<void>>());
  });

  test('editar cambia nombre y fecha sin tocar los días ni el tipo', () async {
    await crearMensual();
    await repo.guardarDia(
      semana: 3,
      diaSemana: 2,
      ejercicios: [
        EjercicioPlanificado(ejercicio: banca, series: 3, repsObjetivo: 10),
      ],
    );
    final antes = await rutina();
    final editada = valor(
      await repo.editar(
        nombre: ' Hipertrofia ',
        fechaInicio: DateTime(2026, 1, 19),
      ),
    );
    expect(editada.nombre, 'Hipertrofia');
    expect(editada.fechaInicio, DateTime(2026, 1, 19));
    expect(editada.tipo, TipoRutina.mensual);
    expect(editada.dias, antes.dias);
  });

  test('crear otra sustituye a la actual y elimina sus días', () async {
    await crearMensual();
    await repo.guardarDia(
      semana: 1,
      diaSemana: 1,
      ejercicios: [
        EjercicioPlanificado(ejercicio: banca, series: 3, repsObjetivo: 10),
      ],
    );
    final nueva = valor(
      await repo.crear(
        nombre: 'Semanal',
        tipo: TipoRutina.semanal,
        fechaInicio: DateTime(2026, 1, 19),
      ),
    );
    expect(await rutina(), nueva);
    expect(nueva.dias, isEmpty);
    final filas = await db
        .customSelect('SELECT COUNT(*) AS n FROM rutinas')
        .getSingle();
    expect(filas.read<int>('n'), 1);
    final planificados = await db
        .customSelect('SELECT COUNT(*) AS n FROM ejercicios_planificados')
        .getSingle();
    expect(planificados.read<int>('n'), 0);
  });

  test('borrar quita la rutina y sus días sin tocar el catálogo', () async {
    final propio = valor(
      await ejercicios.crear(nombre: 'Remo T', grupo: GrupoMuscular.espalda),
    );
    await crearMensual();
    await repo.guardarDia(
      semana: 1,
      diaSemana: 1,
      ejercicios: [
        EjercicioPlanificado(ejercicio: propio, series: 3, repsObjetivo: 10),
      ],
    );
    final catalogoAntes = valor(await ejercicios.listar());

    valor(await repo.borrar());
    expect(valor(await repo.obtener()), isNull);
    expect(valor(await ejercicios.listar()), catalogoAntes);
    expect(valor(await ejercicios.estaEnUso(propio.id)), isFalse);
  });

  test('un ejercicio archivado se sigue devolviendo en la rutina', () async {
    final propio = valor(
      await ejercicios.crear(nombre: 'Remo T', grupo: GrupoMuscular.espalda),
    );
    await crearMensual();
    await repo.guardarDia(
      semana: 1,
      diaSemana: 1,
      ejercicios: [
        EjercicioPlanificado(ejercicio: propio, series: 3, repsObjetivo: 10),
      ],
    );
    expect(
      valor(await ejercicios.borrar(propio.id)),
      ResultadoBorrado.archivado,
    );

    final planificado = (await rutina()).dia(1, 1).ejercicios.single;
    expect(planificado.ejercicio, isA<Propio>());
    expect((planificado.ejercicio as Propio).nombre, 'Remo T');
    expect(planificado.ejercicio.estaArchivado, isTrue);
  });

  test('editar, guardar un día o copiar sin rutina es un error', () async {
    expect(
      await repo.editar(nombre: 'X', fechaInicio: DateTime(2026, 1, 19)),
      isA<Error<Rutina>>(),
    );
    expect(
      await repo.guardarDia(semana: 1, diaSemana: 1, ejercicios: []),
      isA<Error<void>>(),
    );
  });

  test('un fallo de la base de datos se convierte en Result.error', () async {
    await crearMensual();
    await db.customStatement('DROP TABLE ejercicios_planificados');
    expect(await repo.obtener(), isA<Error<Rutina?>>());
    await db.customStatement('DROP TABLE dias_rutina');
    await db.customStatement('DROP TABLE rutinas');
    expect(await repo.borrar(), isA<Error<void>>());
  });
}
