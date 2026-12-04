// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $EjerciciosTable extends Ejercicios
    with TableInfo<$EjerciciosTable, EjercicioRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $EjerciciosTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _claveMeta = const VerificationMeta('clave');
  @override
  late final GeneratedColumn<String> clave = GeneratedColumn<String>(
    'clave',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _nombreMeta = const VerificationMeta('nombre');
  @override
  late final GeneratedColumn<String> nombre = GeneratedColumn<String>(
    'nombre',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  late final GeneratedColumnWithTypeConverter<GrupoMuscular, String> grupo =
      GeneratedColumn<String>(
        'grupo',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<GrupoMuscular>($EjerciciosTable.$convertergrupo);
  static const VerificationMeta _archivadoMeta = const VerificationMeta(
    'archivado',
  );
  @override
  late final GeneratedColumn<bool> archivado = GeneratedColumn<bool>(
    'archivado',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("archivado" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [id, clave, nombre, grupo, archivado];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'ejercicios';
  @override
  VerificationContext validateIntegrity(
    Insertable<EjercicioRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('clave')) {
      context.handle(
        _claveMeta,
        clave.isAcceptableOrUnknown(data['clave']!, _claveMeta),
      );
    }
    if (data.containsKey('nombre')) {
      context.handle(
        _nombreMeta,
        nombre.isAcceptableOrUnknown(data['nombre']!, _nombreMeta),
      );
    }
    if (data.containsKey('archivado')) {
      context.handle(
        _archivadoMeta,
        archivado.isAcceptableOrUnknown(data['archivado']!, _archivadoMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  EjercicioRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return EjercicioRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      clave: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}clave'],
      ),
      nombre: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nombre'],
      ),
      grupo: $EjerciciosTable.$convertergrupo.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}grupo'],
        )!,
      ),
      archivado: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}archivado'],
      )!,
    );
  }

  @override
  $EjerciciosTable createAlias(String alias) {
    return $EjerciciosTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<GrupoMuscular, String, String> $convertergrupo =
      const EnumNameConverter<GrupoMuscular>(GrupoMuscular.values);
}

class EjercicioRow extends DataClass implements Insertable<EjercicioRow> {
  final int id;

  /// Nombre del valor de `EjercicioPredefinido`; `null` en los propios.
  final String? clave;

  /// Nombre escrito por el usuario; `null` en los predefinidos.
  final String? nombre;
  final GrupoMuscular grupo;
  final bool archivado;
  const EjercicioRow({
    required this.id,
    this.clave,
    this.nombre,
    required this.grupo,
    required this.archivado,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    if (!nullToAbsent || clave != null) {
      map['clave'] = Variable<String>(clave);
    }
    if (!nullToAbsent || nombre != null) {
      map['nombre'] = Variable<String>(nombre);
    }
    {
      map['grupo'] = Variable<String>(
        $EjerciciosTable.$convertergrupo.toSql(grupo),
      );
    }
    map['archivado'] = Variable<bool>(archivado);
    return map;
  }

  EjerciciosCompanion toCompanion(bool nullToAbsent) {
    return EjerciciosCompanion(
      id: Value(id),
      clave: clave == null && nullToAbsent
          ? const Value.absent()
          : Value(clave),
      nombre: nombre == null && nullToAbsent
          ? const Value.absent()
          : Value(nombre),
      grupo: Value(grupo),
      archivado: Value(archivado),
    );
  }

  factory EjercicioRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return EjercicioRow(
      id: serializer.fromJson<int>(json['id']),
      clave: serializer.fromJson<String?>(json['clave']),
      nombre: serializer.fromJson<String?>(json['nombre']),
      grupo: $EjerciciosTable.$convertergrupo.fromJson(
        serializer.fromJson<String>(json['grupo']),
      ),
      archivado: serializer.fromJson<bool>(json['archivado']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'clave': serializer.toJson<String?>(clave),
      'nombre': serializer.toJson<String?>(nombre),
      'grupo': serializer.toJson<String>(
        $EjerciciosTable.$convertergrupo.toJson(grupo),
      ),
      'archivado': serializer.toJson<bool>(archivado),
    };
  }

  EjercicioRow copyWith({
    int? id,
    Value<String?> clave = const Value.absent(),
    Value<String?> nombre = const Value.absent(),
    GrupoMuscular? grupo,
    bool? archivado,
  }) => EjercicioRow(
    id: id ?? this.id,
    clave: clave.present ? clave.value : this.clave,
    nombre: nombre.present ? nombre.value : this.nombre,
    grupo: grupo ?? this.grupo,
    archivado: archivado ?? this.archivado,
  );
  EjercicioRow copyWithCompanion(EjerciciosCompanion data) {
    return EjercicioRow(
      id: data.id.present ? data.id.value : this.id,
      clave: data.clave.present ? data.clave.value : this.clave,
      nombre: data.nombre.present ? data.nombre.value : this.nombre,
      grupo: data.grupo.present ? data.grupo.value : this.grupo,
      archivado: data.archivado.present ? data.archivado.value : this.archivado,
    );
  }

  @override
  String toString() {
    return (StringBuffer('EjercicioRow(')
          ..write('id: $id, ')
          ..write('clave: $clave, ')
          ..write('nombre: $nombre, ')
          ..write('grupo: $grupo, ')
          ..write('archivado: $archivado')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, clave, nombre, grupo, archivado);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is EjercicioRow &&
          other.id == this.id &&
          other.clave == this.clave &&
          other.nombre == this.nombre &&
          other.grupo == this.grupo &&
          other.archivado == this.archivado);
}

class EjerciciosCompanion extends UpdateCompanion<EjercicioRow> {
  final Value<int> id;
  final Value<String?> clave;
  final Value<String?> nombre;
  final Value<GrupoMuscular> grupo;
  final Value<bool> archivado;
  const EjerciciosCompanion({
    this.id = const Value.absent(),
    this.clave = const Value.absent(),
    this.nombre = const Value.absent(),
    this.grupo = const Value.absent(),
    this.archivado = const Value.absent(),
  });
  EjerciciosCompanion.insert({
    this.id = const Value.absent(),
    this.clave = const Value.absent(),
    this.nombre = const Value.absent(),
    required GrupoMuscular grupo,
    this.archivado = const Value.absent(),
  }) : grupo = Value(grupo);
  static Insertable<EjercicioRow> custom({
    Expression<int>? id,
    Expression<String>? clave,
    Expression<String>? nombre,
    Expression<String>? grupo,
    Expression<bool>? archivado,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (clave != null) 'clave': clave,
      if (nombre != null) 'nombre': nombre,
      if (grupo != null) 'grupo': grupo,
      if (archivado != null) 'archivado': archivado,
    });
  }

