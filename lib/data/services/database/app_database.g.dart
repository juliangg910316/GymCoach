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
  late final GeneratedColumnWithTypeConverter<Idioma, String> idioma =
      GeneratedColumn<String>(
        'idioma',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: Constant(Idioma.sistema.name),
      ).withConverter<Idioma>($TablaPreferenciasTable.$converteridioma);
  static const VerificationMeta _pesoObjetivoKgMeta = const VerificationMeta(
    'pesoObjetivoKg',
  );
  @override
  late final GeneratedColumn<double> pesoObjetivoKg = GeneratedColumn<double>(
    'peso_objetivo_kg',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    unidadPeso,
    unidadMedida,
    idioma,
    pesoObjetivoKg,
  ];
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
    if (data.containsKey('peso_objetivo_kg')) {
      context.handle(
        _pesoObjetivoKgMeta,
        pesoObjetivoKg.isAcceptableOrUnknown(
          data['peso_objetivo_kg']!,
          _pesoObjetivoKgMeta,
        ),
      );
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
      idioma: $TablaPreferenciasTable.$converteridioma.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}idioma'],
        )!,
      ),
      pesoObjetivoKg: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}peso_objetivo_kg'],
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
  static JsonTypeConverter2<Idioma, String, String> $converteridioma =
      const EnumNameConverter<Idioma>(Idioma.values);
}

class PreferenciaRow extends DataClass implements Insertable<PreferenciaRow> {
  final int id;
  final UnidadPeso unidadPeso;
  final UnidadMedida unidadMedida;

  /// Idioma elegido en Ajustes (versión 3); `sistema` sigue al del móvil.
  final Idioma idioma;

  /// Peso objetivo en kg (versión 5, spec 005); `null` si no hay.
  final double? pesoObjetivoKg;
  const PreferenciaRow({
    required this.id,
    required this.unidadPeso,
    required this.unidadMedida,
    required this.idioma,
    this.pesoObjetivoKg,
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
    {
      map['idioma'] = Variable<String>(
        $TablaPreferenciasTable.$converteridioma.toSql(idioma),
      );
    }
    if (!nullToAbsent || pesoObjetivoKg != null) {
      map['peso_objetivo_kg'] = Variable<double>(pesoObjetivoKg);
    }
    return map;
  }

  TablaPreferenciasCompanion toCompanion(bool nullToAbsent) {
    return TablaPreferenciasCompanion(
      id: Value(id),
      unidadPeso: Value(unidadPeso),
      unidadMedida: Value(unidadMedida),
      idioma: Value(idioma),
      pesoObjetivoKg: pesoObjetivoKg == null && nullToAbsent
          ? const Value.absent()
          : Value(pesoObjetivoKg),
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
      idioma: $TablaPreferenciasTable.$converteridioma.fromJson(
        serializer.fromJson<String>(json['idioma']),
      ),
      pesoObjetivoKg: serializer.fromJson<double?>(json['pesoObjetivoKg']),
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
      'idioma': serializer.toJson<String>(
        $TablaPreferenciasTable.$converteridioma.toJson(idioma),
      ),
      'pesoObjetivoKg': serializer.toJson<double?>(pesoObjetivoKg),
    };
  }

  PreferenciaRow copyWith({
    int? id,
    UnidadPeso? unidadPeso,
    UnidadMedida? unidadMedida,
    Idioma? idioma,
    Value<double?> pesoObjetivoKg = const Value.absent(),
  }) => PreferenciaRow(
    id: id ?? this.id,
    unidadPeso: unidadPeso ?? this.unidadPeso,
    unidadMedida: unidadMedida ?? this.unidadMedida,
    idioma: idioma ?? this.idioma,
    pesoObjetivoKg: pesoObjetivoKg.present
        ? pesoObjetivoKg.value
        : this.pesoObjetivoKg,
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
      idioma: data.idioma.present ? data.idioma.value : this.idioma,
      pesoObjetivoKg: data.pesoObjetivoKg.present
          ? data.pesoObjetivoKg.value
          : this.pesoObjetivoKg,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PreferenciaRow(')
          ..write('id: $id, ')
          ..write('unidadPeso: $unidadPeso, ')
          ..write('unidadMedida: $unidadMedida, ')
          ..write('idioma: $idioma, ')
          ..write('pesoObjetivoKg: $pesoObjetivoKg')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, unidadPeso, unidadMedida, idioma, pesoObjetivoKg);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PreferenciaRow &&
          other.id == this.id &&
          other.unidadPeso == this.unidadPeso &&
          other.unidadMedida == this.unidadMedida &&
          other.idioma == this.idioma &&
          other.pesoObjetivoKg == this.pesoObjetivoKg);
}

class TablaPreferenciasCompanion extends UpdateCompanion<PreferenciaRow> {
  final Value<int> id;
  final Value<UnidadPeso> unidadPeso;
  final Value<UnidadMedida> unidadMedida;
  final Value<Idioma> idioma;
  final Value<double?> pesoObjetivoKg;
  const TablaPreferenciasCompanion({
    this.id = const Value.absent(),
    this.unidadPeso = const Value.absent(),
    this.unidadMedida = const Value.absent(),
    this.idioma = const Value.absent(),
    this.pesoObjetivoKg = const Value.absent(),
  });
  TablaPreferenciasCompanion.insert({
    this.id = const Value.absent(),
    required UnidadPeso unidadPeso,
    required UnidadMedida unidadMedida,
    this.idioma = const Value.absent(),
    this.pesoObjetivoKg = const Value.absent(),
  }) : unidadPeso = Value(unidadPeso),
       unidadMedida = Value(unidadMedida);
  static Insertable<PreferenciaRow> custom({
    Expression<int>? id,
    Expression<String>? unidadPeso,
    Expression<String>? unidadMedida,
    Expression<String>? idioma,
    Expression<double>? pesoObjetivoKg,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (unidadPeso != null) 'unidad_peso': unidadPeso,
      if (unidadMedida != null) 'unidad_medida': unidadMedida,
      if (idioma != null) 'idioma': idioma,
      if (pesoObjetivoKg != null) 'peso_objetivo_kg': pesoObjetivoKg,
    });
  }

  TablaPreferenciasCompanion copyWith({
    Value<int>? id,
    Value<UnidadPeso>? unidadPeso,
    Value<UnidadMedida>? unidadMedida,
    Value<Idioma>? idioma,
    Value<double?>? pesoObjetivoKg,
  }) {
    return TablaPreferenciasCompanion(
      id: id ?? this.id,
      unidadPeso: unidadPeso ?? this.unidadPeso,
      unidadMedida: unidadMedida ?? this.unidadMedida,
      idioma: idioma ?? this.idioma,
      pesoObjetivoKg: pesoObjetivoKg ?? this.pesoObjetivoKg,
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
    if (idioma.present) {
      map['idioma'] = Variable<String>(
        $TablaPreferenciasTable.$converteridioma.toSql(idioma.value),
      );
    }
    if (pesoObjetivoKg.present) {
      map['peso_objetivo_kg'] = Variable<double>(pesoObjetivoKg.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TablaPreferenciasCompanion(')
          ..write('id: $id, ')
          ..write('unidadPeso: $unidadPeso, ')
          ..write('unidadMedida: $unidadMedida, ')
          ..write('idioma: $idioma, ')
          ..write('pesoObjetivoKg: $pesoObjetivoKg')
          ..write(')'))
        .toString();
  }
}

class $RutinasTable extends Rutinas with TableInfo<$RutinasTable, RutinaRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RutinasTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _nombreMeta = const VerificationMeta('nombre');
  @override
  late final GeneratedColumn<String> nombre = GeneratedColumn<String>(
    'nombre',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<TipoRutina, String> tipo =
      GeneratedColumn<String>(
        'tipo',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<TipoRutina>($RutinasTable.$convertertipo);
  static const VerificationMeta _fechaInicioMeta = const VerificationMeta(
    'fechaInicio',
  );
  @override
  late final GeneratedColumn<String> fechaInicio = GeneratedColumn<String>(
    'fecha_inicio',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, nombre, tipo, fechaInicio];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'rutinas';
  @override
  VerificationContext validateIntegrity(
    Insertable<RutinaRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('nombre')) {
      context.handle(
        _nombreMeta,
        nombre.isAcceptableOrUnknown(data['nombre']!, _nombreMeta),
      );
    } else if (isInserting) {
      context.missing(_nombreMeta);
    }
    if (data.containsKey('fecha_inicio')) {
      context.handle(
        _fechaInicioMeta,
        fechaInicio.isAcceptableOrUnknown(
          data['fecha_inicio']!,
          _fechaInicioMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_fechaInicioMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  RutinaRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return RutinaRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      nombre: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nombre'],
      )!,
      tipo: $RutinasTable.$convertertipo.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}tipo'],
        )!,
      ),
      fechaInicio: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}fecha_inicio'],
      )!,
    );
  }

  @override
  $RutinasTable createAlias(String alias) {
    return $RutinasTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<TipoRutina, String, String> $convertertipo =
      const EnumNameConverter<TipoRutina>(TipoRutina.values);
}

class RutinaRow extends DataClass implements Insertable<RutinaRow> {
  final int id;
  final String nombre;
  final TipoRutina tipo;

  /// Lunes de inicio del ciclo, como texto `yyyy-MM-dd`.
  final String fechaInicio;
  const RutinaRow({
    required this.id,
    required this.nombre,
    required this.tipo,
    required this.fechaInicio,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['nombre'] = Variable<String>(nombre);
    {
      map['tipo'] = Variable<String>($RutinasTable.$convertertipo.toSql(tipo));
    }
    map['fecha_inicio'] = Variable<String>(fechaInicio);
    return map;
  }

  RutinasCompanion toCompanion(bool nullToAbsent) {
    return RutinasCompanion(
      id: Value(id),
      nombre: Value(nombre),
      tipo: Value(tipo),
      fechaInicio: Value(fechaInicio),
    );
  }

  factory RutinaRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return RutinaRow(
      id: serializer.fromJson<int>(json['id']),
      nombre: serializer.fromJson<String>(json['nombre']),
      tipo: $RutinasTable.$convertertipo.fromJson(
        serializer.fromJson<String>(json['tipo']),
      ),
      fechaInicio: serializer.fromJson<String>(json['fechaInicio']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'nombre': serializer.toJson<String>(nombre),
      'tipo': serializer.toJson<String>(
        $RutinasTable.$convertertipo.toJson(tipo),
      ),
      'fechaInicio': serializer.toJson<String>(fechaInicio),
    };
  }

  RutinaRow copyWith({
    int? id,
    String? nombre,
    TipoRutina? tipo,
    String? fechaInicio,
  }) => RutinaRow(
    id: id ?? this.id,
    nombre: nombre ?? this.nombre,
    tipo: tipo ?? this.tipo,
    fechaInicio: fechaInicio ?? this.fechaInicio,
  );
  RutinaRow copyWithCompanion(RutinasCompanion data) {
    return RutinaRow(
      id: data.id.present ? data.id.value : this.id,
      nombre: data.nombre.present ? data.nombre.value : this.nombre,
      tipo: data.tipo.present ? data.tipo.value : this.tipo,
      fechaInicio: data.fechaInicio.present
          ? data.fechaInicio.value
          : this.fechaInicio,
    );
  }

  @override
  String toString() {
    return (StringBuffer('RutinaRow(')
          ..write('id: $id, ')
          ..write('nombre: $nombre, ')
          ..write('tipo: $tipo, ')
          ..write('fechaInicio: $fechaInicio')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, nombre, tipo, fechaInicio);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RutinaRow &&
          other.id == this.id &&
          other.nombre == this.nombre &&
          other.tipo == this.tipo &&
          other.fechaInicio == this.fechaInicio);
}

class RutinasCompanion extends UpdateCompanion<RutinaRow> {
  final Value<int> id;
  final Value<String> nombre;
  final Value<TipoRutina> tipo;
  final Value<String> fechaInicio;
  const RutinasCompanion({
    this.id = const Value.absent(),
    this.nombre = const Value.absent(),
    this.tipo = const Value.absent(),
    this.fechaInicio = const Value.absent(),
  });
  RutinasCompanion.insert({
    this.id = const Value.absent(),
    required String nombre,
    required TipoRutina tipo,
    required String fechaInicio,
  }) : nombre = Value(nombre),
       tipo = Value(tipo),
       fechaInicio = Value(fechaInicio);
  static Insertable<RutinaRow> custom({
    Expression<int>? id,
    Expression<String>? nombre,
    Expression<String>? tipo,
    Expression<String>? fechaInicio,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (nombre != null) 'nombre': nombre,
      if (tipo != null) 'tipo': tipo,
      if (fechaInicio != null) 'fecha_inicio': fechaInicio,
    });
  }

  RutinasCompanion copyWith({
    Value<int>? id,
    Value<String>? nombre,
    Value<TipoRutina>? tipo,
    Value<String>? fechaInicio,
  }) {
    return RutinasCompanion(
      id: id ?? this.id,
      nombre: nombre ?? this.nombre,
      tipo: tipo ?? this.tipo,
      fechaInicio: fechaInicio ?? this.fechaInicio,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (nombre.present) {
      map['nombre'] = Variable<String>(nombre.value);
    }
    if (tipo.present) {
      map['tipo'] = Variable<String>(
        $RutinasTable.$convertertipo.toSql(tipo.value),
      );
    }
    if (fechaInicio.present) {
      map['fecha_inicio'] = Variable<String>(fechaInicio.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RutinasCompanion(')
          ..write('id: $id, ')
          ..write('nombre: $nombre, ')
          ..write('tipo: $tipo, ')
          ..write('fechaInicio: $fechaInicio')
          ..write(')'))
        .toString();
  }
}

class $DiasRutinaTable extends DiasRutina
    with TableInfo<$DiasRutinaTable, DiaRutinaRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DiasRutinaTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _rutinaIdMeta = const VerificationMeta(
    'rutinaId',
  );
  @override
  late final GeneratedColumn<int> rutinaId = GeneratedColumn<int>(
    'rutina_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES rutinas (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _semanaMeta = const VerificationMeta('semana');
  @override
  late final GeneratedColumn<int> semana = GeneratedColumn<int>(
    'semana',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _diaSemanaMeta = const VerificationMeta(
    'diaSemana',
  );
  @override
  late final GeneratedColumn<int> diaSemana = GeneratedColumn<int>(
    'dia_semana',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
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
  List<GeneratedColumn> get $columns => [
    id,
    rutinaId,
    semana,
    diaSemana,
    nombre,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'dias_rutina';
  @override
  VerificationContext validateIntegrity(
    Insertable<DiaRutinaRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('rutina_id')) {
      context.handle(
        _rutinaIdMeta,
        rutinaId.isAcceptableOrUnknown(data['rutina_id']!, _rutinaIdMeta),
      );
    } else if (isInserting) {
      context.missing(_rutinaIdMeta);
    }
    if (data.containsKey('semana')) {
      context.handle(
        _semanaMeta,
        semana.isAcceptableOrUnknown(data['semana']!, _semanaMeta),
      );
    } else if (isInserting) {
      context.missing(_semanaMeta);
    }
    if (data.containsKey('dia_semana')) {
      context.handle(
        _diaSemanaMeta,
        diaSemana.isAcceptableOrUnknown(data['dia_semana']!, _diaSemanaMeta),
      );
    } else if (isInserting) {
      context.missing(_diaSemanaMeta);
    }
    if (data.containsKey('nombre')) {
      context.handle(
        _nombreMeta,
        nombre.isAcceptableOrUnknown(data['nombre']!, _nombreMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {rutinaId, semana, diaSemana},
  ];
  @override
  DiaRutinaRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DiaRutinaRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      rutinaId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}rutina_id'],
      )!,
      semana: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}semana'],
      )!,
      diaSemana: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}dia_semana'],
      )!,
      nombre: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nombre'],
      ),
    );
  }

  @override
  $DiasRutinaTable createAlias(String alias) {
    return $DiasRutinaTable(attachedDatabase, alias);
  }
}

