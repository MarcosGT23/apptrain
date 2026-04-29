// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $UsuariosTable extends Usuarios with TableInfo<$UsuariosTable, Usuario> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $UsuariosTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _carnetHashMeta = const VerificationMeta(
    'carnetHash',
  );
  @override
  late final GeneratedColumn<String> carnetHash = GeneratedColumn<String>(
    'carnet_hash',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _codigoAccesoMeta = const VerificationMeta(
    'codigoAcceso',
  );
  @override
  late final GeneratedColumn<String> codigoAcceso = GeneratedColumn<String>(
    'codigo_acceso',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _pesoActualMeta = const VerificationMeta(
    'pesoActual',
  );
  @override
  late final GeneratedColumn<double> pesoActual = GeneratedColumn<double>(
    'peso_actual',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _alturaCmMeta = const VerificationMeta(
    'alturaCm',
  );
  @override
  late final GeneratedColumn<int> alturaCm = GeneratedColumn<int>(
    'altura_cm',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _metaPesoMeta = const VerificationMeta(
    'metaPeso',
  );
  @override
  late final GeneratedColumn<double> metaPeso = GeneratedColumn<double>(
    'meta_peso',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    nombre,
    carnetHash,
    codigoAcceso,
    pesoActual,
    alturaCm,
    metaPeso,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'usuarios';
  @override
  VerificationContext validateIntegrity(
    Insertable<Usuario> instance, {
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
    if (data.containsKey('carnet_hash')) {
      context.handle(
        _carnetHashMeta,
        carnetHash.isAcceptableOrUnknown(data['carnet_hash']!, _carnetHashMeta),
      );
    } else if (isInserting) {
      context.missing(_carnetHashMeta);
    }
    if (data.containsKey('codigo_acceso')) {
      context.handle(
        _codigoAccesoMeta,
        codigoAcceso.isAcceptableOrUnknown(
          data['codigo_acceso']!,
          _codigoAccesoMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_codigoAccesoMeta);
    }
    if (data.containsKey('peso_actual')) {
      context.handle(
        _pesoActualMeta,
        pesoActual.isAcceptableOrUnknown(data['peso_actual']!, _pesoActualMeta),
      );
    } else if (isInserting) {
      context.missing(_pesoActualMeta);
    }
    if (data.containsKey('altura_cm')) {
      context.handle(
        _alturaCmMeta,
        alturaCm.isAcceptableOrUnknown(data['altura_cm']!, _alturaCmMeta),
      );
    } else if (isInserting) {
      context.missing(_alturaCmMeta);
    }
    if (data.containsKey('meta_peso')) {
      context.handle(
        _metaPesoMeta,
        metaPeso.isAcceptableOrUnknown(data['meta_peso']!, _metaPesoMeta),
      );
    } else if (isInserting) {
      context.missing(_metaPesoMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Usuario map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Usuario(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      nombre: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nombre'],
      )!,
      carnetHash: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}carnet_hash'],
      )!,
      codigoAcceso: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}codigo_acceso'],
      )!,
      pesoActual: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}peso_actual'],
      )!,
      alturaCm: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}altura_cm'],
      )!,
      metaPeso: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}meta_peso'],
      )!,
    );
  }

  @override
  $UsuariosTable createAlias(String alias) {
    return $UsuariosTable(attachedDatabase, alias);
  }
}

