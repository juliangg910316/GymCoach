import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gym_coach/data/repositories/peso_repository_drift.dart';
import 'package:gym_coach/data/services/database/app_database.dart';
import 'package:gym_coach/domain/models/registro_peso.dart';
import 'package:gym_coach/utils/result.dart';

T valor<T>(Result<T> resultado) => switch (resultado) {
  Ok(:final value) => value,
  Error(:final error) => throw TestFailure('Se esperaba Ok y llegó $error'),
};

void main() {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;

  late AppDatabase db;
  late PesoRepositoryDrift repo;
  DateTime ene(int d) => DateTime(2026, 1, d);

  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
    repo = PesoRepositoryDrift(database: db);
  });

  tearDown(() => db.close());

  Future<void> guardar(DateTime dia, double kg, {DateTime? sustituye}) async =>
      valor(
        await repo.guardar(
          RegistroPeso(dia: dia, pesoKg: kg),
          sustituye: sustituye,
        ),
      );

  Future<List<RegistroPeso>> listar() async => valor(await repo.listar());

  test('sin registros: lista vacía', () async {
    expect(await listar(), isEmpty);
  });

  test('guarda y lista en orden de fecha', () async {
    await guardar(ene(15), 79);
    await guardar(DateTime(2025, 12, 20), 81);
    await guardar(ene(22), 78.2);
    expect(await listar(), [
      RegistroPeso(dia: DateTime(2025, 12, 20), pesoKg: 81),
      RegistroPeso(dia: ene(15), pesoKg: 79),
      RegistroPeso(dia: ene(22), pesoKg: 78.2),
    ]);
  });

  test('guardar en un día con registro lo sustituye', () async {
    await guardar(ene(22), 78.2);
    await guardar(ene(22), 77.9);
    expect(await listar(), [RegistroPeso(dia: ene(22), pesoKg: 77.9)]);
  });

  test('editar cambiando la fecha borra la anterior', () async {
    await guardar(ene(20), 78.6);
    await guardar(ene(21), 78.5, sustituye: ene(20));
    expect(await listar(), [RegistroPeso(dia: ene(21), pesoKg: 78.5)]);
  });

  test('mover a un día ocupado deja uno solo', () async {
    await guardar(ene(20), 78.6);
    await guardar(ene(22), 78.2);
    await guardar(ene(22), 78.4, sustituye: ene(20));
    expect(await listar(), [RegistroPeso(dia: ene(22), pesoKg: 78.4)]);
  });

  test('borrar un día', () async {
    await guardar(ene(20), 78.6);
    await guardar(ene(22), 78.2);
    valor(await repo.borrar(ene(20)));
    expect(await listar(), [RegistroPeso(dia: ene(22), pesoKg: 78.2)]);
  });

  test('un fallo de la base de datos se convierte en Result.error', () async {
    await db.customStatement('DROP TABLE registros_peso');
    expect(await repo.listar(), isA<Error<List<RegistroPeso>>>());
    expect(
      await repo.guardar(RegistroPeso(dia: ene(22), pesoKg: 78)),
      isA<Error<void>>(),
    );
    expect(await repo.borrar(ene(22)), isA<Error<void>>());
  });
}
