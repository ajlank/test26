// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'database_service.dart';

// ignore_for_file: type=lint
class $SurahDatabaseTableTable extends SurahDatabaseTable
    with TableInfo<$SurahDatabaseTableTable, SurahDatabaseTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SurahDatabaseTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _serialMeta = const VerificationMeta('serial');
  @override
  late final GeneratedColumn<int> serial = GeneratedColumn<int>(
    'serial',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _nameEnMeta = const VerificationMeta('nameEn');
  @override
  late final GeneratedColumn<String> nameEn = GeneratedColumn<String>(
    'name_en',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _nameBnMeta = const VerificationMeta('nameBn');
  @override
  late final GeneratedColumn<String> nameBn = GeneratedColumn<String>(
    'name_bn',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _meaningMeta = const VerificationMeta(
    'meaning',
  );
  @override
  late final GeneratedColumn<String> meaning = GeneratedColumn<String>(
    'meaning',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _meaningBnMeta = const VerificationMeta(
    'meaningBn',
  );
  @override
  late final GeneratedColumn<String> meaningBn = GeneratedColumn<String>(
    'meaning_bn',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _totalAyahMeta = const VerificationMeta(
    'totalAyah',
  );
  @override
  late final GeneratedColumn<int> totalAyah = GeneratedColumn<int>(
    'total_ayah',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _typeMeta = const VerificationMeta('type');
  @override
  late final GeneratedColumn<String> type = GeneratedColumn<String>(
    'type',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    serial,
    name,
    nameEn,
    nameBn,
    meaning,
    meaningBn,
    totalAyah,
    type,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'surah_database_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<SurahDatabaseTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('serial')) {
      context.handle(
        _serialMeta,
        serial.isAcceptableOrUnknown(data['serial']!, _serialMeta),
      );
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    }
    if (data.containsKey('name_en')) {
      context.handle(
        _nameEnMeta,
        nameEn.isAcceptableOrUnknown(data['name_en']!, _nameEnMeta),
      );
    }
    if (data.containsKey('name_bn')) {
      context.handle(
        _nameBnMeta,
        nameBn.isAcceptableOrUnknown(data['name_bn']!, _nameBnMeta),
      );
    }
    if (data.containsKey('meaning')) {
      context.handle(
        _meaningMeta,
        meaning.isAcceptableOrUnknown(data['meaning']!, _meaningMeta),
      );
    }
    if (data.containsKey('meaning_bn')) {
      context.handle(
        _meaningBnMeta,
        meaningBn.isAcceptableOrUnknown(data['meaning_bn']!, _meaningBnMeta),
      );
    }
    if (data.containsKey('total_ayah')) {
      context.handle(
        _totalAyahMeta,
        totalAyah.isAcceptableOrUnknown(data['total_ayah']!, _totalAyahMeta),
      );
    }
    if (data.containsKey('type')) {
      context.handle(
        _typeMeta,
        type.isAcceptableOrUnknown(data['type']!, _typeMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => const {};
  @override
  SurahDatabaseTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SurahDatabaseTableData(
      serial: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}serial'],
      ),
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      ),
      nameEn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name_en'],
      ),
      nameBn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name_bn'],
      ),
      meaning: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}meaning'],
      ),
      meaningBn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}meaning_bn'],
      ),
      totalAyah: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}total_ayah'],
      ),
      type: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}type'],
      ),
    );
  }

  @override
  $SurahDatabaseTableTable createAlias(String alias) {
    return $SurahDatabaseTableTable(attachedDatabase, alias);
  }
}