  EjerciciosCompanion copyWith({
    Value<int>? id,
    Value<String?>? clave,
    Value<String?>? nombre,
    Value<GrupoMuscular>? grupo,
    Value<bool>? archivado,
  }) {
    return EjerciciosCompanion(
      id: id ?? this.id,
      clave: clave ?? this.clave,
      nombre: nombre ?? this.nombre,
      grupo: grupo ?? this.grupo,
      archivado: archivado ?? this.archivado,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (clave.present) {
      map['clave'] = Variable<String>(clave.value);
    }
    if (nombre.present) {
      map['nombre'] = Variable<String>(nombre.value);
    }
    if (grupo.present) {
      map['grupo'] = Variable<String>(
        $EjerciciosTable.$convertergrupo.toSql(grupo.value),
      );
    }
    if (archivado.present) {
      map['archivado'] = Variable<bool>(archivado.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('EjerciciosCompanion(')
          ..write('id: $id, ')
          ..write('clave: $clave, ')
          ..write('nombre: $nombre, ')
          ..write('grupo: $grupo, ')
          ..write('archivado: $archivado')
          ..write(')'))
        .toString();
  }
}

class $TablaPreferenciasTable extends TablaPreferencias
    with TableInfo<$TablaPreferenciasTable, PreferenciaRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TablaPreferenciasTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  @override
  late final GeneratedColumnWithTypeConverter<UnidadPeso, String> unidadPeso =
      GeneratedColumn<String>(
        'unidad_peso',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<UnidadPeso>($TablaPreferenciasTable.$converterunidadPeso);
  @override
  late final GeneratedColumnWithTypeConverter<UnidadMedida, String>
  unidadMedida = GeneratedColumn<String>(
    'unidad_medida',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  ).withConverter<UnidadMedida>($TablaPreferenciasTable.$converterunidadMedida);
  @override
  List<GeneratedColumn> get $columns => [id, unidadPeso, unidadMedida];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'preferencias';
  @override
  VerificationContext validateIntegrity(
    Insertable<PreferenciaRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PreferenciaRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PreferenciaRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      unidadPeso: $TablaPreferenciasTable.$converterunidadPeso.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}unidad_peso'],
        )!,
      ),
      unidadMedida: $TablaPreferenciasTable.$converterunidadMedida.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}unidad_medida'],
        )!,
      ),
    );
  }

  @override
  $TablaPreferenciasTable createAlias(String alias) {
    return $TablaPreferenciasTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<UnidadPeso, String, String> $converterunidadPeso =
      const EnumNameConverter<UnidadPeso>(UnidadPeso.values);
  static JsonTypeConverter2<UnidadMedida, String, String>
  $converterunidadMedida = const EnumNameConverter<UnidadMedida>(
    UnidadMedida.values,
  );
}