class DiaRutinaRow extends DataClass implements Insertable<DiaRutinaRow> {
  final int id;
  final int rutinaId;
  final int semana;

  /// 1 = lunes … 7 = domingo.
  final int diaSemana;
  final String? nombre;
  const DiaRutinaRow({
    required this.id,
    required this.rutinaId,
    required this.semana,
    required this.diaSemana,
    this.nombre,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['rutina_id'] = Variable<int>(rutinaId);
    map['semana'] = Variable<int>(semana);
    map['dia_semana'] = Variable<int>(diaSemana);
    if (!nullToAbsent || nombre != null) {
      map['nombre'] = Variable<String>(nombre);
    }
    return map;
  }

  DiasRutinaCompanion toCompanion(bool nullToAbsent) {
    return DiasRutinaCompanion(
      id: Value(id),
      rutinaId: Value(rutinaId),
      semana: Value(semana),
      diaSemana: Value(diaSemana),
      nombre: nombre == null && nullToAbsent
          ? const Value.absent()
          : Value(nombre),
    );
  }

  factory DiaRutinaRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DiaRutinaRow(
      id: serializer.fromJson<int>(json['id']),
      rutinaId: serializer.fromJson<int>(json['rutinaId']),
      semana: serializer.fromJson<int>(json['semana']),
      diaSemana: serializer.fromJson<int>(json['diaSemana']),
      nombre: serializer.fromJson<String?>(json['nombre']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'rutinaId': serializer.toJson<int>(rutinaId),
      'semana': serializer.toJson<int>(semana),
      'diaSemana': serializer.toJson<int>(diaSemana),
      'nombre': serializer.toJson<String?>(nombre),
    };
  }

  DiaRutinaRow copyWith({
    int? id,
    int? rutinaId,
    int? semana,
    int? diaSemana,
    Value<String?> nombre = const Value.absent(),
  }) => DiaRutinaRow(
    id: id ?? this.id,
    rutinaId: rutinaId ?? this.rutinaId,
    semana: semana ?? this.semana,
    diaSemana: diaSemana ?? this.diaSemana,
    nombre: nombre.present ? nombre.value : this.nombre,
  );
  DiaRutinaRow copyWithCompanion(DiasRutinaCompanion data) {
    return DiaRutinaRow(
      id: data.id.present ? data.id.value : this.id,
      rutinaId: data.rutinaId.present ? data.rutinaId.value : this.rutinaId,
      semana: data.semana.present ? data.semana.value : this.semana,
      diaSemana: data.diaSemana.present ? data.diaSemana.value : this.diaSemana,
      nombre: data.nombre.present ? data.nombre.value : this.nombre,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DiaRutinaRow(')
          ..write('id: $id, ')
          ..write('rutinaId: $rutinaId, ')
          ..write('semana: $semana, ')
          ..write('diaSemana: $diaSemana, ')
          ..write('nombre: $nombre')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, rutinaId, semana, diaSemana, nombre);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DiaRutinaRow &&
          other.id == this.id &&
          other.rutinaId == this.rutinaId &&
          other.semana == this.semana &&
          other.diaSemana == this.diaSemana &&
          other.nombre == this.nombre);
}

class DiasRutinaCompanion extends UpdateCompanion<DiaRutinaRow> {
  final Value<int> id;
  final Value<int> rutinaId;
  final Value<int> semana;
  final Value<int> diaSemana;
  final Value<String?> nombre;
  const DiasRutinaCompanion({
    this.id = const Value.absent(),
    this.rutinaId = const Value.absent(),
    this.semana = const Value.absent(),
    this.diaSemana = const Value.absent(),
    this.nombre = const Value.absent(),
  });
  DiasRutinaCompanion.insert({
    this.id = const Value.absent(),
    required int rutinaId,
    required int semana,
    required int diaSemana,
    this.nombre = const Value.absent(),
  }) : rutinaId = Value(rutinaId),
       semana = Value(semana),
       diaSemana = Value(diaSemana);
  static Insertable<DiaRutinaRow> custom({
    Expression<int>? id,
    Expression<int>? rutinaId,
    Expression<int>? semana,
    Expression<int>? diaSemana,
    Expression<String>? nombre,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (rutinaId != null) 'rutina_id': rutinaId,
      if (semana != null) 'semana': semana,
      if (diaSemana != null) 'dia_semana': diaSemana,
      if (nombre != null) 'nombre': nombre,
    });
  }

  DiasRutinaCompanion copyWith({
    Value<int>? id,
    Value<int>? rutinaId,
    Value<int>? semana,
    Value<int>? diaSemana,
    Value<String?>? nombre,
  }) {
    return DiasRutinaCompanion(
      id: id ?? this.id,
      rutinaId: rutinaId ?? this.rutinaId,
      semana: semana ?? this.semana,
      diaSemana: diaSemana ?? this.diaSemana,
      nombre: nombre ?? this.nombre,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (rutinaId.present) {
      map['rutina_id'] = Variable<int>(rutinaId.value);
    }
    if (semana.present) {
      map['semana'] = Variable<int>(semana.value);
    }
    if (diaSemana.present) {
      map['dia_semana'] = Variable<int>(diaSemana.value);
    }
    if (nombre.present) {
      map['nombre'] = Variable<String>(nombre.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DiasRutinaCompanion(')
          ..write('id: $id, ')
          ..write('rutinaId: $rutinaId, ')
          ..write('semana: $semana, ')
          ..write('diaSemana: $diaSemana, ')
          ..write('nombre: $nombre')
          ..write(')'))
        .toString();
  }
}

class $EjerciciosPlanificadosTable extends EjerciciosPlanificados
    with TableInfo<$EjerciciosPlanificadosTable, EjercicioPlanificadoRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $EjerciciosPlanificadosTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _diaRutinaIdMeta = const VerificationMeta(
    'diaRutinaId',
  );
  @override
  late final GeneratedColumn<int> diaRutinaId = GeneratedColumn<int>(
    'dia_rutina_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES dias_rutina (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _ejercicioIdMeta = const VerificationMeta(
    'ejercicioId',
  );
  @override
  late final GeneratedColumn<int> ejercicioId = GeneratedColumn<int>(
    'ejercicio_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES ejercicios (id)',
    ),
  );
  static const VerificationMeta _ordenMeta = const VerificationMeta('orden');
  @override
  late final GeneratedColumn<int> orden = GeneratedColumn<int>(
    'orden',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _seriesMeta = const VerificationMeta('series');
  @override
  late final GeneratedColumn<int> series = GeneratedColumn<int>(
    'series',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _repsObjetivoMeta = const VerificationMeta(
    'repsObjetivo',
  );
  @override
  late final GeneratedColumn<int> repsObjetivo = GeneratedColumn<int>(
    'reps_objetivo',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _pesoObjetivoKgMeta = const VerificationMeta(
    'pesoObjetivoKg',
  );
  @override
  late final GeneratedColumn<double> pesoObjetivoKg = GeneratedColumn<double>(
    'peso_objetivo_kg',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    diaRutinaId,
    ejercicioId,
    orden,
    series,
    repsObjetivo,
    pesoObjetivoKg,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'ejercicios_planificados';
  @override
  VerificationContext validateIntegrity(
    Insertable<EjercicioPlanificadoRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('dia_rutina_id')) {
      context.handle(
        _diaRutinaIdMeta,
        diaRutinaId.isAcceptableOrUnknown(
          data['dia_rutina_id']!,
          _diaRutinaIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_diaRutinaIdMeta);
    }
    if (data.containsKey('ejercicio_id')) {
      context.handle(
        _ejercicioIdMeta,
        ejercicioId.isAcceptableOrUnknown(
          data['ejercicio_id']!,
          _ejercicioIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_ejercicioIdMeta);
    }
    if (data.containsKey('orden')) {
      context.handle(
        _ordenMeta,
        orden.isAcceptableOrUnknown(data['orden']!, _ordenMeta),
      );
    } else if (isInserting) {
      context.missing(_ordenMeta);
    }
    if (data.containsKey('series')) {
      context.handle(
        _seriesMeta,
        series.isAcceptableOrUnknown(data['series']!, _seriesMeta),
      );
    } else if (isInserting) {
      context.missing(_seriesMeta);
    }
    if (data.containsKey('reps_objetivo')) {
      context.handle(
        _repsObjetivoMeta,
        repsObjetivo.isAcceptableOrUnknown(
          data['reps_objetivo']!,
          _repsObjetivoMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_repsObjetivoMeta);
    }
    if (data.containsKey('peso_objetivo_kg')) {
      context.handle(
        _pesoObjetivoKgMeta,
        pesoObjetivoKg.isAcceptableOrUnknown(
          data['peso_objetivo_kg']!,
          _pesoObjetivoKgMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  EjercicioPlanificadoRow map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return EjercicioPlanificadoRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      diaRutinaId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}dia_rutina_id'],
      )!,
      ejercicioId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}ejercicio_id'],
      )!,
      orden: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}orden'],
      )!,
      series: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}series'],
      )!,
      repsObjetivo: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}reps_objetivo'],
      )!,
      pesoObjetivoKg: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}peso_objetivo_kg'],
      ),
    );
  }

  @override
  $EjerciciosPlanificadosTable createAlias(String alias) {
    return $EjerciciosPlanificadosTable(attachedDatabase, alias);
  }
}