class SurahDatabaseTableData extends DataClass
    implements Insertable<SurahDatabaseTableData> {
  final int? serial;
  final String? name;
  final String? nameEn;
  final String? nameBn;
  final String? meaning;
  final String? meaningBn;
  final int? totalAyah;
  final String? type;
  const SurahDatabaseTableData({
    this.serial,
    this.name,
    this.nameEn,
    this.nameBn,
    this.meaning,
    this.meaningBn,
    this.totalAyah,
    this.type,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (!nullToAbsent || serial != null) {
      map['serial'] = Variable<int>(serial);
    }
    if (!nullToAbsent || name != null) {
      map['name'] = Variable<String>(name);
    }
    if (!nullToAbsent || nameEn != null) {
      map['name_en'] = Variable<String>(nameEn);
    }
    if (!nullToAbsent || nameBn != null) {
      map['name_bn'] = Variable<String>(nameBn);
    }
    if (!nullToAbsent || meaning != null) {
      map['meaning'] = Variable<String>(meaning);
    }
    if (!nullToAbsent || meaningBn != null) {
      map['meaning_bn'] = Variable<String>(meaningBn);
    }
    if (!nullToAbsent || totalAyah != null) {
      map['total_ayah'] = Variable<int>(totalAyah);
    }
    if (!nullToAbsent || type != null) {
      map['type'] = Variable<String>(type);
    }
    return map;
  }

  SurahDatabaseTableCompanion toCompanion(bool nullToAbsent) {
    return SurahDatabaseTableCompanion(
      serial: serial == null && nullToAbsent
          ? const Value.absent()
          : Value(serial),
      name: name == null && nullToAbsent ? const Value.absent() : Value(name),
      nameEn: nameEn == null && nullToAbsent
          ? const Value.absent()
          : Value(nameEn),
      nameBn: nameBn == null && nullToAbsent
          ? const Value.absent()
          : Value(nameBn),
      meaning: meaning == null && nullToAbsent
          ? const Value.absent()
          : Value(meaning),
      meaningBn: meaningBn == null && nullToAbsent
          ? const Value.absent()
          : Value(meaningBn),
      totalAyah: totalAyah == null && nullToAbsent
          ? const Value.absent()
          : Value(totalAyah),
      type: type == null && nullToAbsent ? const Value.absent() : Value(type),
    );
  }

  factory SurahDatabaseTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SurahDatabaseTableData(
      serial: serializer.fromJson<int?>(json['serial']),
      name: serializer.fromJson<String?>(json['name']),
      nameEn: serializer.fromJson<String?>(json['nameEn']),
      nameBn: serializer.fromJson<String?>(json['nameBn']),
      meaning: serializer.fromJson<String?>(json['meaning']),
      meaningBn: serializer.fromJson<String?>(json['meaningBn']),
      totalAyah: serializer.fromJson<int?>(json['totalAyah']),
      type: serializer.fromJson<String?>(json['type']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'serial': serializer.toJson<int?>(serial),
      'name': serializer.toJson<String?>(name),
      'nameEn': serializer.toJson<String?>(nameEn),
      'nameBn': serializer.toJson<String?>(nameBn),
      'meaning': serializer.toJson<String?>(meaning),
      'meaningBn': serializer.toJson<String?>(meaningBn),
      'totalAyah': serializer.toJson<int?>(totalAyah),
      'type': serializer.toJson<String?>(type),
    };
  }

  SurahDatabaseTableData copyWith({
    Value<int?> serial = const Value.absent(),
    Value<String?> name = const Value.absent(),
    Value<String?> nameEn = const Value.absent(),
    Value<String?> nameBn = const Value.absent(),
    Value<String?> meaning = const Value.absent(),
    Value<String?> meaningBn = const Value.absent(),
    Value<int?> totalAyah = const Value.absent(),
    Value<String?> type = const Value.absent(),
  }) => SurahDatabaseTableData(
    serial: serial.present ? serial.value : this.serial,
    name: name.present ? name.value : this.name,
    nameEn: nameEn.present ? nameEn.value : this.nameEn,
    nameBn: nameBn.present ? nameBn.value : this.nameBn,
    meaning: meaning.present ? meaning.value : this.meaning,
    meaningBn: meaningBn.present ? meaningBn.value : this.meaningBn,
    totalAyah: totalAyah.present ? totalAyah.value : this.totalAyah,
    type: type.present ? type.value : this.type,
  );
  SurahDatabaseTableData copyWithCompanion(SurahDatabaseTableCompanion data) {
    return SurahDatabaseTableData(
      serial: data.serial.present ? data.serial.value : this.serial,
      name: data.name.present ? data.name.value : this.name,
      nameEn: data.nameEn.present ? data.nameEn.value : this.nameEn,
      nameBn: data.nameBn.present ? data.nameBn.value : this.nameBn,
      meaning: data.meaning.present ? data.meaning.value : this.meaning,
      meaningBn: data.meaningBn.present ? data.meaningBn.value : this.meaningBn,
      totalAyah: data.totalAyah.present ? data.totalAyah.value : this.totalAyah,
      type: data.type.present ? data.type.value : this.type,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SurahDatabaseTableData(')
          ..write('serial: $serial, ')
          ..write('name: $name, ')
          ..write('nameEn: $nameEn, ')
          ..write('nameBn: $nameBn, ')
          ..write('meaning: $meaning, ')
          ..write('meaningBn: $meaningBn, ')
          ..write('totalAyah: $totalAyah, ')
          ..write('type: $type')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    serial,
    name,
    nameEn,
    nameBn,
    meaning,
    meaningBn,
    totalAyah,
    type,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SurahDatabaseTableData &&
          other.serial == this.serial &&
          other.name == this.name &&
          other.nameEn == this.nameEn &&
          other.nameBn == this.nameBn &&
          other.meaning == this.meaning &&
          other.meaningBn == this.meaningBn &&
          other.totalAyah == this.totalAyah &&
          other.type == this.type);
}

class SurahDatabaseTableCompanion
    extends UpdateCompanion<SurahDatabaseTableData> {
  final Value<int?> serial;
  final Value<String?> name;
  final Value<String?> nameEn;
  final Value<String?> nameBn;
  final Value<String?> meaning;
  final Value<String?> meaningBn;
  final Value<int?> totalAyah;
  final Value<String?> type;
  final Value<int> rowid;
  const SurahDatabaseTableCompanion({
    this.serial = const Value.absent(),
    this.name = const Value.absent(),
    this.nameEn = const Value.absent(),
    this.nameBn = const Value.absent(),
    this.meaning = const Value.absent(),
    this.meaningBn = const Value.absent(),
    this.totalAyah = const Value.absent(),
    this.type = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SurahDatabaseTableCompanion.insert({
    this.serial = const Value.absent(),
    this.name = const Value.absent(),
    this.nameEn = const Value.absent(),
    this.nameBn = const Value.absent(),
    this.meaning = const Value.absent(),
    this.meaningBn = const Value.absent(),
    this.totalAyah = const Value.absent(),
    this.type = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  static Insertable<SurahDatabaseTableData> custom({
    Expression<int>? serial,
    Expression<String>? name,
    Expression<String>? nameEn,
    Expression<String>? nameBn,
    Expression<String>? meaning,
    Expression<String>? meaningBn,
    Expression<int>? totalAyah,
    Expression<String>? type,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (serial != null) 'serial': serial,
      if (name != null) 'name': name,
      if (nameEn != null) 'name_en': nameEn,
      if (nameBn != null) 'name_bn': nameBn,
      if (meaning != null) 'meaning': meaning,
      if (meaningBn != null) 'meaning_bn': meaningBn,
      if (totalAyah != null) 'total_ayah': totalAyah,
      if (type != null) 'type': type,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SurahDatabaseTableCompanion copyWith({
    Value<int?>? serial,
    Value<String?>? name,
    Value<String?>? nameEn,
    Value<String?>? nameBn,
    Value<String?>? meaning,
    Value<String?>? meaningBn,
    Value<int?>? totalAyah,
    Value<String?>? type,
    Value<int>? rowid,
  }) {
    return SurahDatabaseTableCompanion(
      serial: serial ?? this.serial,
      name: name ?? this.name,
      nameEn: nameEn ?? this.nameEn,
      nameBn: nameBn ?? this.nameBn,
      meaning: meaning ?? this.meaning,
      meaningBn: meaningBn ?? this.meaningBn,
      totalAyah: totalAyah ?? this.totalAyah,
      type: type ?? this.type,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (serial.present) {
      map['serial'] = Variable<int>(serial.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (nameEn.present) {
      map['name_en'] = Variable<String>(nameEn.value);
    }
    if (nameBn.present) {
      map['name_bn'] = Variable<String>(nameBn.value);
    }
    if (meaning.present) {
      map['meaning'] = Variable<String>(meaning.value);
    }
    if (meaningBn.present) {
      map['meaning_bn'] = Variable<String>(meaningBn.value);
    }
    if (totalAyah.present) {
      map['total_ayah'] = Variable<int>(totalAyah.value);
    }
    if (type.present) {
      map['type'] = Variable<String>(type.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SurahDatabaseTableCompanion(')
          ..write('serial: $serial, ')
          ..write('name: $name, ')
          ..write('nameEn: $nameEn, ')
          ..write('nameBn: $nameBn, ')
          ..write('meaning: $meaning, ')
          ..write('meaningBn: $meaningBn, ')
          ..write('totalAyah: $totalAyah, ')
          ..write('type: $type, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $HizbDatabaseTableTable extends HizbDatabaseTable
    with TableInfo<$HizbDatabaseTableTable, HizbDatabaseTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $HizbDatabaseTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _hizbQuarterMeta = const VerificationMeta(
    'hizbQuarter',
  );
  @override
  late final GeneratedColumn<String> hizbQuarter = GeneratedColumn<String>(
    'hizb_quarter',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _startSurahIdMeta = const VerificationMeta(
    'startSurahId',
  );
  @override
  late final GeneratedColumn<int> startSurahId = GeneratedColumn<int>(
    'start_surah_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _endSurahIdMeta = const VerificationMeta(
    'endSurahId',
  );
  @override
  late final GeneratedColumn<int> endSurahId = GeneratedColumn<int>(
    'end_surah_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _startAyahIdMeta = const VerificationMeta(
    'startAyahId',
  );
  @override
  late final GeneratedColumn<int> startAyahId = GeneratedColumn<int>(
    'start_ayah_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _endAyahIdMeta = const VerificationMeta(
    'endAyahId',
  );
  @override
  late final GeneratedColumn<int> endAyahId = GeneratedColumn<int>(
    'end_ayah_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _arabicInitialMeta = const VerificationMeta(
    'arabicInitial',
  );
  @override
  late final GeneratedColumn<String> arabicInitial = GeneratedColumn<String>(
    'arabic_initial',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    hizbQuarter,
    startSurahId,
    endSurahId,
    startAyahId,
    endAyahId,
    arabicInitial,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'hizb';
  @override
  VerificationContext validateIntegrity(
    Insertable<HizbDatabaseTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('hizb_quarter')) {
      context.handle(
        _hizbQuarterMeta,
        hizbQuarter.isAcceptableOrUnknown(
          data['hizb_quarter']!,
          _hizbQuarterMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_hizbQuarterMeta);
    }
    if (data.containsKey('start_surah_id')) {
      context.handle(
        _startSurahIdMeta,
        startSurahId.isAcceptableOrUnknown(
          data['start_surah_id']!,
          _startSurahIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_startSurahIdMeta);
    }
    if (data.containsKey('end_surah_id')) {
      context.handle(
        _endSurahIdMeta,
        endSurahId.isAcceptableOrUnknown(
          data['end_surah_id']!,
          _endSurahIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_endSurahIdMeta);
    }
    if (data.containsKey('start_ayah_id')) {
      context.handle(
        _startAyahIdMeta,
        startAyahId.isAcceptableOrUnknown(
          data['start_ayah_id']!,
          _startAyahIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_startAyahIdMeta);
    }
    if (data.containsKey('end_ayah_id')) {
      context.handle(
        _endAyahIdMeta,
        endAyahId.isAcceptableOrUnknown(data['end_ayah_id']!, _endAyahIdMeta),
      );
    } else if (isInserting) {
      context.missing(_endAyahIdMeta);
    }
    if (data.containsKey('arabic_initial')) {
      context.handle(
        _arabicInitialMeta,
        arabicInitial.isAcceptableOrUnknown(
          data['arabic_initial']!,
          _arabicInitialMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_arabicInitialMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => const {};
  @override
  HizbDatabaseTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return HizbDatabaseTableData(
      hizbQuarter: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}hizb_quarter'],
      )!,
      startSurahId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}start_surah_id'],
      )!,
      endSurahId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}end_surah_id'],
      )!,
      startAyahId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}start_ayah_id'],
      )!,
      endAyahId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}end_ayah_id'],
      )!,
      arabicInitial: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}arabic_initial'],
      )!,
    );
  }

  @override
  $HizbDatabaseTableTable createAlias(String alias) {
    return $HizbDatabaseTableTable(attachedDatabase, alias);
  }
}

class HizbDatabaseTableData extends DataClass
    implements Insertable<HizbDatabaseTableData> {
  final String hizbQuarter;
  final int startSurahId;
  final int endSurahId;
  final int startAyahId;
  final int endAyahId;
  final String arabicInitial;
  const HizbDatabaseTableData({
    required this.hizbQuarter,
    required this.startSurahId,
    required this.endSurahId,
    required this.startAyahId,
    required this.endAyahId,
    required this.arabicInitial,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['hizb_quarter'] = Variable<String>(hizbQuarter);
    map['start_surah_id'] = Variable<int>(startSurahId);
    map['end_surah_id'] = Variable<int>(endSurahId);
    map['start_ayah_id'] = Variable<int>(startAyahId);
    map['end_ayah_id'] = Variable<int>(endAyahId);
    map['arabic_initial'] = Variable<String>(arabicInitial);
    return map;
  }

  HizbDatabaseTableCompanion toCompanion(bool nullToAbsent) {
    return HizbDatabaseTableCompanion(
      hizbQuarter: Value(hizbQuarter),
      startSurahId: Value(startSurahId),
      endSurahId: Value(endSurahId),
      startAyahId: Value(startAyahId),
      endAyahId: Value(endAyahId),
      arabicInitial: Value(arabicInitial),
    );
  }

  factory HizbDatabaseTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return HizbDatabaseTableData(
      hizbQuarter: serializer.fromJson<String>(json['hizbQuarter']),
      startSurahId: serializer.fromJson<int>(json['startSurahId']),
      endSurahId: serializer.fromJson<int>(json['endSurahId']),
      startAyahId: serializer.fromJson<int>(json['startAyahId']),
      endAyahId: serializer.fromJson<int>(json['endAyahId']),
      arabicInitial: serializer.fromJson<String>(json['arabicInitial']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'hizbQuarter': serializer.toJson<String>(hizbQuarter),
      'startSurahId': serializer.toJson<int>(startSurahId),
      'endSurahId': serializer.toJson<int>(endSurahId),
      'startAyahId': serializer.toJson<int>(startAyahId),
      'endAyahId': serializer.toJson<int>(endAyahId),
      'arabicInitial': serializer.toJson<String>(arabicInitial),
    };
  }

  HizbDatabaseTableData copyWith({
    String? hizbQuarter,
    int? startSurahId,
    int? endSurahId,
    int? startAyahId,
    int? endAyahId,
    String? arabicInitial,
  }) => HizbDatabaseTableData(
    hizbQuarter: hizbQuarter ?? this.hizbQuarter,
    startSurahId: startSurahId ?? this.startSurahId,
    endSurahId: endSurahId ?? this.endSurahId,
    startAyahId: startAyahId ?? this.startAyahId,
    endAyahId: endAyahId ?? this.endAyahId,
    arabicInitial: arabicInitial ?? this.arabicInitial,
  );
  HizbDatabaseTableData copyWithCompanion(HizbDatabaseTableCompanion data) {
    return HizbDatabaseTableData(
      hizbQuarter: data.hizbQuarter.present
          ? data.hizbQuarter.value
          : this.hizbQuarter,
      startSurahId: data.startSurahId.present
          ? data.startSurahId.value
          : this.startSurahId,
      endSurahId: data.endSurahId.present
          ? data.endSurahId.value
          : this.endSurahId,
      startAyahId: data.startAyahId.present
          ? data.startAyahId.value
          : this.startAyahId,
      endAyahId: data.endAyahId.present ? data.endAyahId.value : this.endAyahId,
      arabicInitial: data.arabicInitial.present
          ? data.arabicInitial.value
          : this.arabicInitial,
    );
  }

  @override
  String toString() {
    return (StringBuffer('HizbDatabaseTableData(')
          ..write('hizbQuarter: $hizbQuarter, ')
          ..write('startSurahId: $startSurahId, ')
          ..write('endSurahId: $endSurahId, ')
          ..write('startAyahId: $startAyahId, ')
          ..write('endAyahId: $endAyahId, ')
          ..write('arabicInitial: $arabicInitial')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    hizbQuarter,
    startSurahId,
    endSurahId,
    startAyahId,
    endAyahId,
    arabicInitial,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is HizbDatabaseTableData &&
          other.hizbQuarter == this.hizbQuarter &&
          other.startSurahId == this.startSurahId &&
          other.endSurahId == this.endSurahId &&
          other.startAyahId == this.startAyahId &&
          other.endAyahId == this.endAyahId &&
          other.arabicInitial == this.arabicInitial);
}

class HizbDatabaseTableCompanion
    extends UpdateCompanion<HizbDatabaseTableData> {
  final Value<String> hizbQuarter;
  final Value<int> startSurahId;
  final Value<int> endSurahId;
  final Value<int> startAyahId;
  final Value<int> endAyahId;
  final Value<String> arabicInitial;
  final Value<int> rowid;
  const HizbDatabaseTableCompanion({
    this.hizbQuarter = const Value.absent(),
    this.startSurahId = const Value.absent(),
    this.endSurahId = const Value.absent(),
    this.startAyahId = const Value.absent(),
    this.endAyahId = const Value.absent(),
    this.arabicInitial = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  HizbDatabaseTableCompanion.insert({
    required String hizbQuarter,
    required int startSurahId,
    required int endSurahId,
    required int startAyahId,
    required int endAyahId,
    required String arabicInitial,
    this.rowid = const Value.absent(),
  }) : hizbQuarter = Value(hizbQuarter),
       startSurahId = Value(startSurahId),
       endSurahId = Value(endSurahId),
       startAyahId = Value(startAyahId),
       endAyahId = Value(endAyahId),
       arabicInitial = Value(arabicInitial);
  static Insertable<HizbDatabaseTableData> custom({
    Expression<String>? hizbQuarter,
    Expression<int>? startSurahId,
    Expression<int>? endSurahId,
    Expression<int>? startAyahId,
    Expression<int>? endAyahId,
    Expression<String>? arabicInitial,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (hizbQuarter != null) 'hizb_quarter': hizbQuarter,
      if (startSurahId != null) 'start_surah_id': startSurahId,
      if (endSurahId != null) 'end_surah_id': endSurahId,
      if (startAyahId != null) 'start_ayah_id': startAyahId,
      if (endAyahId != null) 'end_ayah_id': endAyahId,
      if (arabicInitial != null) 'arabic_initial': arabicInitial,
      if (rowid != null) 'rowid': rowid,
    });
  }

  HizbDatabaseTableCompanion copyWith({
    Value<String>? hizbQuarter,
    Value<int>? startSurahId,
    Value<int>? endSurahId,
    Value<int>? startAyahId,
    Value<int>? endAyahId,
    Value<String>? arabicInitial,
    Value<int>? rowid,
  }) {
    return HizbDatabaseTableCompanion(
      hizbQuarter: hizbQuarter ?? this.hizbQuarter,
      startSurahId: startSurahId ?? this.startSurahId,
      endSurahId: endSurahId ?? this.endSurahId,
      startAyahId: startAyahId ?? this.startAyahId,
      endAyahId: endAyahId ?? this.endAyahId,
      arabicInitial: arabicInitial ?? this.arabicInitial,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (hizbQuarter.present) {
      map['hizb_quarter'] = Variable<String>(hizbQuarter.value);
    }
    if (startSurahId.present) {
      map['start_surah_id'] = Variable<int>(startSurahId.value);
    }
    if (endSurahId.present) {
      map['end_surah_id'] = Variable<int>(endSurahId.value);
    }
    if (startAyahId.present) {
      map['start_ayah_id'] = Variable<int>(startAyahId.value);
    }
    if (endAyahId.present) {
      map['end_ayah_id'] = Variable<int>(endAyahId.value);
    }
    if (arabicInitial.present) {
      map['arabic_initial'] = Variable<String>(arabicInitial.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('HizbDatabaseTableCompanion(')
          ..write('hizbQuarter: $hizbQuarter, ')
          ..write('startSurahId: $startSurahId, ')
          ..write('endSurahId: $endSurahId, ')
          ..write('startAyahId: $startAyahId, ')
          ..write('endAyahId: $endAyahId, ')
          ..write('arabicInitial: $arabicInitial, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PageDatabaseTableTable extends PageDatabaseTable
    with TableInfo<$PageDatabaseTableTable, PageDatabaseTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PageDatabaseTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _startSurahNoMeta = const VerificationMeta(
    'startSurahNo',
  );
  @override
  late final GeneratedColumn<int> startSurahNo = GeneratedColumn<int>(
    'start_surah_no',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _endSurahNoMeta = const VerificationMeta(
    'endSurahNo',
  );
  @override
  late final GeneratedColumn<int> endSurahNo = GeneratedColumn<int>(
    'end_surah_no',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _startAyatNoMeta = const VerificationMeta(
    'startAyatNo',
  );
  @override
  late final GeneratedColumn<int> startAyatNo = GeneratedColumn<int>(
    'start_ayat_no',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _endAyatNoMeta = const VerificationMeta(
    'endAyatNo',
  );
  @override
  late final GeneratedColumn<int> endAyatNo = GeneratedColumn<int>(
    'end_ayat_no',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _arabicInitialMeta = const VerificationMeta(
    'arabicInitial',
  );
  @override
  late final GeneratedColumn<String> arabicInitial = GeneratedColumn<String>(
    'arabic_initial',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    startSurahNo,
    endSurahNo,
    startAyatNo,
    endAyatNo,
    arabicInitial,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'page';
  @override
  VerificationContext validateIntegrity(
    Insertable<PageDatabaseTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('start_surah_no')) {
      context.handle(
        _startSurahNoMeta,
        startSurahNo.isAcceptableOrUnknown(
          data['start_surah_no']!,
          _startSurahNoMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_startSurahNoMeta);
    }
    if (data.containsKey('end_surah_no')) {
      context.handle(
        _endSurahNoMeta,
        endSurahNo.isAcceptableOrUnknown(
          data['end_surah_no']!,
          _endSurahNoMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_endSurahNoMeta);
    }
    if (data.containsKey('start_ayat_no')) {
      context.handle(
        _startAyatNoMeta,
        startAyatNo.isAcceptableOrUnknown(
          data['start_ayat_no']!,
          _startAyatNoMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_startAyatNoMeta);
    }
    if (data.containsKey('end_ayat_no')) {
      context.handle(
        _endAyatNoMeta,
        endAyatNo.isAcceptableOrUnknown(data['end_ayat_no']!, _endAyatNoMeta),
      );
    } else if (isInserting) {
      context.missing(_endAyatNoMeta);
    }
    if (data.containsKey('arabic_initial')) {
      context.handle(
        _arabicInitialMeta,
        arabicInitial.isAcceptableOrUnknown(
          data['arabic_initial']!,
          _arabicInitialMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_arabicInitialMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PageDatabaseTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PageDatabaseTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      startSurahNo: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}start_surah_no'],
      )!,
      endSurahNo: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}end_surah_no'],
      )!,
      startAyatNo: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}start_ayat_no'],
      )!,
      endAyatNo: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}end_ayat_no'],
      )!,
      arabicInitial: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}arabic_initial'],
      )!,
    );
  }

  @override
  $PageDatabaseTableTable createAlias(String alias) {
    return $PageDatabaseTableTable(attachedDatabase, alias);
  }
}

class PageDatabaseTableData extends DataClass
    implements Insertable<PageDatabaseTableData> {
  final int id;
  final int startSurahNo;
  final int endSurahNo;
  final int startAyatNo;
  final int endAyatNo;
  final String arabicInitial;
  const PageDatabaseTableData({
    required this.id,
    required this.startSurahNo,
    required this.endSurahNo,
    required this.startAyatNo,
    required this.endAyatNo,
    required this.arabicInitial,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['start_surah_no'] = Variable<int>(startSurahNo);
    map['end_surah_no'] = Variable<int>(endSurahNo);
    map['start_ayat_no'] = Variable<int>(startAyatNo);
    map['end_ayat_no'] = Variable<int>(endAyatNo);
    map['arabic_initial'] = Variable<String>(arabicInitial);
    return map;
  }

  PageDatabaseTableCompanion toCompanion(bool nullToAbsent) {
    return PageDatabaseTableCompanion(
      id: Value(id),
      startSurahNo: Value(startSurahNo),
      endSurahNo: Value(endSurahNo),
      startAyatNo: Value(startAyatNo),
      endAyatNo: Value(endAyatNo),
      arabicInitial: Value(arabicInitial),
    );
  }

  factory PageDatabaseTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PageDatabaseTableData(
      id: serializer.fromJson<int>(json['id']),
      startSurahNo: serializer.fromJson<int>(json['startSurahNo']),
      endSurahNo: serializer.fromJson<int>(json['endSurahNo']),
      startAyatNo: serializer.fromJson<int>(json['startAyatNo']),
      endAyatNo: serializer.fromJson<int>(json['endAyatNo']),
      arabicInitial: serializer.fromJson<String>(json['arabicInitial']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'startSurahNo': serializer.toJson<int>(startSurahNo),
      'endSurahNo': serializer.toJson<int>(endSurahNo),
      'startAyatNo': serializer.toJson<int>(startAyatNo),
      'endAyatNo': serializer.toJson<int>(endAyatNo),
      'arabicInitial': serializer.toJson<String>(arabicInitial),
    };
  }

  PageDatabaseTableData copyWith({
    int? id,
    int? startSurahNo,
    int? endSurahNo,
    int? startAyatNo,
    int? endAyatNo,
    String? arabicInitial,
  }) => PageDatabaseTableData(
    id: id ?? this.id,
    startSurahNo: startSurahNo ?? this.startSurahNo,
    endSurahNo: endSurahNo ?? this.endSurahNo,
    startAyatNo: startAyatNo ?? this.startAyatNo,
    endAyatNo: endAyatNo ?? this.endAyatNo,
    arabicInitial: arabicInitial ?? this.arabicInitial,
  );
  PageDatabaseTableData copyWithCompanion(PageDatabaseTableCompanion data) {
    return PageDatabaseTableData(
      id: data.id.present ? data.id.value : this.id,
      startSurahNo: data.startSurahNo.present
          ? data.startSurahNo.value
          : this.startSurahNo,
      endSurahNo: data.endSurahNo.present
          ? data.endSurahNo.value
          : this.endSurahNo,
      startAyatNo: data.startAyatNo.present
          ? data.startAyatNo.value
          : this.startAyatNo,
      endAyatNo: data.endAyatNo.present ? data.endAyatNo.value : this.endAyatNo,
      arabicInitial: data.arabicInitial.present
          ? data.arabicInitial.value
          : this.arabicInitial,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PageDatabaseTableData(')
          ..write('id: $id, ')
          ..write('startSurahNo: $startSurahNo, ')
          ..write('endSurahNo: $endSurahNo, ')
          ..write('startAyatNo: $startAyatNo, ')
          ..write('endAyatNo: $endAyatNo, ')
          ..write('arabicInitial: $arabicInitial')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    startSurahNo,
    endSurahNo,
    startAyatNo,
    endAyatNo,
    arabicInitial,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PageDatabaseTableData &&
          other.id == this.id &&
          other.startSurahNo == this.startSurahNo &&
          other.endSurahNo == this.endSurahNo &&
          other.startAyatNo == this.startAyatNo &&
          other.endAyatNo == this.endAyatNo &&
          other.arabicInitial == this.arabicInitial);
}

class PageDatabaseTableCompanion
    extends UpdateCompanion<PageDatabaseTableData> {
  final Value<int> id;
  final Value<int> startSurahNo;
  final Value<int> endSurahNo;
  final Value<int> startAyatNo;
  final Value<int> endAyatNo;
  final Value<String> arabicInitial;
  const PageDatabaseTableCompanion({
    this.id = const Value.absent(),
    this.startSurahNo = const Value.absent(),
    this.endSurahNo = const Value.absent(),
    this.startAyatNo = const Value.absent(),
    this.endAyatNo = const Value.absent(),
    this.arabicInitial = const Value.absent(),
  });
  PageDatabaseTableCompanion.insert({
    this.id = const Value.absent(),
    required int startSurahNo,
    required int endSurahNo,
    required int startAyatNo,
    required int endAyatNo,
    required String arabicInitial,
  }) : startSurahNo = Value(startSurahNo),
       endSurahNo = Value(endSurahNo),
       startAyatNo = Value(startAyatNo),
       endAyatNo = Value(endAyatNo),
       arabicInitial = Value(arabicInitial);
  static Insertable<PageDatabaseTableData> custom({
    Expression<int>? id,
    Expression<int>? startSurahNo,
    Expression<int>? endSurahNo,
    Expression<int>? startAyatNo,
    Expression<int>? endAyatNo,
    Expression<String>? arabicInitial,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (startSurahNo != null) 'start_surah_no': startSurahNo,
      if (endSurahNo != null) 'end_surah_no': endSurahNo,
      if (startAyatNo != null) 'start_ayat_no': startAyatNo,
      if (endAyatNo != null) 'end_ayat_no': endAyatNo,
      if (arabicInitial != null) 'arabic_initial': arabicInitial,
    });
  }

  PageDatabaseTableCompanion copyWith({
    Value<int>? id,
    Value<int>? startSurahNo,
    Value<int>? endSurahNo,
    Value<int>? startAyatNo,
    Value<int>? endAyatNo,
    Value<String>? arabicInitial,
  }) {
    return PageDatabaseTableCompanion(
      id: id ?? this.id,
      startSurahNo: startSurahNo ?? this.startSurahNo,
      endSurahNo: endSurahNo ?? this.endSurahNo,
      startAyatNo: startAyatNo ?? this.startAyatNo,
      endAyatNo: endAyatNo ?? this.endAyatNo,
      arabicInitial: arabicInitial ?? this.arabicInitial,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (startSurahNo.present) {
      map['start_surah_no'] = Variable<int>(startSurahNo.value);
    }
    if (endSurahNo.present) {
      map['end_surah_no'] = Variable<int>(endSurahNo.value);
    }
    if (startAyatNo.present) {
      map['start_ayat_no'] = Variable<int>(startAyatNo.value);
    }
    if (endAyatNo.present) {
      map['end_ayat_no'] = Variable<int>(endAyatNo.value);
    }
    if (arabicInitial.present) {
      map['arabic_initial'] = Variable<String>(arabicInitial.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PageDatabaseTableCompanion(')
          ..write('id: $id, ')
          ..write('startSurahNo: $startSurahNo, ')
          ..write('endSurahNo: $endSurahNo, ')
          ..write('startAyatNo: $startAyatNo, ')
          ..write('endAyatNo: $endAyatNo, ')
          ..write('arabicInitial: $arabicInitial')
          ..write(')'))
        .toString();
  }
}

class $AyahDatabaseTableTable extends AyahDatabaseTable
    with TableInfo<$AyahDatabaseTableTable, AyahDatabaseTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AyahDatabaseTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _surahIdMeta = const VerificationMeta(
    'surahId',
  );
  @override
  late final GeneratedColumn<int> surahId = GeneratedColumn<int>(
    'surah_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _ayahIdMeta = const VerificationMeta('ayahId');
  @override
  late final GeneratedColumn<int> ayahId = GeneratedColumn<int>(
    'ayah_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _juzMeta = const VerificationMeta('juz');
  @override
  late final GeneratedColumn<int> juz = GeneratedColumn<int>(
    'juz',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _hijbMeta = const VerificationMeta('hijb');
  @override
  late final GeneratedColumn<String> hijb = GeneratedColumn<String>(
    'hijb',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _pageMeta = const VerificationMeta('page');
  @override
  late final GeneratedColumn<int> page = GeneratedColumn<int>(
    'page',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _cleanMeta = const VerificationMeta('clean');
  @override
  late final GeneratedColumn<String> clean = GeneratedColumn<String>(
    'clean',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _trEnMeta = const VerificationMeta('trEn');
  @override
  late final GeneratedColumn<String> trEn = GeneratedColumn<String>(
    'tr_en',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _trBnMeta = const VerificationMeta('trBn');
  @override
  late final GeneratedColumn<String> trBn = GeneratedColumn<String>(
    'tr_bn',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    surahId,
    ayahId,
    juz,
    hijb,
    page,
    clean,
    trEn,
    trBn,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'ayah_database_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<AyahDatabaseTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('surah_id')) {
      context.handle(
        _surahIdMeta,
        surahId.isAcceptableOrUnknown(data['surah_id']!, _surahIdMeta),
      );
    } else if (isInserting) {
      context.missing(_surahIdMeta);
    }
    if (data.containsKey('ayah_id')) {
      context.handle(
        _ayahIdMeta,
        ayahId.isAcceptableOrUnknown(data['ayah_id']!, _ayahIdMeta),
      );
    } else if (isInserting) {
      context.missing(_ayahIdMeta);
    }
    if (data.containsKey('juz')) {
      context.handle(
        _juzMeta,
        juz.isAcceptableOrUnknown(data['juz']!, _juzMeta),
      );
    } else if (isInserting) {
      context.missing(_juzMeta);
    }
    if (data.containsKey('hijb')) {
      context.handle(
        _hijbMeta,
        hijb.isAcceptableOrUnknown(data['hijb']!, _hijbMeta),
      );
    } else if (isInserting) {
      context.missing(_hijbMeta);
    }
    if (data.containsKey('page')) {
      context.handle(
        _pageMeta,
        page.isAcceptableOrUnknown(data['page']!, _pageMeta),
      );
    } else if (isInserting) {
      context.missing(_pageMeta);
    }
    if (data.containsKey('clean')) {
      context.handle(
        _cleanMeta,
        clean.isAcceptableOrUnknown(data['clean']!, _cleanMeta),
      );
    } else if (isInserting) {
      context.missing(_cleanMeta);
    }
    if (data.containsKey('tr_en')) {
      context.handle(
        _trEnMeta,
        trEn.isAcceptableOrUnknown(data['tr_en']!, _trEnMeta),
      );
    } else if (isInserting) {
      context.missing(_trEnMeta);
    }
    if (data.containsKey('tr_bn')) {
      context.handle(
        _trBnMeta,
        trBn.isAcceptableOrUnknown(data['tr_bn']!, _trBnMeta),
      );
    } else if (isInserting) {
      context.missing(_trBnMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {surahId, ayahId},
  ];
  @override
  AyahDatabaseTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AyahDatabaseTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      surahId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}surah_id'],
      )!,
      ayahId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}ayah_id'],
      )!,
      juz: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}juz'],
      )!,
      hijb: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}hijb'],
      )!,
      page: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}page'],
      )!,
      clean: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}clean'],
      )!,
      trEn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tr_en'],
      )!,
      trBn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tr_bn'],
      )!,
    );
  }

  @override
  $AyahDatabaseTableTable createAlias(String alias) {
    return $AyahDatabaseTableTable(attachedDatabase, alias);
  }
}

class AyahDatabaseTableData extends DataClass
    implements Insertable<AyahDatabaseTableData> {
  final int id;
  final int surahId;
  final int ayahId;
  final int juz;
  final String hijb;
  final int page;
  final String clean;
  final String trEn;
  final String trBn;
  const AyahDatabaseTableData({
    required this.id,
    required this.surahId,
    required this.ayahId,
    required this.juz,
    required this.hijb,
    required this.page,
    required this.clean,
    required this.trEn,
    required this.trBn,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['surah_id'] = Variable<int>(surahId);
    map['ayah_id'] = Variable<int>(ayahId);
    map['juz'] = Variable<int>(juz);
    map['hijb'] = Variable<String>(hijb);
    map['page'] = Variable<int>(page);
    map['clean'] = Variable<String>(clean);
    map['tr_en'] = Variable<String>(trEn);
    map['tr_bn'] = Variable<String>(trBn);
    return map;
  }

  AyahDatabaseTableCompanion toCompanion(bool nullToAbsent) {
    return AyahDatabaseTableCompanion(
      id: Value(id),
      surahId: Value(surahId),
      ayahId: Value(ayahId),
      juz: Value(juz),
      hijb: Value(hijb),
      page: Value(page),
      clean: Value(clean),
      trEn: Value(trEn),
      trBn: Value(trBn),
    );
  }

  factory AyahDatabaseTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AyahDatabaseTableData(
      id: serializer.fromJson<int>(json['id']),
      surahId: serializer.fromJson<int>(json['surahId']),
      ayahId: serializer.fromJson<int>(json['ayahId']),
      juz: serializer.fromJson<int>(json['juz']),
      hijb: serializer.fromJson<String>(json['hijb']),
      page: serializer.fromJson<int>(json['page']),
      clean: serializer.fromJson<String>(json['clean']),
      trEn: serializer.fromJson<String>(json['trEn']),
      trBn: serializer.fromJson<String>(json['trBn']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'surahId': serializer.toJson<int>(surahId),
      'ayahId': serializer.toJson<int>(ayahId),
      'juz': serializer.toJson<int>(juz),
      'hijb': serializer.toJson<String>(hijb),
      'page': serializer.toJson<int>(page),
      'clean': serializer.toJson<String>(clean),
      'trEn': serializer.toJson<String>(trEn),
      'trBn': serializer.toJson<String>(trBn),
    };
  }

  AyahDatabaseTableData copyWith({
    int? id,
    int? surahId,
    int? ayahId,
    int? juz,
    String? hijb,
    int? page,
    String? clean,
    String? trEn,
    String? trBn,
  }) => AyahDatabaseTableData(
    id: id ?? this.id,
    surahId: surahId ?? this.surahId,
    ayahId: ayahId ?? this.ayahId,
    juz: juz ?? this.juz,
    hijb: hijb ?? this.hijb,
    page: page ?? this.page,
    clean: clean ?? this.clean,
    trEn: trEn ?? this.trEn,
    trBn: trBn ?? this.trBn,
  );
  AyahDatabaseTableData copyWithCompanion(AyahDatabaseTableCompanion data) {
    return AyahDatabaseTableData(
      id: data.id.present ? data.id.value : this.id,
      surahId: data.surahId.present ? data.surahId.value : this.surahId,
      ayahId: data.ayahId.present ? data.ayahId.value : this.ayahId,
      juz: data.juz.present ? data.juz.value : this.juz,
      hijb: data.hijb.present ? data.hijb.value : this.hijb,
      page: data.page.present ? data.page.value : this.page,
      clean: data.clean.present ? data.clean.value : this.clean,
      trEn: data.trEn.present ? data.trEn.value : this.trEn,
      trBn: data.trBn.present ? data.trBn.value : this.trBn,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AyahDatabaseTableData(')
          ..write('id: $id, ')
          ..write('surahId: $surahId, ')
          ..write('ayahId: $ayahId, ')
          ..write('juz: $juz, ')
          ..write('hijb: $hijb, ')
          ..write('page: $page, ')
          ..write('clean: $clean, ')
          ..write('trEn: $trEn, ')
          ..write('trBn: $trBn')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, surahId, ayahId, juz, hijb, page, clean, trEn, trBn);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AyahDatabaseTableData &&
          other.id == this.id &&
          other.surahId == this.surahId &&
          other.ayahId == this.ayahId &&
          other.juz == this.juz &&
          other.hijb == this.hijb &&
          other.page == this.page &&
          other.clean == this.clean &&
          other.trEn == this.trEn &&
          other.trBn == this.trBn);
}

class AyahDatabaseTableCompanion
    extends UpdateCompanion<AyahDatabaseTableData> {
  final Value<int> id;
  final Value<int> surahId;
  final Value<int> ayahId;
  final Value<int> juz;
  final Value<String> hijb;
  final Value<int> page;
  final Value<String> clean;
  final Value<String> trEn;
  final Value<String> trBn;
  const AyahDatabaseTableCompanion({
    this.id = const Value.absent(),
    this.surahId = const Value.absent(),
    this.ayahId = const Value.absent(),
    this.juz = const Value.absent(),
    this.hijb = const Value.absent(),
    this.page = const Value.absent(),
    this.clean = const Value.absent(),
    this.trEn = const Value.absent(),
    this.trBn = const Value.absent(),
  });
  AyahDatabaseTableCompanion.insert({
    this.id = const Value.absent(),
    required int surahId,
    required int ayahId,
    required int juz,
    required String hijb,
    required int page,
    required String clean,
    required String trEn,
    required String trBn,
  }) : surahId = Value(surahId),
       ayahId = Value(ayahId),
       juz = Value(juz),
       hijb = Value(hijb),
       page = Value(page),
       clean = Value(clean),
       trEn = Value(trEn),
       trBn = Value(trBn);
  static Insertable<AyahDatabaseTableData> custom({
    Expression<int>? id,
    Expression<int>? surahId,
    Expression<int>? ayahId,
    Expression<int>? juz,
    Expression<String>? hijb,
    Expression<int>? page,
    Expression<String>? clean,
    Expression<String>? trEn,
    Expression<String>? trBn,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (surahId != null) 'surah_id': surahId,
      if (ayahId != null) 'ayah_id': ayahId,
      if (juz != null) 'juz': juz,
      if (hijb != null) 'hijb': hijb,
      if (page != null) 'page': page,
      if (clean != null) 'clean': clean,
      if (trEn != null) 'tr_en': trEn,
      if (trBn != null) 'tr_bn': trBn,
    });
  }

  AyahDatabaseTableCompanion copyWith({
    Value<int>? id,
    Value<int>? surahId,
    Value<int>? ayahId,
    Value<int>? juz,
    Value<String>? hijb,
    Value<int>? page,
    Value<String>? clean,
    Value<String>? trEn,
    Value<String>? trBn,
  }) {
    return AyahDatabaseTableCompanion(
      id: id ?? this.id,
      surahId: surahId ?? this.surahId,
      ayahId: ayahId ?? this.ayahId,
      juz: juz ?? this.juz,
      hijb: hijb ?? this.hijb,
      page: page ?? this.page,
      clean: clean ?? this.clean,
      trEn: trEn ?? this.trEn,
      trBn: trBn ?? this.trBn,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (surahId.present) {
      map['surah_id'] = Variable<int>(surahId.value);
    }
    if (ayahId.present) {
      map['ayah_id'] = Variable<int>(ayahId.value);
    }
    if (juz.present) {
      map['juz'] = Variable<int>(juz.value);
    }
    if (hijb.present) {
      map['hijb'] = Variable<String>(hijb.value);
    }
    if (page.present) {
      map['page'] = Variable<int>(page.value);
    }
    if (clean.present) {
      map['clean'] = Variable<String>(clean.value);
    }
    if (trEn.present) {
      map['tr_en'] = Variable<String>(trEn.value);
    }
    if (trBn.present) {
      map['tr_bn'] = Variable<String>(trBn.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AyahDatabaseTableCompanion(')
          ..write('id: $id, ')
          ..write('surahId: $surahId, ')
          ..write('ayahId: $ayahId, ')
          ..write('juz: $juz, ')
          ..write('hijb: $hijb, ')
          ..write('page: $page, ')
          ..write('clean: $clean, ')
          ..write('trEn: $trEn, ')
          ..write('trBn: $trBn')
          ..write(')'))
        .toString();
  }
}

class $WordByWordDatabaseTableTable extends WordByWordDatabaseTable
    with TableInfo<$WordByWordDatabaseTableTable, WordByWordDatabaseTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $WordByWordDatabaseTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _surahMeta = const VerificationMeta('surah');
  @override
  late final GeneratedColumn<int> surah = GeneratedColumn<int>(
    'surah',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _ayahMeta = const VerificationMeta('ayah');
  @override
  late final GeneratedColumn<int> ayah = GeneratedColumn<int>(
    'ayah',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _wordMeta = const VerificationMeta('word');
  @override
  late final GeneratedColumn<int> word = GeneratedColumn<int>(
    'word',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _pageMeta = const VerificationMeta('page');
  @override
  late final GeneratedColumn<int> page = GeneratedColumn<int>(
    'page',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _hijbMeta = const VerificationMeta('hijb');
  @override
  late final GeneratedColumn<String> hijb = GeneratedColumn<String>(
    'hijb',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _juzMeta = const VerificationMeta('juz');
  @override
  late final GeneratedColumn<int> juz = GeneratedColumn<int>(
    'juz',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _enMeta = const VerificationMeta('en');
  @override
  late final GeneratedColumn<String> en = GeneratedColumn<String>(
    'en',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _bnMeta = const VerificationMeta('bn');
  @override
  late final GeneratedColumn<String> bn = GeneratedColumn<String>(
    'bn',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _indopakAnnotationMeta = const VerificationMeta(
    'indopakAnnotation',
  );
  @override
  late final GeneratedColumn<String> indopakAnnotation =
      GeneratedColumn<String>(
        'indopak_annotation',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _uthmaniAnnotationMeta = const VerificationMeta(
    'uthmaniAnnotation',
  );
  @override
  late final GeneratedColumn<String> uthmaniAnnotation =
      GeneratedColumn<String>(
        'uthmani_annotation',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  @override
  List<GeneratedColumn> get $columns => [
    surah,
    ayah,
    word,
    page,
    hijb,
    juz,
    en,
    bn,
    indopakAnnotation,
    uthmaniAnnotation,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'word_by_word_database_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<WordByWordDatabaseTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('surah')) {
      context.handle(
        _surahMeta,
        surah.isAcceptableOrUnknown(data['surah']!, _surahMeta),
      );
    }
    if (data.containsKey('ayah')) {
      context.handle(
        _ayahMeta,
        ayah.isAcceptableOrUnknown(data['ayah']!, _ayahMeta),
      );
    }
    if (data.containsKey('word')) {
      context.handle(
        _wordMeta,
        word.isAcceptableOrUnknown(data['word']!, _wordMeta),
      );
    }
    if (data.containsKey('page')) {
      context.handle(
        _pageMeta,
        page.isAcceptableOrUnknown(data['page']!, _pageMeta),
      );
    }
    if (data.containsKey('hijb')) {
      context.handle(
        _hijbMeta,
        hijb.isAcceptableOrUnknown(data['hijb']!, _hijbMeta),
      );
    }
    if (data.containsKey('juz')) {
      context.handle(
        _juzMeta,
        juz.isAcceptableOrUnknown(data['juz']!, _juzMeta),
      );
    }
    if (data.containsKey('en')) {
      context.handle(_enMeta, en.isAcceptableOrUnknown(data['en']!, _enMeta));
    }
    if (data.containsKey('bn')) {
      context.handle(_bnMeta, bn.isAcceptableOrUnknown(data['bn']!, _bnMeta));
    }
    if (data.containsKey('indopak_annotation')) {
      context.handle(
        _indopakAnnotationMeta,
        indopakAnnotation.isAcceptableOrUnknown(
          data['indopak_annotation']!,
          _indopakAnnotationMeta,
        ),
      );
    }
    if (data.containsKey('uthmani_annotation')) {
      context.handle(
        _uthmaniAnnotationMeta,
        uthmaniAnnotation.isAcceptableOrUnknown(
          data['uthmani_annotation']!,
          _uthmaniAnnotationMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => const {};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {surah, ayah, word},
  ];
  @override
  WordByWordDatabaseTableData map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return WordByWordDatabaseTableData(
      surah: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}surah'],
      ),
      ayah: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}ayah'],
      ),
      word: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}word'],
      ),
      page: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}page'],
      ),
      hijb: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}hijb'],
      ),
      juz: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}juz'],
      ),
      en: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}en'],
      ),
      bn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}bn'],
      ),
      indopakAnnotation: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}indopak_annotation'],
      ),
      uthmaniAnnotation: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}uthmani_annotation'],
      ),
    );
  }

  @override
  $WordByWordDatabaseTableTable createAlias(String alias) {
    return $WordByWordDatabaseTableTable(attachedDatabase, alias);
  }
}

class WordByWordDatabaseTableData extends DataClass
    implements Insertable<WordByWordDatabaseTableData> {
  final int? surah;
  final int? ayah;
  final int? word;
  final int? page;
  final String? hijb;
  final int? juz;
  final String? en;
  final String? bn;
  final String? indopakAnnotation;
  final String? uthmaniAnnotation;
  const WordByWordDatabaseTableData({
    this.surah,
    this.ayah,
    this.word,
    this.page,
    this.hijb,
    this.juz,
    this.en,
    this.bn,
    this.indopakAnnotation,
    this.uthmaniAnnotation,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (!nullToAbsent || surah != null) {
      map['surah'] = Variable<int>(surah);
    }
    if (!nullToAbsent || ayah != null) {
      map['ayah'] = Variable<int>(ayah);
    }
    if (!nullToAbsent || word != null) {
      map['word'] = Variable<int>(word);
    }
    if (!nullToAbsent || page != null) {
      map['page'] = Variable<int>(page);
    }
    if (!nullToAbsent || hijb != null) {
      map['hijb'] = Variable<String>(hijb);
    }
    if (!nullToAbsent || juz != null) {
      map['juz'] = Variable<int>(juz);
    }
    if (!nullToAbsent || en != null) {
      map['en'] = Variable<String>(en);
    }
    if (!nullToAbsent || bn != null) {
      map['bn'] = Variable<String>(bn);
    }
    if (!nullToAbsent || indopakAnnotation != null) {
      map['indopak_annotation'] = Variable<String>(indopakAnnotation);
    }
    if (!nullToAbsent || uthmaniAnnotation != null) {
      map['uthmani_annotation'] = Variable<String>(uthmaniAnnotation);
    }
    return map;
  }

  WordByWordDatabaseTableCompanion toCompanion(bool nullToAbsent) {
    return WordByWordDatabaseTableCompanion(
      surah: surah == null && nullToAbsent
          ? const Value.absent()
          : Value(surah),
      ayah: ayah == null && nullToAbsent ? const Value.absent() : Value(ayah),
      word: word == null && nullToAbsent ? const Value.absent() : Value(word),
      page: page == null && nullToAbsent ? const Value.absent() : Value(page),
      hijb: hijb == null && nullToAbsent ? const Value.absent() : Value(hijb),
      juz: juz == null && nullToAbsent ? const Value.absent() : Value(juz),
      en: en == null && nullToAbsent ? const Value.absent() : Value(en),
      bn: bn == null && nullToAbsent ? const Value.absent() : Value(bn),
      indopakAnnotation: indopakAnnotation == null && nullToAbsent
          ? const Value.absent()
          : Value(indopakAnnotation),
      uthmaniAnnotation: uthmaniAnnotation == null && nullToAbsent
          ? const Value.absent()
          : Value(uthmaniAnnotation),
    );
  }

  factory WordByWordDatabaseTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return WordByWordDatabaseTableData(
      surah: serializer.fromJson<int?>(json['surah']),
      ayah: serializer.fromJson<int?>(json['ayah']),
      word: serializer.fromJson<int?>(json['word']),
      page: serializer.fromJson<int?>(json['page']),
      hijb: serializer.fromJson<String?>(json['hijb']),
      juz: serializer.fromJson<int?>(json['juz']),
      en: serializer.fromJson<String?>(json['en']),
      bn: serializer.fromJson<String?>(json['bn']),
      indopakAnnotation: serializer.fromJson<String?>(
        json['indopakAnnotation'],
      ),
      uthmaniAnnotation: serializer.fromJson<String?>(
        json['uthmaniAnnotation'],
      ),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'surah': serializer.toJson<int?>(surah),
      'ayah': serializer.toJson<int?>(ayah),
      'word': serializer.toJson<int?>(word),
      'page': serializer.toJson<int?>(page),
      'hijb': serializer.toJson<String?>(hijb),
      'juz': serializer.toJson<int?>(juz),
      'en': serializer.toJson<String?>(en),
      'bn': serializer.toJson<String?>(bn),
      'indopakAnnotation': serializer.toJson<String?>(indopakAnnotation),
      'uthmaniAnnotation': serializer.toJson<String?>(uthmaniAnnotation),
    };
  }

  WordByWordDatabaseTableData copyWith({
    Value<int?> surah = const Value.absent(),
    Value<int?> ayah = const Value.absent(),
    Value<int?> word = const Value.absent(),
    Value<int?> page = const Value.absent(),
    Value<String?> hijb = const Value.absent(),
    Value<int?> juz = const Value.absent(),
    Value<String?> en = const Value.absent(),
    Value<String?> bn = const Value.absent(),
    Value<String?> indopakAnnotation = const Value.absent(),
    Value<String?> uthmaniAnnotation = const Value.absent(),
  }) => WordByWordDatabaseTableData(
    surah: surah.present ? surah.value : this.surah,
    ayah: ayah.present ? ayah.value : this.ayah,
    word: word.present ? word.value : this.word,
    page: page.present ? page.value : this.page,
    hijb: hijb.present ? hijb.value : this.hijb,
    juz: juz.present ? juz.value : this.juz,
    en: en.present ? en.value : this.en,
    bn: bn.present ? bn.value : this.bn,
    indopakAnnotation: indopakAnnotation.present
        ? indopakAnnotation.value
        : this.indopakAnnotation,
    uthmaniAnnotation: uthmaniAnnotation.present
        ? uthmaniAnnotation.value
        : this.uthmaniAnnotation,
  );
  WordByWordDatabaseTableData copyWithCompanion(
    WordByWordDatabaseTableCompanion data,
  ) {
    return WordByWordDatabaseTableData(
      surah: data.surah.present ? data.surah.value : this.surah,
      ayah: data.ayah.present ? data.ayah.value : this.ayah,
      word: data.word.present ? data.word.value : this.word,
      page: data.page.present ? data.page.value : this.page,
      hijb: data.hijb.present ? data.hijb.value : this.hijb,
      juz: data.juz.present ? data.juz.value : this.juz,
      en: data.en.present ? data.en.value : this.en,
      bn: data.bn.present ? data.bn.value : this.bn,
      indopakAnnotation: data.indopakAnnotation.present
          ? data.indopakAnnotation.value
          : this.indopakAnnotation,
      uthmaniAnnotation: data.uthmaniAnnotation.present
          ? data.uthmaniAnnotation.value
          : this.uthmaniAnnotation,
    );
  }

  @override
  String toString() {
    return (StringBuffer('WordByWordDatabaseTableData(')
          ..write('surah: $surah, ')
          ..write('ayah: $ayah, ')
          ..write('word: $word, ')
          ..write('page: $page, ')
          ..write('hijb: $hijb, ')
          ..write('juz: $juz, ')
          ..write('en: $en, ')
          ..write('bn: $bn, ')
          ..write('indopakAnnotation: $indopakAnnotation, ')
          ..write('uthmaniAnnotation: $uthmaniAnnotation')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    surah,
    ayah,
    word,
    page,
    hijb,
    juz,
    en,
    bn,
    indopakAnnotation,
    uthmaniAnnotation,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is WordByWordDatabaseTableData &&
          other.surah == this.surah &&
          other.ayah == this.ayah &&
          other.word == this.word &&
          other.page == this.page &&
          other.hijb == this.hijb &&
          other.juz == this.juz &&
          other.en == this.en &&
          other.bn == this.bn &&
          other.indopakAnnotation == this.indopakAnnotation &&
          other.uthmaniAnnotation == this.uthmaniAnnotation);
}

class WordByWordDatabaseTableCompanion
    extends UpdateCompanion<WordByWordDatabaseTableData> {
  final Value<int?> surah;
  final Value<int?> ayah;
  final Value<int?> word;
  final Value<int?> page;
  final Value<String?> hijb;
  final Value<int?> juz;
  final Value<String?> en;
  final Value<String?> bn;
  final Value<String?> indopakAnnotation;
  final Value<String?> uthmaniAnnotation;
  final Value<int> rowid;
  const WordByWordDatabaseTableCompanion({
    this.surah = const Value.absent(),
    this.ayah = const Value.absent(),
    this.word = const Value.absent(),
    this.page = const Value.absent(),
    this.hijb = const Value.absent(),
    this.juz = const Value.absent(),
    this.en = const Value.absent(),
    this.bn = const Value.absent(),
    this.indopakAnnotation = const Value.absent(),
    this.uthmaniAnnotation = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  WordByWordDatabaseTableCompanion.insert({
    this.surah = const Value.absent(),
    this.ayah = const Value.absent(),
    this.word = const Value.absent(),
    this.page = const Value.absent(),
    this.hijb = const Value.absent(),
    this.juz = const Value.absent(),
    this.en = const Value.absent(),
    this.bn = const Value.absent(),
    this.indopakAnnotation = const Value.absent(),
    this.uthmaniAnnotation = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  static Insertable<WordByWordDatabaseTableData> custom({
    Expression<int>? surah,
    Expression<int>? ayah,
    Expression<int>? word,
    Expression<int>? page,
    Expression<String>? hijb,
    Expression<int>? juz,
    Expression<String>? en,
    Expression<String>? bn,
    Expression<String>? indopakAnnotation,
    Expression<String>? uthmaniAnnotation,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (surah != null) 'surah': surah,
      if (ayah != null) 'ayah': ayah,
      if (word != null) 'word': word,
      if (page != null) 'page': page,
      if (hijb != null) 'hijb': hijb,
      if (juz != null) 'juz': juz,
      if (en != null) 'en': en,
      if (bn != null) 'bn': bn,
      if (indopakAnnotation != null) 'indopak_annotation': indopakAnnotation,
      if (uthmaniAnnotation != null) 'uthmani_annotation': uthmaniAnnotation,
      if (rowid != null) 'rowid': rowid,
    });
  }

  WordByWordDatabaseTableCompanion copyWith({
    Value<int?>? surah,
    Value<int?>? ayah,
    Value<int?>? word,
    Value<int?>? page,
    Value<String?>? hijb,
    Value<int?>? juz,
    Value<String?>? en,
    Value<String?>? bn,
    Value<String?>? indopakAnnotation,
    Value<String?>? uthmaniAnnotation,
    Value<int>? rowid,
  }) {
    return WordByWordDatabaseTableCompanion(
      surah: surah ?? this.surah,
      ayah: ayah ?? this.ayah,
      word: word ?? this.word,
      page: page ?? this.page,
      hijb: hijb ?? this.hijb,
      juz: juz ?? this.juz,
      en: en ?? this.en,
      bn: bn ?? this.bn,
      indopakAnnotation: indopakAnnotation ?? this.indopakAnnotation,
      uthmaniAnnotation: uthmaniAnnotation ?? this.uthmaniAnnotation,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (surah.present) {
      map['surah'] = Variable<int>(surah.value);
    }
    if (ayah.present) {
      map['ayah'] = Variable<int>(ayah.value);
    }
    if (word.present) {
      map['word'] = Variable<int>(word.value);
    }
    if (page.present) {
      map['page'] = Variable<int>(page.value);
    }
    if (hijb.present) {
      map['hijb'] = Variable<String>(hijb.value);
    }
    if (juz.present) {
      map['juz'] = Variable<int>(juz.value);
    }
    if (en.present) {
      map['en'] = Variable<String>(en.value);
    }
    if (bn.present) {
      map['bn'] = Variable<String>(bn.value);
    }
    if (indopakAnnotation.present) {
      map['indopak_annotation'] = Variable<String>(indopakAnnotation.value);
    }
    if (uthmaniAnnotation.present) {
      map['uthmani_annotation'] = Variable<String>(uthmaniAnnotation.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('WordByWordDatabaseTableCompanion(')
          ..write('surah: $surah, ')
          ..write('ayah: $ayah, ')
          ..write('word: $word, ')
          ..write('page: $page, ')
          ..write('hijb: $hijb, ')
          ..write('juz: $juz, ')
          ..write('en: $en, ')
          ..write('bn: $bn, ')
          ..write('indopakAnnotation: $indopakAnnotation, ')
          ..write('uthmaniAnnotation: $uthmaniAnnotation, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$QuranDatabase extends GeneratedDatabase {
  _$QuranDatabase(QueryExecutor e) : super(e);
  $QuranDatabaseManager get managers => $QuranDatabaseManager(this);
  late final $SurahDatabaseTableTable surahDatabaseTable =
      $SurahDatabaseTableTable(this);
  late final $HizbDatabaseTableTable hizbDatabaseTable =
      $HizbDatabaseTableTable(this);
  late final $PageDatabaseTableTable pageDatabaseTable =
      $PageDatabaseTableTable(this);
  late final $AyahDatabaseTableTable ayahDatabaseTable =
      $AyahDatabaseTableTable(this);
  late final $WordByWordDatabaseTableTable wordByWordDatabaseTable =
      $WordByWordDatabaseTableTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    surahDatabaseTable,
    hizbDatabaseTable,
    pageDatabaseTable,
    ayahDatabaseTable,
    wordByWordDatabaseTable,
  ];
}

typedef $$SurahDatabaseTableTableCreateCompanionBuilder =
    SurahDatabaseTableCompanion Function({
      Value<int?> serial,
      Value<String?> name,
      Value<String?> nameEn,
      Value<String?> nameBn,
      Value<String?> meaning,
      Value<String?> meaningBn,
      Value<int?> totalAyah,
      Value<String?> type,
      Value<int> rowid,
    });
typedef $$SurahDatabaseTableTableUpdateCompanionBuilder =
    SurahDatabaseTableCompanion Function({
      Value<int?> serial,
      Value<String?> name,
      Value<String?> nameEn,
      Value<String?> nameBn,
      Value<String?> meaning,
      Value<String?> meaningBn,
      Value<int?> totalAyah,
      Value<String?> type,
      Value<int> rowid,
    });

class $$SurahDatabaseTableTableFilterComposer
    extends Composer<_$QuranDatabase, $SurahDatabaseTableTable> {
  $$SurahDatabaseTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get serial => $composableBuilder(
    column: $table.serial,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nameEn => $composableBuilder(
    column: $table.nameEn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nameBn => $composableBuilder(
    column: $table.nameBn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get meaning => $composableBuilder(
    column: $table.meaning,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get meaningBn => $composableBuilder(
    column: $table.meaningBn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get totalAyah => $composableBuilder(
    column: $table.totalAyah,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SurahDatabaseTableTableOrderingComposer
    extends Composer<_$QuranDatabase, $SurahDatabaseTableTable> {
  $$SurahDatabaseTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get serial => $composableBuilder(
    column: $table.serial,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nameEn => $composableBuilder(
    column: $table.nameEn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nameBn => $composableBuilder(
    column: $table.nameBn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get meaning => $composableBuilder(
    column: $table.meaning,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get meaningBn => $composableBuilder(
    column: $table.meaningBn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get totalAyah => $composableBuilder(
    column: $table.totalAyah,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SurahDatabaseTableTableAnnotationComposer
    extends Composer<_$QuranDatabase, $SurahDatabaseTableTable> {
  $$SurahDatabaseTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get serial =>
      $composableBuilder(column: $table.serial, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get nameEn =>
      $composableBuilder(column: $table.nameEn, builder: (column) => column);

  GeneratedColumn<String> get nameBn =>
      $composableBuilder(column: $table.nameBn, builder: (column) => column);

  GeneratedColumn<String> get meaning =>
      $composableBuilder(column: $table.meaning, builder: (column) => column);

  GeneratedColumn<String> get meaningBn =>
      $composableBuilder(column: $table.meaningBn, builder: (column) => column);

  GeneratedColumn<int> get totalAyah =>
      $composableBuilder(column: $table.totalAyah, builder: (column) => column);

  GeneratedColumn<String> get type =>
      $composableBuilder(column: $table.type, builder: (column) => column);
}

class $$SurahDatabaseTableTableTableManager
    extends
        RootTableManager<
          _$QuranDatabase,
          $SurahDatabaseTableTable,
          SurahDatabaseTableData,
          $$SurahDatabaseTableTableFilterComposer,
          $$SurahDatabaseTableTableOrderingComposer,
          $$SurahDatabaseTableTableAnnotationComposer,
          $$SurahDatabaseTableTableCreateCompanionBuilder,
          $$SurahDatabaseTableTableUpdateCompanionBuilder,
          (
            SurahDatabaseTableData,
            BaseReferences<
              _$QuranDatabase,
              $SurahDatabaseTableTable,
              SurahDatabaseTableData
            >,
          ),
          SurahDatabaseTableData,
          PrefetchHooks Function()
        > {
  $$SurahDatabaseTableTableTableManager(
    _$QuranDatabase db,
    $SurahDatabaseTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SurahDatabaseTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SurahDatabaseTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SurahDatabaseTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int?> serial = const Value.absent(),
                Value<String?> name = const Value.absent(),
                Value<String?> nameEn = const Value.absent(),
                Value<String?> nameBn = const Value.absent(),
                Value<String?> meaning = const Value.absent(),
                Value<String?> meaningBn = const Value.absent(),
                Value<int?> totalAyah = const Value.absent(),
                Value<String?> type = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SurahDatabaseTableCompanion(
                serial: serial,
                name: name,
                nameEn: nameEn,
                nameBn: nameBn,
                meaning: meaning,
                meaningBn: meaningBn,
                totalAyah: totalAyah,
                type: type,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                Value<int?> serial = const Value.absent(),
                Value<String?> name = const Value.absent(),
                Value<String?> nameEn = const Value.absent(),
                Value<String?> nameBn = const Value.absent(),
                Value<String?> meaning = const Value.absent(),
                Value<String?> meaningBn = const Value.absent(),
                Value<int?> totalAyah = const Value.absent(),
                Value<String?> type = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SurahDatabaseTableCompanion.insert(
                serial: serial,
                name: name,
                nameEn: nameEn,
                nameBn: nameBn,
                meaning: meaning,
                meaningBn: meaningBn,
                totalAyah: totalAyah,
                type: type,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SurahDatabaseTableTableProcessedTableManager =
    ProcessedTableManager<
      _$QuranDatabase,
      $SurahDatabaseTableTable,
      SurahDatabaseTableData,
      $$SurahDatabaseTableTableFilterComposer,
      $$SurahDatabaseTableTableOrderingComposer,
      $$SurahDatabaseTableTableAnnotationComposer,
      $$SurahDatabaseTableTableCreateCompanionBuilder,
      $$SurahDatabaseTableTableUpdateCompanionBuilder,
      (
        SurahDatabaseTableData,
        BaseReferences<
          _$QuranDatabase,
          $SurahDatabaseTableTable,
          SurahDatabaseTableData
        >,
      ),
      SurahDatabaseTableData,
      PrefetchHooks Function()
    >;
typedef $$HizbDatabaseTableTableCreateCompanionBuilder =
    HizbDatabaseTableCompanion Function({
      required String hizbQuarter,
      required int startSurahId,
      required int endSurahId,
      required int startAyahId,
      required int endAyahId,
      required String arabicInitial,
      Value<int> rowid,
    });
typedef $$HizbDatabaseTableTableUpdateCompanionBuilder =
    HizbDatabaseTableCompanion Function({
      Value<String> hizbQuarter,
      Value<int> startSurahId,
      Value<int> endSurahId,
      Value<int> startAyahId,
      Value<int> endAyahId,
      Value<String> arabicInitial,
      Value<int> rowid,
    });

class $$HizbDatabaseTableTableFilterComposer
    extends Composer<_$QuranDatabase, $HizbDatabaseTableTable> {
  $$HizbDatabaseTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get hizbQuarter => $composableBuilder(
    column: $table.hizbQuarter,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get startSurahId => $composableBuilder(
    column: $table.startSurahId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get endSurahId => $composableBuilder(
    column: $table.endSurahId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get startAyahId => $composableBuilder(
    column: $table.startAyahId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get endAyahId => $composableBuilder(
    column: $table.endAyahId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get arabicInitial => $composableBuilder(
    column: $table.arabicInitial,
    builder: (column) => ColumnFilters(column),
  );
}

class $$HizbDatabaseTableTableOrderingComposer
    extends Composer<_$QuranDatabase, $HizbDatabaseTableTable> {
  $$HizbDatabaseTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get hizbQuarter => $composableBuilder(
    column: $table.hizbQuarter,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get startSurahId => $composableBuilder(
    column: $table.startSurahId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get endSurahId => $composableBuilder(
    column: $table.endSurahId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get startAyahId => $composableBuilder(
    column: $table.startAyahId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get endAyahId => $composableBuilder(
    column: $table.endAyahId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get arabicInitial => $composableBuilder(
    column: $table.arabicInitial,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$HizbDatabaseTableTableAnnotationComposer
    extends Composer<_$QuranDatabase, $HizbDatabaseTableTable> {
  $$HizbDatabaseTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get hizbQuarter => $composableBuilder(
    column: $table.hizbQuarter,
    builder: (column) => column,
  );

  GeneratedColumn<int> get startSurahId => $composableBuilder(
    column: $table.startSurahId,
    builder: (column) => column,
  );

  GeneratedColumn<int> get endSurahId => $composableBuilder(
    column: $table.endSurahId,
    builder: (column) => column,
  );

  GeneratedColumn<int> get startAyahId => $composableBuilder(
    column: $table.startAyahId,
    builder: (column) => column,
  );

  GeneratedColumn<int> get endAyahId =>
      $composableBuilder(column: $table.endAyahId, builder: (column) => column);

  GeneratedColumn<String> get arabicInitial => $composableBuilder(
    column: $table.arabicInitial,
    builder: (column) => column,
  );
}

class $$HizbDatabaseTableTableTableManager
    extends
        RootTableManager<
          _$QuranDatabase,
          $HizbDatabaseTableTable,
          HizbDatabaseTableData,
          $$HizbDatabaseTableTableFilterComposer,
          $$HizbDatabaseTableTableOrderingComposer,
          $$HizbDatabaseTableTableAnnotationComposer,
          $$HizbDatabaseTableTableCreateCompanionBuilder,
          $$HizbDatabaseTableTableUpdateCompanionBuilder,
          (
            HizbDatabaseTableData,
            BaseReferences<
              _$QuranDatabase,
              $HizbDatabaseTableTable,
              HizbDatabaseTableData
            >,
          ),
          HizbDatabaseTableData,
          PrefetchHooks Function()
        > {
  $$HizbDatabaseTableTableTableManager(
    _$QuranDatabase db,
    $HizbDatabaseTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$HizbDatabaseTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$HizbDatabaseTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$HizbDatabaseTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> hizbQuarter = const Value.absent(),
                Value<int> startSurahId = const Value.absent(),
                Value<int> endSurahId = const Value.absent(),
                Value<int> startAyahId = const Value.absent(),
                Value<int> endAyahId = const Value.absent(),
                Value<String> arabicInitial = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => HizbDatabaseTableCompanion(
                hizbQuarter: hizbQuarter,
                startSurahId: startSurahId,
                endSurahId: endSurahId,
                startAyahId: startAyahId,
                endAyahId: endAyahId,
                arabicInitial: arabicInitial,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String hizbQuarter,
                required int startSurahId,
                required int endSurahId,
                required int startAyahId,
                required int endAyahId,
                required String arabicInitial,
                Value<int> rowid = const Value.absent(),
              }) => HizbDatabaseTableCompanion.insert(
                hizbQuarter: hizbQuarter,
                startSurahId: startSurahId,
                endSurahId: endSurahId,
                startAyahId: startAyahId,
                endAyahId: endAyahId,
                arabicInitial: arabicInitial,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$HizbDatabaseTableTableProcessedTableManager =
    ProcessedTableManager<
      _$QuranDatabase,
      $HizbDatabaseTableTable,
      HizbDatabaseTableData,
      $$HizbDatabaseTableTableFilterComposer,
      $$HizbDatabaseTableTableOrderingComposer,
      $$HizbDatabaseTableTableAnnotationComposer,
      $$HizbDatabaseTableTableCreateCompanionBuilder,
      $$HizbDatabaseTableTableUpdateCompanionBuilder,
      (
        HizbDatabaseTableData,
        BaseReferences<
          _$QuranDatabase,
          $HizbDatabaseTableTable,
          HizbDatabaseTableData
        >,
      ),
      HizbDatabaseTableData,
      PrefetchHooks Function()
    >;
typedef $$PageDatabaseTableTableCreateCompanionBuilder =
    PageDatabaseTableCompanion Function({
      Value<int> id,
      required int startSurahNo,
      required int endSurahNo,
      required int startAyatNo,
      required int endAyatNo,
      required String arabicInitial,
    });
typedef $$PageDatabaseTableTableUpdateCompanionBuilder =
    PageDatabaseTableCompanion Function({
      Value<int> id,
      Value<int> startSurahNo,
      Value<int> endSurahNo,
      Value<int> startAyatNo,
      Value<int> endAyatNo,
      Value<String> arabicInitial,
    });

class $$PageDatabaseTableTableFilterComposer
    extends Composer<_$QuranDatabase, $PageDatabaseTableTable> {
  $$PageDatabaseTableTableFilterComposer({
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

  ColumnFilters<int> get startSurahNo => $composableBuilder(
    column: $table.startSurahNo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get endSurahNo => $composableBuilder(
    column: $table.endSurahNo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get startAyatNo => $composableBuilder(
    column: $table.startAyatNo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get endAyatNo => $composableBuilder(
    column: $table.endAyatNo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get arabicInitial => $composableBuilder(
    column: $table.arabicInitial,
    builder: (column) => ColumnFilters(column),
  );
}

class $$PageDatabaseTableTableOrderingComposer
    extends Composer<_$QuranDatabase, $PageDatabaseTableTable> {
  $$PageDatabaseTableTableOrderingComposer({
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

  ColumnOrderings<int> get startSurahNo => $composableBuilder(
    column: $table.startSurahNo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get endSurahNo => $composableBuilder(
    column: $table.endSurahNo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get startAyatNo => $composableBuilder(
    column: $table.startAyatNo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get endAyatNo => $composableBuilder(
    column: $table.endAyatNo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get arabicInitial => $composableBuilder(
    column: $table.arabicInitial,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$PageDatabaseTableTableAnnotationComposer
    extends Composer<_$QuranDatabase, $PageDatabaseTableTable> {
  $$PageDatabaseTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get startSurahNo => $composableBuilder(
    column: $table.startSurahNo,
    builder: (column) => column,
  );

  GeneratedColumn<int> get endSurahNo => $composableBuilder(
    column: $table.endSurahNo,
    builder: (column) => column,
  );

  GeneratedColumn<int> get startAyatNo => $composableBuilder(
    column: $table.startAyatNo,
    builder: (column) => column,
  );

  GeneratedColumn<int> get endAyatNo =>
      $composableBuilder(column: $table.endAyatNo, builder: (column) => column);

  GeneratedColumn<String> get arabicInitial => $composableBuilder(
    column: $table.arabicInitial,
    builder: (column) => column,
  );
}

class $$PageDatabaseTableTableTableManager
    extends
        RootTableManager<
          _$QuranDatabase,
          $PageDatabaseTableTable,
          PageDatabaseTableData,
          $$PageDatabaseTableTableFilterComposer,
          $$PageDatabaseTableTableOrderingComposer,
          $$PageDatabaseTableTableAnnotationComposer,
          $$PageDatabaseTableTableCreateCompanionBuilder,
          $$PageDatabaseTableTableUpdateCompanionBuilder,
          (
            PageDatabaseTableData,
            BaseReferences<
              _$QuranDatabase,
              $PageDatabaseTableTable,
              PageDatabaseTableData
            >,
          ),
          PageDatabaseTableData,
          PrefetchHooks Function()
        > {
  $$PageDatabaseTableTableTableManager(
    _$QuranDatabase db,
    $PageDatabaseTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PageDatabaseTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PageDatabaseTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PageDatabaseTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> startSurahNo = const Value.absent(),
                Value<int> endSurahNo = const Value.absent(),
                Value<int> startAyatNo = const Value.absent(),
                Value<int> endAyatNo = const Value.absent(),
                Value<String> arabicInitial = const Value.absent(),
              }) => PageDatabaseTableCompanion(
                id: id,
                startSurahNo: startSurahNo,
                endSurahNo: endSurahNo,
                startAyatNo: startAyatNo,
                endAyatNo: endAyatNo,
                arabicInitial: arabicInitial,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int startSurahNo,
                required int endSurahNo,
                required int startAyatNo,
                required int endAyatNo,
                required String arabicInitial,
              }) => PageDatabaseTableCompanion.insert(
                id: id,
                startSurahNo: startSurahNo,
                endSurahNo: endSurahNo,
                startAyatNo: startAyatNo,
                endAyatNo: endAyatNo,
                arabicInitial: arabicInitial,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$PageDatabaseTableTableProcessedTableManager =
    ProcessedTableManager<
      _$QuranDatabase,
      $PageDatabaseTableTable,
      PageDatabaseTableData,
      $$PageDatabaseTableTableFilterComposer,
      $$PageDatabaseTableTableOrderingComposer,
      $$PageDatabaseTableTableAnnotationComposer,
      $$PageDatabaseTableTableCreateCompanionBuilder,
      $$PageDatabaseTableTableUpdateCompanionBuilder,
      (
        PageDatabaseTableData,
        BaseReferences<
          _$QuranDatabase,
          $PageDatabaseTableTable,
          PageDatabaseTableData
        >,
      ),
      PageDatabaseTableData,
      PrefetchHooks Function()
    >;
typedef $$AyahDatabaseTableTableCreateCompanionBuilder =
    AyahDatabaseTableCompanion Function({
      Value<int> id,
      required int surahId,
      required int ayahId,
      required int juz,
      required String hijb,
      required int page,
      required String clean,
      required String trEn,
      required String trBn,
    });
typedef $$AyahDatabaseTableTableUpdateCompanionBuilder =
    AyahDatabaseTableCompanion Function({
      Value<int> id,
      Value<int> surahId,
      Value<int> ayahId,
      Value<int> juz,
      Value<String> hijb,
      Value<int> page,
      Value<String> clean,
      Value<String> trEn,
      Value<String> trBn,
    });

class $$AyahDatabaseTableTableFilterComposer
    extends Composer<_$QuranDatabase, $AyahDatabaseTableTable> {
  $$AyahDatabaseTableTableFilterComposer({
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

  ColumnFilters<int> get surahId => $composableBuilder(
    column: $table.surahId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get ayahId => $composableBuilder(
    column: $table.ayahId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get juz => $composableBuilder(
    column: $table.juz,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get hijb => $composableBuilder(
    column: $table.hijb,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get page => $composableBuilder(
    column: $table.page,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get clean => $composableBuilder(
    column: $table.clean,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get trEn => $composableBuilder(
    column: $table.trEn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get trBn => $composableBuilder(
    column: $table.trBn,
    builder: (column) => ColumnFilters(column),
  );
}

class $$AyahDatabaseTableTableOrderingComposer
    extends Composer<_$QuranDatabase, $AyahDatabaseTableTable> {
  $$AyahDatabaseTableTableOrderingComposer({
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

  ColumnOrderings<int> get surahId => $composableBuilder(
    column: $table.surahId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get ayahId => $composableBuilder(
    column: $table.ayahId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get juz => $composableBuilder(
    column: $table.juz,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get hijb => $composableBuilder(
    column: $table.hijb,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get page => $composableBuilder(
    column: $table.page,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get clean => $composableBuilder(
    column: $table.clean,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get trEn => $composableBuilder(
    column: $table.trEn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get trBn => $composableBuilder(
    column: $table.trBn,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AyahDatabaseTableTableAnnotationComposer
    extends Composer<_$QuranDatabase, $AyahDatabaseTableTable> {
  $$AyahDatabaseTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get surahId =>
      $composableBuilder(column: $table.surahId, builder: (column) => column);

  GeneratedColumn<int> get ayahId =>
      $composableBuilder(column: $table.ayahId, builder: (column) => column);

  GeneratedColumn<int> get juz =>
      $composableBuilder(column: $table.juz, builder: (column) => column);

  GeneratedColumn<String> get hijb =>
      $composableBuilder(column: $table.hijb, builder: (column) => column);

  GeneratedColumn<int> get page =>
      $composableBuilder(column: $table.page, builder: (column) => column);

  GeneratedColumn<String> get clean =>
      $composableBuilder(column: $table.clean, builder: (column) => column);

  GeneratedColumn<String> get trEn =>
      $composableBuilder(column: $table.trEn, builder: (column) => column);

  GeneratedColumn<String> get trBn =>
      $composableBuilder(column: $table.trBn, builder: (column) => column);
}

class $$AyahDatabaseTableTableTableManager
    extends
        RootTableManager<
          _$QuranDatabase,
          $AyahDatabaseTableTable,
          AyahDatabaseTableData,
          $$AyahDatabaseTableTableFilterComposer,
          $$AyahDatabaseTableTableOrderingComposer,
          $$AyahDatabaseTableTableAnnotationComposer,
          $$AyahDatabaseTableTableCreateCompanionBuilder,
          $$AyahDatabaseTableTableUpdateCompanionBuilder,
          (
            AyahDatabaseTableData,
            BaseReferences<
              _$QuranDatabase,
              $AyahDatabaseTableTable,
              AyahDatabaseTableData
            >,
          ),
          AyahDatabaseTableData,
          PrefetchHooks Function()
        > {
  $$AyahDatabaseTableTableTableManager(
    _$QuranDatabase db,
    $AyahDatabaseTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AyahDatabaseTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AyahDatabaseTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AyahDatabaseTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> surahId = const Value.absent(),
                Value<int> ayahId = const Value.absent(),
                Value<int> juz = const Value.absent(),
                Value<String> hijb = const Value.absent(),
                Value<int> page = const Value.absent(),
                Value<String> clean = const Value.absent(),
                Value<String> trEn = const Value.absent(),
                Value<String> trBn = const Value.absent(),
              }) => AyahDatabaseTableCompanion(
                id: id,
                surahId: surahId,
                ayahId: ayahId,
                juz: juz,
                hijb: hijb,
                page: page,
                clean: clean,
                trEn: trEn,
                trBn: trBn,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int surahId,
                required int ayahId,
                required int juz,
                required String hijb,
                required int page,
                required String clean,
                required String trEn,
                required String trBn,
              }) => AyahDatabaseTableCompanion.insert(
                id: id,
                surahId: surahId,
                ayahId: ayahId,
                juz: juz,
                hijb: hijb,
                page: page,
                clean: clean,
                trEn: trEn,
                trBn: trBn,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AyahDatabaseTableTableProcessedTableManager =
    ProcessedTableManager<
      _$QuranDatabase,
      $AyahDatabaseTableTable,
      AyahDatabaseTableData,
      $$AyahDatabaseTableTableFilterComposer,
      $$AyahDatabaseTableTableOrderingComposer,
      $$AyahDatabaseTableTableAnnotationComposer,
      $$AyahDatabaseTableTableCreateCompanionBuilder,
      $$AyahDatabaseTableTableUpdateCompanionBuilder,
      (
        AyahDatabaseTableData,
        BaseReferences<
          _$QuranDatabase,
          $AyahDatabaseTableTable,
          AyahDatabaseTableData
        >,
      ),
      AyahDatabaseTableData,
      PrefetchHooks Function()
    >;
typedef $$WordByWordDatabaseTableTableCreateCompanionBuilder =
    WordByWordDatabaseTableCompanion Function({
      Value<int?> surah,
      Value<int?> ayah,
      Value<int?> word,
      Value<int?> page,
      Value<String?> hijb,
      Value<int?> juz,
      Value<String?> en,
      Value<String?> bn,
      Value<String?> indopakAnnotation,
      Value<String?> uthmaniAnnotation,
      Value<int> rowid,
    });
typedef $$WordByWordDatabaseTableTableUpdateCompanionBuilder =
    WordByWordDatabaseTableCompanion Function({
      Value<int?> surah,
      Value<int?> ayah,
      Value<int?> word,
      Value<int?> page,
      Value<String?> hijb,
      Value<int?> juz,
      Value<String?> en,
      Value<String?> bn,
      Value<String?> indopakAnnotation,
      Value<String?> uthmaniAnnotation,
      Value<int> rowid,
    });

class $$WordByWordDatabaseTableTableFilterComposer
    extends Composer<_$QuranDatabase, $WordByWordDatabaseTableTable> {
  $$WordByWordDatabaseTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get surah => $composableBuilder(
    column: $table.surah,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get ayah => $composableBuilder(
    column: $table.ayah,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get word => $composableBuilder(
    column: $table.word,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get page => $composableBuilder(
    column: $table.page,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get hijb => $composableBuilder(
    column: $table.hijb,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get juz => $composableBuilder(
    column: $table.juz,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get en => $composableBuilder(
    column: $table.en,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get bn => $composableBuilder(
    column: $table.bn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get indopakAnnotation => $composableBuilder(
    column: $table.indopakAnnotation,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get uthmaniAnnotation => $composableBuilder(
    column: $table.uthmaniAnnotation,
    builder: (column) => ColumnFilters(column),
  );
}

class $$WordByWordDatabaseTableTableOrderingComposer
    extends Composer<_$QuranDatabase, $WordByWordDatabaseTableTable> {
  $$WordByWordDatabaseTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get surah => $composableBuilder(
    column: $table.surah,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get ayah => $composableBuilder(
    column: $table.ayah,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get word => $composableBuilder(
    column: $table.word,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get page => $composableBuilder(
    column: $table.page,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get hijb => $composableBuilder(
    column: $table.hijb,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get juz => $composableBuilder(
    column: $table.juz,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get en => $composableBuilder(
    column: $table.en,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get bn => $composableBuilder(
    column: $table.bn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get indopakAnnotation => $composableBuilder(
    column: $table.indopakAnnotation,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get uthmaniAnnotation => $composableBuilder(
    column: $table.uthmaniAnnotation,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$WordByWordDatabaseTableTableAnnotationComposer
    extends Composer<_$QuranDatabase, $WordByWordDatabaseTableTable> {
  $$WordByWordDatabaseTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get surah =>
      $composableBuilder(column: $table.surah, builder: (column) => column);

  GeneratedColumn<int> get ayah =>
      $composableBuilder(column: $table.ayah, builder: (column) => column);

  GeneratedColumn<int> get word =>
      $composableBuilder(column: $table.word, builder: (column) => column);

  GeneratedColumn<int> get page =>
      $composableBuilder(column: $table.page, builder: (column) => column);

  GeneratedColumn<String> get hijb =>
      $composableBuilder(column: $table.hijb, builder: (column) => column);

  GeneratedColumn<int> get juz =>
      $composableBuilder(column: $table.juz, builder: (column) => column);

  GeneratedColumn<String> get en =>
      $composableBuilder(column: $table.en, builder: (column) => column);

  GeneratedColumn<String> get bn =>
      $composableBuilder(column: $table.bn, builder: (column) => column);

  GeneratedColumn<String> get indopakAnnotation => $composableBuilder(
    column: $table.indopakAnnotation,
    builder: (column) => column,
  );

  GeneratedColumn<String> get uthmaniAnnotation => $composableBuilder(
    column: $table.uthmaniAnnotation,
    builder: (column) => column,
  );
}

class $$WordByWordDatabaseTableTableTableManager
    extends
        RootTableManager<
          _$QuranDatabase,
          $WordByWordDatabaseTableTable,
          WordByWordDatabaseTableData,
          $$WordByWordDatabaseTableTableFilterComposer,
          $$WordByWordDatabaseTableTableOrderingComposer,
          $$WordByWordDatabaseTableTableAnnotationComposer,
          $$WordByWordDatabaseTableTableCreateCompanionBuilder,
          $$WordByWordDatabaseTableTableUpdateCompanionBuilder,
          (
            WordByWordDatabaseTableData,
            BaseReferences<
              _$QuranDatabase,
              $WordByWordDatabaseTableTable,
              WordByWordDatabaseTableData
            >,
          ),
          WordByWordDatabaseTableData,
          PrefetchHooks Function()
        > {
  $$WordByWordDatabaseTableTableTableManager(
    _$QuranDatabase db,
    $WordByWordDatabaseTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$WordByWordDatabaseTableTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$WordByWordDatabaseTableTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$WordByWordDatabaseTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int?> surah = const Value.absent(),
                Value<int?> ayah = const Value.absent(),
                Value<int?> word = const Value.absent(),
                Value<int?> page = const Value.absent(),
                Value<String?> hijb = const Value.absent(),
                Value<int?> juz = const Value.absent(),
                Value<String?> en = const Value.absent(),
                Value<String?> bn = const Value.absent(),
                Value<String?> indopakAnnotation = const Value.absent(),
                Value<String?> uthmaniAnnotation = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => WordByWordDatabaseTableCompanion(
                surah: surah,
                ayah: ayah,
                word: word,
                page: page,
                hijb: hijb,
                juz: juz,
                en: en,
                bn: bn,
                indopakAnnotation: indopakAnnotation,
                uthmaniAnnotation: uthmaniAnnotation,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                Value<int?> surah = const Value.absent(),
                Value<int?> ayah = const Value.absent(),
                Value<int?> word = const Value.absent(),
                Value<int?> page = const Value.absent(),
                Value<String?> hijb = const Value.absent(),
                Value<int?> juz = const Value.absent(),
                Value<String?> en = const Value.absent(),
                Value<String?> bn = const Value.absent(),
                Value<String?> indopakAnnotation = const Value.absent(),
                Value<String?> uthmaniAnnotation = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => WordByWordDatabaseTableCompanion.insert(
                surah: surah,
                ayah: ayah,
                word: word,
                page: page,
                hijb: hijb,
                juz: juz,
                en: en,
                bn: bn,
                indopakAnnotation: indopakAnnotation,
                uthmaniAnnotation: uthmaniAnnotation,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$WordByWordDatabaseTableTableProcessedTableManager =
    ProcessedTableManager<
      _$QuranDatabase,
      $WordByWordDatabaseTableTable,
      WordByWordDatabaseTableData,
      $$WordByWordDatabaseTableTableFilterComposer,
      $$WordByWordDatabaseTableTableOrderingComposer,
      $$WordByWordDatabaseTableTableAnnotationComposer,
      $$WordByWordDatabaseTableTableCreateCompanionBuilder,
      $$WordByWordDatabaseTableTableUpdateCompanionBuilder,
      (
        WordByWordDatabaseTableData,
        BaseReferences<
          _$QuranDatabase,
          $WordByWordDatabaseTableTable,
          WordByWordDatabaseTableData
        >,
      ),
      WordByWordDatabaseTableData,
      PrefetchHooks Function()
    >;

class $QuranDatabaseManager {
  final _$QuranDatabase _db;
  $QuranDatabaseManager(this._db);
  $$SurahDatabaseTableTableTableManager get surahDatabaseTable =>
      $$SurahDatabaseTableTableTableManager(_db, _db.surahDatabaseTable);
  $$HizbDatabaseTableTableTableManager get hizbDatabaseTable =>
      $$HizbDatabaseTableTableTableManager(_db, _db.hizbDatabaseTable);
  $$PageDatabaseTableTableTableManager get pageDatabaseTable =>
      $$PageDatabaseTableTableTableManager(_db, _db.pageDatabaseTable);
  $$AyahDatabaseTableTableTableManager get ayahDatabaseTable =>
      $$AyahDatabaseTableTableTableManager(_db, _db.ayahDatabaseTable);
  $$WordByWordDatabaseTableTableTableManager get wordByWordDatabaseTable =>
      $$WordByWordDatabaseTableTableTableManager(
        _db,
        _db.wordByWordDatabaseTable,
      );
}
