import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gym_coach/data/repositories/medida_repository_drift.dart';
import 'package:gym_coach/data/services/database/app_database.dart';
import 'package:gym_coach/domain/models/medida.dart';
import 'package:gym_coach/domain/models/zona_medida.dart';
import 'package:gym_coach/utils/result.dart';

T valor<T>(Result<T> resultado) => switch (resultado) {
  Ok(:final value) => value,
  Error(:final error) => throw TestFailure('Se esperaba Ok y llegó $error'),
};

void main() {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;

  late AppDatabase db;
  late MedidaRepositoryDrift repo;
  DateTime ene(int d) => DateTime(2026, 1, d);
  Medida m(ZonaMedida zona, int d, double cm) =>
      Medida(zona: zona, dia: ene(d), valorCm: cm);

  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
    repo = MedidaRepositoryDrift(database: db);
  });

  tearDown(() => db.close());

  Future<List<Medida>> listar() async => valor(await repo.listar());

  test('sin medidas: lista vacía', () async {
    expect(await listar(), isEmpty);
  });

  test('una sesión guarda varias zonas; se listan por fecha y zona', () async {
    valor(
      await repo.guardarSesion(ene(22), {
        ZonaMedida.pecho: 101,
        ZonaMedida.cintura: 84.5,
      }),
    );
    valor(await repo.guardarSesion(ene(5), {ZonaMedida.cintura: 86}));
    expect(await listar(), [
      m(ZonaMedida.cintura, 5, 86),
      m(ZonaMedida.pecho, 22, 101),
      m(ZonaMedida.cintura, 22, 84.5),
    ]);
  });

  test('una sesión sustituye una zona del mismo día y añade otra', () async {
    valor(
      await repo.guardarSesion(ene(22), {
        ZonaMedida.cintura: 84.5,
        ZonaMedida.pecho: 101,
      }),
    );
    valor(
      await repo.guardarSesion(ene(22), {
        ZonaMedida.cuello: 38,
        ZonaMedida.cintura: 84,
      }),
    );
    expect(await listar(), [
      m(ZonaMedida.cuello, 22, 38),
      m(ZonaMedida.pecho, 22, 101),
      m(ZonaMedida.cintura, 22, 84),
    ]);
  });

  test('editar cambia el valor y la fecha', () async {
    valor(await repo.guardarSesion(ene(19), {ZonaMedida.cintura: 85.2}));
    valor(
      await repo.guardar(m(ZonaMedida.cintura, 20, 85), sustituye: ene(19)),
    );
    expect(await listar(), [m(ZonaMedida.cintura, 20, 85)]);
  });

  test('mover a una fecha ocupada deja una sola medida', () async {
    valor(
      await repo.guardarSesion(ene(19), {
        ZonaMedida.cintura: 85.2,
        ZonaMedida.pecho: 100,
      }),
    );
    valor(await repo.guardarSesion(ene(22), {ZonaMedida.cintura: 84.5}));
    valor(
      await repo.guardar(m(ZonaMedida.cintura, 22, 85), sustituye: ene(19)),
    );
    expect(await listar(), [
      m(ZonaMedida.pecho, 19, 100),
      m(ZonaMedida.cintura, 22, 85),
    ]);
  });

  test('borrar quita solo esa zona de ese día', () async {
    valor(
      await repo.guardarSesion(ene(22), {
        ZonaMedida.cintura: 84.5,
        ZonaMedida.pecho: 101,
      }),
    );
    valor(await repo.borrar(ZonaMedida.cintura, ene(22)));
    expect(await listar(), [m(ZonaMedida.pecho, 22, 101)]);
  });

  test('una sesión con un valor no positivo no guarda nada', () async {
    final r = await repo.guardarSesion(ene(22), {
      ZonaMedida.cuello: 38,
      ZonaMedida.cintura: 0,
    });
    expect(r, isA<Error<void>>());
    expect(await listar(), isEmpty);
  });

  test('un fallo de la base de datos se convierte en Result.error', () async {
    await db.customStatement('DROP TABLE medidas');
    expect(await repo.listar(), isA<Error<List<Medida>>>());
    expect(
      await repo.guardarSesion(ene(22), {ZonaMedida.cintura: 84}),
      isA<Error<void>>(),
    );
    expect(
      await repo.guardar(m(ZonaMedida.cintura, 22, 84)),
      isA<Error<void>>(),
    );
    expect(await repo.borrar(ZonaMedida.cintura, ene(22)), isA<Error<void>>());
  });
}