class EjercicioPlanificadoRow extends DataClass
    implements Insertable<EjercicioPlanificadoRow> {
  final int id;
  final int diaRutinaId;

  /// Sin cascada: un ejercicio en uso se archiva, nunca se elimina.
  final int ejercicioId;
  final int orden;
  final int series;
  final int repsObjetivo;
  final double? pesoObjetivoKg;
  const EjercicioPlanificadoRow({
    required this.id,
    required this.diaRutinaId,
    required this.ejercicioId,
    required this.orden,
    required this.series,
    required this.repsObjetivo,
    this.pesoObjetivoKg,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['dia_rutina_id'] = Variable<int>(diaRutinaId);
    map['ejercicio_id'] = Variable<int>(ejercicioId);
    map['orden'] = Variable<int>(orden);
    map['series'] = Variable<int>(series);
    map['reps_objetivo'] = Variable<int>(repsObjetivo);
    if (!nullToAbsent || pesoObjetivoKg != null) {
      map['peso_objetivo_kg'] = Variable<double>(pesoObjetivoKg);
    }
    return map;
  }

  EjerciciosPlanificadosCompanion toCompanion(bool nullToAbsent) {
    return EjerciciosPlanificadosCompanion(
      id: Value(id),
      diaRutinaId: Value(diaRutinaId),
      ejercicioId: Value(ejercicioId),
      orden: Value(orden),
      series: Value(series),
      repsObjetivo: Value(repsObjetivo),
      pesoObjetivoKg: pesoObjetivoKg == null && nullToAbsent
          ? const Value.absent()
          : Value(pesoObjetivoKg),
    );
  }

  factory EjercicioPlanificadoRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return EjercicioPlanificadoRow(
      id: serializer.fromJson<int>(json['id']),
      diaRutinaId: serializer.fromJson<int>(json['diaRutinaId']),
      ejercicioId: serializer.fromJson<int>(json['ejercicioId']),
      orden: serializer.fromJson<int>(json['orden']),
      series: serializer.fromJson<int>(json['series']),
      repsObjetivo: serializer.fromJson<int>(json['repsObjetivo']),
      pesoObjetivoKg: serializer.fromJson<double?>(json['pesoObjetivoKg']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'diaRutinaId': serializer.toJson<int>(diaRutinaId),
      'ejercicioId': serializer.toJson<int>(ejercicioId),
      'orden': serializer.toJson<int>(orden),
      'series': serializer.toJson<int>(series),
      'repsObjetivo': serializer.toJson<int>(repsObjetivo),
      'pesoObjetivoKg': serializer.toJson<double?>(pesoObjetivoKg),
    };
  }

  EjercicioPlanificadoRow copyWith({
    int? id,
    int? diaRutinaId,
    int? ejercicioId,
    int? orden,
    int? series,
    int? repsObjetivo,
    Value<double?> pesoObjetivoKg = const Value.absent(),
  }) => EjercicioPlanificadoRow(
    id: id ?? this.id,
    diaRutinaId: diaRutinaId ?? this.diaRutinaId,
    ejercicioId: ejercicioId ?? this.ejercicioId,
    orden: orden ?? this.orden,
    series: series ?? this.series,
    repsObjetivo: repsObjetivo ?? this.repsObjetivo,
    pesoObjetivoKg: pesoObjetivoKg.present
        ? pesoObjetivoKg.value
        : this.pesoObjetivoKg,
  );
  EjercicioPlanificadoRow copyWithCompanion(
    EjerciciosPlanificadosCompanion data,
  ) {
    return EjercicioPlanificadoRow(
      id: data.id.present ? data.id.value : this.id,
      diaRutinaId: data.diaRutinaId.present
          ? data.diaRutinaId.value
          : this.diaRutinaId,
      ejercicioId: data.ejercicioId.present
          ? data.ejercicioId.value
          : this.ejercicioId,
      orden: data.orden.present ? data.orden.value : this.orden,
      series: data.series.present ? data.series.value : this.series,
      repsObjetivo: data.repsObjetivo.present
          ? data.repsObjetivo.value
          : this.repsObjetivo,
      pesoObjetivoKg: data.pesoObjetivoKg.present
          ? data.pesoObjetivoKg.value
          : this.pesoObjetivoKg,
    );
  }

  @override
  String toString() {
    return (StringBuffer('EjercicioPlanificadoRow(')
          ..write('id: $id, ')
          ..write('diaRutinaId: $diaRutinaId, ')
          ..write('ejercicioId: $ejercicioId, ')
          ..write('orden: $orden, ')
          ..write('series: $series, ')
          ..write('repsObjetivo: $repsObjetivo, ')
          ..write('pesoObjetivoKg: $pesoObjetivoKg')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    diaRutinaId,
    ejercicioId,
    orden,
    series,
    repsObjetivo,
    pesoObjetivoKg,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is EjercicioPlanificadoRow &&
          other.id == this.id &&
          other.diaRutinaId == this.diaRutinaId &&
          other.ejercicioId == this.ejercicioId &&
          other.orden == this.orden &&
          other.series == this.series &&
          other.repsObjetivo == this.repsObjetivo &&
          other.pesoObjetivoKg == this.pesoObjetivoKg);
}

class EjerciciosPlanificadosCompanion
    extends UpdateCompanion<EjercicioPlanificadoRow> {
  final Value<int> id;
  final Value<int> diaRutinaId;
  final Value<int> ejercicioId;
  final Value<int> orden;
  final Value<int> series;
  final Value<int> repsObjetivo;
  final Value<double?> pesoObjetivoKg;
  const EjerciciosPlanificadosCompanion({
    this.id = const Value.absent(),
    this.diaRutinaId = const Value.absent(),
    this.ejercicioId = const Value.absent(),
    this.orden = const Value.absent(),
    this.series = const Value.absent(),
    this.repsObjetivo = const Value.absent(),
    this.pesoObjetivoKg = const Value.absent(),
  });
  EjerciciosPlanificadosCompanion.insert({
    this.id = const Value.absent(),
    required int diaRutinaId,
    required int ejercicioId,
    required int orden,
    required int series,
    required int repsObjetivo,
    this.pesoObjetivoKg = const Value.absent(),
  }) : diaRutinaId = Value(diaRutinaId),
       ejercicioId = Value(ejercicioId),
       orden = Value(orden),
       series = Value(series),
       repsObjetivo = Value(repsObjetivo);
  static Insertable<EjercicioPlanificadoRow> custom({
    Expression<int>? id,
    Expression<int>? diaRutinaId,
    Expression<int>? ejercicioId,
    Expression<int>? orden,
    Expression<int>? series,
    Expression<int>? repsObjetivo,
    Expression<double>? pesoObjetivoKg,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (diaRutinaId != null) 'dia_rutina_id': diaRutinaId,
      if (ejercicioId != null) 'ejercicio_id': ejercicioId,
      if (orden != null) 'orden': orden,
      if (series != null) 'series': series,
      if (repsObjetivo != null) 'reps_objetivo': repsObjetivo,
      if (pesoObjetivoKg != null) 'peso_objetivo_kg': pesoObjetivoKg,
    });
  }

  EjerciciosPlanificadosCompanion copyWith({
    Value<int>? id,
    Value<int>? diaRutinaId,
    Value<int>? ejercicioId,
    Value<int>? orden,
    Value<int>? series,
    Value<int>? repsObjetivo,
    Value<double?>? pesoObjetivoKg,
  }) {
    return EjerciciosPlanificadosCompanion(
      id: id ?? this.id,
      diaRutinaId: diaRutinaId ?? this.diaRutinaId,
      ejercicioId: ejercicioId ?? this.ejercicioId,
      orden: orden ?? this.orden,
      series: series ?? this.series,
      repsObjetivo: repsObjetivo ?? this.repsObjetivo,
      pesoObjetivoKg: pesoObjetivoKg ?? this.pesoObjetivoKg,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (diaRutinaId.present) {
      map['dia_rutina_id'] = Variable<int>(diaRutinaId.value);
    }
    if (ejercicioId.present) {
      map['ejercicio_id'] = Variable<int>(ejercicioId.value);
    }
    if (orden.present) {
      map['orden'] = Variable<int>(orden.value);
    }
    if (series.present) {
      map['series'] = Variable<int>(series.value);
    }
    if (repsObjetivo.present) {
      map['reps_objetivo'] = Variable<int>(repsObjetivo.value);
    }
    if (pesoObjetivoKg.present) {
      map['peso_objetivo_kg'] = Variable<double>(pesoObjetivoKg.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('EjerciciosPlanificadosCompanion(')
          ..write('id: $id, ')
          ..write('diaRutinaId: $diaRutinaId, ')
          ..write('ejercicioId: $ejercicioId, ')
          ..write('orden: $orden, ')
          ..write('series: $series, ')
          ..write('repsObjetivo: $repsObjetivo, ')
          ..write('pesoObjetivoKg: $pesoObjetivoKg')
          ..write(')'))
        .toString();
  }
}

class $EntrenamientosTable extends Entrenamientos
    with TableInfo<$EntrenamientosTable, EntrenamientoRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $EntrenamientosTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _diaMeta = const VerificationMeta('dia');
  @override
  late final GeneratedColumn<String> dia = GeneratedColumn<String>(
    'dia',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  @override
  List<GeneratedColumn> get $columns => [id, dia];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'entrenamientos';
  @override
  VerificationContext validateIntegrity(
    Insertable<EntrenamientoRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('dia')) {
      context.handle(
        _diaMeta,
        dia.isAcceptableOrUnknown(data['dia']!, _diaMeta),
      );
    } else if (isInserting) {
      context.missing(_diaMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  EntrenamientoRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return EntrenamientoRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      dia: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}dia'],
      )!,
    );
  }

  @override
  $EntrenamientosTable createAlias(String alias) {
    return $EntrenamientosTable(attachedDatabase, alias);
  }
}

class EntrenamientoRow extends DataClass
    implements Insertable<EntrenamientoRow> {
  final int id;

  /// Fecha local como texto `yyyy-MM-dd`.
  final String dia;
  const EntrenamientoRow({required this.id, required this.dia});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['dia'] = Variable<String>(dia);
    return map;
  }

  EntrenamientosCompanion toCompanion(bool nullToAbsent) {
    return EntrenamientosCompanion(id: Value(id), dia: Value(dia));
  }

  factory EntrenamientoRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return EntrenamientoRow(
      id: serializer.fromJson<int>(json['id']),
      dia: serializer.fromJson<String>(json['dia']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'dia': serializer.toJson<String>(dia),
    };
  }

  EntrenamientoRow copyWith({int? id, String? dia}) =>
      EntrenamientoRow(id: id ?? this.id, dia: dia ?? this.dia);
  EntrenamientoRow copyWithCompanion(EntrenamientosCompanion data) {
    return EntrenamientoRow(
      id: data.id.present ? data.id.value : this.id,
      dia: data.dia.present ? data.dia.value : this.dia,
    );
  }

  @override
  String toString() {
    return (StringBuffer('EntrenamientoRow(')
          ..write('id: $id, ')
          ..write('dia: $dia')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, dia);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is EntrenamientoRow &&
          other.id == this.id &&
          other.dia == this.dia);
}

class EntrenamientosCompanion extends UpdateCompanion<EntrenamientoRow> {
  final Value<int> id;
  final Value<String> dia;
  const EntrenamientosCompanion({
    this.id = const Value.absent(),
    this.dia = const Value.absent(),
  });
  EntrenamientosCompanion.insert({
    this.id = const Value.absent(),
    required String dia,
  }) : dia = Value(dia);
  static Insertable<EntrenamientoRow> custom({
    Expression<int>? id,
    Expression<String>? dia,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (dia != null) 'dia': dia,
    });
  }

  EntrenamientosCompanion copyWith({Value<int>? id, Value<String>? dia}) {
    return EntrenamientosCompanion(id: id ?? this.id, dia: dia ?? this.dia);
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (dia.present) {
      map['dia'] = Variable<String>(dia.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('EntrenamientosCompanion(')
          ..write('id: $id, ')
          ..write('dia: $dia')
          ..write(')'))
        .toString();
  }
}

class $EjerciciosRealizadosTable extends EjerciciosRealizados
    with TableInfo<$EjerciciosRealizadosTable, EjercicioRealizadoRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $EjerciciosRealizadosTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _entrenamientoIdMeta = const VerificationMeta(
    'entrenamientoId',
  );
  @override
  late final GeneratedColumn<int> entrenamientoId = GeneratedColumn<int>(
    'entrenamiento_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES entrenamientos (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _ejercicioIdMeta = const VerificationMeta(
    'ejercicioId',
  );
  @override
  late final GeneratedColumn<int> ejercicioId = GeneratedColumn<int>(
    'ejercicio_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES ejercicios (id)',
    ),
  );
  static const VerificationMeta _ordenMeta = const VerificationMeta('orden');
  @override
  late final GeneratedColumn<int> orden = GeneratedColumn<int>(
    'orden',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    entrenamientoId,
    ejercicioId,
    orden,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'ejercicios_realizados';
  @override
  VerificationContext validateIntegrity(
    Insertable<EjercicioRealizadoRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('entrenamiento_id')) {
      context.handle(
        _entrenamientoIdMeta,
        entrenamientoId.isAcceptableOrUnknown(
          data['entrenamiento_id']!,
          _entrenamientoIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_entrenamientoIdMeta);
    }
    if (data.containsKey('ejercicio_id')) {
      context.handle(
        _ejercicioIdMeta,
        ejercicioId.isAcceptableOrUnknown(
          data['ejercicio_id']!,
          _ejercicioIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_ejercicioIdMeta);
    }
    if (data.containsKey('orden')) {
      context.handle(
        _ordenMeta,
        orden.isAcceptableOrUnknown(data['orden']!, _ordenMeta),
      );
    } else if (isInserting) {
      context.missing(_ordenMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  EjercicioRealizadoRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return EjercicioRealizadoRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      entrenamientoId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}entrenamiento_id'],
      )!,
      ejercicioId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}ejercicio_id'],
      )!,
      orden: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}orden'],
      )!,
    );
  }

  @override
  $EjerciciosRealizadosTable createAlias(String alias) {
    return $EjerciciosRealizadosTable(attachedDatabase, alias);
  }
}

class EjercicioRealizadoRow extends DataClass
    implements Insertable<EjercicioRealizadoRow> {
  final int id;
  final int entrenamientoId;

  /// Sin cascada: un ejercicio en uso se archiva, nunca se elimina.
  final int ejercicioId;
  final int orden;
  const EjercicioRealizadoRow({
    required this.id,
    required this.entrenamientoId,
    required this.ejercicioId,
    required this.orden,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['entrenamiento_id'] = Variable<int>(entrenamientoId);
    map['ejercicio_id'] = Variable<int>(ejercicioId);
    map['orden'] = Variable<int>(orden);
    return map;
  }

  EjerciciosRealizadosCompanion toCompanion(bool nullToAbsent) {
    return EjerciciosRealizadosCompanion(
      id: Value(id),
      entrenamientoId: Value(entrenamientoId),
      ejercicioId: Value(ejercicioId),
      orden: Value(orden),
    );
  }

  factory EjercicioRealizadoRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return EjercicioRealizadoRow(
      id: serializer.fromJson<int>(json['id']),
      entrenamientoId: serializer.fromJson<int>(json['entrenamientoId']),
      ejercicioId: serializer.fromJson<int>(json['ejercicioId']),
      orden: serializer.fromJson<int>(json['orden']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'entrenamientoId': serializer.toJson<int>(entrenamientoId),
      'ejercicioId': serializer.toJson<int>(ejercicioId),
      'orden': serializer.toJson<int>(orden),
    };
  }

  EjercicioRealizadoRow copyWith({
    int? id,
    int? entrenamientoId,
    int? ejercicioId,
    int? orden,
  }) => EjercicioRealizadoRow(
    id: id ?? this.id,
    entrenamientoId: entrenamientoId ?? this.entrenamientoId,
    ejercicioId: ejercicioId ?? this.ejercicioId,
    orden: orden ?? this.orden,
  );
  EjercicioRealizadoRow copyWithCompanion(EjerciciosRealizadosCompanion data) {
    return EjercicioRealizadoRow(
      id: data.id.present ? data.id.value : this.id,
      entrenamientoId: data.entrenamientoId.present
          ? data.entrenamientoId.value
          : this.entrenamientoId,
      ejercicioId: data.ejercicioId.present
          ? data.ejercicioId.value
          : this.ejercicioId,
      orden: data.orden.present ? data.orden.value : this.orden,
    );
  }

  @override
  String toString() {
    return (StringBuffer('EjercicioRealizadoRow(')
          ..write('id: $id, ')
          ..write('entrenamientoId: $entrenamientoId, ')
          ..write('ejercicioId: $ejercicioId, ')
          ..write('orden: $orden')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, entrenamientoId, ejercicioId, orden);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is EjercicioRealizadoRow &&
          other.id == this.id &&
          other.entrenamientoId == this.entrenamientoId &&
          other.ejercicioId == this.ejercicioId &&
          other.orden == this.orden);
}

class EjerciciosRealizadosCompanion
    extends UpdateCompanion<EjercicioRealizadoRow> {
  final Value<int> id;
  final Value<int> entrenamientoId;
  final Value<int> ejercicioId;
  final Value<int> orden;
  const EjerciciosRealizadosCompanion({
    this.id = const Value.absent(),
    this.entrenamientoId = const Value.absent(),
    this.ejercicioId = const Value.absent(),
    this.orden = const Value.absent(),
  });
  EjerciciosRealizadosCompanion.insert({
    this.id = const Value.absent(),
    required int entrenamientoId,
    required int ejercicioId,
    required int orden,
  }) : entrenamientoId = Value(entrenamientoId),
       ejercicioId = Value(ejercicioId),
       orden = Value(orden);
  static Insertable<EjercicioRealizadoRow> custom({
    Expression<int>? id,
    Expression<int>? entrenamientoId,
    Expression<int>? ejercicioId,
    Expression<int>? orden,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (entrenamientoId != null) 'entrenamiento_id': entrenamientoId,
      if (ejercicioId != null) 'ejercicio_id': ejercicioId,
      if (orden != null) 'orden': orden,
    });
  }

  EjerciciosRealizadosCompanion copyWith({
    Value<int>? id,
    Value<int>? entrenamientoId,
    Value<int>? ejercicioId,
    Value<int>? orden,
  }) {
    return EjerciciosRealizadosCompanion(
      id: id ?? this.id,
      entrenamientoId: entrenamientoId ?? this.entrenamientoId,
      ejercicioId: ejercicioId ?? this.ejercicioId,
      orden: orden ?? this.orden,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (entrenamientoId.present) {
      map['entrenamiento_id'] = Variable<int>(entrenamientoId.value);
    }
    if (ejercicioId.present) {
      map['ejercicio_id'] = Variable<int>(ejercicioId.value);
    }
    if (orden.present) {
      map['orden'] = Variable<int>(orden.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('EjerciciosRealizadosCompanion(')
          ..write('id: $id, ')
          ..write('entrenamientoId: $entrenamientoId, ')
          ..write('ejercicioId: $ejercicioId, ')
          ..write('orden: $orden')
          ..write(')'))
        .toString();
  }
}

class $SeriesRealizadasTable extends SeriesRealizadas
    with TableInfo<$SeriesRealizadasTable, SerieRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SeriesRealizadasTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _ejercicioRealizadoIdMeta =
      const VerificationMeta('ejercicioRealizadoId');
  @override
  late final GeneratedColumn<int> ejercicioRealizadoId = GeneratedColumn<int>(
    'ejercicio_realizado_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES ejercicios_realizados (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _ordenMeta = const VerificationMeta('orden');
  @override
  late final GeneratedColumn<int> orden = GeneratedColumn<int>(
    'orden',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _pesoKgMeta = const VerificationMeta('pesoKg');
  @override
  late final GeneratedColumn<double> pesoKg = GeneratedColumn<double>(
    'peso_kg',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _repsMeta = const VerificationMeta('reps');
  @override
  late final GeneratedColumn<int> reps = GeneratedColumn<int>(
    'reps',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _hechaMeta = const VerificationMeta('hecha');
  @override
  late final GeneratedColumn<bool> hecha = GeneratedColumn<bool>(
    'hecha',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("hecha" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    ejercicioRealizadoId,
    orden,
    pesoKg,
    reps,
    hecha,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'series';
  @override
  VerificationContext validateIntegrity(
    Insertable<SerieRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('ejercicio_realizado_id')) {
      context.handle(
        _ejercicioRealizadoIdMeta,
        ejercicioRealizadoId.isAcceptableOrUnknown(
          data['ejercicio_realizado_id']!,
          _ejercicioRealizadoIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_ejercicioRealizadoIdMeta);
    }
    if (data.containsKey('orden')) {
      context.handle(
        _ordenMeta,
        orden.isAcceptableOrUnknown(data['orden']!, _ordenMeta),
      );
    } else if (isInserting) {
      context.missing(_ordenMeta);
    }
    if (data.containsKey('peso_kg')) {
      context.handle(
        _pesoKgMeta,
        pesoKg.isAcceptableOrUnknown(data['peso_kg']!, _pesoKgMeta),
      );
    } else if (isInserting) {
      context.missing(_pesoKgMeta);
    }
    if (data.containsKey('reps')) {
      context.handle(
        _repsMeta,
        reps.isAcceptableOrUnknown(data['reps']!, _repsMeta),
      );
    } else if (isInserting) {
      context.missing(_repsMeta);
    }
    if (data.containsKey('hecha')) {
      context.handle(
        _hechaMeta,
        hecha.isAcceptableOrUnknown(data['hecha']!, _hechaMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SerieRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SerieRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      ejercicioRealizadoId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}ejercicio_realizado_id'],
      )!,
      orden: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}orden'],
      )!,
      pesoKg: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}peso_kg'],
      )!,
      reps: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}reps'],
      )!,
      hecha: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}hecha'],
      )!,
    );
  }

  @override
  $SeriesRealizadasTable createAlias(String alias) {
    return $SeriesRealizadasTable(attachedDatabase, alias);
  }
}