class PreferenciaRow extends DataClass implements Insertable<PreferenciaRow> {
  final int id;
  final UnidadPeso unidadPeso;
  final UnidadMedida unidadMedida;
  const PreferenciaRow({
    required this.id,
    required this.unidadPeso,
    required this.unidadMedida,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    {
      map['unidad_peso'] = Variable<String>(
        $TablaPreferenciasTable.$converterunidadPeso.toSql(unidadPeso),
      );
    }
    {
      map['unidad_medida'] = Variable<String>(
        $TablaPreferenciasTable.$converterunidadMedida.toSql(unidadMedida),
      );
    }
    return map;
  }

  TablaPreferenciasCompanion toCompanion(bool nullToAbsent) {
    return TablaPreferenciasCompanion(
      id: Value(id),
      unidadPeso: Value(unidadPeso),
      unidadMedida: Value(unidadMedida),
    );
  }

  factory PreferenciaRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PreferenciaRow(
      id: serializer.fromJson<int>(json['id']),
      unidadPeso: $TablaPreferenciasTable.$converterunidadPeso.fromJson(
        serializer.fromJson<String>(json['unidadPeso']),
      ),
      unidadMedida: $TablaPreferenciasTable.$converterunidadMedida.fromJson(
        serializer.fromJson<String>(json['unidadMedida']),
      ),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'unidadPeso': serializer.toJson<String>(
        $TablaPreferenciasTable.$converterunidadPeso.toJson(unidadPeso),
      ),
      'unidadMedida': serializer.toJson<String>(
        $TablaPreferenciasTable.$converterunidadMedida.toJson(unidadMedida),
      ),
    };
  }

  PreferenciaRow copyWith({
    int? id,
    UnidadPeso? unidadPeso,
    UnidadMedida? unidadMedida,
  }) => PreferenciaRow(
    id: id ?? this.id,
    unidadPeso: unidadPeso ?? this.unidadPeso,
    unidadMedida: unidadMedida ?? this.unidadMedida,
  );
  PreferenciaRow copyWithCompanion(TablaPreferenciasCompanion data) {
    return PreferenciaRow(
      id: data.id.present ? data.id.value : this.id,
      unidadPeso: data.unidadPeso.present
          ? data.unidadPeso.value
          : this.unidadPeso,
      unidadMedida: data.unidadMedida.present
          ? data.unidadMedida.value
          : this.unidadMedida,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PreferenciaRow(')
          ..write('id: $id, ')
          ..write('unidadPeso: $unidadPeso, ')
          ..write('unidadMedida: $unidadMedida')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, unidadPeso, unidadMedida);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PreferenciaRow &&
          other.id == this.id &&
          other.unidadPeso == this.unidadPeso &&
          other.unidadMedida == this.unidadMedida);
}

class TablaPreferenciasCompanion extends UpdateCompanion<PreferenciaRow> {
  final Value<int> id;
  final Value<UnidadPeso> unidadPeso;
  final Value<UnidadMedida> unidadMedida;
  const TablaPreferenciasCompanion({
    this.id = const Value.absent(),
    this.unidadPeso = const Value.absent(),
    this.unidadMedida = const Value.absent(),
  });
  TablaPreferenciasCompanion.insert({
    this.id = const Value.absent(),
    required UnidadPeso unidadPeso,
    required UnidadMedida unidadMedida,
  }) : unidadPeso = Value(unidadPeso),
       unidadMedida = Value(unidadMedida);
  static Insertable<PreferenciaRow> custom({
    Expression<int>? id,
    Expression<String>? unidadPeso,
    Expression<String>? unidadMedida,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (unidadPeso != null) 'unidad_peso': unidadPeso,
      if (unidadMedida != null) 'unidad_medida': unidadMedida,
    });
  }

