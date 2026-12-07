/// Base de datos local (drift / SQLite): fuente de verdad de los datos.
///
/// - Versión 1 (spec 001): tablas `ejercicios` y `preferencias`.
/// - Versión 2 (spec 002): tablas `rutinas`, `dias_rutina` y
///   `ejercicios_planificados`.
/// - Versión 3 (cambio de la spec 001): columna `idioma` en `preferencias`.
/// - Versión 4 (spec 003): tablas `entrenamientos`, `ejercicios_realizados`
///   y `series`.
///
/// Los ejercicios predefinidos se siembran al abrir la base de datos si
/// faltan, de forma idempotente (plan de la spec 001, §4.5).
library;

import 'package:drift/drift.dart';

import '../../../domain/models/ejercicio_predefinido.dart';
import '../../../domain/models/grupo_muscular.dart';
import '../../../domain/models/idioma.dart';
import '../../../domain/models/tipo_rutina.dart';
import '../../../domain/models/unidades.dart';
import '../../../domain/models/zona_medida.dart';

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

  /// Idioma elegido en Ajustes (versión 3); `sistema` sigue al del móvil.
  TextColumn get idioma =>
      textEnum<Idioma>().withDefault(Constant(Idioma.sistema.name))();

  /// Peso objetivo en kg (versión 5, spec 005); `null` si no hay.
  RealColumn get pesoObjetivoKg => real().nullable()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

/// La rutina del usuario (el repositorio garantiza que solo hay una).
@DataClassName('RutinaRow')
class Rutinas extends Table {
  IntColumn get id => integer().autoIncrement()();

  TextColumn get nombre => text()();

  TextColumn get tipo => textEnum<TipoRutina>()();

  /// Lunes de inicio del ciclo, como texto `yyyy-MM-dd`.
  TextColumn get fechaInicio => text()();
}

/// Días de entrenamiento de la rutina (los de descanso no tienen fila).
@DataClassName('DiaRutinaRow')
class DiasRutina extends Table {
  IntColumn get id => integer().autoIncrement()();

  IntColumn get rutinaId =>
      integer().references(Rutinas, #id, onDelete: KeyAction.cascade)();

  IntColumn get semana => integer()();

  /// 1 = lunes … 7 = domingo.
  IntColumn get diaSemana => integer()();

  TextColumn get nombre => text().nullable()();

  @override
  List<Set<Column<Object>>> get uniqueKeys => [
    {rutinaId, semana, diaSemana},
  ];

  @override
  List<String> get customConstraints => [
    'CHECK (semana BETWEEN 1 AND 4)',
    'CHECK (dia_semana BETWEEN 1 AND 7)',
  ];
}

/// Ejercicios de cada día de la rutina, en orden.
@DataClassName('EjercicioPlanificadoRow')
class EjerciciosPlanificados extends Table {
  IntColumn get id => integer().autoIncrement()();