class SerieRow extends DataClass implements Insertable<SerieRow> {
  final int id;
  final int ejercicioRealizadoId;
  final int orden;

  /// Peso en kg; 0 es peso corporal.
  final double pesoKg;
  final int reps;
  final bool hecha;
  const SerieRow({
    required this.id,
    required this.ejercicioRealizadoId,
    required this.orden,
    required this.pesoKg,
    required this.reps,
    required this.hecha,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['ejercicio_realizado_id'] = Variable<int>(ejercicioRealizadoId);
    map['orden'] = Variable<int>(orden);
    map['peso_kg'] = Variable<double>(pesoKg);
    map['reps'] = Variable<int>(reps);
    map['hecha'] = Variable<bool>(hecha);
    return map;
  }

  SeriesRealizadasCompanion toCompanion(bool nullToAbsent) {
    return SeriesRealizadasCompanion(
      id: Value(id),
      ejercicioRealizadoId: Value(ejercicioRealizadoId),
      orden: Value(orden),
      pesoKg: Value(pesoKg),
      reps: Value(reps),
      hecha: Value(hecha),
    );
  }

  factory SerieRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SerieRow(
      id: serializer.fromJson<int>(json['id']),
      ejercicioRealizadoId: serializer.fromJson<int>(
        json['ejercicioRealizadoId'],
      ),
      orden: serializer.fromJson<int>(json['orden']),
      pesoKg: serializer.fromJson<double>(json['pesoKg']),
      reps: serializer.fromJson<int>(json['reps']),
      hecha: serializer.fromJson<bool>(json['hecha']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'ejercicioRealizadoId': serializer.toJson<int>(ejercicioRealizadoId),
      'orden': serializer.toJson<int>(orden),
      'pesoKg': serializer.toJson<double>(pesoKg),
      'reps': serializer.toJson<int>(reps),
      'hecha': serializer.toJson<bool>(hecha),
    };
  }

  SerieRow copyWith({
    int? id,
    int? ejercicioRealizadoId,
    int? orden,
    double? pesoKg,
    int? reps,
    bool? hecha,
  }) => SerieRow(
    id: id ?? this.id,
    ejercicioRealizadoId: ejercicioRealizadoId ?? this.ejercicioRealizadoId,
    orden: orden ?? this.orden,
    pesoKg: pesoKg ?? this.pesoKg,
    reps: reps ?? this.reps,
    hecha: hecha ?? this.hecha,
  );
  SerieRow copyWithCompanion(SeriesRealizadasCompanion data) {
    return SerieRow(
      id: data.id.present ? data.id.value : this.id,
      ejercicioRealizadoId: data.ejercicioRealizadoId.present
          ? data.ejercicioRealizadoId.value
          : this.ejercicioRealizadoId,
      orden: data.orden.present ? data.orden.value : this.orden,
      pesoKg: data.pesoKg.present ? data.pesoKg.value : this.pesoKg,
      reps: data.reps.present ? data.reps.value : this.reps,
      hecha: data.hecha.present ? data.hecha.value : this.hecha,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SerieRow(')
          ..write('id: $id, ')
          ..write('ejercicioRealizadoId: $ejercicioRealizadoId, ')
          ..write('orden: $orden, ')
          ..write('pesoKg: $pesoKg, ')
          ..write('reps: $reps, ')
          ..write('hecha: $hecha')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, ejercicioRealizadoId, orden, pesoKg, reps, hecha);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SerieRow &&
          other.id == this.id &&
          other.ejercicioRealizadoId == this.ejercicioRealizadoId &&
          other.orden == this.orden &&
          other.pesoKg == this.pesoKg &&
          other.reps == this.reps &&
          other.hecha == this.hecha);
}

class SeriesRealizadasCompanion extends UpdateCompanion<SerieRow> {
  final Value<int> id;
  final Value<int> ejercicioRealizadoId;
  final Value<int> orden;
  final Value<double> pesoKg;
  final Value<int> reps;
  final Value<bool> hecha;
  const SeriesRealizadasCompanion({
    this.id = const Value.absent(),
    this.ejercicioRealizadoId = const Value.absent(),
    this.orden = const Value.absent(),
    this.pesoKg = const Value.absent(),
    this.reps = const Value.absent(),
    this.hecha = const Value.absent(),
  });
  SeriesRealizadasCompanion.insert({
    this.id = const Value.absent(),
    required int ejercicioRealizadoId,
    required int orden,
    required double pesoKg,
    required int reps,
    this.hecha = const Value.absent(),
  }) : ejercicioRealizadoId = Value(ejercicioRealizadoId),
       orden = Value(orden),
       pesoKg = Value(pesoKg),
       reps = Value(reps);
  static Insertable<SerieRow> custom({
    Expression<int>? id,
    Expression<int>? ejercicioRealizadoId,
    Expression<int>? orden,
    Expression<double>? pesoKg,
    Expression<int>? reps,
    Expression<bool>? hecha,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (ejercicioRealizadoId != null)
        'ejercicio_realizado_id': ejercicioRealizadoId,
      if (orden != null) 'orden': orden,
      if (pesoKg != null) 'peso_kg': pesoKg,
      if (reps != null) 'reps': reps,
      if (hecha != null) 'hecha': hecha,
    });
  }

  SeriesRealizadasCompanion copyWith({
    Value<int>? id,
    Value<int>? ejercicioRealizadoId,
    Value<int>? orden,
    Value<double>? pesoKg,
    Value<int>? reps,
    Value<bool>? hecha,
  }) {
    return SeriesRealizadasCompanion(
      id: id ?? this.id,
      ejercicioRealizadoId: ejercicioRealizadoId ?? this.ejercicioRealizadoId,
      orden: orden ?? this.orden,
      pesoKg: pesoKg ?? this.pesoKg,
      reps: reps ?? this.reps,
      hecha: hecha ?? this.hecha,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (ejercicioRealizadoId.present) {
      map['ejercicio_realizado_id'] = Variable<int>(ejercicioRealizadoId.value);
    }
    if (orden.present) {
      map['orden'] = Variable<int>(orden.value);
    }
    if (pesoKg.present) {
      map['peso_kg'] = Variable<double>(pesoKg.value);
    }
    if (reps.present) {
      map['reps'] = Variable<int>(reps.value);
    }
    if (hecha.present) {
      map['hecha'] = Variable<bool>(hecha.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SeriesRealizadasCompanion(')
          ..write('id: $id, ')
          ..write('ejercicioRealizadoId: $ejercicioRealizadoId, ')
          ..write('orden: $orden, ')
          ..write('pesoKg: $pesoKg, ')
          ..write('reps: $reps, ')
          ..write('hecha: $hecha')
          ..write(')'))
        .toString();
  }
}

class $RegistrosPesoTable extends RegistrosPeso
    with TableInfo<$RegistrosPesoTable, RegistroPesoRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RegistrosPesoTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _diaMeta = const VerificationMeta('dia');
  @override
  late final GeneratedColumn<String> dia = GeneratedColumn<String>(
    'dia',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _pesoKgMeta = const VerificationMeta('pesoKg');
  @override
  late final GeneratedColumn<double> pesoKg = GeneratedColumn<double>(
    'peso_kg',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, dia, pesoKg];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'registros_peso';
  @override
  VerificationContext validateIntegrity(
    Insertable<RegistroPesoRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('dia')) {
      context.handle(
        _diaMeta,
        dia.isAcceptableOrUnknown(data['dia']!, _diaMeta),
      );
    } else if (isInserting) {
      context.missing(_diaMeta);
    }
    if (data.containsKey('peso_kg')) {
      context.handle(
        _pesoKgMeta,
        pesoKg.isAcceptableOrUnknown(data['peso_kg']!, _pesoKgMeta),
      );
    } else if (isInserting) {
      context.missing(_pesoKgMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  RegistroPesoRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return RegistroPesoRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      dia: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}dia'],
      )!,
      pesoKg: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}peso_kg'],
      )!,
    );
  }

  @override
  $RegistrosPesoTable createAlias(String alias) {
    return $RegistrosPesoTable(attachedDatabase, alias);
  }
}

class RegistroPesoRow extends DataClass implements Insertable<RegistroPesoRow> {
  final int id;

  /// Fecha local como texto `yyyy-MM-dd`.
  final String dia;
  final double pesoKg;
  const RegistroPesoRow({
    required this.id,
    required this.dia,
    required this.pesoKg,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['dia'] = Variable<String>(dia);
    map['peso_kg'] = Variable<double>(pesoKg);
    return map;
  }

  RegistrosPesoCompanion toCompanion(bool nullToAbsent) {
    return RegistrosPesoCompanion(
      id: Value(id),
      dia: Value(dia),
      pesoKg: Value(pesoKg),
    );
  }

  factory RegistroPesoRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return RegistroPesoRow(
      id: serializer.fromJson<int>(json['id']),
      dia: serializer.fromJson<String>(json['dia']),
      pesoKg: serializer.fromJson<double>(json['pesoKg']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'dia': serializer.toJson<String>(dia),
      'pesoKg': serializer.toJson<double>(pesoKg),
    };
  }

  RegistroPesoRow copyWith({int? id, String? dia, double? pesoKg}) =>
      RegistroPesoRow(
        id: id ?? this.id,
        dia: dia ?? this.dia,
        pesoKg: pesoKg ?? this.pesoKg,
      );
  RegistroPesoRow copyWithCompanion(RegistrosPesoCompanion data) {
    return RegistroPesoRow(
      id: data.id.present ? data.id.value : this.id,
      dia: data.dia.present ? data.dia.value : this.dia,
      pesoKg: data.pesoKg.present ? data.pesoKg.value : this.pesoKg,
    );
  }

  @override
  String toString() {
    return (StringBuffer('RegistroPesoRow(')
          ..write('id: $id, ')
          ..write('dia: $dia, ')
          ..write('pesoKg: $pesoKg')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, dia, pesoKg);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RegistroPesoRow &&
          other.id == this.id &&
          other.dia == this.dia &&
          other.pesoKg == this.pesoKg);
}

class RegistrosPesoCompanion extends UpdateCompanion<RegistroPesoRow> {
  final Value<int> id;
  final Value<String> dia;
  final Value<double> pesoKg;
  const RegistrosPesoCompanion({
    this.id = const Value.absent(),
    this.dia = const Value.absent(),
    this.pesoKg = const Value.absent(),
  });
  RegistrosPesoCompanion.insert({
    this.id = const Value.absent(),
    required String dia,
    required double pesoKg,
  }) : dia = Value(dia),
       pesoKg = Value(pesoKg);
  static Insertable<RegistroPesoRow> custom({
    Expression<int>? id,
    Expression<String>? dia,
    Expression<double>? pesoKg,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (dia != null) 'dia': dia,
      if (pesoKg != null) 'peso_kg': pesoKg,
    });
  }

  RegistrosPesoCompanion copyWith({
    Value<int>? id,
    Value<String>? dia,
    Value<double>? pesoKg,
  }) {
    return RegistrosPesoCompanion(
      id: id ?? this.id,
      dia: dia ?? this.dia,
      pesoKg: pesoKg ?? this.pesoKg,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (dia.present) {
      map['dia'] = Variable<String>(dia.value);
    }
    if (pesoKg.present) {
      map['peso_kg'] = Variable<double>(pesoKg.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RegistrosPesoCompanion(')
          ..write('id: $id, ')
          ..write('dia: $dia, ')
          ..write('pesoKg: $pesoKg')
          ..write(')'))
        .toString();
  }
}

class $MedidasTable extends Medidas with TableInfo<$MedidasTable, MedidaRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MedidasTable(this.attachedDatabase, [this._alias]);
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
  @override
  late final GeneratedColumnWithTypeConverter<ZonaMedida, String> zona =
      GeneratedColumn<String>(
        'zona',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<ZonaMedida>($MedidasTable.$converterzona);
  static const VerificationMeta _diaMeta = const VerificationMeta('dia');
  @override
  late final GeneratedColumn<String> dia = GeneratedColumn<String>(
    'dia',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _valorCmMeta = const VerificationMeta(
    'valorCm',
  );
  @override
  late final GeneratedColumn<double> valorCm = GeneratedColumn<double>(
    'valor_cm',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, zona, dia, valorCm];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'medidas';
  @override
  VerificationContext validateIntegrity(
    Insertable<MedidaRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('dia')) {
      context.handle(
        _diaMeta,
        dia.isAcceptableOrUnknown(data['dia']!, _diaMeta),
      );
    } else if (isInserting) {
      context.missing(_diaMeta);
    }
    if (data.containsKey('valor_cm')) {
      context.handle(
        _valorCmMeta,
        valorCm.isAcceptableOrUnknown(data['valor_cm']!, _valorCmMeta),
      );
    } else if (isInserting) {
      context.missing(_valorCmMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {zona, dia},
  ];
  @override
  MedidaRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MedidaRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      zona: $MedidasTable.$converterzona.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}zona'],
        )!,
      ),
      dia: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}dia'],
      )!,
      valorCm: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}valor_cm'],
      )!,
    );
  }

  @override
  $MedidasTable createAlias(String alias) {
    return $MedidasTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<ZonaMedida, String, String> $converterzona =
      const EnumNameConverter<ZonaMedida>(ZonaMedida.values);
}

class MedidaRow extends DataClass implements Insertable<MedidaRow> {
  final int id;
  final ZonaMedida zona;