  TablaPreferenciasCompanion copyWith({
    Value<int>? id,
    Value<UnidadPeso>? unidadPeso,
    Value<UnidadMedida>? unidadMedida,
  }) {
    return TablaPreferenciasCompanion(
      id: id ?? this.id,
      unidadPeso: unidadPeso ?? this.unidadPeso,
      unidadMedida: unidadMedida ?? this.unidadMedida,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (unidadPeso.present) {
      map['unidad_peso'] = Variable<String>(
        $TablaPreferenciasTable.$converterunidadPeso.toSql(unidadPeso.value),
      );
    }
    if (unidadMedida.present) {
      map['unidad_medida'] = Variable<String>(
        $TablaPreferenciasTable.$converterunidadMedida.toSql(
          unidadMedida.value,
        ),
      );
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TablaPreferenciasCompanion(')
          ..write('id: $id, ')
          ..write('unidadPeso: $unidadPeso, ')
          ..write('unidadMedida: $unidadMedida')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $EjerciciosTable ejercicios = $EjerciciosTable(this);
  late final $TablaPreferenciasTable tablaPreferencias =
      $TablaPreferenciasTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    ejercicios,
    tablaPreferencias,
  ];
}

typedef $$EjerciciosTableCreateCompanionBuilder = EjerciciosCompanion Function({
  Value<int> id,
  Value<String?> clave,
  Value<String?> nombre,
  required GrupoMuscular grupo,
  Value<bool> archivado,
});
typedef $$EjerciciosTableUpdateCompanionBuilder = EjerciciosCompanion Function({
  Value<int> id,
  Value<String?> clave,
  Value<String?> nombre,
  Value<GrupoMuscular> grupo,
  Value<bool> archivado,
});

class $$EjerciciosTableFilterComposer
    extends Composer<_$AppDatabase, $EjerciciosTable> {
  $$EjerciciosTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get clave => $composableBuilder(
    column: $table.clave,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nombre => $composableBuilder(
    column: $table.nombre,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<GrupoMuscular, GrupoMuscular, String>
  get grupo => $composableBuilder(
    column: $table.grupo,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<bool> get archivado => $composableBuilder(
    column: $table.archivado,
    builder: (column) => ColumnFilters(column),
  );
}

class $$EjerciciosTableOrderingComposer
    extends Composer<_$AppDatabase, $EjerciciosTable> {
  $$EjerciciosTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get clave => $composableBuilder(
    column: $table.clave,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nombre => $composableBuilder(
    column: $table.nombre,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get grupo => $composableBuilder(
    column: $table.grupo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get archivado => $composableBuilder(
    column: $table.archivado,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$EjerciciosTableAnnotationComposer
    extends Composer<_$AppDatabase, $EjerciciosTable> {
  $$EjerciciosTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get clave =>
      $composableBuilder(column: $table.clave, builder: (column) => column);

  GeneratedColumn<String> get nombre =>
      $composableBuilder(column: $table.nombre, builder: (column) => column);

  GeneratedColumnWithTypeConverter<GrupoMuscular, String> get grupo =>
      $composableBuilder(column: $table.grupo, builder: (column) => column);

  GeneratedColumn<bool> get archivado =>
      $composableBuilder(column: $table.archivado, builder: (column) => column);
}

class $$EjerciciosTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $EjerciciosTable,
          EjercicioRow,
          $$EjerciciosTableFilterComposer,
          $$EjerciciosTableOrderingComposer,
          $$EjerciciosTableAnnotationComposer,
          $$EjerciciosTableCreateCompanionBuilder,
          $$EjerciciosTableUpdateCompanionBuilder,
          (
            EjercicioRow,
            BaseReferences<_$AppDatabase, $EjerciciosTable, EjercicioRow>,
          ),
          EjercicioRow,
          PrefetchHooks Function()
        > {
  $$EjerciciosTableTableManager(_$AppDatabase db, $EjerciciosTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$EjerciciosTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$EjerciciosTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$EjerciciosTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String?> clave = const Value.absent(),
                Value<String?> nombre = const Value.absent(),
                Value<GrupoMuscular> grupo = const Value.absent(),
                Value<bool> archivado = const Value.absent(),
              }) => EjerciciosCompanion(
                id: id,
                clave: clave,
                nombre: nombre,
                grupo: grupo,
                archivado: archivado,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String?> clave = const Value.absent(),
                Value<String?> nombre = const Value.absent(),
                required GrupoMuscular grupo,
                Value<bool> archivado = const Value.absent(),
              }) => EjerciciosCompanion.insert(
                id: id,
                clave: clave,
                nombre: nombre,
                grupo: grupo,
                archivado: archivado,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$EjerciciosTable, EjercicioRow>(table),
                  BaseReferences<_$AppDatabase, $EjerciciosTable, EjercicioRow>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$EjerciciosTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $EjerciciosTable,
      EjercicioRow,
      $$EjerciciosTableFilterComposer,
      $$EjerciciosTableOrderingComposer,
      $$EjerciciosTableAnnotationComposer,
      $$EjerciciosTableCreateCompanionBuilder,
      $$EjerciciosTableUpdateCompanionBuilder,
      (
        EjercicioRow,
        BaseReferences<_$AppDatabase, $EjerciciosTable, EjercicioRow>,
      ),
      EjercicioRow,
      PrefetchHooks Function()
    >;
typedef $$TablaPreferenciasTableCreateCompanionBuilder =
    TablaPreferenciasCompanion Function({
      Value<int> id,
      required UnidadPeso unidadPeso,
      required UnidadMedida unidadMedida,
    });
typedef $$TablaPreferenciasTableUpdateCompanionBuilder =
    TablaPreferenciasCompanion Function({
      Value<int> id,
      Value<UnidadPeso> unidadPeso,
      Value<UnidadMedida> unidadMedida,
    });

class $$TablaPreferenciasTableFilterComposer
    extends Composer<_$AppDatabase, $TablaPreferenciasTable> {
  $$TablaPreferenciasTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<UnidadPeso, UnidadPeso, String>
  get unidadPeso => $composableBuilder(
    column: $table.unidadPeso,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnWithTypeConverterFilters<UnidadMedida, UnidadMedida, String>
  get unidadMedida => $composableBuilder(
    column: $table.unidadMedida,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );
}

class $$TablaPreferenciasTableOrderingComposer
    extends Composer<_$AppDatabase, $TablaPreferenciasTable> {
  $$TablaPreferenciasTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get unidadPeso => $composableBuilder(
    column: $table.unidadPeso,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get unidadMedida => $composableBuilder(
    column: $table.unidadMedida,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$TablaPreferenciasTableAnnotationComposer
    extends Composer<_$AppDatabase, $TablaPreferenciasTable> {
  $$TablaPreferenciasTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumnWithTypeConverter<UnidadPeso, String> get unidadPeso =>
      $composableBuilder(
        column: $table.unidadPeso,
        builder: (column) => column,
      );

  GeneratedColumnWithTypeConverter<UnidadMedida, String> get unidadMedida =>
      $composableBuilder(
        column: $table.unidadMedida,
        builder: (column) => column,
      );
}

class $$TablaPreferenciasTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TablaPreferenciasTable,
          PreferenciaRow,
          $$TablaPreferenciasTableFilterComposer,
          $$TablaPreferenciasTableOrderingComposer,
          $$TablaPreferenciasTableAnnotationComposer,
          $$TablaPreferenciasTableCreateCompanionBuilder,
          $$TablaPreferenciasTableUpdateCompanionBuilder,
          (
            PreferenciaRow,
            BaseReferences<
              _$AppDatabase,
              $TablaPreferenciasTable,
              PreferenciaRow
            >,
          ),
          PreferenciaRow,
          PrefetchHooks Function()
        > {
  $$TablaPreferenciasTableTableManager(
    _$AppDatabase db,
    $TablaPreferenciasTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TablaPreferenciasTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TablaPreferenciasTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TablaPreferenciasTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<UnidadPeso> unidadPeso = const Value.absent(),
                Value<UnidadMedida> unidadMedida = const Value.absent(),
              }) => TablaPreferenciasCompanion(
                id: id,
                unidadPeso: unidadPeso,
                unidadMedida: unidadMedida,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required UnidadPeso unidadPeso,
                required UnidadMedida unidadMedida,
              }) => TablaPreferenciasCompanion.insert(
                id: id,
                unidadPeso: unidadPeso,
                unidadMedida: unidadMedida,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$TablaPreferenciasTable, PreferenciaRow>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $TablaPreferenciasTable,
                    PreferenciaRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$TablaPreferenciasTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TablaPreferenciasTable,
      PreferenciaRow,
      $$TablaPreferenciasTableFilterComposer,
      $$TablaPreferenciasTableOrderingComposer,
      $$TablaPreferenciasTableAnnotationComposer,
      $$TablaPreferenciasTableCreateCompanionBuilder,
      $$TablaPreferenciasTableUpdateCompanionBuilder,
      (
        PreferenciaRow,
        BaseReferences<_$AppDatabase, $TablaPreferenciasTable, PreferenciaRow>,
      ),
      PreferenciaRow,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$EjerciciosTableTableManager get ejercicios =>
      $$EjerciciosTableTableManager(_db, _db.ejercicios);
  $$TablaPreferenciasTableTableManager get tablaPreferencias =>
      $$TablaPreferenciasTableTableManager(_db, _db.tablaPreferencias);
}