  IntColumn get diaRutinaId =>
      integer().references(DiasRutina, #id, onDelete: KeyAction.cascade)();

  /// Sin cascada: un ejercicio en uso se archiva, nunca se elimina.
  IntColumn get ejercicioId => integer().references(Ejercicios, #id)();

  IntColumn get orden => integer()();

  IntColumn get series => integer()();

  IntColumn get repsObjetivo => integer()();

  RealColumn get pesoObjetivoKg => real().nullable()();

  @override
  List<String> get customConstraints => [
    'CHECK (series BETWEEN 1 AND 10)',
    'CHECK (reps_objetivo BETWEEN 1 AND 100)',
    'CHECK (peso_objetivo_kg IS NULL OR peso_objetivo_kg >= 0)',
  ];
}

/// Entrenamiento de un día. Un día guardado sin ejercicios conserva su
/// fila (plan de la spec 003, D-6).
@DataClassName('EntrenamientoRow')
class Entrenamientos extends Table {
  IntColumn get id => integer().autoIncrement()();

  /// Fecha local como texto `yyyy-MM-dd`.
  TextColumn get dia => text().unique()();
}

/// Peso corporal: uno por día (spec 005, D-1). El rango lo valida el
/// dominio; aquí solo se exige que sea positivo (D-4).
@DataClassName('RegistroPesoRow')
class RegistrosPeso extends Table {
  IntColumn get id => integer().autoIncrement()();

  /// Fecha local como texto `yyyy-MM-dd`.
  TextColumn get dia => text().unique()();

  RealColumn get pesoKg => real()();

  @override
  List<String> get customConstraints => ['CHECK (peso_kg > 0)'];
}

/// Medidas corporales: una por zona y día (spec 006, D-1). El rango lo
/// valida el dominio; aquí solo se exige que sea positiva.
@DataClassName('MedidaRow')
class Medidas extends Table {
  IntColumn get id => integer().autoIncrement()();

  TextColumn get zona => textEnum<ZonaMedida>()();

  /// Fecha local como texto `yyyy-MM-dd`.
  TextColumn get dia => text()();

  RealColumn get valorCm => real()();

  @override
  List<Set<Column<Object>>> get uniqueKeys => [
    {zona, dia},
  ];

  @override
  List<String> get customConstraints => ['CHECK (valor_cm > 0)'];
}

/// Ejercicios de cada entrenamiento, en orden.
@DataClassName('EjercicioRealizadoRow')
class EjerciciosRealizados extends Table {
  IntColumn get id => integer().autoIncrement()();

  IntColumn get entrenamientoId =>
      integer().references(Entrenamientos, #id, onDelete: KeyAction.cascade)();

  /// Sin cascada: un ejercicio en uso se archiva, nunca se elimina.
  IntColumn get ejercicioId => integer().references(Ejercicios, #id)();

  IntColumn get orden => integer()();
}

/// Series de cada ejercicio realizado, en orden.
@DataClassName('SerieRow')
class SeriesRealizadas extends Table {
  @override
  String get tableName => 'series';

  IntColumn get id => integer().autoIncrement()();

  IntColumn get ejercicioRealizadoId => integer().references(
    EjerciciosRealizados,
    #id,
    onDelete: KeyAction.cascade,
  )();

  IntColumn get orden => integer()();

  /// Peso en kg; 0 es peso corporal.
  RealColumn get pesoKg => real()();

  IntColumn get reps => integer()();

  BoolColumn get hecha => boolean().withDefault(const Constant(false))();

  @override
  List<String> get customConstraints => [
    'CHECK (peso_kg >= 0)',
    'CHECK (reps BETWEEN 1 AND 100)',
  ];
}

/// Base de datos de la app.
@DriftDatabase(
  tables: [
    Ejercicios,
    TablaPreferencias,
    Rutinas,
    DiasRutina,
    EjerciciosPlanificados,
    Entrenamientos,
    EjerciciosRealizados,
    SeriesRealizadas,
    RegistrosPeso,
    Medidas,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase(super.executor);

  @override
  int get schemaVersion => 6;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) => m.createAll(),
    onUpgrade: (m, from, to) async {
      if (from < 2) {
        // Spec 002: rutinas. No toca las tablas de la versión 1.
        await m.createTable(rutinas);
        await m.createTable(diasRutina);
        await m.createTable(ejerciciosPlanificados);
      }
      if (from < 3) {
        // Selector de idioma (spec 001, RF-36): las filas existentes quedan
        // con 'sistema', el comportamiento de siempre.
        await m.addColumn(tablaPreferencias, tablaPreferencias.idioma);
      }
      if (from < 4) {
        // Spec 003: entrenamientos. No toca las tablas anteriores.
        await m.createTable(entrenamientos);
        await m.createTable(ejerciciosRealizados);
        await m.createTable(seriesRealizadas);
      }
      if (from < 5) {
        // Spec 005: peso corporal y objetivo. No toca nada anterior; las
        // preferencias existentes quedan sin objetivo.
        await m.createTable(registrosPeso);
        await m.addColumn(tablaPreferencias, tablaPreferencias.pesoObjetivoKg);
      }
      if (from < 6) {
        // Spec 006: medidas corporales. No toca nada anterior.
        await m.createTable(medidas);
      }
    },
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