  /// Fecha local como texto `yyyy-MM-dd`.
  final String dia;
  final double valorCm;
  const MedidaRow({
    required this.id,
    required this.zona,
    required this.dia,
    required this.valorCm,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    {
      map['zona'] = Variable<String>($MedidasTable.$converterzona.toSql(zona));
    }
    map['dia'] = Variable<String>(dia);
    map['valor_cm'] = Variable<double>(valorCm);
    return map;
  }

  MedidasCompanion toCompanion(bool nullToAbsent) {
    return MedidasCompanion(
      id: Value(id),
      zona: Value(zona),
      dia: Value(dia),
      valorCm: Value(valorCm),
    );
  }

  factory MedidaRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MedidaRow(
      id: serializer.fromJson<int>(json['id']),
      zona: $MedidasTable.$converterzona.fromJson(
        serializer.fromJson<String>(json['zona']),
      ),
      dia: serializer.fromJson<String>(json['dia']),
      valorCm: serializer.fromJson<double>(json['valorCm']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'zona': serializer.toJson<String>(
        $MedidasTable.$converterzona.toJson(zona),
      ),
      'dia': serializer.toJson<String>(dia),
      'valorCm': serializer.toJson<double>(valorCm),
    };
  }

  MedidaRow copyWith({
    int? id,
    ZonaMedida? zona,
    String? dia,
    double? valorCm,
  }) => MedidaRow(
    id: id ?? this.id,
    zona: zona ?? this.zona,
    dia: dia ?? this.dia,
    valorCm: valorCm ?? this.valorCm,
  );
  MedidaRow copyWithCompanion(MedidasCompanion data) {
    return MedidaRow(
      id: data.id.present ? data.id.value : this.id,
      zona: data.zona.present ? data.zona.value : this.zona,
      dia: data.dia.present ? data.dia.value : this.dia,
      valorCm: data.valorCm.present ? data.valorCm.value : this.valorCm,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MedidaRow(')
          ..write('id: $id, ')
          ..write('zona: $zona, ')
          ..write('dia: $dia, ')
          ..write('valorCm: $valorCm')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, zona, dia, valorCm);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MedidaRow &&
          other.id == this.id &&
          other.zona == this.zona &&
          other.dia == this.dia &&
          other.valorCm == this.valorCm);
}

class MedidasCompanion extends UpdateCompanion<MedidaRow> {
  final Value<int> id;
  final Value<ZonaMedida> zona;
  final Value<String> dia;
  final Value<double> valorCm;
  const MedidasCompanion({
    this.id = const Value.absent(),
    this.zona = const Value.absent(),
    this.dia = const Value.absent(),
    this.valorCm = const Value.absent(),
  });
  MedidasCompanion.insert({
    this.id = const Value.absent(),
    required ZonaMedida zona,
    required String dia,
    required double valorCm,
  }) : zona = Value(zona),
       dia = Value(dia),
       valorCm = Value(valorCm);
  static Insertable<MedidaRow> custom({
    Expression<int>? id,
    Expression<String>? zona,
    Expression<String>? dia,
    Expression<double>? valorCm,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (zona != null) 'zona': zona,
      if (dia != null) 'dia': dia,
      if (valorCm != null) 'valor_cm': valorCm,
    });
  }

  MedidasCompanion copyWith({
    Value<int>? id,
    Value<ZonaMedida>? zona,
    Value<String>? dia,
    Value<double>? valorCm,
  }) {
    return MedidasCompanion(
      id: id ?? this.id,
      zona: zona ?? this.zona,
      dia: dia ?? this.dia,
      valorCm: valorCm ?? this.valorCm,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (zona.present) {
      map['zona'] = Variable<String>(
        $MedidasTable.$converterzona.toSql(zona.value),
      );
    }
    if (dia.present) {
      map['dia'] = Variable<String>(dia.value);
    }
    if (valorCm.present) {
      map['valor_cm'] = Variable<double>(valorCm.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MedidasCompanion(')
          ..write('id: $id, ')
          ..write('zona: $zona, ')
          ..write('dia: $dia, ')
          ..write('valorCm: $valorCm')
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
  late final $RutinasTable rutinas = $RutinasTable(this);
  late final $DiasRutinaTable diasRutina = $DiasRutinaTable(this);
  late final $EjerciciosPlanificadosTable ejerciciosPlanificados =
      $EjerciciosPlanificadosTable(this);
  late final $EntrenamientosTable entrenamientos = $EntrenamientosTable(this);
  late final $EjerciciosRealizadosTable ejerciciosRealizados =
      $EjerciciosRealizadosTable(this);
  late final $SeriesRealizadasTable seriesRealizadas = $SeriesRealizadasTable(
    this,
  );
  late final $RegistrosPesoTable registrosPeso = $RegistrosPesoTable(this);
  late final $MedidasTable medidas = $MedidasTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    ejercicios,
    tablaPreferencias,
    rutinas,
    diasRutina,
    ejerciciosPlanificados,
    entrenamientos,
    ejerciciosRealizados,
    seriesRealizadas,
    registrosPeso,
    medidas,
  ];
  @override
  StreamQueryUpdateRules get streamUpdateRules => const StreamQueryUpdateRules([
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'rutinas',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('dias_rutina', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'dias_rutina',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('ejercicios_planificados', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'entrenamientos',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('ejercicios_realizados', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'ejercicios_realizados',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('series', kind: UpdateKind.delete)],
    ),
  ]);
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

final class $$EjerciciosTableReferences
    extends BaseReferences<_$AppDatabase, $EjerciciosTable, EjercicioRow> {
  $$EjerciciosTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<
    $EjerciciosPlanificadosTable,
    List<EjercicioPlanificadoRow>
  >
  _ejerciciosPlanificadosRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.ejerciciosPlanificados,
        aliasName: 'ejercicios__id__ejercicios_planificados__ejercicio_id',
      );

  $$EjerciciosPlanificadosTableProcessedTableManager
  get ejerciciosPlanificadosRefs {
    final manager = $$EjerciciosPlanificadosTableTableManager(
      $_db,
      $_db.ejerciciosPlanificados,
    ).filter((f) => f.ejercicioId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _ejerciciosPlanificadosRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $EjerciciosRealizadosTable,
    List<EjercicioRealizadoRow>
  >
  _ejerciciosRealizadosRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.ejerciciosRealizados,
        aliasName: 'ejercicios__id__ejercicios_realizados__ejercicio_id',
      );

  $$EjerciciosRealizadosTableProcessedTableManager
  get ejerciciosRealizadosRefs {
    final manager = $$EjerciciosRealizadosTableTableManager(
      $_db,
      $_db.ejerciciosRealizados,
    ).filter((f) => f.ejercicioId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _ejerciciosRealizadosRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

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

  Expression<bool> ejerciciosPlanificadosRefs(
    Expression<bool> Function($$EjerciciosPlanificadosTableFilterComposer f) f,
  ) {
    final $$EjerciciosPlanificadosTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.ejerciciosPlanificados,
          getReferencedColumn: (t) => t.ejercicioId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$EjerciciosPlanificadosTableFilterComposer(
                $db: $db,
                $table: $db.ejerciciosPlanificados,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<bool> ejerciciosRealizadosRefs(
    Expression<bool> Function($$EjerciciosRealizadosTableFilterComposer f) f,
  ) {
    final $$EjerciciosRealizadosTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.ejerciciosRealizados,
      getReferencedColumn: (t) => t.ejercicioId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EjerciciosRealizadosTableFilterComposer(
            $db: $db,
            $table: $db.ejerciciosRealizados,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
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

  Expression<T> ejerciciosPlanificadosRefs<T extends Object>(
    Expression<T> Function($$EjerciciosPlanificadosTableAnnotationComposer a) f,
  ) {
    final $$EjerciciosPlanificadosTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.ejerciciosPlanificados,
          getReferencedColumn: (t) => t.ejercicioId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$EjerciciosPlanificadosTableAnnotationComposer(
                $db: $db,
                $table: $db.ejerciciosPlanificados,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> ejerciciosRealizadosRefs<T extends Object>(
    Expression<T> Function($$EjerciciosRealizadosTableAnnotationComposer a) f,
  ) {
    final $$EjerciciosRealizadosTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.ejerciciosRealizados,
          getReferencedColumn: (t) => t.ejercicioId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$EjerciciosRealizadosTableAnnotationComposer(
                $db: $db,
                $table: $db.ejerciciosRealizados,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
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
          (EjercicioRow, $$EjerciciosTableReferences),
          EjercicioRow,
          PrefetchHooks Function({
            bool ejerciciosPlanificadosRefs,
            bool ejerciciosRealizadosRefs,
          })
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
                  $$EjerciciosTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                ejerciciosPlanificadosRefs = false,
                ejerciciosRealizadosRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (ejerciciosPlanificadosRefs) db.ejerciciosPlanificados,
                    if (ejerciciosRealizadosRefs) db.ejerciciosRealizados,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (ejerciciosPlanificadosRefs)
                        await $_getPrefetchedDataByColumns<
                          EjercicioRow,
                          $EjerciciosTable,
                          EjercicioPlanificadoRow,
                          $EjerciciosPlanificadosTable
                        >(
                          currentTable: table,
                          referencedTable: $$EjerciciosTableReferences
                              ._ejerciciosPlanificadosRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$EjerciciosTableReferences(
                                db,
                                table,
                                p0,
                              ).ejerciciosPlanificadosRefs,
                          currentColumn: 'id',
                          referencedColumn: 'ejercicio_id',
                          typedResults: items,
                        ),
                      if (ejerciciosRealizadosRefs)
                        await $_getPrefetchedDataByColumns<
                          EjercicioRow,
                          $EjerciciosTable,
                          EjercicioRealizadoRow,
                          $EjerciciosRealizadosTable
                        >(
                          currentTable: table,
                          referencedTable: $$EjerciciosTableReferences
                              ._ejerciciosRealizadosRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$EjerciciosTableReferences(
                                db,
                                table,
                                p0,
                              ).ejerciciosRealizadosRefs,
                          currentColumn: 'id',
                          referencedColumn: 'ejercicio_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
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
      (EjercicioRow, $$EjerciciosTableReferences),
      EjercicioRow,
      PrefetchHooks Function({
        bool ejerciciosPlanificadosRefs,
        bool ejerciciosRealizadosRefs,
      })
    >;
typedef $$TablaPreferenciasTableCreateCompanionBuilder =
    TablaPreferenciasCompanion Function({
      Value<int> id,
      required UnidadPeso unidadPeso,
      required UnidadMedida unidadMedida,
      Value<Idioma> idioma,
      Value<double?> pesoObjetivoKg,
    });
typedef $$TablaPreferenciasTableUpdateCompanionBuilder =
    TablaPreferenciasCompanion Function({
      Value<int> id,
      Value<UnidadPeso> unidadPeso,
      Value<UnidadMedida> unidadMedida,
      Value<Idioma> idioma,
      Value<double?> pesoObjetivoKg,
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

  ColumnWithTypeConverterFilters<Idioma, Idioma, String> get idioma =>
      $composableBuilder(
        column: $table.idioma,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<double> get pesoObjetivoKg => $composableBuilder(
    column: $table.pesoObjetivoKg,
    builder: (column) => ColumnFilters(column),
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

  ColumnOrderings<String> get idioma => $composableBuilder(
    column: $table.idioma,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get pesoObjetivoKg => $composableBuilder(
    column: $table.pesoObjetivoKg,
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

  GeneratedColumnWithTypeConverter<Idioma, String> get idioma =>
      $composableBuilder(column: $table.idioma, builder: (column) => column);

  GeneratedColumn<double> get pesoObjetivoKg => $composableBuilder(
    column: $table.pesoObjetivoKg,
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
                Value<Idioma> idioma = const Value.absent(),
                Value<double?> pesoObjetivoKg = const Value.absent(),
              }) => TablaPreferenciasCompanion(
                id: id,
                unidadPeso: unidadPeso,
                unidadMedida: unidadMedida,
                idioma: idioma,
                pesoObjetivoKg: pesoObjetivoKg,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required UnidadPeso unidadPeso,
                required UnidadMedida unidadMedida,
                Value<Idioma> idioma = const Value.absent(),
                Value<double?> pesoObjetivoKg = const Value.absent(),
              }) => TablaPreferenciasCompanion.insert(
                id: id,
                unidadPeso: unidadPeso,
                unidadMedida: unidadMedida,
                idioma: idioma,
                pesoObjetivoKg: pesoObjetivoKg,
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
typedef $$RutinasTableCreateCompanionBuilder = RutinasCompanion Function({
  Value<int> id,
  required String nombre,
  required TipoRutina tipo,
  required String fechaInicio,
});
typedef $$RutinasTableUpdateCompanionBuilder = RutinasCompanion Function({
  Value<int> id,
  Value<String> nombre,
  Value<TipoRutina> tipo,
  Value<String> fechaInicio,
});

final class $$RutinasTableReferences
    extends BaseReferences<_$AppDatabase, $RutinasTable, RutinaRow> {
  $$RutinasTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$DiasRutinaTable, List<DiaRutinaRow>>
  _diasRutinaRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.diasRutina,
    aliasName: 'rutinas__id__dias_rutina__rutina_id',
  );

  $$DiasRutinaTableProcessedTableManager get diasRutinaRefs {
    final manager = $$DiasRutinaTableTableManager(
      $_db,
      $_db.diasRutina,
    ).filter((f) => f.rutinaId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_diasRutinaRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$RutinasTableFilterComposer
    extends Composer<_$AppDatabase, $RutinasTable> {
  $$RutinasTableFilterComposer({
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

  ColumnFilters<String> get nombre => $composableBuilder(
    column: $table.nombre,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<TipoRutina, TipoRutina, String> get tipo =>
      $composableBuilder(
        column: $table.tipo,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<String> get fechaInicio => $composableBuilder(
    column: $table.fechaInicio,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> diasRutinaRefs(
    Expression<bool> Function($$DiasRutinaTableFilterComposer f) f,
  ) {
    final $$DiasRutinaTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.diasRutina,
      getReferencedColumn: (t) => t.rutinaId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DiasRutinaTableFilterComposer(
            $db: $db,
            $table: $db.diasRutina,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$RutinasTableOrderingComposer
    extends Composer<_$AppDatabase, $RutinasTable> {
  $$RutinasTableOrderingComposer({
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

  ColumnOrderings<String> get nombre => $composableBuilder(
    column: $table.nombre,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tipo => $composableBuilder(
    column: $table.tipo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fechaInicio => $composableBuilder(
    column: $table.fechaInicio,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$RutinasTableAnnotationComposer
    extends Composer<_$AppDatabase, $RutinasTable> {
  $$RutinasTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get nombre =>
      $composableBuilder(column: $table.nombre, builder: (column) => column);

  GeneratedColumnWithTypeConverter<TipoRutina, String> get tipo =>
      $composableBuilder(column: $table.tipo, builder: (column) => column);

  GeneratedColumn<String> get fechaInicio => $composableBuilder(
    column: $table.fechaInicio,
    builder: (column) => column,
  );

  Expression<T> diasRutinaRefs<T extends Object>(
    Expression<T> Function($$DiasRutinaTableAnnotationComposer a) f,
  ) {
    final $$DiasRutinaTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.diasRutina,
      getReferencedColumn: (t) => t.rutinaId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DiasRutinaTableAnnotationComposer(
            $db: $db,
            $table: $db.diasRutina,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$RutinasTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $RutinasTable,
          RutinaRow,
          $$RutinasTableFilterComposer,
          $$RutinasTableOrderingComposer,
          $$RutinasTableAnnotationComposer,
          $$RutinasTableCreateCompanionBuilder,
          $$RutinasTableUpdateCompanionBuilder,
          (RutinaRow, $$RutinasTableReferences),
          RutinaRow,
          PrefetchHooks Function({bool diasRutinaRefs})
        > {
  $$RutinasTableTableManager(_$AppDatabase db, $RutinasTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$RutinasTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$RutinasTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$RutinasTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> nombre = const Value.absent(),
                Value<TipoRutina> tipo = const Value.absent(),
                Value<String> fechaInicio = const Value.absent(),
              }) => RutinasCompanion(
                id: id,
                nombre: nombre,
                tipo: tipo,
                fechaInicio: fechaInicio,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String nombre,
                required TipoRutina tipo,
                required String fechaInicio,
              }) => RutinasCompanion.insert(
                id: id,
                nombre: nombre,
                tipo: tipo,
                fechaInicio: fechaInicio,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$RutinasTable, RutinaRow>(table),
                  $$RutinasTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({diasRutinaRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (diasRutinaRefs) db.diasRutina],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (diasRutinaRefs)
                    await $_getPrefetchedDataByColumns<
                      RutinaRow,
                      $RutinasTable,
                      DiaRutinaRow,
                      $DiasRutinaTable
                    >(
                      currentTable: table,
                      referencedTable: $$RutinasTableReferences
                          ._diasRutinaRefsTable(db),
                      managerFromTypedResult: (p0) => $$RutinasTableReferences(
                        db,
                        table,
                        p0,
                      ).diasRutinaRefs,
                      currentColumn: 'id',
                      referencedColumn: 'rutina_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$RutinasTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $RutinasTable,
      RutinaRow,
      $$RutinasTableFilterComposer,
      $$RutinasTableOrderingComposer,
      $$RutinasTableAnnotationComposer,
      $$RutinasTableCreateCompanionBuilder,
      $$RutinasTableUpdateCompanionBuilder,
      (RutinaRow, $$RutinasTableReferences),
      RutinaRow,
      PrefetchHooks Function({bool diasRutinaRefs})
    >;
typedef $$DiasRutinaTableCreateCompanionBuilder = DiasRutinaCompanion Function({
  Value<int> id,
  required int rutinaId,
  required int semana,
  required int diaSemana,
  Value<String?> nombre,
});
typedef $$DiasRutinaTableUpdateCompanionBuilder = DiasRutinaCompanion Function({
  Value<int> id,
  Value<int> rutinaId,
  Value<int> semana,
  Value<int> diaSemana,
  Value<String?> nombre,
});

final class $$DiasRutinaTableReferences
    extends BaseReferences<_$AppDatabase, $DiasRutinaTable, DiaRutinaRow> {
  $$DiasRutinaTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $RutinasTable _rutinaIdTable(_$AppDatabase db) =>
      db.rutinas.createAlias('dias_rutina__rutina_id__rutinas__id');

  $$RutinasTableProcessedTableManager get rutinaId {
    final $_column = $_itemColumn<int>('rutina_id')!;

    final manager = $$RutinasTableTableManager(
      $_db,
      $_db.rutinas,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_rutinaIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<
    $EjerciciosPlanificadosTable,
    List<EjercicioPlanificadoRow>
  >
  _ejerciciosPlanificadosRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.ejerciciosPlanificados,
        aliasName: 'dias_rutina__id__ejercicios_planificados__dia_rutina_id',
      );

  $$EjerciciosPlanificadosTableProcessedTableManager
  get ejerciciosPlanificadosRefs {
    final manager = $$EjerciciosPlanificadosTableTableManager(
      $_db,
      $_db.ejerciciosPlanificados,
    ).filter((f) => f.diaRutinaId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _ejerciciosPlanificadosRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$DiasRutinaTableFilterComposer
    extends Composer<_$AppDatabase, $DiasRutinaTable> {
  $$DiasRutinaTableFilterComposer({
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

  ColumnFilters<int> get semana => $composableBuilder(
    column: $table.semana,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get diaSemana => $composableBuilder(
    column: $table.diaSemana,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nombre => $composableBuilder(
    column: $table.nombre,
    builder: (column) => ColumnFilters(column),
  );

  $$RutinasTableFilterComposer get rutinaId {
    final $$RutinasTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.rutinaId,
      referencedTable: $db.rutinas,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RutinasTableFilterComposer(
            $db: $db,
            $table: $db.rutinas,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> ejerciciosPlanificadosRefs(
    Expression<bool> Function($$EjerciciosPlanificadosTableFilterComposer f) f,
  ) {
    final $$EjerciciosPlanificadosTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.ejerciciosPlanificados,
          getReferencedColumn: (t) => t.diaRutinaId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$EjerciciosPlanificadosTableFilterComposer(
                $db: $db,
                $table: $db.ejerciciosPlanificados,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$DiasRutinaTableOrderingComposer
    extends Composer<_$AppDatabase, $DiasRutinaTable> {
  $$DiasRutinaTableOrderingComposer({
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

  ColumnOrderings<int> get semana => $composableBuilder(
    column: $table.semana,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get diaSemana => $composableBuilder(
    column: $table.diaSemana,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nombre => $composableBuilder(
    column: $table.nombre,
    builder: (column) => ColumnOrderings(column),
  );

  $$RutinasTableOrderingComposer get rutinaId {
    final $$RutinasTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.rutinaId,
      referencedTable: $db.rutinas,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RutinasTableOrderingComposer(
            $db: $db,
            $table: $db.rutinas,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$DiasRutinaTableAnnotationComposer
    extends Composer<_$AppDatabase, $DiasRutinaTable> {
  $$DiasRutinaTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get semana =>
      $composableBuilder(column: $table.semana, builder: (column) => column);

  GeneratedColumn<int> get diaSemana =>
      $composableBuilder(column: $table.diaSemana, builder: (column) => column);

  GeneratedColumn<String> get nombre =>
      $composableBuilder(column: $table.nombre, builder: (column) => column);

  $$RutinasTableAnnotationComposer get rutinaId {
    final $$RutinasTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.rutinaId,
      referencedTable: $db.rutinas,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RutinasTableAnnotationComposer(
            $db: $db,
            $table: $db.rutinas,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> ejerciciosPlanificadosRefs<T extends Object>(
    Expression<T> Function($$EjerciciosPlanificadosTableAnnotationComposer a) f,
  ) {
    final $$EjerciciosPlanificadosTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.ejerciciosPlanificados,
          getReferencedColumn: (t) => t.diaRutinaId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$EjerciciosPlanificadosTableAnnotationComposer(
                $db: $db,
                $table: $db.ejerciciosPlanificados,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$DiasRutinaTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $DiasRutinaTable,
          DiaRutinaRow,
          $$DiasRutinaTableFilterComposer,
          $$DiasRutinaTableOrderingComposer,
          $$DiasRutinaTableAnnotationComposer,
          $$DiasRutinaTableCreateCompanionBuilder,
          $$DiasRutinaTableUpdateCompanionBuilder,
          (DiaRutinaRow, $$DiasRutinaTableReferences),
          DiaRutinaRow,
          PrefetchHooks Function({
            bool rutinaId,
            bool ejerciciosPlanificadosRefs,
          })
        > {
  $$DiasRutinaTableTableManager(_$AppDatabase db, $DiasRutinaTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DiasRutinaTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DiasRutinaTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DiasRutinaTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> rutinaId = const Value.absent(),
                Value<int> semana = const Value.absent(),
                Value<int> diaSemana = const Value.absent(),
                Value<String?> nombre = const Value.absent(),
              }) => DiasRutinaCompanion(
                id: id,
                rutinaId: rutinaId,
                semana: semana,
                diaSemana: diaSemana,
                nombre: nombre,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int rutinaId,
                required int semana,
                required int diaSemana,
                Value<String?> nombre = const Value.absent(),
              }) => DiasRutinaCompanion.insert(
                id: id,
                rutinaId: rutinaId,
                semana: semana,
                diaSemana: diaSemana,
                nombre: nombre,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$DiasRutinaTable, DiaRutinaRow>(table),
                  $$DiasRutinaTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({rutinaId = false, ejerciciosPlanificadosRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (ejerciciosPlanificadosRefs) db.ejerciciosPlanificados,
                  ],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (rutinaId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.rutinaId,
                            referencedTable: $$DiasRutinaTableReferences
                                ._rutinaIdTable(db),
                            referencedColumn: $$DiasRutinaTableReferences
                                ._rutinaIdTable(db)
                                .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (ejerciciosPlanificadosRefs)
                        await $_getPrefetchedDataByColumns<
                          DiaRutinaRow,
                          $DiasRutinaTable,
                          EjercicioPlanificadoRow,
                          $EjerciciosPlanificadosTable
                        >(
                          currentTable: table,
                          referencedTable: $$DiasRutinaTableReferences
                              ._ejerciciosPlanificadosRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$DiasRutinaTableReferences(
                                db,
                                table,
                                p0,
                              ).ejerciciosPlanificadosRefs,
                          currentColumn: 'id',
                          referencedColumn: 'dia_rutina_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$DiasRutinaTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $DiasRutinaTable,
      DiaRutinaRow,
      $$DiasRutinaTableFilterComposer,
      $$DiasRutinaTableOrderingComposer,
      $$DiasRutinaTableAnnotationComposer,
      $$DiasRutinaTableCreateCompanionBuilder,
      $$DiasRutinaTableUpdateCompanionBuilder,
      (DiaRutinaRow, $$DiasRutinaTableReferences),
      DiaRutinaRow,
      PrefetchHooks Function({bool rutinaId, bool ejerciciosPlanificadosRefs})
    >;
typedef $$EjerciciosPlanificadosTableCreateCompanionBuilder =
    EjerciciosPlanificadosCompanion Function({
      Value<int> id,
      required int diaRutinaId,
      required int ejercicioId,
      required int orden,
      required int series,
      required int repsObjetivo,
      Value<double?> pesoObjetivoKg,
    });
typedef $$EjerciciosPlanificadosTableUpdateCompanionBuilder =
    EjerciciosPlanificadosCompanion Function({
      Value<int> id,
      Value<int> diaRutinaId,
      Value<int> ejercicioId,
      Value<int> orden,
      Value<int> series,
      Value<int> repsObjetivo,
      Value<double?> pesoObjetivoKg,
    });

final class $$EjerciciosPlanificadosTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $EjerciciosPlanificadosTable,
          EjercicioPlanificadoRow
        > {
  $$EjerciciosPlanificadosTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $DiasRutinaTable _diaRutinaIdTable(_$AppDatabase db) => db.diasRutina
      .createAlias('ejercicios_planificados__dia_rutina_id__dias_rutina__id');

  $$DiasRutinaTableProcessedTableManager get diaRutinaId {
    final $_column = $_itemColumn<int>('dia_rutina_id')!;

    final manager = $$DiasRutinaTableTableManager(
      $_db,
      $_db.diasRutina,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_diaRutinaIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $EjerciciosTable _ejercicioIdTable(_$AppDatabase db) => db.ejercicios
      .createAlias('ejercicios_planificados__ejercicio_id__ejercicios__id');

  $$EjerciciosTableProcessedTableManager get ejercicioId {
    final $_column = $_itemColumn<int>('ejercicio_id')!;

    final manager = $$EjerciciosTableTableManager(
      $_db,
      $_db.ejercicios,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_ejercicioIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$EjerciciosPlanificadosTableFilterComposer
    extends Composer<_$AppDatabase, $EjerciciosPlanificadosTable> {
  $$EjerciciosPlanificadosTableFilterComposer({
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

  ColumnFilters<int> get orden => $composableBuilder(
    column: $table.orden,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get series => $composableBuilder(
    column: $table.series,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get repsObjetivo => $composableBuilder(
    column: $table.repsObjetivo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get pesoObjetivoKg => $composableBuilder(
    column: $table.pesoObjetivoKg,
    builder: (column) => ColumnFilters(column),
  );

  $$DiasRutinaTableFilterComposer get diaRutinaId {
    final $$DiasRutinaTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.diaRutinaId,
      referencedTable: $db.diasRutina,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DiasRutinaTableFilterComposer(
            $db: $db,
            $table: $db.diasRutina,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$EjerciciosTableFilterComposer get ejercicioId {
    final $$EjerciciosTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.ejercicioId,
      referencedTable: $db.ejercicios,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EjerciciosTableFilterComposer(
            $db: $db,
            $table: $db.ejercicios,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$EjerciciosPlanificadosTableOrderingComposer
    extends Composer<_$AppDatabase, $EjerciciosPlanificadosTable> {
  $$EjerciciosPlanificadosTableOrderingComposer({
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

  ColumnOrderings<int> get orden => $composableBuilder(
    column: $table.orden,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get series => $composableBuilder(
    column: $table.series,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get repsObjetivo => $composableBuilder(
    column: $table.repsObjetivo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get pesoObjetivoKg => $composableBuilder(
    column: $table.pesoObjetivoKg,
    builder: (column) => ColumnOrderings(column),
  );

  $$DiasRutinaTableOrderingComposer get diaRutinaId {
    final $$DiasRutinaTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.diaRutinaId,
      referencedTable: $db.diasRutina,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DiasRutinaTableOrderingComposer(
            $db: $db,
            $table: $db.diasRutina,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$EjerciciosTableOrderingComposer get ejercicioId {
    final $$EjerciciosTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.ejercicioId,
      referencedTable: $db.ejercicios,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EjerciciosTableOrderingComposer(
            $db: $db,
            $table: $db.ejercicios,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$EjerciciosPlanificadosTableAnnotationComposer
    extends Composer<_$AppDatabase, $EjerciciosPlanificadosTable> {
  $$EjerciciosPlanificadosTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get orden =>
      $composableBuilder(column: $table.orden, builder: (column) => column);

  GeneratedColumn<int> get series =>
      $composableBuilder(column: $table.series, builder: (column) => column);

  GeneratedColumn<int> get repsObjetivo => $composableBuilder(
    column: $table.repsObjetivo,
    builder: (column) => column,
  );

  GeneratedColumn<double> get pesoObjetivoKg => $composableBuilder(
    column: $table.pesoObjetivoKg,
    builder: (column) => column,
  );

  $$DiasRutinaTableAnnotationComposer get diaRutinaId {
    final $$DiasRutinaTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.diaRutinaId,
      referencedTable: $db.diasRutina,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DiasRutinaTableAnnotationComposer(
            $db: $db,
            $table: $db.diasRutina,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$EjerciciosTableAnnotationComposer get ejercicioId {
    final $$EjerciciosTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.ejercicioId,
      referencedTable: $db.ejercicios,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EjerciciosTableAnnotationComposer(
            $db: $db,
            $table: $db.ejercicios,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$EjerciciosPlanificadosTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $EjerciciosPlanificadosTable,
          EjercicioPlanificadoRow,
          $$EjerciciosPlanificadosTableFilterComposer,
          $$EjerciciosPlanificadosTableOrderingComposer,
          $$EjerciciosPlanificadosTableAnnotationComposer,
          $$EjerciciosPlanificadosTableCreateCompanionBuilder,
          $$EjerciciosPlanificadosTableUpdateCompanionBuilder,
          (EjercicioPlanificadoRow, $$EjerciciosPlanificadosTableReferences),
          EjercicioPlanificadoRow,
          PrefetchHooks Function({bool diaRutinaId, bool ejercicioId})
        > {
  $$EjerciciosPlanificadosTableTableManager(
    _$AppDatabase db,
    $EjerciciosPlanificadosTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$EjerciciosPlanificadosTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$EjerciciosPlanificadosTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$EjerciciosPlanificadosTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> diaRutinaId = const Value.absent(),
                Value<int> ejercicioId = const Value.absent(),
                Value<int> orden = const Value.absent(),
                Value<int> series = const Value.absent(),
                Value<int> repsObjetivo = const Value.absent(),
                Value<double?> pesoObjetivoKg = const Value.absent(),
              }) => EjerciciosPlanificadosCompanion(
                id: id,
                diaRutinaId: diaRutinaId,
                ejercicioId: ejercicioId,
                orden: orden,
                series: series,
                repsObjetivo: repsObjetivo,
                pesoObjetivoKg: pesoObjetivoKg,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int diaRutinaId,
                required int ejercicioId,
                required int orden,
                required int series,
                required int repsObjetivo,
                Value<double?> pesoObjetivoKg = const Value.absent(),
              }) => EjerciciosPlanificadosCompanion.insert(
                id: id,
                diaRutinaId: diaRutinaId,
                ejercicioId: ejercicioId,
                orden: orden,
                series: series,
                repsObjetivo: repsObjetivo,
                pesoObjetivoKg: pesoObjetivoKg,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $EjerciciosPlanificadosTable,
                    EjercicioPlanificadoRow
                  >(table),
                  $$EjerciciosPlanificadosTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({diaRutinaId = false, ejercicioId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (diaRutinaId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.diaRutinaId,
                        referencedTable: $$EjerciciosPlanificadosTableReferences
                            ._diaRutinaIdTable(db),
                        referencedColumn:
                            $$EjerciciosPlanificadosTableReferences
                                ._diaRutinaIdTable(db)
                                .id,
                      ) as T;
                    }
                    if (ejercicioId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.ejercicioId,
                        referencedTable: $$EjerciciosPlanificadosTableReferences
                            ._ejercicioIdTable(db),
                        referencedColumn:
                            $$EjerciciosPlanificadosTableReferences
                                ._ejercicioIdTable(db)
                                .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$EjerciciosPlanificadosTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $EjerciciosPlanificadosTable,
      EjercicioPlanificadoRow,
      $$EjerciciosPlanificadosTableFilterComposer,
      $$EjerciciosPlanificadosTableOrderingComposer,
      $$EjerciciosPlanificadosTableAnnotationComposer,
      $$EjerciciosPlanificadosTableCreateCompanionBuilder,
      $$EjerciciosPlanificadosTableUpdateCompanionBuilder,
      (EjercicioPlanificadoRow, $$EjerciciosPlanificadosTableReferences),
      EjercicioPlanificadoRow,
      PrefetchHooks Function({bool diaRutinaId, bool ejercicioId})
    >;
typedef $$EntrenamientosTableCreateCompanionBuilder =
    EntrenamientosCompanion Function({Value<int> id, required String dia});
typedef $$EntrenamientosTableUpdateCompanionBuilder =
    EntrenamientosCompanion Function({Value<int> id, Value<String> dia});

final class $$EntrenamientosTableReferences
    extends
        BaseReferences<_$AppDatabase, $EntrenamientosTable, EntrenamientoRow> {
  $$EntrenamientosTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static MultiTypedResultKey<
    $EjerciciosRealizadosTable,
    List<EjercicioRealizadoRow>
  >
  _ejerciciosRealizadosRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.ejerciciosRealizados,
        aliasName:
            'entrenamientos__id__ejercicios_realizados__entrenamiento_id',
      );

  $$EjerciciosRealizadosTableProcessedTableManager
  get ejerciciosRealizadosRefs {
    final manager = $$EjerciciosRealizadosTableTableManager(
      $_db,
      $_db.ejerciciosRealizados,
    ).filter((f) => f.entrenamientoId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _ejerciciosRealizadosRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$EntrenamientosTableFilterComposer
    extends Composer<_$AppDatabase, $EntrenamientosTable> {
  $$EntrenamientosTableFilterComposer({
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

  ColumnFilters<String> get dia => $composableBuilder(
    column: $table.dia,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> ejerciciosRealizadosRefs(
    Expression<bool> Function($$EjerciciosRealizadosTableFilterComposer f) f,
  ) {
    final $$EjerciciosRealizadosTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.ejerciciosRealizados,
      getReferencedColumn: (t) => t.entrenamientoId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EjerciciosRealizadosTableFilterComposer(
            $db: $db,
            $table: $db.ejerciciosRealizados,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$EntrenamientosTableOrderingComposer
    extends Composer<_$AppDatabase, $EntrenamientosTable> {
  $$EntrenamientosTableOrderingComposer({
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

  ColumnOrderings<String> get dia => $composableBuilder(
    column: $table.dia,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$EntrenamientosTableAnnotationComposer
    extends Composer<_$AppDatabase, $EntrenamientosTable> {
  $$EntrenamientosTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get dia =>
      $composableBuilder(column: $table.dia, builder: (column) => column);

  Expression<T> ejerciciosRealizadosRefs<T extends Object>(
    Expression<T> Function($$EjerciciosRealizadosTableAnnotationComposer a) f,
  ) {
    final $$EjerciciosRealizadosTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.ejerciciosRealizados,
          getReferencedColumn: (t) => t.entrenamientoId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$EjerciciosRealizadosTableAnnotationComposer(
                $db: $db,
                $table: $db.ejerciciosRealizados,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$EntrenamientosTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $EntrenamientosTable,
          EntrenamientoRow,
          $$EntrenamientosTableFilterComposer,
          $$EntrenamientosTableOrderingComposer,
          $$EntrenamientosTableAnnotationComposer,
          $$EntrenamientosTableCreateCompanionBuilder,
          $$EntrenamientosTableUpdateCompanionBuilder,
          (EntrenamientoRow, $$EntrenamientosTableReferences),
          EntrenamientoRow,
          PrefetchHooks Function({bool ejerciciosRealizadosRefs})
        > {
  $$EntrenamientosTableTableManager(
    _$AppDatabase db,
    $EntrenamientosTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$EntrenamientosTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$EntrenamientosTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$EntrenamientosTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> dia = const Value.absent(),
          }) => EntrenamientosCompanion(id: id, dia: dia),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String dia,
          }) => EntrenamientosCompanion.insert(id: id, dia: dia),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$EntrenamientosTable, EntrenamientoRow>(table),
                  $$EntrenamientosTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({ejerciciosRealizadosRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (ejerciciosRealizadosRefs) db.ejerciciosRealizados,
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (ejerciciosRealizadosRefs)
                    await $_getPrefetchedDataByColumns<
                      EntrenamientoRow,
                      $EntrenamientosTable,
                      EjercicioRealizadoRow,
                      $EjerciciosRealizadosTable
                    >(
                      currentTable: table,
                      referencedTable: $$EntrenamientosTableReferences
                          ._ejerciciosRealizadosRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$EntrenamientosTableReferences(
                            db,
                            table,
                            p0,
                          ).ejerciciosRealizadosRefs,
                      currentColumn: 'id',
                      referencedColumn: 'entrenamiento_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$EntrenamientosTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $EntrenamientosTable,
      EntrenamientoRow,
      $$EntrenamientosTableFilterComposer,
      $$EntrenamientosTableOrderingComposer,
      $$EntrenamientosTableAnnotationComposer,
      $$EntrenamientosTableCreateCompanionBuilder,
      $$EntrenamientosTableUpdateCompanionBuilder,
      (EntrenamientoRow, $$EntrenamientosTableReferences),
      EntrenamientoRow,
      PrefetchHooks Function({bool ejerciciosRealizadosRefs})
    >;
typedef $$EjerciciosRealizadosTableCreateCompanionBuilder =
    EjerciciosRealizadosCompanion Function({
      Value<int> id,
      required int entrenamientoId,
      required int ejercicioId,
      required int orden,
    });
typedef $$EjerciciosRealizadosTableUpdateCompanionBuilder =
    EjerciciosRealizadosCompanion Function({
      Value<int> id,
      Value<int> entrenamientoId,
      Value<int> ejercicioId,
      Value<int> orden,
    });

final class $$EjerciciosRealizadosTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $EjerciciosRealizadosTable,
          EjercicioRealizadoRow
        > {
  $$EjerciciosRealizadosTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $EntrenamientosTable _entrenamientoIdTable(_$AppDatabase db) =>
      db.entrenamientos.createAlias(
        'ejercicios_realizados__entrenamiento_id__entrenamientos__id',
      );

  $$EntrenamientosTableProcessedTableManager get entrenamientoId {
    final $_column = $_itemColumn<int>('entrenamiento_id')!;

    final manager = $$EntrenamientosTableTableManager(
      $_db,
      $_db.entrenamientos,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_entrenamientoIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $EjerciciosTable _ejercicioIdTable(_$AppDatabase db) => db.ejercicios
      .createAlias('ejercicios_realizados__ejercicio_id__ejercicios__id');

  $$EjerciciosTableProcessedTableManager get ejercicioId {
    final $_column = $_itemColumn<int>('ejercicio_id')!;

    final manager = $$EjerciciosTableTableManager(
      $_db,
      $_db.ejercicios,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_ejercicioIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$SeriesRealizadasTable, List<SerieRow>>
  _seriesRealizadasRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.seriesRealizadas,
    aliasName: 'ejercicios_realizados__id__series__ejercicio_realizado_id',
  );

  $$SeriesRealizadasTableProcessedTableManager get seriesRealizadasRefs {
    final manager =
        $$SeriesRealizadasTableTableManager($_db, $_db.seriesRealizadas).filter(
          (f) => f.ejercicioRealizadoId.id.sqlEquals($_itemColumn<int>('id')!),
        );

    final cache = $_typedResult.readTableOrNull(
      _seriesRealizadasRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$EjerciciosRealizadosTableFilterComposer
    extends Composer<_$AppDatabase, $EjerciciosRealizadosTable> {
  $$EjerciciosRealizadosTableFilterComposer({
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

  ColumnFilters<int> get orden => $composableBuilder(
    column: $table.orden,
    builder: (column) => ColumnFilters(column),
  );

  $$EntrenamientosTableFilterComposer get entrenamientoId {
    final $$EntrenamientosTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.entrenamientoId,
      referencedTable: $db.entrenamientos,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EntrenamientosTableFilterComposer(
            $db: $db,
            $table: $db.entrenamientos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$EjerciciosTableFilterComposer get ejercicioId {
    final $$EjerciciosTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.ejercicioId,
      referencedTable: $db.ejercicios,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EjerciciosTableFilterComposer(
            $db: $db,
            $table: $db.ejercicios,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> seriesRealizadasRefs(
    Expression<bool> Function($$SeriesRealizadasTableFilterComposer f) f,
  ) {
    final $$SeriesRealizadasTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.seriesRealizadas,
      getReferencedColumn: (t) => t.ejercicioRealizadoId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SeriesRealizadasTableFilterComposer(
            $db: $db,
            $table: $db.seriesRealizadas,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$EjerciciosRealizadosTableOrderingComposer
    extends Composer<_$AppDatabase, $EjerciciosRealizadosTable> {
  $$EjerciciosRealizadosTableOrderingComposer({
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

  ColumnOrderings<int> get orden => $composableBuilder(
    column: $table.orden,
    builder: (column) => ColumnOrderings(column),
  );

  $$EntrenamientosTableOrderingComposer get entrenamientoId {
    final $$EntrenamientosTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.entrenamientoId,
      referencedTable: $db.entrenamientos,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EntrenamientosTableOrderingComposer(
            $db: $db,
            $table: $db.entrenamientos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$EjerciciosTableOrderingComposer get ejercicioId {
    final $$EjerciciosTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.ejercicioId,
      referencedTable: $db.ejercicios,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EjerciciosTableOrderingComposer(
            $db: $db,
            $table: $db.ejercicios,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$EjerciciosRealizadosTableAnnotationComposer
    extends Composer<_$AppDatabase, $EjerciciosRealizadosTable> {
  $$EjerciciosRealizadosTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get orden =>
      $composableBuilder(column: $table.orden, builder: (column) => column);

  $$EntrenamientosTableAnnotationComposer get entrenamientoId {
    final $$EntrenamientosTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.entrenamientoId,
      referencedTable: $db.entrenamientos,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EntrenamientosTableAnnotationComposer(
            $db: $db,
            $table: $db.entrenamientos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$EjerciciosTableAnnotationComposer get ejercicioId {
    final $$EjerciciosTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.ejercicioId,
      referencedTable: $db.ejercicios,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EjerciciosTableAnnotationComposer(
            $db: $db,
            $table: $db.ejercicios,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> seriesRealizadasRefs<T extends Object>(
    Expression<T> Function($$SeriesRealizadasTableAnnotationComposer a) f,
  ) {
    final $$SeriesRealizadasTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.seriesRealizadas,
      getReferencedColumn: (t) => t.ejercicioRealizadoId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SeriesRealizadasTableAnnotationComposer(
            $db: $db,
            $table: $db.seriesRealizadas,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$EjerciciosRealizadosTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $EjerciciosRealizadosTable,
          EjercicioRealizadoRow,
          $$EjerciciosRealizadosTableFilterComposer,
          $$EjerciciosRealizadosTableOrderingComposer,
          $$EjerciciosRealizadosTableAnnotationComposer,
          $$EjerciciosRealizadosTableCreateCompanionBuilder,
          $$EjerciciosRealizadosTableUpdateCompanionBuilder,
          (EjercicioRealizadoRow, $$EjerciciosRealizadosTableReferences),
          EjercicioRealizadoRow,
          PrefetchHooks Function({
            bool entrenamientoId,
            bool ejercicioId,
            bool seriesRealizadasRefs,
          })
        > {
  $$EjerciciosRealizadosTableTableManager(
    _$AppDatabase db,
    $EjerciciosRealizadosTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$EjerciciosRealizadosTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$EjerciciosRealizadosTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$EjerciciosRealizadosTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> entrenamientoId = const Value.absent(),
                Value<int> ejercicioId = const Value.absent(),
                Value<int> orden = const Value.absent(),
              }) => EjerciciosRealizadosCompanion(
                id: id,
                entrenamientoId: entrenamientoId,
                ejercicioId: ejercicioId,
                orden: orden,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int entrenamientoId,
                required int ejercicioId,
                required int orden,
              }) => EjerciciosRealizadosCompanion.insert(
                id: id,
                entrenamientoId: entrenamientoId,
                ejercicioId: ejercicioId,
                orden: orden,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $EjerciciosRealizadosTable,
                    EjercicioRealizadoRow
                  >(table),
                  $$EjerciciosRealizadosTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                entrenamientoId = false,
                ejercicioId = false,
                seriesRealizadasRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (seriesRealizadasRefs) db.seriesRealizadas,
                  ],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (entrenamientoId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.entrenamientoId,
                            referencedTable:
                                $$EjerciciosRealizadosTableReferences
                                    ._entrenamientoIdTable(db),
                            referencedColumn:
                                $$EjerciciosRealizadosTableReferences
                                    ._entrenamientoIdTable(db)
                                    .id,
                          ) as T;
                        }
                        if (ejercicioId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.ejercicioId,
                            referencedTable:
                                $$EjerciciosRealizadosTableReferences
                                    ._ejercicioIdTable(db),
                            referencedColumn:
                                $$EjerciciosRealizadosTableReferences
                                    ._ejercicioIdTable(db)
                                    .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (seriesRealizadasRefs)
                        await $_getPrefetchedDataByColumns<
                          EjercicioRealizadoRow,
                          $EjerciciosRealizadosTable,
                          SerieRow,
                          $SeriesRealizadasTable
                        >(
                          currentTable: table,
                          referencedTable: $$EjerciciosRealizadosTableReferences
                              ._seriesRealizadasRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$EjerciciosRealizadosTableReferences(
                                db,
                                table,
                                p0,
                              ).seriesRealizadasRefs,
                          currentColumn: 'id',
                          referencedColumn: 'ejercicio_realizado_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$EjerciciosRealizadosTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $EjerciciosRealizadosTable,
      EjercicioRealizadoRow,
      $$EjerciciosRealizadosTableFilterComposer,
      $$EjerciciosRealizadosTableOrderingComposer,
      $$EjerciciosRealizadosTableAnnotationComposer,
      $$EjerciciosRealizadosTableCreateCompanionBuilder,
      $$EjerciciosRealizadosTableUpdateCompanionBuilder,
      (EjercicioRealizadoRow, $$EjerciciosRealizadosTableReferences),
      EjercicioRealizadoRow,
      PrefetchHooks Function({
        bool entrenamientoId,
        bool ejercicioId,
        bool seriesRealizadasRefs,
      })
    >;
typedef $$SeriesRealizadasTableCreateCompanionBuilder =
    SeriesRealizadasCompanion Function({
      Value<int> id,
      required int ejercicioRealizadoId,
      required int orden,
      required double pesoKg,
      required int reps,
      Value<bool> hecha,
    });
typedef $$SeriesRealizadasTableUpdateCompanionBuilder =
    SeriesRealizadasCompanion Function({
      Value<int> id,
      Value<int> ejercicioRealizadoId,
      Value<int> orden,
      Value<double> pesoKg,
      Value<int> reps,
      Value<bool> hecha,
    });

final class $$SeriesRealizadasTableReferences
    extends BaseReferences<_$AppDatabase, $SeriesRealizadasTable, SerieRow> {
  $$SeriesRealizadasTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $EjerciciosRealizadosTable _ejercicioRealizadoIdTable(
    _$AppDatabase db,
  ) => db.ejerciciosRealizados.createAlias(
    'series__ejercicio_realizado_id__ejercicios_realizados__id',
  );

  $$EjerciciosRealizadosTableProcessedTableManager get ejercicioRealizadoId {
    final $_column = $_itemColumn<int>('ejercicio_realizado_id')!;

    final manager = $$EjerciciosRealizadosTableTableManager(
      $_db,
      $_db.ejerciciosRealizados,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(
      _ejercicioRealizadoIdTable($_db),
    );
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$SeriesRealizadasTableFilterComposer
    extends Composer<_$AppDatabase, $SeriesRealizadasTable> {
  $$SeriesRealizadasTableFilterComposer({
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

  ColumnFilters<int> get orden => $composableBuilder(
    column: $table.orden,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get pesoKg => $composableBuilder(
    column: $table.pesoKg,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get reps => $composableBuilder(
    column: $table.reps,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get hecha => $composableBuilder(
    column: $table.hecha,
    builder: (column) => ColumnFilters(column),
  );

  $$EjerciciosRealizadosTableFilterComposer get ejercicioRealizadoId {
    final $$EjerciciosRealizadosTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.ejercicioRealizadoId,
      referencedTable: $db.ejerciciosRealizados,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EjerciciosRealizadosTableFilterComposer(
            $db: $db,
            $table: $db.ejerciciosRealizados,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SeriesRealizadasTableOrderingComposer
    extends Composer<_$AppDatabase, $SeriesRealizadasTable> {
  $$SeriesRealizadasTableOrderingComposer({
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

  ColumnOrderings<int> get orden => $composableBuilder(
    column: $table.orden,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get pesoKg => $composableBuilder(
    column: $table.pesoKg,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get reps => $composableBuilder(
    column: $table.reps,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get hecha => $composableBuilder(
    column: $table.hecha,
    builder: (column) => ColumnOrderings(column),
  );

  $$EjerciciosRealizadosTableOrderingComposer get ejercicioRealizadoId {
    final $$EjerciciosRealizadosTableOrderingComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.ejercicioRealizadoId,
          referencedTable: $db.ejerciciosRealizados,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$EjerciciosRealizadosTableOrderingComposer(
                $db: $db,
                $table: $db.ejerciciosRealizados,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$SeriesRealizadasTableAnnotationComposer
    extends Composer<_$AppDatabase, $SeriesRealizadasTable> {
  $$SeriesRealizadasTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get orden =>
      $composableBuilder(column: $table.orden, builder: (column) => column);

  GeneratedColumn<double> get pesoKg =>
      $composableBuilder(column: $table.pesoKg, builder: (column) => column);

  GeneratedColumn<int> get reps =>
      $composableBuilder(column: $table.reps, builder: (column) => column);

  GeneratedColumn<bool> get hecha =>
      $composableBuilder(column: $table.hecha, builder: (column) => column);

  $$EjerciciosRealizadosTableAnnotationComposer get ejercicioRealizadoId {
    final $$EjerciciosRealizadosTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.ejercicioRealizadoId,
          referencedTable: $db.ejerciciosRealizados,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$EjerciciosRealizadosTableAnnotationComposer(
                $db: $db,
                $table: $db.ejerciciosRealizados,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$SeriesRealizadasTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SeriesRealizadasTable,
          SerieRow,
          $$SeriesRealizadasTableFilterComposer,
          $$SeriesRealizadasTableOrderingComposer,
          $$SeriesRealizadasTableAnnotationComposer,
          $$SeriesRealizadasTableCreateCompanionBuilder,
          $$SeriesRealizadasTableUpdateCompanionBuilder,
          (SerieRow, $$SeriesRealizadasTableReferences),
          SerieRow,
          PrefetchHooks Function({bool ejercicioRealizadoId})
        > {
  $$SeriesRealizadasTableTableManager(
    _$AppDatabase db,
    $SeriesRealizadasTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SeriesRealizadasTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SeriesRealizadasTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SeriesRealizadasTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> ejercicioRealizadoId = const Value.absent(),
                Value<int> orden = const Value.absent(),
                Value<double> pesoKg = const Value.absent(),
                Value<int> reps = const Value.absent(),
                Value<bool> hecha = const Value.absent(),
              }) => SeriesRealizadasCompanion(
                id: id,
                ejercicioRealizadoId: ejercicioRealizadoId,
                orden: orden,
                pesoKg: pesoKg,
                reps: reps,
                hecha: hecha,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int ejercicioRealizadoId,
                required int orden,
                required double pesoKg,
                required int reps,
                Value<bool> hecha = const Value.absent(),
              }) => SeriesRealizadasCompanion.insert(
                id: id,
                ejercicioRealizadoId: ejercicioRealizadoId,
                orden: orden,
                pesoKg: pesoKg,
                reps: reps,
                hecha: hecha,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SeriesRealizadasTable, SerieRow>(table),
                  $$SeriesRealizadasTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({ejercicioRealizadoId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (ejercicioRealizadoId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.ejercicioRealizadoId,
                        referencedTable: $$SeriesRealizadasTableReferences
                            ._ejercicioRealizadoIdTable(db),
                        referencedColumn: $$SeriesRealizadasTableReferences
                            ._ejercicioRealizadoIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$SeriesRealizadasTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SeriesRealizadasTable,
      SerieRow,
      $$SeriesRealizadasTableFilterComposer,
      $$SeriesRealizadasTableOrderingComposer,
      $$SeriesRealizadasTableAnnotationComposer,
      $$SeriesRealizadasTableCreateCompanionBuilder,
      $$SeriesRealizadasTableUpdateCompanionBuilder,
      (SerieRow, $$SeriesRealizadasTableReferences),
      SerieRow,
      PrefetchHooks Function({bool ejercicioRealizadoId})
    >;
typedef $$RegistrosPesoTableCreateCompanionBuilder =
    RegistrosPesoCompanion Function({
      Value<int> id,
      required String dia,
      required double pesoKg,
    });
typedef $$RegistrosPesoTableUpdateCompanionBuilder =
    RegistrosPesoCompanion Function({
      Value<int> id,
      Value<String> dia,
      Value<double> pesoKg,
    });

class $$RegistrosPesoTableFilterComposer
    extends Composer<_$AppDatabase, $RegistrosPesoTable> {
  $$RegistrosPesoTableFilterComposer({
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

  ColumnFilters<String> get dia => $composableBuilder(
    column: $table.dia,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get pesoKg => $composableBuilder(
    column: $table.pesoKg,
    builder: (column) => ColumnFilters(column),
  );
}

class $$RegistrosPesoTableOrderingComposer
    extends Composer<_$AppDatabase, $RegistrosPesoTable> {
  $$RegistrosPesoTableOrderingComposer({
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

  ColumnOrderings<String> get dia => $composableBuilder(
    column: $table.dia,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get pesoKg => $composableBuilder(
    column: $table.pesoKg,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$RegistrosPesoTableAnnotationComposer
    extends Composer<_$AppDatabase, $RegistrosPesoTable> {
  $$RegistrosPesoTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get dia =>
      $composableBuilder(column: $table.dia, builder: (column) => column);

  GeneratedColumn<double> get pesoKg =>
      $composableBuilder(column: $table.pesoKg, builder: (column) => column);
}

class $$RegistrosPesoTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $RegistrosPesoTable,
          RegistroPesoRow,
          $$RegistrosPesoTableFilterComposer,
          $$RegistrosPesoTableOrderingComposer,
          $$RegistrosPesoTableAnnotationComposer,
          $$RegistrosPesoTableCreateCompanionBuilder,
          $$RegistrosPesoTableUpdateCompanionBuilder,
          (
            RegistroPesoRow,
            BaseReferences<_$AppDatabase, $RegistrosPesoTable, RegistroPesoRow>,
          ),
          RegistroPesoRow,
          PrefetchHooks Function()
        > {
  $$RegistrosPesoTableTableManager(_$AppDatabase db, $RegistrosPesoTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$RegistrosPesoTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$RegistrosPesoTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$RegistrosPesoTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> dia = const Value.absent(),
            Value<double> pesoKg = const Value.absent(),
          }) => RegistrosPesoCompanion(id: id, dia: dia, pesoKg: pesoKg),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String dia,
            required double pesoKg,
          }) => RegistrosPesoCompanion.insert(id: id, dia: dia, pesoKg: pesoKg),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$RegistrosPesoTable, RegistroPesoRow>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $RegistrosPesoTable,
                    RegistroPesoRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$RegistrosPesoTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $RegistrosPesoTable,
      RegistroPesoRow,
      $$RegistrosPesoTableFilterComposer,
      $$RegistrosPesoTableOrderingComposer,
      $$RegistrosPesoTableAnnotationComposer,
      $$RegistrosPesoTableCreateCompanionBuilder,
      $$RegistrosPesoTableUpdateCompanionBuilder,
      (
        RegistroPesoRow,
        BaseReferences<_$AppDatabase, $RegistrosPesoTable, RegistroPesoRow>,
      ),
      RegistroPesoRow,
      PrefetchHooks Function()
    >;
typedef $$MedidasTableCreateCompanionBuilder = MedidasCompanion Function({
  Value<int> id,
  required ZonaMedida zona,
  required String dia,
  required double valorCm,
});
typedef $$MedidasTableUpdateCompanionBuilder = MedidasCompanion Function({
  Value<int> id,
  Value<ZonaMedida> zona,
  Value<String> dia,
  Value<double> valorCm,
});

class $$MedidasTableFilterComposer
    extends Composer<_$AppDatabase, $MedidasTable> {
  $$MedidasTableFilterComposer({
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

  ColumnWithTypeConverterFilters<ZonaMedida, ZonaMedida, String> get zona =>
      $composableBuilder(
        column: $table.zona,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<String> get dia => $composableBuilder(
    column: $table.dia,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get valorCm => $composableBuilder(
    column: $table.valorCm,
    builder: (column) => ColumnFilters(column),
  );
}

class $$MedidasTableOrderingComposer
    extends Composer<_$AppDatabase, $MedidasTable> {
  $$MedidasTableOrderingComposer({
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

  ColumnOrderings<String> get zona => $composableBuilder(
    column: $table.zona,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get dia => $composableBuilder(
    column: $table.dia,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get valorCm => $composableBuilder(
    column: $table.valorCm,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$MedidasTableAnnotationComposer
    extends Composer<_$AppDatabase, $MedidasTable> {
  $$MedidasTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumnWithTypeConverter<ZonaMedida, String> get zona =>
      $composableBuilder(column: $table.zona, builder: (column) => column);

  GeneratedColumn<String> get dia =>
      $composableBuilder(column: $table.dia, builder: (column) => column);

  GeneratedColumn<double> get valorCm =>
      $composableBuilder(column: $table.valorCm, builder: (column) => column);
}

class $$MedidasTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $MedidasTable,
          MedidaRow,
          $$MedidasTableFilterComposer,
          $$MedidasTableOrderingComposer,
          $$MedidasTableAnnotationComposer,
          $$MedidasTableCreateCompanionBuilder,
          $$MedidasTableUpdateCompanionBuilder,
          (MedidaRow, BaseReferences<_$AppDatabase, $MedidasTable, MedidaRow>),
          MedidaRow,
          PrefetchHooks Function()
        > {
  $$MedidasTableTableManager(_$AppDatabase db, $MedidasTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MedidasTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MedidasTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MedidasTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<ZonaMedida> zona = const Value.absent(),
                Value<String> dia = const Value.absent(),
                Value<double> valorCm = const Value.absent(),
              }) => MedidasCompanion(
                id: id,
                zona: zona,
                dia: dia,
                valorCm: valorCm,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required ZonaMedida zona,
                required String dia,
                required double valorCm,
              }) => MedidasCompanion.insert(
                id: id,
                zona: zona,
                dia: dia,
                valorCm: valorCm,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$MedidasTable, MedidaRow>(table),
                  BaseReferences<_$AppDatabase, $MedidasTable, MedidaRow>(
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

typedef $$MedidasTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $MedidasTable,
      MedidaRow,
      $$MedidasTableFilterComposer,
      $$MedidasTableOrderingComposer,
      $$MedidasTableAnnotationComposer,
      $$MedidasTableCreateCompanionBuilder,
      $$MedidasTableUpdateCompanionBuilder,
      (MedidaRow, BaseReferences<_$AppDatabase, $MedidasTable, MedidaRow>),
      MedidaRow,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$EjerciciosTableTableManager get ejercicios =>
      $$EjerciciosTableTableManager(_db, _db.ejercicios);
  $$TablaPreferenciasTableTableManager get tablaPreferencias =>
      $$TablaPreferenciasTableTableManager(_db, _db.tablaPreferencias);
  $$RutinasTableTableManager get rutinas =>
      $$RutinasTableTableManager(_db, _db.rutinas);
  $$DiasRutinaTableTableManager get diasRutina =>
      $$DiasRutinaTableTableManager(_db, _db.diasRutina);
  $$EjerciciosPlanificadosTableTableManager get ejerciciosPlanificados =>
      $$EjerciciosPlanificadosTableTableManager(
        _db,
        _db.ejerciciosPlanificados,
      );
  $$EntrenamientosTableTableManager get entrenamientos =>
      $$EntrenamientosTableTableManager(_db, _db.entrenamientos);
  $$EjerciciosRealizadosTableTableManager get ejerciciosRealizados =>
      $$EjerciciosRealizadosTableTableManager(_db, _db.ejerciciosRealizados);
  $$SeriesRealizadasTableTableManager get seriesRealizadas =>
      $$SeriesRealizadasTableTableManager(_db, _db.seriesRealizadas);
  $$RegistrosPesoTableTableManager get registrosPeso =>
      $$RegistrosPesoTableTableManager(_db, _db.registrosPeso);
  $$MedidasTableTableManager get medidas =>
      $$MedidasTableTableManager(_db, _db.medidas);
}