class Usuario extends DataClass implements Insertable<Usuario> {
  final int id;
  final String nombre;
  final String carnetHash;
  final String codigoAcceso;
  final double pesoActual;
  final int alturaCm;
  final double metaPeso;
  const Usuario({
    required this.id,
    required this.nombre,
    required this.carnetHash,
    required this.codigoAcceso,
    required this.pesoActual,
    required this.alturaCm,
    required this.metaPeso,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['nombre'] = Variable<String>(nombre);
    map['carnet_hash'] = Variable<String>(carnetHash);
    map['codigo_acceso'] = Variable<String>(codigoAcceso);
    map['peso_actual'] = Variable<double>(pesoActual);
    map['altura_cm'] = Variable<int>(alturaCm);
    map['meta_peso'] = Variable<double>(metaPeso);
    return map;
  }

  UsuariosCompanion toCompanion(bool nullToAbsent) {
    return UsuariosCompanion(
      id: Value(id),
      nombre: Value(nombre),
      carnetHash: Value(carnetHash),
      codigoAcceso: Value(codigoAcceso),
      pesoActual: Value(pesoActual),
      alturaCm: Value(alturaCm),
      metaPeso: Value(metaPeso),
    );
  }

  factory Usuario.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Usuario(
      id: serializer.fromJson<int>(json['id']),
      nombre: serializer.fromJson<String>(json['nombre']),
      carnetHash: serializer.fromJson<String>(json['carnetHash']),
      codigoAcceso: serializer.fromJson<String>(json['codigoAcceso']),
      pesoActual: serializer.fromJson<double>(json['pesoActual']),
      alturaCm: serializer.fromJson<int>(json['alturaCm']),
      metaPeso: serializer.fromJson<double>(json['metaPeso']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'nombre': serializer.toJson<String>(nombre),
      'carnetHash': serializer.toJson<String>(carnetHash),
      'codigoAcceso': serializer.toJson<String>(codigoAcceso),
      'pesoActual': serializer.toJson<double>(pesoActual),
      'alturaCm': serializer.toJson<int>(alturaCm),
      'metaPeso': serializer.toJson<double>(metaPeso),
    };
  }

  Usuario copyWith({
    int? id,
    String? nombre,
    String? carnetHash,
    String? codigoAcceso,
    double? pesoActual,
    int? alturaCm,
    double? metaPeso,
  }) => Usuario(
    id: id ?? this.id,
    nombre: nombre ?? this.nombre,
    carnetHash: carnetHash ?? this.carnetHash,
    codigoAcceso: codigoAcceso ?? this.codigoAcceso,
    pesoActual: pesoActual ?? this.pesoActual,
    alturaCm: alturaCm ?? this.alturaCm,
    metaPeso: metaPeso ?? this.metaPeso,
  );
  Usuario copyWithCompanion(UsuariosCompanion data) {
    return Usuario(
      id: data.id.present ? data.id.value : this.id,
      nombre: data.nombre.present ? data.nombre.value : this.nombre,
      carnetHash: data.carnetHash.present
          ? data.carnetHash.value
          : this.carnetHash,
      codigoAcceso: data.codigoAcceso.present
          ? data.codigoAcceso.value
          : this.codigoAcceso,
      pesoActual: data.pesoActual.present
          ? data.pesoActual.value
          : this.pesoActual,
      alturaCm: data.alturaCm.present ? data.alturaCm.value : this.alturaCm,
      metaPeso: data.metaPeso.present ? data.metaPeso.value : this.metaPeso,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Usuario(')
          ..write('id: $id, ')
          ..write('nombre: $nombre, ')
          ..write('carnetHash: $carnetHash, ')
          ..write('codigoAcceso: $codigoAcceso, ')
          ..write('pesoActual: $pesoActual, ')
          ..write('alturaCm: $alturaCm, ')
          ..write('metaPeso: $metaPeso')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    nombre,
    carnetHash,
    codigoAcceso,
    pesoActual,
    alturaCm,
    metaPeso,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Usuario &&
          other.id == this.id &&
          other.nombre == this.nombre &&
          other.carnetHash == this.carnetHash &&
          other.codigoAcceso == this.codigoAcceso &&
          other.pesoActual == this.pesoActual &&
          other.alturaCm == this.alturaCm &&
          other.metaPeso == this.metaPeso);
}

class UsuariosCompanion extends UpdateCompanion<Usuario> {
  final Value<int> id;
  final Value<String> nombre;
  final Value<String> carnetHash;
  final Value<String> codigoAcceso;
  final Value<double> pesoActual;
  final Value<int> alturaCm;
  final Value<double> metaPeso;
  const UsuariosCompanion({
    this.id = const Value.absent(),
    this.nombre = const Value.absent(),
    this.carnetHash = const Value.absent(),
    this.codigoAcceso = const Value.absent(),
    this.pesoActual = const Value.absent(),
    this.alturaCm = const Value.absent(),
    this.metaPeso = const Value.absent(),
  });
  UsuariosCompanion.insert({
    this.id = const Value.absent(),
    required String nombre,
    required String carnetHash,
    required String codigoAcceso,
    required double pesoActual,
    required int alturaCm,
    required double metaPeso,
  }) : nombre = Value(nombre),
       carnetHash = Value(carnetHash),
       codigoAcceso = Value(codigoAcceso),
       pesoActual = Value(pesoActual),
       alturaCm = Value(alturaCm),
       metaPeso = Value(metaPeso);
  static Insertable<Usuario> custom({
    Expression<int>? id,
    Expression<String>? nombre,
    Expression<String>? carnetHash,
    Expression<String>? codigoAcceso,
    Expression<double>? pesoActual,
    Expression<int>? alturaCm,
    Expression<double>? metaPeso,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (nombre != null) 'nombre': nombre,
      if (carnetHash != null) 'carnet_hash': carnetHash,
      if (codigoAcceso != null) 'codigo_acceso': codigoAcceso,
      if (pesoActual != null) 'peso_actual': pesoActual,
      if (alturaCm != null) 'altura_cm': alturaCm,
      if (metaPeso != null) 'meta_peso': metaPeso,
    });
  }

  UsuariosCompanion copyWith({
    Value<int>? id,
    Value<String>? nombre,
    Value<String>? carnetHash,
    Value<String>? codigoAcceso,
    Value<double>? pesoActual,
    Value<int>? alturaCm,
    Value<double>? metaPeso,
  }) {
    return UsuariosCompanion(
      id: id ?? this.id,
      nombre: nombre ?? this.nombre,
      carnetHash: carnetHash ?? this.carnetHash,
      codigoAcceso: codigoAcceso ?? this.codigoAcceso,
      pesoActual: pesoActual ?? this.pesoActual,
      alturaCm: alturaCm ?? this.alturaCm,
      metaPeso: metaPeso ?? this.metaPeso,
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
    if (carnetHash.present) {
      map['carnet_hash'] = Variable<String>(carnetHash.value);
    }
    if (codigoAcceso.present) {
      map['codigo_acceso'] = Variable<String>(codigoAcceso.value);
    }
    if (pesoActual.present) {
      map['peso_actual'] = Variable<double>(pesoActual.value);
    }
    if (alturaCm.present) {
      map['altura_cm'] = Variable<int>(alturaCm.value);
    }
    if (metaPeso.present) {
      map['meta_peso'] = Variable<double>(metaPeso.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('UsuariosCompanion(')
          ..write('id: $id, ')
          ..write('nombre: $nombre, ')
          ..write('carnetHash: $carnetHash, ')
          ..write('codigoAcceso: $codigoAcceso, ')
          ..write('pesoActual: $pesoActual, ')
          ..write('alturaCm: $alturaCm, ')
          ..write('metaPeso: $metaPeso')
          ..write(')'))
        .toString();
  }
}

class $ObjetivosDiariosTable extends ObjetivosDiarios
    with TableInfo<$ObjetivosDiariosTable, ObjetivosDiario> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ObjetivosDiariosTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _caloriasMetaMeta = const VerificationMeta(
    'caloriasMeta',
  );
  @override
  late final GeneratedColumn<int> caloriasMeta = GeneratedColumn<int>(
    'calorias_meta',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _proteinasGMeta = const VerificationMeta(
    'proteinasG',
  );
  @override
  late final GeneratedColumn<int> proteinasG = GeneratedColumn<int>(
    'proteinas_g',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _carbohidratosGMeta = const VerificationMeta(
    'carbohidratosG',
  );
  @override
  late final GeneratedColumn<int> carbohidratosG = GeneratedColumn<int>(
    'carbohidratos_g',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _grasasGMeta = const VerificationMeta(
    'grasasG',
  );
  @override
  late final GeneratedColumn<int> grasasG = GeneratedColumn<int>(
    'grasas_g',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _fechaCalculoMeta = const VerificationMeta(
    'fechaCalculo',
  );
  @override
  late final GeneratedColumn<DateTime> fechaCalculo = GeneratedColumn<DateTime>(
    'fecha_calculo',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    caloriasMeta,
    proteinasG,
    carbohidratosG,
    grasasG,
    fechaCalculo,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'objetivos_diarios';
  @override
  VerificationContext validateIntegrity(
    Insertable<ObjetivosDiario> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('calorias_meta')) {
      context.handle(
        _caloriasMetaMeta,
        caloriasMeta.isAcceptableOrUnknown(
          data['calorias_meta']!,
          _caloriasMetaMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_caloriasMetaMeta);
    }
    if (data.containsKey('proteinas_g')) {
      context.handle(
        _proteinasGMeta,
        proteinasG.isAcceptableOrUnknown(data['proteinas_g']!, _proteinasGMeta),
      );
    } else if (isInserting) {
      context.missing(_proteinasGMeta);
    }
    if (data.containsKey('carbohidratos_g')) {
      context.handle(
        _carbohidratosGMeta,
        carbohidratosG.isAcceptableOrUnknown(
          data['carbohidratos_g']!,
          _carbohidratosGMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_carbohidratosGMeta);
    }
    if (data.containsKey('grasas_g')) {
      context.handle(
        _grasasGMeta,
        grasasG.isAcceptableOrUnknown(data['grasas_g']!, _grasasGMeta),
      );
    } else if (isInserting) {
      context.missing(_grasasGMeta);
    }
    if (data.containsKey('fecha_calculo')) {
      context.handle(
        _fechaCalculoMeta,
        fechaCalculo.isAcceptableOrUnknown(
          data['fecha_calculo']!,
          _fechaCalculoMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_fechaCalculoMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ObjetivosDiario map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ObjetivosDiario(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      caloriasMeta: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}calorias_meta'],
      )!,
      proteinasG: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}proteinas_g'],
      )!,
      carbohidratosG: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}carbohidratos_g'],
      )!,
      grasasG: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}grasas_g'],
      )!,
      fechaCalculo: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}fecha_calculo'],
      )!,
    );
  }

  @override
  $ObjetivosDiariosTable createAlias(String alias) {
    return $ObjetivosDiariosTable(attachedDatabase, alias);
  }
}

class ObjetivosDiario extends DataClass implements Insertable<ObjetivosDiario> {
  final int id;
  final int caloriasMeta;
  final int proteinasG;
  final int carbohidratosG;
  final int grasasG;
  final DateTime fechaCalculo;
  const ObjetivosDiario({
    required this.id,
    required this.caloriasMeta,
    required this.proteinasG,
    required this.carbohidratosG,
    required this.grasasG,
    required this.fechaCalculo,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['calorias_meta'] = Variable<int>(caloriasMeta);
    map['proteinas_g'] = Variable<int>(proteinasG);
    map['carbohidratos_g'] = Variable<int>(carbohidratosG);
    map['grasas_g'] = Variable<int>(grasasG);
    map['fecha_calculo'] = Variable<DateTime>(fechaCalculo);
    return map;
  }

  ObjetivosDiariosCompanion toCompanion(bool nullToAbsent) {
    return ObjetivosDiariosCompanion(
      id: Value(id),
      caloriasMeta: Value(caloriasMeta),
      proteinasG: Value(proteinasG),
      carbohidratosG: Value(carbohidratosG),
      grasasG: Value(grasasG),
      fechaCalculo: Value(fechaCalculo),
    );
  }

  factory ObjetivosDiario.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ObjetivosDiario(
      id: serializer.fromJson<int>(json['id']),
      caloriasMeta: serializer.fromJson<int>(json['caloriasMeta']),
      proteinasG: serializer.fromJson<int>(json['proteinasG']),
      carbohidratosG: serializer.fromJson<int>(json['carbohidratosG']),
      grasasG: serializer.fromJson<int>(json['grasasG']),
      fechaCalculo: serializer.fromJson<DateTime>(json['fechaCalculo']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'caloriasMeta': serializer.toJson<int>(caloriasMeta),
      'proteinasG': serializer.toJson<int>(proteinasG),
      'carbohidratosG': serializer.toJson<int>(carbohidratosG),
      'grasasG': serializer.toJson<int>(grasasG),
      'fechaCalculo': serializer.toJson<DateTime>(fechaCalculo),
    };
  }

  ObjetivosDiario copyWith({
    int? id,
    int? caloriasMeta,
    int? proteinasG,
    int? carbohidratosG,
    int? grasasG,
    DateTime? fechaCalculo,
  }) => ObjetivosDiario(
    id: id ?? this.id,
    caloriasMeta: caloriasMeta ?? this.caloriasMeta,
    proteinasG: proteinasG ?? this.proteinasG,
    carbohidratosG: carbohidratosG ?? this.carbohidratosG,
    grasasG: grasasG ?? this.grasasG,
    fechaCalculo: fechaCalculo ?? this.fechaCalculo,
  );
  ObjetivosDiario copyWithCompanion(ObjetivosDiariosCompanion data) {
    return ObjetivosDiario(
      id: data.id.present ? data.id.value : this.id,
      caloriasMeta: data.caloriasMeta.present
          ? data.caloriasMeta.value
          : this.caloriasMeta,
      proteinasG: data.proteinasG.present
          ? data.proteinasG.value
          : this.proteinasG,
      carbohidratosG: data.carbohidratosG.present
          ? data.carbohidratosG.value
          : this.carbohidratosG,
      grasasG: data.grasasG.present ? data.grasasG.value : this.grasasG,
      fechaCalculo: data.fechaCalculo.present
          ? data.fechaCalculo.value
          : this.fechaCalculo,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ObjetivosDiario(')
          ..write('id: $id, ')
          ..write('caloriasMeta: $caloriasMeta, ')
          ..write('proteinasG: $proteinasG, ')
          ..write('carbohidratosG: $carbohidratosG, ')
          ..write('grasasG: $grasasG, ')
          ..write('fechaCalculo: $fechaCalculo')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    caloriasMeta,
    proteinasG,
    carbohidratosG,
    grasasG,
    fechaCalculo,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ObjetivosDiario &&
          other.id == this.id &&
          other.caloriasMeta == this.caloriasMeta &&
          other.proteinasG == this.proteinasG &&
          other.carbohidratosG == this.carbohidratosG &&
          other.grasasG == this.grasasG &&
          other.fechaCalculo == this.fechaCalculo);
}

class ObjetivosDiariosCompanion extends UpdateCompanion<ObjetivosDiario> {
  final Value<int> id;
  final Value<int> caloriasMeta;
  final Value<int> proteinasG;
  final Value<int> carbohidratosG;
  final Value<int> grasasG;
  final Value<DateTime> fechaCalculo;
  const ObjetivosDiariosCompanion({
    this.id = const Value.absent(),
    this.caloriasMeta = const Value.absent(),
    this.proteinasG = const Value.absent(),
    this.carbohidratosG = const Value.absent(),
    this.grasasG = const Value.absent(),
    this.fechaCalculo = const Value.absent(),
  });
  ObjetivosDiariosCompanion.insert({
    this.id = const Value.absent(),
    required int caloriasMeta,
    required int proteinasG,
    required int carbohidratosG,
    required int grasasG,
    required DateTime fechaCalculo,
  }) : caloriasMeta = Value(caloriasMeta),
       proteinasG = Value(proteinasG),
       carbohidratosG = Value(carbohidratosG),
       grasasG = Value(grasasG),
       fechaCalculo = Value(fechaCalculo);
  static Insertable<ObjetivosDiario> custom({
    Expression<int>? id,
    Expression<int>? caloriasMeta,
    Expression<int>? proteinasG,
    Expression<int>? carbohidratosG,
    Expression<int>? grasasG,
    Expression<DateTime>? fechaCalculo,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (caloriasMeta != null) 'calorias_meta': caloriasMeta,
      if (proteinasG != null) 'proteinas_g': proteinasG,
      if (carbohidratosG != null) 'carbohidratos_g': carbohidratosG,
      if (grasasG != null) 'grasas_g': grasasG,
      if (fechaCalculo != null) 'fecha_calculo': fechaCalculo,
    });
  }

  ObjetivosDiariosCompanion copyWith({
    Value<int>? id,
    Value<int>? caloriasMeta,
    Value<int>? proteinasG,
    Value<int>? carbohidratosG,
    Value<int>? grasasG,
    Value<DateTime>? fechaCalculo,
  }) {
    return ObjetivosDiariosCompanion(
      id: id ?? this.id,
      caloriasMeta: caloriasMeta ?? this.caloriasMeta,
      proteinasG: proteinasG ?? this.proteinasG,
      carbohidratosG: carbohidratosG ?? this.carbohidratosG,
      grasasG: grasasG ?? this.grasasG,
      fechaCalculo: fechaCalculo ?? this.fechaCalculo,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (caloriasMeta.present) {
      map['calorias_meta'] = Variable<int>(caloriasMeta.value);
    }
    if (proteinasG.present) {
      map['proteinas_g'] = Variable<int>(proteinasG.value);
    }
    if (carbohidratosG.present) {
      map['carbohidratos_g'] = Variable<int>(carbohidratosG.value);
    }
    if (grasasG.present) {
      map['grasas_g'] = Variable<int>(grasasG.value);
    }
    if (fechaCalculo.present) {
      map['fecha_calculo'] = Variable<DateTime>(fechaCalculo.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ObjetivosDiariosCompanion(')
          ..write('id: $id, ')
          ..write('caloriasMeta: $caloriasMeta, ')
          ..write('proteinasG: $proteinasG, ')
          ..write('carbohidratosG: $carbohidratosG, ')
          ..write('grasasG: $grasasG, ')
          ..write('fechaCalculo: $fechaCalculo')
          ..write(')'))
        .toString();
  }
}

class $RutinasCompletadasTable extends RutinasCompletadas
    with TableInfo<$RutinasCompletadasTable, RutinasCompletada> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RutinasCompletadasTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _ejercicioMeta = const VerificationMeta(
    'ejercicio',
  );
  @override
  late final GeneratedColumn<String> ejercicio = GeneratedColumn<String>(
    'ejercicio',
    aliasedName,
    false,
    type: DriftSqlType.string,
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
  static const VerificationMeta _repeticionesMeta = const VerificationMeta(
    'repeticiones',
  );
  @override
  late final GeneratedColumn<String> repeticiones = GeneratedColumn<String>(
    'repeticiones',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _tempoMeta = const VerificationMeta('tempo');
  @override
  late final GeneratedColumn<String> tempo = GeneratedColumn<String>(
    'tempo',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _fechaRealizacionMeta = const VerificationMeta(
    'fechaRealizacion',
  );
  @override
  late final GeneratedColumn<DateTime> fechaRealizacion =
      GeneratedColumn<DateTime>(
        'fecha_realizacion',
        aliasedName,
        false,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _completadoMeta = const VerificationMeta(
    'completado',
  );
  @override
  late final GeneratedColumn<bool> completado = GeneratedColumn<bool>(
    'completado',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("completado" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    ejercicio,
    series,
    repeticiones,
    tempo,
    fechaRealizacion,
    completado,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'rutinas_completadas';
  @override
  VerificationContext validateIntegrity(
    Insertable<RutinasCompletada> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('ejercicio')) {
      context.handle(
        _ejercicioMeta,
        ejercicio.isAcceptableOrUnknown(data['ejercicio']!, _ejercicioMeta),
      );
    } else if (isInserting) {
      context.missing(_ejercicioMeta);
    }
    if (data.containsKey('series')) {
      context.handle(
        _seriesMeta,
        series.isAcceptableOrUnknown(data['series']!, _seriesMeta),
      );
    } else if (isInserting) {
      context.missing(_seriesMeta);
    }
    if (data.containsKey('repeticiones')) {
      context.handle(
        _repeticionesMeta,
        repeticiones.isAcceptableOrUnknown(
          data['repeticiones']!,
          _repeticionesMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_repeticionesMeta);
    }
    if (data.containsKey('tempo')) {
      context.handle(
        _tempoMeta,
        tempo.isAcceptableOrUnknown(data['tempo']!, _tempoMeta),
      );
    }
    if (data.containsKey('fecha_realizacion')) {
      context.handle(
        _fechaRealizacionMeta,
        fechaRealizacion.isAcceptableOrUnknown(
          data['fecha_realizacion']!,
          _fechaRealizacionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_fechaRealizacionMeta);
    }
    if (data.containsKey('completado')) {
      context.handle(
        _completadoMeta,
        completado.isAcceptableOrUnknown(data['completado']!, _completadoMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  RutinasCompletada map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return RutinasCompletada(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      ejercicio: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}ejercicio'],
      )!,
      series: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}series'],
      )!,
      repeticiones: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}repeticiones'],
      )!,
      tempo: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tempo'],
      ),
      fechaRealizacion: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}fecha_realizacion'],
      )!,
      completado: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}completado'],
      )!,
    );
  }

  @override
  $RutinasCompletadasTable createAlias(String alias) {
    return $RutinasCompletadasTable(attachedDatabase, alias);
  }
}

class RutinasCompletada extends DataClass
    implements Insertable<RutinasCompletada> {
  final int id;
  final String ejercicio;
  final int series;
  final String repeticiones;
  final String? tempo;
  final DateTime fechaRealizacion;
  final bool completado;
  const RutinasCompletada({
    required this.id,
    required this.ejercicio,
    required this.series,
    required this.repeticiones,
    this.tempo,
    required this.fechaRealizacion,
    required this.completado,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['ejercicio'] = Variable<String>(ejercicio);
    map['series'] = Variable<int>(series);
    map['repeticiones'] = Variable<String>(repeticiones);
    if (!nullToAbsent || tempo != null) {
      map['tempo'] = Variable<String>(tempo);
    }
    map['fecha_realizacion'] = Variable<DateTime>(fechaRealizacion);
    map['completado'] = Variable<bool>(completado);
    return map;
  }

  RutinasCompletadasCompanion toCompanion(bool nullToAbsent) {
    return RutinasCompletadasCompanion(
      id: Value(id),
      ejercicio: Value(ejercicio),
      series: Value(series),
      repeticiones: Value(repeticiones),
      tempo: tempo == null && nullToAbsent
          ? const Value.absent()
          : Value(tempo),
      fechaRealizacion: Value(fechaRealizacion),
      completado: Value(completado),
    );
  }

  factory RutinasCompletada.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return RutinasCompletada(
      id: serializer.fromJson<int>(json['id']),
      ejercicio: serializer.fromJson<String>(json['ejercicio']),
      series: serializer.fromJson<int>(json['series']),
      repeticiones: serializer.fromJson<String>(json['repeticiones']),
      tempo: serializer.fromJson<String?>(json['tempo']),
      fechaRealizacion: serializer.fromJson<DateTime>(json['fechaRealizacion']),
      completado: serializer.fromJson<bool>(json['completado']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'ejercicio': serializer.toJson<String>(ejercicio),
      'series': serializer.toJson<int>(series),
      'repeticiones': serializer.toJson<String>(repeticiones),
      'tempo': serializer.toJson<String?>(tempo),
      'fechaRealizacion': serializer.toJson<DateTime>(fechaRealizacion),
      'completado': serializer.toJson<bool>(completado),
    };
  }

  RutinasCompletada copyWith({
    int? id,
    String? ejercicio,
    int? series,
    String? repeticiones,
    Value<String?> tempo = const Value.absent(),
    DateTime? fechaRealizacion,
    bool? completado,
  }) => RutinasCompletada(
    id: id ?? this.id,
    ejercicio: ejercicio ?? this.ejercicio,
    series: series ?? this.series,
    repeticiones: repeticiones ?? this.repeticiones,
    tempo: tempo.present ? tempo.value : this.tempo,
    fechaRealizacion: fechaRealizacion ?? this.fechaRealizacion,
    completado: completado ?? this.completado,
  );
  RutinasCompletada copyWithCompanion(RutinasCompletadasCompanion data) {
    return RutinasCompletada(
      id: data.id.present ? data.id.value : this.id,
      ejercicio: data.ejercicio.present ? data.ejercicio.value : this.ejercicio,
      series: data.series.present ? data.series.value : this.series,
      repeticiones: data.repeticiones.present
          ? data.repeticiones.value
          : this.repeticiones,
      tempo: data.tempo.present ? data.tempo.value : this.tempo,
      fechaRealizacion: data.fechaRealizacion.present
          ? data.fechaRealizacion.value
          : this.fechaRealizacion,
      completado: data.completado.present
          ? data.completado.value
          : this.completado,
    );
  }

  @override
  String toString() {
    return (StringBuffer('RutinasCompletada(')
          ..write('id: $id, ')
          ..write('ejercicio: $ejercicio, ')
          ..write('series: $series, ')
          ..write('repeticiones: $repeticiones, ')
          ..write('tempo: $tempo, ')
          ..write('fechaRealizacion: $fechaRealizacion, ')
          ..write('completado: $completado')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    ejercicio,
    series,
    repeticiones,
    tempo,
    fechaRealizacion,
    completado,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RutinasCompletada &&
          other.id == this.id &&
          other.ejercicio == this.ejercicio &&
          other.series == this.series &&
          other.repeticiones == this.repeticiones &&
          other.tempo == this.tempo &&
          other.fechaRealizacion == this.fechaRealizacion &&
          other.completado == this.completado);
}

class RutinasCompletadasCompanion extends UpdateCompanion<RutinasCompletada> {
  final Value<int> id;
  final Value<String> ejercicio;
  final Value<int> series;
  final Value<String> repeticiones;
  final Value<String?> tempo;
  final Value<DateTime> fechaRealizacion;
  final Value<bool> completado;
  const RutinasCompletadasCompanion({
    this.id = const Value.absent(),
    this.ejercicio = const Value.absent(),
    this.series = const Value.absent(),
    this.repeticiones = const Value.absent(),
    this.tempo = const Value.absent(),
    this.fechaRealizacion = const Value.absent(),
    this.completado = const Value.absent(),
  });
  RutinasCompletadasCompanion.insert({
    this.id = const Value.absent(),
    required String ejercicio,
    required int series,
    required String repeticiones,
    this.tempo = const Value.absent(),
    required DateTime fechaRealizacion,
    this.completado = const Value.absent(),
  }) : ejercicio = Value(ejercicio),
       series = Value(series),
       repeticiones = Value(repeticiones),
       fechaRealizacion = Value(fechaRealizacion);
  static Insertable<RutinasCompletada> custom({
    Expression<int>? id,
    Expression<String>? ejercicio,
    Expression<int>? series,
    Expression<String>? repeticiones,
    Expression<String>? tempo,
    Expression<DateTime>? fechaRealizacion,
    Expression<bool>? completado,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (ejercicio != null) 'ejercicio': ejercicio,
      if (series != null) 'series': series,
      if (repeticiones != null) 'repeticiones': repeticiones,
      if (tempo != null) 'tempo': tempo,
      if (fechaRealizacion != null) 'fecha_realizacion': fechaRealizacion,
      if (completado != null) 'completado': completado,
    });
  }

  RutinasCompletadasCompanion copyWith({
    Value<int>? id,
    Value<String>? ejercicio,
    Value<int>? series,
    Value<String>? repeticiones,
    Value<String?>? tempo,
    Value<DateTime>? fechaRealizacion,
    Value<bool>? completado,
  }) {
    return RutinasCompletadasCompanion(
      id: id ?? this.id,
      ejercicio: ejercicio ?? this.ejercicio,
      series: series ?? this.series,
      repeticiones: repeticiones ?? this.repeticiones,
      tempo: tempo ?? this.tempo,
      fechaRealizacion: fechaRealizacion ?? this.fechaRealizacion,
      completado: completado ?? this.completado,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (ejercicio.present) {
      map['ejercicio'] = Variable<String>(ejercicio.value);
    }
    if (series.present) {
      map['series'] = Variable<int>(series.value);
    }
    if (repeticiones.present) {
      map['repeticiones'] = Variable<String>(repeticiones.value);
    }
    if (tempo.present) {
      map['tempo'] = Variable<String>(tempo.value);
    }
    if (fechaRealizacion.present) {
      map['fecha_realizacion'] = Variable<DateTime>(fechaRealizacion.value);
    }
    if (completado.present) {
      map['completado'] = Variable<bool>(completado.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RutinasCompletadasCompanion(')
          ..write('id: $id, ')
          ..write('ejercicio: $ejercicio, ')
          ..write('series: $series, ')
          ..write('repeticiones: $repeticiones, ')
          ..write('tempo: $tempo, ')
          ..write('fechaRealizacion: $fechaRealizacion, ')
          ..write('completado: $completado')
          ..write(')'))
        .toString();
  }
}

class $RegistroComidasTable extends RegistroComidas
    with TableInfo<$RegistroComidasTable, RegistroComida> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RegistroComidasTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _nombreAlimentoMeta = const VerificationMeta(
    'nombreAlimento',
  );
  @override
  late final GeneratedColumn<String> nombreAlimento = GeneratedColumn<String>(
    'nombre_alimento',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _caloriasMeta = const VerificationMeta(
    'calorias',
  );
  @override
  late final GeneratedColumn<int> calorias = GeneratedColumn<int>(
    'calorias',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _proteinasGMeta = const VerificationMeta(
    'proteinasG',
  );
  @override
  late final GeneratedColumn<double> proteinasG = GeneratedColumn<double>(
    'proteinas_g',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _fechaConsumoMeta = const VerificationMeta(
    'fechaConsumo',
  );
  @override
  late final GeneratedColumn<DateTime> fechaConsumo = GeneratedColumn<DateTime>(
    'fecha_consumo',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _tipoComidaMeta = const VerificationMeta(
    'tipoComida',
  );
  @override
  late final GeneratedColumn<String> tipoComida = GeneratedColumn<String>(
    'tipo_comida',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    nombreAlimento,
    calorias,
    proteinasG,
    fechaConsumo,
    tipoComida,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'registro_comidas';
  @override
  VerificationContext validateIntegrity(
    Insertable<RegistroComida> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('nombre_alimento')) {
      context.handle(
        _nombreAlimentoMeta,
        nombreAlimento.isAcceptableOrUnknown(
          data['nombre_alimento']!,
          _nombreAlimentoMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_nombreAlimentoMeta);
    }
    if (data.containsKey('calorias')) {
      context.handle(
        _caloriasMeta,
        calorias.isAcceptableOrUnknown(data['calorias']!, _caloriasMeta),
      );
    } else if (isInserting) {
      context.missing(_caloriasMeta);
    }
    if (data.containsKey('proteinas_g')) {
      context.handle(
        _proteinasGMeta,
        proteinasG.isAcceptableOrUnknown(data['proteinas_g']!, _proteinasGMeta),
      );
    }
    if (data.containsKey('fecha_consumo')) {
      context.handle(
        _fechaConsumoMeta,
        fechaConsumo.isAcceptableOrUnknown(
          data['fecha_consumo']!,
          _fechaConsumoMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_fechaConsumoMeta);
    }
    if (data.containsKey('tipo_comida')) {
      context.handle(
        _tipoComidaMeta,
        tipoComida.isAcceptableOrUnknown(data['tipo_comida']!, _tipoComidaMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  RegistroComida map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return RegistroComida(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      nombreAlimento: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nombre_alimento'],
      )!,
      calorias: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}calorias'],
      )!,
      proteinasG: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}proteinas_g'],
      ),
      fechaConsumo: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}fecha_consumo'],
      )!,
      tipoComida: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tipo_comida'],
      ),
    );
  }

  @override
  $RegistroComidasTable createAlias(String alias) {
    return $RegistroComidasTable(attachedDatabase, alias);
  }
}

class RegistroComida extends DataClass implements Insertable<RegistroComida> {
  final int id;
  final String nombreAlimento;
  final int calorias;
  final double? proteinasG;
  final DateTime fechaConsumo;
  final String? tipoComida;
  const RegistroComida({
    required this.id,
    required this.nombreAlimento,
    required this.calorias,
    this.proteinasG,
    required this.fechaConsumo,
    this.tipoComida,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['nombre_alimento'] = Variable<String>(nombreAlimento);
    map['calorias'] = Variable<int>(calorias);
    if (!nullToAbsent || proteinasG != null) {
      map['proteinas_g'] = Variable<double>(proteinasG);
    }
    map['fecha_consumo'] = Variable<DateTime>(fechaConsumo);
    if (!nullToAbsent || tipoComida != null) {
      map['tipo_comida'] = Variable<String>(tipoComida);
    }
    return map;
  }

  RegistroComidasCompanion toCompanion(bool nullToAbsent) {
    return RegistroComidasCompanion(
      id: Value(id),
      nombreAlimento: Value(nombreAlimento),
      calorias: Value(calorias),
      proteinasG: proteinasG == null && nullToAbsent
          ? const Value.absent()
          : Value(proteinasG),
      fechaConsumo: Value(fechaConsumo),
      tipoComida: tipoComida == null && nullToAbsent
          ? const Value.absent()
          : Value(tipoComida),
    );
  }

  factory RegistroComida.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return RegistroComida(
      id: serializer.fromJson<int>(json['id']),
      nombreAlimento: serializer.fromJson<String>(json['nombreAlimento']),
      calorias: serializer.fromJson<int>(json['calorias']),
      proteinasG: serializer.fromJson<double?>(json['proteinasG']),
      fechaConsumo: serializer.fromJson<DateTime>(json['fechaConsumo']),
      tipoComida: serializer.fromJson<String?>(json['tipoComida']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'nombreAlimento': serializer.toJson<String>(nombreAlimento),
      'calorias': serializer.toJson<int>(calorias),
      'proteinasG': serializer.toJson<double?>(proteinasG),
      'fechaConsumo': serializer.toJson<DateTime>(fechaConsumo),
      'tipoComida': serializer.toJson<String?>(tipoComida),
    };
  }

  RegistroComida copyWith({
    int? id,
    String? nombreAlimento,
    int? calorias,
    Value<double?> proteinasG = const Value.absent(),
    DateTime? fechaConsumo,
    Value<String?> tipoComida = const Value.absent(),
  }) => RegistroComida(
    id: id ?? this.id,
    nombreAlimento: nombreAlimento ?? this.nombreAlimento,
    calorias: calorias ?? this.calorias,
    proteinasG: proteinasG.present ? proteinasG.value : this.proteinasG,
    fechaConsumo: fechaConsumo ?? this.fechaConsumo,
    tipoComida: tipoComida.present ? tipoComida.value : this.tipoComida,
  );
  RegistroComida copyWithCompanion(RegistroComidasCompanion data) {
    return RegistroComida(
      id: data.id.present ? data.id.value : this.id,
      nombreAlimento: data.nombreAlimento.present
          ? data.nombreAlimento.value
          : this.nombreAlimento,
      calorias: data.calorias.present ? data.calorias.value : this.calorias,
      proteinasG: data.proteinasG.present
          ? data.proteinasG.value
          : this.proteinasG,
      fechaConsumo: data.fechaConsumo.present
          ? data.fechaConsumo.value
          : this.fechaConsumo,
      tipoComida: data.tipoComida.present
          ? data.tipoComida.value
          : this.tipoComida,
    );
  }

  @override
  String toString() {
    return (StringBuffer('RegistroComida(')
          ..write('id: $id, ')
          ..write('nombreAlimento: $nombreAlimento, ')
          ..write('calorias: $calorias, ')
          ..write('proteinasG: $proteinasG, ')
          ..write('fechaConsumo: $fechaConsumo, ')
          ..write('tipoComida: $tipoComida')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    nombreAlimento,
    calorias,
    proteinasG,
    fechaConsumo,
    tipoComida,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RegistroComida &&
          other.id == this.id &&
          other.nombreAlimento == this.nombreAlimento &&
          other.calorias == this.calorias &&
          other.proteinasG == this.proteinasG &&
          other.fechaConsumo == this.fechaConsumo &&
          other.tipoComida == this.tipoComida);
}

class RegistroComidasCompanion extends UpdateCompanion<RegistroComida> {
  final Value<int> id;
  final Value<String> nombreAlimento;
  final Value<int> calorias;
  final Value<double?> proteinasG;
  final Value<DateTime> fechaConsumo;
  final Value<String?> tipoComida;
  const RegistroComidasCompanion({
    this.id = const Value.absent(),
    this.nombreAlimento = const Value.absent(),
    this.calorias = const Value.absent(),
    this.proteinasG = const Value.absent(),
    this.fechaConsumo = const Value.absent(),
    this.tipoComida = const Value.absent(),
  });
  RegistroComidasCompanion.insert({
    this.id = const Value.absent(),
    required String nombreAlimento,
    required int calorias,
    this.proteinasG = const Value.absent(),
    required DateTime fechaConsumo,
    this.tipoComida = const Value.absent(),
  }) : nombreAlimento = Value(nombreAlimento),
       calorias = Value(calorias),
       fechaConsumo = Value(fechaConsumo);
  static Insertable<RegistroComida> custom({
    Expression<int>? id,
    Expression<String>? nombreAlimento,
    Expression<int>? calorias,
    Expression<double>? proteinasG,
    Expression<DateTime>? fechaConsumo,
    Expression<String>? tipoComida,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (nombreAlimento != null) 'nombre_alimento': nombreAlimento,
      if (calorias != null) 'calorias': calorias,
      if (proteinasG != null) 'proteinas_g': proteinasG,
      if (fechaConsumo != null) 'fecha_consumo': fechaConsumo,
      if (tipoComida != null) 'tipo_comida': tipoComida,
    });
  }

  RegistroComidasCompanion copyWith({
    Value<int>? id,
    Value<String>? nombreAlimento,
    Value<int>? calorias,
    Value<double?>? proteinasG,
    Value<DateTime>? fechaConsumo,
    Value<String?>? tipoComida,
  }) {
    return RegistroComidasCompanion(
      id: id ?? this.id,
      nombreAlimento: nombreAlimento ?? this.nombreAlimento,
      calorias: calorias ?? this.calorias,
      proteinasG: proteinasG ?? this.proteinasG,
      fechaConsumo: fechaConsumo ?? this.fechaConsumo,
      tipoComida: tipoComida ?? this.tipoComida,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (nombreAlimento.present) {
      map['nombre_alimento'] = Variable<String>(nombreAlimento.value);
    }
    if (calorias.present) {
      map['calorias'] = Variable<int>(calorias.value);
    }
    if (proteinasG.present) {
      map['proteinas_g'] = Variable<double>(proteinasG.value);
    }
    if (fechaConsumo.present) {
      map['fecha_consumo'] = Variable<DateTime>(fechaConsumo.value);
    }
    if (tipoComida.present) {
      map['tipo_comida'] = Variable<String>(tipoComida.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RegistroComidasCompanion(')
          ..write('id: $id, ')
          ..write('nombreAlimento: $nombreAlimento, ')
          ..write('calorias: $calorias, ')
          ..write('proteinasG: $proteinasG, ')
          ..write('fechaConsumo: $fechaConsumo, ')
          ..write('tipoComida: $tipoComida')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $UsuariosTable usuarios = $UsuariosTable(this);
  late final $ObjetivosDiariosTable objetivosDiarios = $ObjetivosDiariosTable(
    this,
  );
  late final $RutinasCompletadasTable rutinasCompletadas =
      $RutinasCompletadasTable(this);
  late final $RegistroComidasTable registroComidas = $RegistroComidasTable(
    this,
  );
  late final AuthDao authDao = AuthDao(this as AppDatabase);
  late final NutritionDao nutritionDao = NutritionDao(this as AppDatabase);
  late final WorkoutDao workoutDao = WorkoutDao(this as AppDatabase);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    usuarios,
    objetivosDiarios,
    rutinasCompletadas,
    registroComidas,
  ];
}

typedef $$UsuariosTableCreateCompanionBuilder =
    UsuariosCompanion Function({
      Value<int> id,
      required String nombre,
      required String carnetHash,
      required String codigoAcceso,
      required double pesoActual,
      required int alturaCm,
      required double metaPeso,
    });
typedef $$UsuariosTableUpdateCompanionBuilder =
    UsuariosCompanion Function({
      Value<int> id,
      Value<String> nombre,
      Value<String> carnetHash,
      Value<String> codigoAcceso,
      Value<double> pesoActual,
      Value<int> alturaCm,
      Value<double> metaPeso,
    });

class $$UsuariosTableFilterComposer
    extends Composer<_$AppDatabase, $UsuariosTable> {
  $$UsuariosTableFilterComposer({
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

  ColumnFilters<String> get carnetHash => $composableBuilder(
    column: $table.carnetHash,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get codigoAcceso => $composableBuilder(
    column: $table.codigoAcceso,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get pesoActual => $composableBuilder(
    column: $table.pesoActual,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get alturaCm => $composableBuilder(
    column: $table.alturaCm,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get metaPeso => $composableBuilder(
    column: $table.metaPeso,
    builder: (column) => ColumnFilters(column),
  );
}

class $$UsuariosTableOrderingComposer
    extends Composer<_$AppDatabase, $UsuariosTable> {
  $$UsuariosTableOrderingComposer({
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

  ColumnOrderings<String> get carnetHash => $composableBuilder(
    column: $table.carnetHash,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get codigoAcceso => $composableBuilder(
    column: $table.codigoAcceso,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get pesoActual => $composableBuilder(
    column: $table.pesoActual,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get alturaCm => $composableBuilder(
    column: $table.alturaCm,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get metaPeso => $composableBuilder(
    column: $table.metaPeso,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$UsuariosTableAnnotationComposer
    extends Composer<_$AppDatabase, $UsuariosTable> {
  $$UsuariosTableAnnotationComposer({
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

  GeneratedColumn<String> get carnetHash => $composableBuilder(
    column: $table.carnetHash,
    builder: (column) => column,
  );

  GeneratedColumn<String> get codigoAcceso => $composableBuilder(
    column: $table.codigoAcceso,
    builder: (column) => column,
  );

  GeneratedColumn<double> get pesoActual => $composableBuilder(
    column: $table.pesoActual,
    builder: (column) => column,
  );

  GeneratedColumn<int> get alturaCm =>
      $composableBuilder(column: $table.alturaCm, builder: (column) => column);

  GeneratedColumn<double> get metaPeso =>
      $composableBuilder(column: $table.metaPeso, builder: (column) => column);
}

class $$UsuariosTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $UsuariosTable,
          Usuario,
          $$UsuariosTableFilterComposer,
          $$UsuariosTableOrderingComposer,
          $$UsuariosTableAnnotationComposer,
          $$UsuariosTableCreateCompanionBuilder,
          $$UsuariosTableUpdateCompanionBuilder,
          (Usuario, BaseReferences<_$AppDatabase, $UsuariosTable, Usuario>),
          Usuario,
          PrefetchHooks Function()
        > {
  $$UsuariosTableTableManager(_$AppDatabase db, $UsuariosTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$UsuariosTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$UsuariosTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$UsuariosTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> nombre = const Value.absent(),
                Value<String> carnetHash = const Value.absent(),
                Value<String> codigoAcceso = const Value.absent(),
                Value<double> pesoActual = const Value.absent(),
                Value<int> alturaCm = const Value.absent(),
                Value<double> metaPeso = const Value.absent(),
              }) => UsuariosCompanion(
                id: id,
                nombre: nombre,
                carnetHash: carnetHash,
                codigoAcceso: codigoAcceso,
                pesoActual: pesoActual,
                alturaCm: alturaCm,
                metaPeso: metaPeso,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String nombre,
                required String carnetHash,
                required String codigoAcceso,
                required double pesoActual,
                required int alturaCm,
                required double metaPeso,
              }) => UsuariosCompanion.insert(
                id: id,
                nombre: nombre,
                carnetHash: carnetHash,
                codigoAcceso: codigoAcceso,
                pesoActual: pesoActual,
                alturaCm: alturaCm,
                metaPeso: metaPeso,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$UsuariosTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $UsuariosTable,
      Usuario,
      $$UsuariosTableFilterComposer,
      $$UsuariosTableOrderingComposer,
      $$UsuariosTableAnnotationComposer,
      $$UsuariosTableCreateCompanionBuilder,
      $$UsuariosTableUpdateCompanionBuilder,
      (Usuario, BaseReferences<_$AppDatabase, $UsuariosTable, Usuario>),
      Usuario,
      PrefetchHooks Function()
    >;
typedef $$ObjetivosDiariosTableCreateCompanionBuilder =
    ObjetivosDiariosCompanion Function({
      Value<int> id,
      required int caloriasMeta,
      required int proteinasG,
      required int carbohidratosG,
      required int grasasG,
      required DateTime fechaCalculo,
    });
typedef $$ObjetivosDiariosTableUpdateCompanionBuilder =
    ObjetivosDiariosCompanion Function({
      Value<int> id,
      Value<int> caloriasMeta,
      Value<int> proteinasG,
      Value<int> carbohidratosG,
      Value<int> grasasG,
      Value<DateTime> fechaCalculo,
    });

class $$ObjetivosDiariosTableFilterComposer
    extends Composer<_$AppDatabase, $ObjetivosDiariosTable> {
  $$ObjetivosDiariosTableFilterComposer({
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

  ColumnFilters<int> get caloriasMeta => $composableBuilder(
    column: $table.caloriasMeta,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get proteinasG => $composableBuilder(
    column: $table.proteinasG,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get carbohidratosG => $composableBuilder(
    column: $table.carbohidratosG,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get grasasG => $composableBuilder(
    column: $table.grasasG,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get fechaCalculo => $composableBuilder(
    column: $table.fechaCalculo,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ObjetivosDiariosTableOrderingComposer
    extends Composer<_$AppDatabase, $ObjetivosDiariosTable> {
  $$ObjetivosDiariosTableOrderingComposer({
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

  ColumnOrderings<int> get caloriasMeta => $composableBuilder(
    column: $table.caloriasMeta,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get proteinasG => $composableBuilder(
    column: $table.proteinasG,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get carbohidratosG => $composableBuilder(
    column: $table.carbohidratosG,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get grasasG => $composableBuilder(
    column: $table.grasasG,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get fechaCalculo => $composableBuilder(
    column: $table.fechaCalculo,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ObjetivosDiariosTableAnnotationComposer
    extends Composer<_$AppDatabase, $ObjetivosDiariosTable> {
  $$ObjetivosDiariosTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get caloriasMeta => $composableBuilder(
    column: $table.caloriasMeta,
    builder: (column) => column,
  );

  GeneratedColumn<int> get proteinasG => $composableBuilder(
    column: $table.proteinasG,
    builder: (column) => column,
  );

  GeneratedColumn<int> get carbohidratosG => $composableBuilder(
    column: $table.carbohidratosG,
    builder: (column) => column,
  );

  GeneratedColumn<int> get grasasG =>
      $composableBuilder(column: $table.grasasG, builder: (column) => column);

  GeneratedColumn<DateTime> get fechaCalculo => $composableBuilder(
    column: $table.fechaCalculo,
    builder: (column) => column,
  );
}

class $$ObjetivosDiariosTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ObjetivosDiariosTable,
          ObjetivosDiario,
          $$ObjetivosDiariosTableFilterComposer,
          $$ObjetivosDiariosTableOrderingComposer,
          $$ObjetivosDiariosTableAnnotationComposer,
          $$ObjetivosDiariosTableCreateCompanionBuilder,
          $$ObjetivosDiariosTableUpdateCompanionBuilder,
          (
            ObjetivosDiario,
            BaseReferences<
              _$AppDatabase,
              $ObjetivosDiariosTable,
              ObjetivosDiario
            >,
          ),
          ObjetivosDiario,
          PrefetchHooks Function()
        > {
  $$ObjetivosDiariosTableTableManager(
    _$AppDatabase db,
    $ObjetivosDiariosTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ObjetivosDiariosTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ObjetivosDiariosTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ObjetivosDiariosTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> caloriasMeta = const Value.absent(),
                Value<int> proteinasG = const Value.absent(),
                Value<int> carbohidratosG = const Value.absent(),
                Value<int> grasasG = const Value.absent(),
                Value<DateTime> fechaCalculo = const Value.absent(),
              }) => ObjetivosDiariosCompanion(
                id: id,
                caloriasMeta: caloriasMeta,
                proteinasG: proteinasG,
                carbohidratosG: carbohidratosG,
                grasasG: grasasG,
                fechaCalculo: fechaCalculo,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int caloriasMeta,
                required int proteinasG,
                required int carbohidratosG,
                required int grasasG,
                required DateTime fechaCalculo,
              }) => ObjetivosDiariosCompanion.insert(
                id: id,
                caloriasMeta: caloriasMeta,
                proteinasG: proteinasG,
                carbohidratosG: carbohidratosG,
                grasasG: grasasG,
                fechaCalculo: fechaCalculo,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ObjetivosDiariosTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ObjetivosDiariosTable,
      ObjetivosDiario,
      $$ObjetivosDiariosTableFilterComposer,
      $$ObjetivosDiariosTableOrderingComposer,
      $$ObjetivosDiariosTableAnnotationComposer,
      $$ObjetivosDiariosTableCreateCompanionBuilder,
      $$ObjetivosDiariosTableUpdateCompanionBuilder,
      (
        ObjetivosDiario,
        BaseReferences<_$AppDatabase, $ObjetivosDiariosTable, ObjetivosDiario>,
      ),
      ObjetivosDiario,
      PrefetchHooks Function()
    >;
typedef $$RutinasCompletadasTableCreateCompanionBuilder =
    RutinasCompletadasCompanion Function({
      Value<int> id,
      required String ejercicio,
      required int series,
      required String repeticiones,
      Value<String?> tempo,
      required DateTime fechaRealizacion,
      Value<bool> completado,
    });
typedef $$RutinasCompletadasTableUpdateCompanionBuilder =
    RutinasCompletadasCompanion Function({
      Value<int> id,
      Value<String> ejercicio,
      Value<int> series,
      Value<String> repeticiones,
      Value<String?> tempo,
      Value<DateTime> fechaRealizacion,
      Value<bool> completado,
    });

class $$RutinasCompletadasTableFilterComposer
    extends Composer<_$AppDatabase, $RutinasCompletadasTable> {
  $$RutinasCompletadasTableFilterComposer({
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

  ColumnFilters<String> get ejercicio => $composableBuilder(
    column: $table.ejercicio,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get series => $composableBuilder(
    column: $table.series,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get repeticiones => $composableBuilder(
    column: $table.repeticiones,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tempo => $composableBuilder(
    column: $table.tempo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get fechaRealizacion => $composableBuilder(
    column: $table.fechaRealizacion,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get completado => $composableBuilder(
    column: $table.completado,
    builder: (column) => ColumnFilters(column),
  );
}

class $$RutinasCompletadasTableOrderingComposer
    extends Composer<_$AppDatabase, $RutinasCompletadasTable> {
  $$RutinasCompletadasTableOrderingComposer({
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

  ColumnOrderings<String> get ejercicio => $composableBuilder(
    column: $table.ejercicio,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get series => $composableBuilder(
    column: $table.series,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get repeticiones => $composableBuilder(
    column: $table.repeticiones,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tempo => $composableBuilder(
    column: $table.tempo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get fechaRealizacion => $composableBuilder(
    column: $table.fechaRealizacion,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get completado => $composableBuilder(
    column: $table.completado,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$RutinasCompletadasTableAnnotationComposer
    extends Composer<_$AppDatabase, $RutinasCompletadasTable> {
  $$RutinasCompletadasTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get ejercicio =>
      $composableBuilder(column: $table.ejercicio, builder: (column) => column);

  GeneratedColumn<int> get series =>
      $composableBuilder(column: $table.series, builder: (column) => column);

  GeneratedColumn<String> get repeticiones => $composableBuilder(
    column: $table.repeticiones,
    builder: (column) => column,
  );

  GeneratedColumn<String> get tempo =>
      $composableBuilder(column: $table.tempo, builder: (column) => column);

  GeneratedColumn<DateTime> get fechaRealizacion => $composableBuilder(
    column: $table.fechaRealizacion,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get completado => $composableBuilder(
    column: $table.completado,
    builder: (column) => column,
  );
}

class $$RutinasCompletadasTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $RutinasCompletadasTable,
          RutinasCompletada,
          $$RutinasCompletadasTableFilterComposer,
          $$RutinasCompletadasTableOrderingComposer,
          $$RutinasCompletadasTableAnnotationComposer,
          $$RutinasCompletadasTableCreateCompanionBuilder,
          $$RutinasCompletadasTableUpdateCompanionBuilder,
          (
            RutinasCompletada,
            BaseReferences<
              _$AppDatabase,
              $RutinasCompletadasTable,
              RutinasCompletada
            >,
          ),
          RutinasCompletada,
          PrefetchHooks Function()
        > {
  $$RutinasCompletadasTableTableManager(
    _$AppDatabase db,
    $RutinasCompletadasTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$RutinasCompletadasTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$RutinasCompletadasTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$RutinasCompletadasTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> ejercicio = const Value.absent(),
                Value<int> series = const Value.absent(),
                Value<String> repeticiones = const Value.absent(),
                Value<String?> tempo = const Value.absent(),
                Value<DateTime> fechaRealizacion = const Value.absent(),
                Value<bool> completado = const Value.absent(),
              }) => RutinasCompletadasCompanion(
                id: id,
                ejercicio: ejercicio,
                series: series,
                repeticiones: repeticiones,
                tempo: tempo,
                fechaRealizacion: fechaRealizacion,
                completado: completado,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String ejercicio,
                required int series,
                required String repeticiones,
                Value<String?> tempo = const Value.absent(),
                required DateTime fechaRealizacion,
                Value<bool> completado = const Value.absent(),
              }) => RutinasCompletadasCompanion.insert(
                id: id,
                ejercicio: ejercicio,
                series: series,
                repeticiones: repeticiones,
                tempo: tempo,
                fechaRealizacion: fechaRealizacion,
                completado: completado,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$RutinasCompletadasTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $RutinasCompletadasTable,
      RutinasCompletada,
      $$RutinasCompletadasTableFilterComposer,
      $$RutinasCompletadasTableOrderingComposer,
      $$RutinasCompletadasTableAnnotationComposer,
      $$RutinasCompletadasTableCreateCompanionBuilder,
      $$RutinasCompletadasTableUpdateCompanionBuilder,
      (
        RutinasCompletada,
        BaseReferences<
          _$AppDatabase,
          $RutinasCompletadasTable,
          RutinasCompletada
        >,
      ),
      RutinasCompletada,
      PrefetchHooks Function()
    >;
typedef $$RegistroComidasTableCreateCompanionBuilder =
    RegistroComidasCompanion Function({
      Value<int> id,
      required String nombreAlimento,
      required int calorias,
      Value<double?> proteinasG,
      required DateTime fechaConsumo,
      Value<String?> tipoComida,
    });
typedef $$RegistroComidasTableUpdateCompanionBuilder =
    RegistroComidasCompanion Function({
      Value<int> id,
      Value<String> nombreAlimento,
      Value<int> calorias,
      Value<double?> proteinasG,
      Value<DateTime> fechaConsumo,
      Value<String?> tipoComida,
    });

class $$RegistroComidasTableFilterComposer
    extends Composer<_$AppDatabase, $RegistroComidasTable> {
  $$RegistroComidasTableFilterComposer({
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

  ColumnFilters<String> get nombreAlimento => $composableBuilder(
    column: $table.nombreAlimento,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get calorias => $composableBuilder(
    column: $table.calorias,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get proteinasG => $composableBuilder(
    column: $table.proteinasG,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get fechaConsumo => $composableBuilder(
    column: $table.fechaConsumo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tipoComida => $composableBuilder(
    column: $table.tipoComida,
    builder: (column) => ColumnFilters(column),
  );
}

class $$RegistroComidasTableOrderingComposer
    extends Composer<_$AppDatabase, $RegistroComidasTable> {
  $$RegistroComidasTableOrderingComposer({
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

  ColumnOrderings<String> get nombreAlimento => $composableBuilder(
    column: $table.nombreAlimento,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get calorias => $composableBuilder(
    column: $table.calorias,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get proteinasG => $composableBuilder(
    column: $table.proteinasG,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get fechaConsumo => $composableBuilder(
    column: $table.fechaConsumo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tipoComida => $composableBuilder(
    column: $table.tipoComida,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$RegistroComidasTableAnnotationComposer
    extends Composer<_$AppDatabase, $RegistroComidasTable> {
  $$RegistroComidasTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get nombreAlimento => $composableBuilder(
    column: $table.nombreAlimento,
    builder: (column) => column,
  );

  GeneratedColumn<int> get calorias =>
      $composableBuilder(column: $table.calorias, builder: (column) => column);

  GeneratedColumn<double> get proteinasG => $composableBuilder(
    column: $table.proteinasG,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get fechaConsumo => $composableBuilder(
    column: $table.fechaConsumo,
    builder: (column) => column,
  );

  GeneratedColumn<String> get tipoComida => $composableBuilder(
    column: $table.tipoComida,
    builder: (column) => column,
  );
}

class $$RegistroComidasTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $RegistroComidasTable,
          RegistroComida,
          $$RegistroComidasTableFilterComposer,
          $$RegistroComidasTableOrderingComposer,
          $$RegistroComidasTableAnnotationComposer,
          $$RegistroComidasTableCreateCompanionBuilder,
          $$RegistroComidasTableUpdateCompanionBuilder,
          (
            RegistroComida,
            BaseReferences<
              _$AppDatabase,
              $RegistroComidasTable,
              RegistroComida
            >,
          ),
          RegistroComida,
          PrefetchHooks Function()
        > {
  $$RegistroComidasTableTableManager(
    _$AppDatabase db,
    $RegistroComidasTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$RegistroComidasTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$RegistroComidasTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$RegistroComidasTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> nombreAlimento = const Value.absent(),
                Value<int> calorias = const Value.absent(),
                Value<double?> proteinasG = const Value.absent(),
                Value<DateTime> fechaConsumo = const Value.absent(),
                Value<String?> tipoComida = const Value.absent(),
              }) => RegistroComidasCompanion(
                id: id,
                nombreAlimento: nombreAlimento,
                calorias: calorias,
                proteinasG: proteinasG,
                fechaConsumo: fechaConsumo,
                tipoComida: tipoComida,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String nombreAlimento,
                required int calorias,
                Value<double?> proteinasG = const Value.absent(),
                required DateTime fechaConsumo,
                Value<String?> tipoComida = const Value.absent(),
              }) => RegistroComidasCompanion.insert(
                id: id,
                nombreAlimento: nombreAlimento,
                calorias: calorias,
                proteinasG: proteinasG,
                fechaConsumo: fechaConsumo,
                tipoComida: tipoComida,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$RegistroComidasTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $RegistroComidasTable,
      RegistroComida,
      $$RegistroComidasTableFilterComposer,
      $$RegistroComidasTableOrderingComposer,
      $$RegistroComidasTableAnnotationComposer,
      $$RegistroComidasTableCreateCompanionBuilder,
      $$RegistroComidasTableUpdateCompanionBuilder,
      (
        RegistroComida,
        BaseReferences<_$AppDatabase, $RegistroComidasTable, RegistroComida>,
      ),
      RegistroComida,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$UsuariosTableTableManager get usuarios =>
      $$UsuariosTableTableManager(_db, _db.usuarios);
  $$ObjetivosDiariosTableTableManager get objetivosDiarios =>
      $$ObjetivosDiariosTableTableManager(_db, _db.objetivosDiarios);
  $$RutinasCompletadasTableTableManager get rutinasCompletadas =>
      $$RutinasCompletadasTableTableManager(_db, _db.rutinasCompletadas);
  $$RegistroComidasTableTableManager get registroComidas =>
      $$RegistroComidasTableTableManager(_db, _db.registroComidas);
}
