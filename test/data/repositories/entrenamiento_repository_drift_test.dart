import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gym_coach/data/repositories/ejercicio_repository.dart';
import 'package:gym_coach/data/repositories/ejercicio_repository_drift.dart';
import 'package:gym_coach/data/repositories/entrenamiento_repository_drift.dart';
import 'package:gym_coach/data/repositories/rutina_repository_drift.dart';
import 'package:gym_coach/data/services/database/app_database.dart';
import 'package:gym_coach/domain/models/ejercicio.dart';
import 'package:gym_coach/domain/models/entrenamiento.dart';
import 'package:gym_coach/domain/models/grupo_muscular.dart';
import 'package:gym_coach/domain/models/rutina.dart';
import 'package:gym_coach/domain/models/sesion_ejercicio.dart';
import 'package:gym_coach/domain/models/tipo_rutina.dart';
import 'package:gym_coach/utils/result.dart';

T valor<T>(Result<T> resultado) => switch (resultado) {
  Ok(:final value) => value,
  Error(:final error) => throw TestFailure('Se esperaba Ok y llegó $error'),
};

void main() {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;

  late AppDatabase db;
  late EntrenamientoRepositoryDrift repo;
  late EjercicioRepositoryDrift ejercicios;
  late Ejercicio banca;
  late Ejercicio sentadilla;

  final jueves = DateTime(2026, 1, 22);

  setUp(() async {
    db = AppDatabase(NativeDatabase.memory());
    repo = EntrenamientoRepositoryDrift(database: db);
    ejercicios = EjercicioRepositoryDrift(database: db);
    final catalogo = valor(await ejercicios.listar());
    banca = catalogo[0];
    sentadilla = catalogo[1];
  });

  tearDown(() => db.close());

  Future<void> guardar(DateTime dia, List<EjercicioRealizado> lista) async =>
      valor(await repo.guardar(Entrenamiento(dia: dia, ejercicios: lista)));

  Future<Entrenamiento> leer(DateTime dia) async =>
      valor<Entrenamiento?>(await repo.obtener(dia)) ??
      (throw TestFailure('Sin entrenamiento'));

  test('un día sin guardar devuelve null', () async {
    expect(valor(await repo.obtener(jueves)), isNull);
  });

  test(
    'guarda y lee ejercicios y series en orden; peso sin escribir → 0',
    () async {
      await guardar(jueves, [
        EjercicioRealizado(
          ejercicio: sentadilla,
          series: const [
            Serie(pesoKg: 100, reps: 5, hecha: true),
            Serie(reps: 5),
          ],
        ),
        EjercicioRealizado(
          ejercicio: banca,
          series: const [Serie(pesoKg: 45.36, reps: 8)],
        ),
      ]);
      final e = await leer(jueves);
      expect(e.dia, jueves);
      expect(e.ejercicios.map((r) => r.ejercicio), [sentadilla, banca]);
      expect(e.ejercicios[0].series, const [
        Serie(pesoKg: 100, reps: 5, hecha: true),
        Serie(pesoKg: 0, reps: 5),
      ]);
      expect(e.ejercicios[1].series, const [Serie(pesoKg: 45.36, reps: 8)]);
    },
  );

  test('guardar otra vez sustituye lo del día', () async {
    await guardar(jueves, [
      EjercicioRealizado(ejercicio: banca, series: const [Serie(reps: 8)]),
    ]);
    await guardar(jueves, [
      EjercicioRealizado(
        ejercicio: sentadilla,
        series: const [Serie(pesoKg: 60, reps: 10, hecha: true)],
      ),
    ]);
    final e = await leer(jueves);
    expect(e.ejercicios.single.ejercicio, sentadilla);
    final filas = await db
        .customSelect('SELECT COUNT(*) AS n FROM series')
        .getSingle();
    expect(filas.read<int>('n'), 1);
  });

  test('un entrenamiento vacío sigue guardado (no es null)', () async {
    await guardar(jueves, [
      EjercicioRealizado(ejercicio: banca, series: const [Serie(reps: 8)]),
    ]);
    await guardar(jueves, const []);
    expect(await leer(jueves), Entrenamiento(dia: jueves));
  });

  test('el mismo ejercicio dos veces en un día', () async {
    await guardar(jueves, [
      EjercicioRealizado(ejercicio: banca, series: const [Serie(reps: 8)]),
      EjercicioRealizado(ejercicio: banca, series: const [Serie(reps: 12)]),
    ]);
    final e = await leer(jueves);
    expect(e.ejercicios.map((r) => r.series.single.reps), [8, 12]);
  });

  test('un ejercicio archivado se sigue devolviendo', () async {
    final propio = valor(
      await ejercicios.crear(nombre: 'Remo T', grupo: GrupoMuscular.espalda),
    );
    await guardar(jueves, [
      EjercicioRealizado(ejercicio: propio, series: const [Serie(reps: 8)]),
    ]);
    expect(
      valor(await ejercicios.borrar(propio.id)),
      ResultadoBorrado.archivado,
    );
    final realizado = (await leer(jueves)).ejercicios.single.ejercicio;
    expect(realizado, isA<Propio>());
    expect((realizado as Propio).nombre, 'Remo T');
    expect(realizado.estaArchivado, isTrue);
  });

  group('ultimasVeces', () {
    test(
      'el día más reciente anterior con series hechas, por ejercicio',
      () async {
        await guardar(DateTime(2026, 1, 12), [
          EjercicioRealizado(
            ejercicio: banca,
            series: const [
              Serie(pesoKg: 60, reps: 8, hecha: true),
              Serie(pesoKg: 60, reps: 8, hecha: true),
              Serie(pesoKg: 57.5, reps: 7, hecha: true),
            ],
          ),
          EjercicioRealizado(
            ejercicio: sentadilla,
            series: const [Serie(pesoKg: 100, reps: 5, hecha: true)],
          ),
        ]);
        // Después, banca sin ninguna serie hecha: no cuenta.
        await guardar(DateTime(2026, 1, 15), [
          EjercicioRealizado(
            ejercicio: banca,
            series: const [Serie(pesoKg: 62.5, reps: 8)],
          ),
        ]);
        // El mismo día mostrado y los posteriores no cuentan.
        await guardar(jueves, [
          EjercicioRealizado(
            ejercicio: banca,
            series: const [Serie(pesoKg: 65, reps: 8, hecha: true)],
          ),
        ]);
        await guardar(DateTime(2026, 1, 23), [
          EjercicioRealizado(
            ejercicio: sentadilla,
            series: const [Serie(pesoKg: 110, reps: 5, hecha: true)],
          ),
        ]);

        final veces = valor(
          await repo.ultimasVeces(
            ejercicioIds: [banca.id, sentadilla.id, 9999],
            antesDe: jueves,
          ),
        );
        expect(veces.keys, unorderedEquals([banca.id, sentadilla.id]));
        expect(
          veces[banca.id],
          UltimaVez(
            dia: DateTime(2026, 1, 12),
            series: const [
              Serie(pesoKg: 60, reps: 8, hecha: true),
              Serie(pesoKg: 60, reps: 8, hecha: true),
              Serie(pesoKg: 57.5, reps: 7, hecha: true),
            ],
          ),
        );
        expect(veces[sentadilla.id]?.dia, DateTime(2026, 1, 12));
      },
    );

    test('sin ejercicios o sin historial: vacío', () async {
      expect(
        valor(await repo.ultimasVeces(ejercicioIds: [], antesDe: jueves)),
        isEmpty,
      );
      expect(
        valor(
          await repo.ultimasVeces(ejercicioIds: [banca.id], antesDe: jueves),
        ),
        isEmpty,
      );
    });
  });

  group('diasEntrenados', () {
    test('días con alguna serie hecha hasta la fecha, incluida', () async {
      await guardar(DateTime(2026, 1, 12), [
        EjercicioRealizado(
          ejercicio: banca,
          series: const [Serie(reps: 8), Serie(reps: 8, hecha: true)],
        ),
      ]);
      // Guardado sin series hechas, vacío y posterior: no cuentan.
      await guardar(DateTime(2026, 1, 14), [
        EjercicioRealizado(ejercicio: banca, series: const [Serie(reps: 8)]),
      ]);
      await guardar(DateTime(2026, 1, 16), const []);
      await guardar(jueves, [
        EjercicioRealizado(
          ejercicio: sentadilla,
          series: const [Serie(reps: 5, hecha: true)],
        ),
        EjercicioRealizado(
          ejercicio: banca,
          series: const [Serie(reps: 5, hecha: true)],
        ),
      ]);
      await guardar(DateTime(2026, 1, 23), [
        EjercicioRealizado(
          ejercicio: banca,
          series: const [Serie(reps: 8, hecha: true)],
        ),
      ]);

      expect(valor(await repo.diasEntrenados(hasta: jueves)), {
        DateTime(2026, 1, 12),
        jueves,
      });
    });

    test('sin datos: vacío', () async {
      expect(valor(await repo.diasEntrenados(hasta: jueves)), isEmpty);
    });
  });

  group('sesiones (spec 007)', () {
    DateTime ene(int d) => DateTime(2026, 1, d);

    test('agrupa por ejercicio y día, en orden, solo las hechas', () async {
      await guardar(ene(15), [
        EjercicioRealizado(
          ejercicio: banca,
          series: const [
            Serie(pesoKg: 62.5, reps: 6, hecha: true),
            Serie(pesoKg: 60, reps: 8, hecha: true),
            Serie(pesoKg: 65, reps: 5),
          ],
        ),
      ]);
      await guardar(ene(8), [
        EjercicioRealizado(
          ejercicio: banca,
          series: const [Serie(pesoKg: 60, reps: 8, hecha: true)],
        ),
        EjercicioRealizado(
          ejercicio: sentadilla,
          series: const [Serie(pesoKg: 100, reps: 5, hecha: true)],
        ),
      ]);
      // Sin series hechas: no es sesión.
      await guardar(ene(20), [
        EjercicioRealizado(ejercicio: banca, series: const [Serie(reps: 8)]),
      ]);

      final sesiones = valor(
        await repo.sesiones(ejercicioIds: [banca.id, sentadilla.id]),
      );
      expect(sesiones[banca.id], [
        SesionEjercicio(
          dia: ene(8),
          series: const [Serie(pesoKg: 60, reps: 8, hecha: true)],
        ),
        SesionEjercicio(
          dia: ene(15),
          series: const [
            Serie(pesoKg: 62.5, reps: 6, hecha: true),
            Serie(pesoKg: 60, reps: 8, hecha: true),
          ],
        ),
      ]);
      expect(sesiones[sentadilla.id], [
        SesionEjercicio(
          dia: ene(8),
          series: const [Serie(pesoKg: 100, reps: 5, hecha: true)],
        ),
      ]);
    });

    test('une el mismo ejercicio repetido en un día', () async {
      await guardar(ene(22), [
        EjercicioRealizado(
          ejercicio: banca,
          series: const [Serie(pesoKg: 65, reps: 3, hecha: true)],
        ),
        EjercicioRealizado(
          ejercicio: sentadilla,
          series: const [Serie(pesoKg: 100, reps: 5, hecha: true)],
        ),
        EjercicioRealizado(
          ejercicio: banca,
          series: const [Serie(pesoKg: 60, reps: 10, hecha: true)],
        ),
      ]);
      final sesiones = valor(await repo.sesiones(ejercicioIds: [banca.id]));
      expect(sesiones[banca.id], [
        SesionEjercicio(
          dia: ene(22),
          series: const [
            Serie(pesoKg: 65, reps: 3, hecha: true),
            Serie(pesoKg: 60, reps: 10, hecha: true),
          ],
        ),
      ]);
      expect(sesiones.containsKey(sentadilla.id), isFalse);
    });

    test('omite los ids sin sesiones e incluye los archivados', () async {
      final propio = valor(
        await ejercicios.crear(nombre: 'Remo T', grupo: GrupoMuscular.espalda),
      );
      await guardar(ene(22), [
        EjercicioRealizado(
          ejercicio: propio,
          series: const [Serie(pesoKg: 40, reps: 10, hecha: true)],
        ),
      ]);
      valor(await ejercicios.borrar(propio.id));
      final sesiones = valor(
        await repo.sesiones(ejercicioIds: [propio.id, banca.id]),
      );
      expect(sesiones.keys, [propio.id]);
      expect(sesiones[propio.id]!.single.dia, ene(22));
    });

    test('lista vacía: mapa vacío', () async {
      expect(valor(await repo.sesiones(ejercicioIds: const [])), isEmpty);
    });
  });

  test('sustituir o borrar la rutina no toca los entrenamientos', () async {
    final rutinas = RutinaRepositoryDrift(database: db);
    await rutinas.crear(
      nombre: 'Fuerza',
      tipo: TipoRutina.semanal,
      fechaInicio: DateTime(2026, 1, 19),
    );
    await rutinas.guardarDia(
      semana: 1,
      diaSemana: DateTime.thursday,
      ejercicios: [
        EjercicioPlanificado(ejercicio: banca, series: 3, repsObjetivo: 10),
      ],
    );
    await guardar(jueves, [
      EjercicioRealizado(
        ejercicio: banca,
        series: const [Serie(pesoKg: 60, reps: 10, hecha: true)],
      ),
    ]);
    final antes = await leer(jueves);

    await rutinas.crear(
      nombre: 'Otra',
      tipo: TipoRutina.mensual,
      fechaInicio: DateTime(2026, 1, 19),
    );
    expect(await leer(jueves), antes);
    await rutinas.borrar();
    expect(await leer(jueves), antes);
  });

  test('un fallo de la base de datos se convierte en Result.error', () async {
    final conSerie = [
      EjercicioRealizado(ejercicio: banca, series: const [Serie(reps: 8)]),
    ];
    await guardar(jueves, conSerie);
    await db.customStatement('DROP TABLE series');
    expect(await repo.obtener(jueves), isA<Error<Entrenamiento?>>());
    expect(
      await repo.guardar(Entrenamiento(dia: jueves, ejercicios: conSerie)),
      isA<Error<void>>(),
    );
    expect(
      await repo.ultimasVeces(ejercicioIds: [banca.id], antesDe: jueves),
      isA<Error<Map<int, UltimaVez>>>(),
    );
    expect(
      await repo.diasEntrenados(hasta: jueves),
      isA<Error<Set<DateTime>>>(),
    );
    expect(
      await repo.sesiones(ejercicioIds: [banca.id]),
      isA<Error<Map<int, List<SesionEjercicio>>>>(),
    );
  });
}
