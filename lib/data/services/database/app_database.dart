/// Base de datos local (drift / SQLite): fuente de verdad de los datos.
///
/// Versión 1 (spec 001): tablas `ejercicios` y `preferencias`. Los
/// ejercicios predefinidos se siembran al abrir la base de datos si
/// faltan, de forma idempotente (plan de la spec 001, §4.5).
library;

import 'package:drift/drift.dart';

import '../../../domain/models/ejercicio_predefinido.dart';
import '../../../domain/models/grupo_muscular.dart';
import '../../../domain/models/unidades.dart';

part 'app_database.g.dart';

/// Ejercicios del catálogo: predefinidos (con `clave`) y propios (con
/// `nombre`).
@DataClassName('EjercicioRow')
class Ejercicios extends Table {
  IntColumn get id => integer().autoIncrement()();

  /// Nombre del valor de `EjercicioPredefinido`; `null` en los propios.
  TextColumn get clave => text().nullable().unique()();

  /// Nombre escrito por el usuario; `null` en los predefinidos.
  TextColumn get nombre => text().nullable()();

  TextColumn get grupo => textEnum<GrupoMuscular>()();

  BoolColumn get archivado => boolean().withDefault(const Constant(false))();

  @override
  List<String> get customConstraints => [
    'CHECK ((clave IS NULL) <> (nombre IS NULL))',
  ];
}

/// Preferencias del usuario: una sola fila con `id = 1`.
@DataClassName('PreferenciaRow')
class TablaPreferencias extends Table {
  @override
  String get tableName => 'preferencias';

  IntColumn get id => integer()();

  TextColumn get unidadPeso => textEnum<UnidadPeso>()();

  TextColumn get unidadMedida => textEnum<UnidadMedida>()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

/// Base de datos de la app.
@DriftDatabase(tables: [Ejercicios, TablaPreferencias])
class AppDatabase extends _$AppDatabase {
  AppDatabase(super.executor);

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) => m.createAll(),
    beforeOpen: (details) async {
      await customStatement('PRAGMA foreign_keys = ON');
      await _sembrarPredefinidos();
    },
  );

  /// Inserta los ejercicios predefinidos que no estén (por su clave).
  Future<void> _sembrarPredefinidos() => batch((b) {
    b.insertAll(ejercicios, [
      for (final predefinido in EjercicioPredefinido.values)
        EjerciciosCompanion.insert(
          clave: Value(predefinido.name),
          grupo: predefinido.grupo,
        ),
    ], mode: InsertMode.insertOrIgnore);
  });
}
