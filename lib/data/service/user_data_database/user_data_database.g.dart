// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_data_database.dart';

// ignore_for_file: type=lint
class $DuaBookmarkFoldersTable extends DuaBookmarkFolders
    with TableInfo<$DuaBookmarkFoldersTable, DuaBookmarkFolderData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DuaBookmarkFoldersTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _colorValueMeta = const VerificationMeta(
    'colorValue',
  );
  @override
  late final GeneratedColumn<int> colorValue = GeneratedColumn<int>(
    'color_value',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    colorValue,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'dua_bookmark_folders';
  @override
  VerificationContext validateIntegrity(
    Insertable<DuaBookmarkFolderData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('color_value')) {
      context.handle(
        _colorValueMeta,
        colorValue.isAcceptableOrUnknown(data['color_value']!, _colorValueMeta),
      );
    } else if (isInserting) {
      context.missing(_colorValueMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  DuaBookmarkFolderData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DuaBookmarkFolderData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      colorValue: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}color_value'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $DuaBookmarkFoldersTable createAlias(String alias) {
    return $DuaBookmarkFoldersTable(attachedDatabase, alias);
  }
}

class DuaBookmarkFolderData extends DataClass
    implements Insertable<DuaBookmarkFolderData> {
  final int id;
  final String name;
  final int colorValue;
  final DateTime createdAt;
  final DateTime updatedAt;
  const DuaBookmarkFolderData({
    required this.id,
    required this.name,
    required this.colorValue,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['color_value'] = Variable<int>(colorValue);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  DuaBookmarkFoldersCompanion toCompanion(bool nullToAbsent) {
    return DuaBookmarkFoldersCompanion(
      id: Value(id),
      name: Value(name),
      colorValue: Value(colorValue),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory DuaBookmarkFolderData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DuaBookmarkFolderData(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      colorValue: serializer.fromJson<int>(json['colorValue']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'colorValue': serializer.toJson<int>(colorValue),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  DuaBookmarkFolderData copyWith({
    int? id,
    String? name,
    int? colorValue,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => DuaBookmarkFolderData(
    id: id ?? this.id,
    name: name ?? this.name,
    colorValue: colorValue ?? this.colorValue,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  DuaBookmarkFolderData copyWithCompanion(DuaBookmarkFoldersCompanion data) {
    return DuaBookmarkFolderData(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      colorValue: data.colorValue.present
          ? data.colorValue.value
          : this.colorValue,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DuaBookmarkFolderData(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('colorValue: $colorValue, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name, colorValue, createdAt, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DuaBookmarkFolderData &&
          other.id == this.id &&
          other.name == this.name &&
          other.colorValue == this.colorValue &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class DuaBookmarkFoldersCompanion
    extends UpdateCompanion<DuaBookmarkFolderData> {
  final Value<int> id;
  final Value<String> name;
  final Value<int> colorValue;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  const DuaBookmarkFoldersCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.colorValue = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  DuaBookmarkFoldersCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    required int colorValue,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : name = Value(name),
       colorValue = Value(colorValue),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<DuaBookmarkFolderData> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<int>? colorValue,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (colorValue != null) 'color_value': colorValue,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  DuaBookmarkFoldersCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<int>? colorValue,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
  }) {
    return DuaBookmarkFoldersCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      colorValue: colorValue ?? this.colorValue,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (colorValue.present) {
      map['color_value'] = Variable<int>(colorValue.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DuaBookmarkFoldersCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('colorValue: $colorValue, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $DuaBookmarksTable extends DuaBookmarks
    with TableInfo<$DuaBookmarksTable, DuaBookmarkData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DuaBookmarksTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _duaIdMeta = const VerificationMeta('duaId');
  @override
  late final GeneratedColumn<int> duaId = GeneratedColumn<int>(
    'dua_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _folderIdMeta = const VerificationMeta(
    'folderId',
  );
  @override
  late final GeneratedColumn<int> folderId = GeneratedColumn<int>(
    'folder_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES dua_bookmark_folders (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, duaId, folderId, createdAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'dua_bookmarks';
  @override
  VerificationContext validateIntegrity(
    Insertable<DuaBookmarkData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('dua_id')) {
      context.handle(
        _duaIdMeta,
        duaId.isAcceptableOrUnknown(data['dua_id']!, _duaIdMeta),
      );
    } else if (isInserting) {
      context.missing(_duaIdMeta);
    }
    if (data.containsKey('folder_id')) {
      context.handle(
        _folderIdMeta,
        folderId.isAcceptableOrUnknown(data['folder_id']!, _folderIdMeta),
      );
    } else if (isInserting) {
      context.missing(_folderIdMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {duaId, folderId},
  ];
  @override
  DuaBookmarkData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DuaBookmarkData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      duaId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}dua_id'],
      )!,
      folderId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}folder_id'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $DuaBookmarksTable createAlias(String alias) {
    return $DuaBookmarksTable(attachedDatabase, alias);
  }
}

class DuaBookmarkData extends DataClass implements Insertable<DuaBookmarkData> {
  final int id;
  final int duaId;
  final int folderId;
  final DateTime createdAt;
  const DuaBookmarkData({
    required this.id,
    required this.duaId,
    required this.folderId,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['dua_id'] = Variable<int>(duaId);
    map['folder_id'] = Variable<int>(folderId);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  DuaBookmarksCompanion toCompanion(bool nullToAbsent) {
    return DuaBookmarksCompanion(
      id: Value(id),
      duaId: Value(duaId),
      folderId: Value(folderId),
      createdAt: Value(createdAt),
    );
  }

  factory DuaBookmarkData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DuaBookmarkData(
      id: serializer.fromJson<int>(json['id']),
      duaId: serializer.fromJson<int>(json['duaId']),
      folderId: serializer.fromJson<int>(json['folderId']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'duaId': serializer.toJson<int>(duaId),
      'folderId': serializer.toJson<int>(folderId),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  DuaBookmarkData copyWith({
    int? id,
    int? duaId,
    int? folderId,
    DateTime? createdAt,
  }) => DuaBookmarkData(
    id: id ?? this.id,
    duaId: duaId ?? this.duaId,
    folderId: folderId ?? this.folderId,
    createdAt: createdAt ?? this.createdAt,
  );
  DuaBookmarkData copyWithCompanion(DuaBookmarksCompanion data) {
    return DuaBookmarkData(
      id: data.id.present ? data.id.value : this.id,
      duaId: data.duaId.present ? data.duaId.value : this.duaId,
      folderId: data.folderId.present ? data.folderId.value : this.folderId,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DuaBookmarkData(')
          ..write('id: $id, ')
          ..write('duaId: $duaId, ')
          ..write('folderId: $folderId, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, duaId, folderId, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DuaBookmarkData &&
          other.id == this.id &&
          other.duaId == this.duaId &&
          other.folderId == this.folderId &&
          other.createdAt == this.createdAt);
}

class DuaBookmarksCompanion extends UpdateCompanion<DuaBookmarkData> {
  final Value<int> id;
  final Value<int> duaId;
  final Value<int> folderId;
  final Value<DateTime> createdAt;
  const DuaBookmarksCompanion({
    this.id = const Value.absent(),
    this.duaId = const Value.absent(),
    this.folderId = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  DuaBookmarksCompanion.insert({
    this.id = const Value.absent(),
    required int duaId,
    required int folderId,
    required DateTime createdAt,
  }) : duaId = Value(duaId),
       folderId = Value(folderId),
       createdAt = Value(createdAt);
  static Insertable<DuaBookmarkData> custom({
    Expression<int>? id,
    Expression<int>? duaId,
    Expression<int>? folderId,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (duaId != null) 'dua_id': duaId,
      if (folderId != null) 'folder_id': folderId,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  DuaBookmarksCompanion copyWith({
    Value<int>? id,
    Value<int>? duaId,
    Value<int>? folderId,
    Value<DateTime>? createdAt,
  }) {
    return DuaBookmarksCompanion(
      id: id ?? this.id,
      duaId: duaId ?? this.duaId,
      folderId: folderId ?? this.folderId,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (duaId.present) {
      map['dua_id'] = Variable<int>(duaId.value);
    }
    if (folderId.present) {
      map['folder_id'] = Variable<int>(folderId.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DuaBookmarksCompanion(')
          ..write('id: $id, ')
          ..write('duaId: $duaId, ')
          ..write('folderId: $folderId, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $DuaPinFoldersTable extends DuaPinFolders
    with TableInfo<$DuaPinFoldersTable, DuaPinFolderData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DuaPinFoldersTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _colorValueMeta = const VerificationMeta(
    'colorValue',
  );
  @override
  late final GeneratedColumn<int> colorValue = GeneratedColumn<int>(
    'color_value',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    colorValue,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'dua_pin_folders';
  @override
  VerificationContext validateIntegrity(
    Insertable<DuaPinFolderData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('color_value')) {
      context.handle(
        _colorValueMeta,
        colorValue.isAcceptableOrUnknown(data['color_value']!, _colorValueMeta),
      );
    } else if (isInserting) {
      context.missing(_colorValueMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  DuaPinFolderData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DuaPinFolderData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      colorValue: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}color_value'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $DuaPinFoldersTable createAlias(String alias) {
    return $DuaPinFoldersTable(attachedDatabase, alias);
  }
}

class DuaPinFolderData extends DataClass
    implements Insertable<DuaPinFolderData> {
  final int id;
  final String name;
  final int colorValue;
  final DateTime createdAt;
  final DateTime updatedAt;
  const DuaPinFolderData({
    required this.id,
    required this.name,
    required this.colorValue,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['color_value'] = Variable<int>(colorValue);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  DuaPinFoldersCompanion toCompanion(bool nullToAbsent) {
    return DuaPinFoldersCompanion(
      id: Value(id),
      name: Value(name),
      colorValue: Value(colorValue),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory DuaPinFolderData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DuaPinFolderData(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      colorValue: serializer.fromJson<int>(json['colorValue']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'colorValue': serializer.toJson<int>(colorValue),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  DuaPinFolderData copyWith({
    int? id,
    String? name,
    int? colorValue,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => DuaPinFolderData(
    id: id ?? this.id,
    name: name ?? this.name,
    colorValue: colorValue ?? this.colorValue,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  DuaPinFolderData copyWithCompanion(DuaPinFoldersCompanion data) {
    return DuaPinFolderData(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      colorValue: data.colorValue.present
          ? data.colorValue.value
          : this.colorValue,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DuaPinFolderData(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('colorValue: $colorValue, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name, colorValue, createdAt, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DuaPinFolderData &&
          other.id == this.id &&
          other.name == this.name &&
          other.colorValue == this.colorValue &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class DuaPinFoldersCompanion extends UpdateCompanion<DuaPinFolderData> {
  final Value<int> id;
  final Value<String> name;
  final Value<int> colorValue;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  const DuaPinFoldersCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.colorValue = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  DuaPinFoldersCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    required int colorValue,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : name = Value(name),
       colorValue = Value(colorValue),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<DuaPinFolderData> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<int>? colorValue,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (colorValue != null) 'color_value': colorValue,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  DuaPinFoldersCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<int>? colorValue,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
  }) {
    return DuaPinFoldersCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      colorValue: colorValue ?? this.colorValue,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (colorValue.present) {
      map['color_value'] = Variable<int>(colorValue.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DuaPinFoldersCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('colorValue: $colorValue, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $DuaPinsTable extends DuaPins with TableInfo<$DuaPinsTable, DuaPinData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DuaPinsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _duaIdMeta = const VerificationMeta('duaId');
  @override
  late final GeneratedColumn<int> duaId = GeneratedColumn<int>(
    'dua_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _folderIdMeta = const VerificationMeta(
    'folderId',
  );
  @override
  late final GeneratedColumn<int> folderId = GeneratedColumn<int>(
    'folder_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES dua_pin_folders (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, duaId, folderId, createdAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'dua_pins';
  @override
  VerificationContext validateIntegrity(
    Insertable<DuaPinData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('dua_id')) {
      context.handle(
        _duaIdMeta,
        duaId.isAcceptableOrUnknown(data['dua_id']!, _duaIdMeta),
      );
    } else if (isInserting) {
      context.missing(_duaIdMeta);
    }
    if (data.containsKey('folder_id')) {
      context.handle(
        _folderIdMeta,
        folderId.isAcceptableOrUnknown(data['folder_id']!, _folderIdMeta),
      );
    } else if (isInserting) {
      context.missing(_folderIdMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {duaId, folderId},
  ];
  @override
  DuaPinData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DuaPinData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      duaId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}dua_id'],
      )!,
      folderId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}folder_id'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $DuaPinsTable createAlias(String alias) {
    return $DuaPinsTable(attachedDatabase, alias);
  }
}

class DuaPinData extends DataClass implements Insertable<DuaPinData> {
  final int id;
  final int duaId;
  final int folderId;
  final DateTime createdAt;
  const DuaPinData({
    required this.id,
    required this.duaId,
    required this.folderId,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['dua_id'] = Variable<int>(duaId);
    map['folder_id'] = Variable<int>(folderId);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  DuaPinsCompanion toCompanion(bool nullToAbsent) {
    return DuaPinsCompanion(
      id: Value(id),
      duaId: Value(duaId),
      folderId: Value(folderId),
      createdAt: Value(createdAt),
    );
  }

  factory DuaPinData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DuaPinData(
      id: serializer.fromJson<int>(json['id']),
      duaId: serializer.fromJson<int>(json['duaId']),
      folderId: serializer.fromJson<int>(json['folderId']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'duaId': serializer.toJson<int>(duaId),
      'folderId': serializer.toJson<int>(folderId),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  DuaPinData copyWith({
    int? id,
    int? duaId,
    int? folderId,
    DateTime? createdAt,
  }) => DuaPinData(
    id: id ?? this.id,
    duaId: duaId ?? this.duaId,
    folderId: folderId ?? this.folderId,
    createdAt: createdAt ?? this.createdAt,
  );
  DuaPinData copyWithCompanion(DuaPinsCompanion data) {
    return DuaPinData(
      id: data.id.present ? data.id.value : this.id,
      duaId: data.duaId.present ? data.duaId.value : this.duaId,
      folderId: data.folderId.present ? data.folderId.value : this.folderId,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DuaPinData(')
          ..write('id: $id, ')
          ..write('duaId: $duaId, ')
          ..write('folderId: $folderId, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, duaId, folderId, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DuaPinData &&
          other.id == this.id &&
          other.duaId == this.duaId &&
          other.folderId == this.folderId &&
          other.createdAt == this.createdAt);
}

class DuaPinsCompanion extends UpdateCompanion<DuaPinData> {
  final Value<int> id;
  final Value<int> duaId;
  final Value<int> folderId;
  final Value<DateTime> createdAt;
  const DuaPinsCompanion({
    this.id = const Value.absent(),
    this.duaId = const Value.absent(),
    this.folderId = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  DuaPinsCompanion.insert({
    this.id = const Value.absent(),
    required int duaId,
    required int folderId,
    required DateTime createdAt,
  }) : duaId = Value(duaId),
       folderId = Value(folderId),
       createdAt = Value(createdAt);
  static Insertable<DuaPinData> custom({
    Expression<int>? id,
    Expression<int>? duaId,
    Expression<int>? folderId,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (duaId != null) 'dua_id': duaId,
      if (folderId != null) 'folder_id': folderId,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  DuaPinsCompanion copyWith({
    Value<int>? id,
    Value<int>? duaId,
    Value<int>? folderId,
    Value<DateTime>? createdAt,
  }) {
    return DuaPinsCompanion(
      id: id ?? this.id,
      duaId: duaId ?? this.duaId,
      folderId: folderId ?? this.folderId,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (duaId.present) {
      map['dua_id'] = Variable<int>(duaId.value);
    }
    if (folderId.present) {
      map['folder_id'] = Variable<int>(folderId.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DuaPinsCompanion(')
          ..write('id: $id, ')
          ..write('duaId: $duaId, ')
          ..write('folderId: $folderId, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $HadithBookmarkFoldersTable extends HadithBookmarkFolders
    with TableInfo<$HadithBookmarkFoldersTable, HadithBookmarkFolderData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $HadithBookmarkFoldersTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _colorValueMeta = const VerificationMeta(
    'colorValue',
  );
  @override
  late final GeneratedColumn<int> colorValue = GeneratedColumn<int>(
    'color_value',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    colorValue,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'hadith_bookmark_folders';
  @override
  VerificationContext validateIntegrity(
    Insertable<HadithBookmarkFolderData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('color_value')) {
      context.handle(
        _colorValueMeta,
        colorValue.isAcceptableOrUnknown(data['color_value']!, _colorValueMeta),
      );
    } else if (isInserting) {
      context.missing(_colorValueMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  HadithBookmarkFolderData map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return HadithBookmarkFolderData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      colorValue: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}color_value'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $HadithBookmarkFoldersTable createAlias(String alias) {
    return $HadithBookmarkFoldersTable(attachedDatabase, alias);
  }
}

class HadithBookmarkFolderData extends DataClass
    implements Insertable<HadithBookmarkFolderData> {
  final int id;
  final String name;
  final int colorValue;
  final DateTime createdAt;
  final DateTime updatedAt;
  const HadithBookmarkFolderData({
    required this.id,
    required this.name,
    required this.colorValue,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['color_value'] = Variable<int>(colorValue);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  HadithBookmarkFoldersCompanion toCompanion(bool nullToAbsent) {
    return HadithBookmarkFoldersCompanion(
      id: Value(id),
      name: Value(name),
      colorValue: Value(colorValue),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory HadithBookmarkFolderData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return HadithBookmarkFolderData(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      colorValue: serializer.fromJson<int>(json['colorValue']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'colorValue': serializer.toJson<int>(colorValue),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  HadithBookmarkFolderData copyWith({
    int? id,
    String? name,
    int? colorValue,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => HadithBookmarkFolderData(
    id: id ?? this.id,
    name: name ?? this.name,
    colorValue: colorValue ?? this.colorValue,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  HadithBookmarkFolderData copyWithCompanion(
    HadithBookmarkFoldersCompanion data,
  ) {
    return HadithBookmarkFolderData(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      colorValue: data.colorValue.present
          ? data.colorValue.value
          : this.colorValue,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('HadithBookmarkFolderData(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('colorValue: $colorValue, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name, colorValue, createdAt, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is HadithBookmarkFolderData &&
          other.id == this.id &&
          other.name == this.name &&
          other.colorValue == this.colorValue &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class HadithBookmarkFoldersCompanion
    extends UpdateCompanion<HadithBookmarkFolderData> {
  final Value<int> id;
  final Value<String> name;
  final Value<int> colorValue;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  const HadithBookmarkFoldersCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.colorValue = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  HadithBookmarkFoldersCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    required int colorValue,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : name = Value(name),
       colorValue = Value(colorValue),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<HadithBookmarkFolderData> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<int>? colorValue,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (colorValue != null) 'color_value': colorValue,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  HadithBookmarkFoldersCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<int>? colorValue,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
  }) {
    return HadithBookmarkFoldersCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      colorValue: colorValue ?? this.colorValue,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (colorValue.present) {
      map['color_value'] = Variable<int>(colorValue.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('HadithBookmarkFoldersCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('colorValue: $colorValue, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $HadithBookmarksTable extends HadithBookmarks
    with TableInfo<$HadithBookmarksTable, HadithBookmarkData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $HadithBookmarksTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _hadithIdMeta = const VerificationMeta(
    'hadithId',
  );
  @override
  late final GeneratedColumn<int> hadithId = GeneratedColumn<int>(
    'hadith_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _bookNameMeta = const VerificationMeta(
    'bookName',
  );
  @override
  late final GeneratedColumn<String> bookName = GeneratedColumn<String>(
    'book_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _chapterIdMeta = const VerificationMeta(
    'chapterId',
  );
  @override
  late final GeneratedColumn<int> chapterId = GeneratedColumn<int>(
    'chapter_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _folderIdMeta = const VerificationMeta(
    'folderId',
  );
  @override
  late final GeneratedColumn<int> folderId = GeneratedColumn<int>(
    'folder_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES hadith_bookmark_folders (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    hadithId,
    bookName,
    chapterId,
    folderId,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'hadith_bookmarks';
  @override
  VerificationContext validateIntegrity(
    Insertable<HadithBookmarkData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('hadith_id')) {
      context.handle(
        _hadithIdMeta,
        hadithId.isAcceptableOrUnknown(data['hadith_id']!, _hadithIdMeta),
      );
    } else if (isInserting) {
      context.missing(_hadithIdMeta);
    }
    if (data.containsKey('book_name')) {
      context.handle(
        _bookNameMeta,
        bookName.isAcceptableOrUnknown(data['book_name']!, _bookNameMeta),
      );
    } else if (isInserting) {
      context.missing(_bookNameMeta);
    }
    if (data.containsKey('chapter_id')) {
      context.handle(
        _chapterIdMeta,
        chapterId.isAcceptableOrUnknown(data['chapter_id']!, _chapterIdMeta),
      );
    } else if (isInserting) {
      context.missing(_chapterIdMeta);
    }
    if (data.containsKey('folder_id')) {
      context.handle(
        _folderIdMeta,
        folderId.isAcceptableOrUnknown(data['folder_id']!, _folderIdMeta),
      );
    } else if (isInserting) {
      context.missing(_folderIdMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {hadithId, bookName, chapterId, folderId},
  ];
  @override
  HadithBookmarkData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return HadithBookmarkData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      hadithId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}hadith_id'],
      )!,
      bookName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}book_name'],
      )!,
      chapterId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}chapter_id'],
      )!,
      folderId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}folder_id'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $HadithBookmarksTable createAlias(String alias) {
    return $HadithBookmarksTable(attachedDatabase, alias);
  }
}

class HadithBookmarkData extends DataClass
    implements Insertable<HadithBookmarkData> {
  final int id;
  final int hadithId;
  final String bookName;
  final int chapterId;
  final int folderId;
  final DateTime createdAt;
  const HadithBookmarkData({
    required this.id,
    required this.hadithId,
    required this.bookName,
    required this.chapterId,
    required this.folderId,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['hadith_id'] = Variable<int>(hadithId);
    map['book_name'] = Variable<String>(bookName);
    map['chapter_id'] = Variable<int>(chapterId);
    map['folder_id'] = Variable<int>(folderId);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  HadithBookmarksCompanion toCompanion(bool nullToAbsent) {
    return HadithBookmarksCompanion(
      id: Value(id),
      hadithId: Value(hadithId),
      bookName: Value(bookName),
      chapterId: Value(chapterId),
      folderId: Value(folderId),
      createdAt: Value(createdAt),
    );
  }

  factory HadithBookmarkData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return HadithBookmarkData(
      id: serializer.fromJson<int>(json['id']),
      hadithId: serializer.fromJson<int>(json['hadithId']),
      bookName: serializer.fromJson<String>(json['bookName']),
      chapterId: serializer.fromJson<int>(json['chapterId']),
      folderId: serializer.fromJson<int>(json['folderId']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'hadithId': serializer.toJson<int>(hadithId),
      'bookName': serializer.toJson<String>(bookName),
      'chapterId': serializer.toJson<int>(chapterId),
      'folderId': serializer.toJson<int>(folderId),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  HadithBookmarkData copyWith({
    int? id,
    int? hadithId,
    String? bookName,
    int? chapterId,
    int? folderId,
    DateTime? createdAt,
  }) => HadithBookmarkData(
    id: id ?? this.id,
    hadithId: hadithId ?? this.hadithId,
    bookName: bookName ?? this.bookName,
    chapterId: chapterId ?? this.chapterId,
    folderId: folderId ?? this.folderId,
    createdAt: createdAt ?? this.createdAt,
  );
  HadithBookmarkData copyWithCompanion(HadithBookmarksCompanion data) {
    return HadithBookmarkData(
      id: data.id.present ? data.id.value : this.id,
      hadithId: data.hadithId.present ? data.hadithId.value : this.hadithId,
      bookName: data.bookName.present ? data.bookName.value : this.bookName,
      chapterId: data.chapterId.present ? data.chapterId.value : this.chapterId,
      folderId: data.folderId.present ? data.folderId.value : this.folderId,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('HadithBookmarkData(')
          ..write('id: $id, ')
          ..write('hadithId: $hadithId, ')
          ..write('bookName: $bookName, ')
          ..write('chapterId: $chapterId, ')
          ..write('folderId: $folderId, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, hadithId, bookName, chapterId, folderId, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is HadithBookmarkData &&
          other.id == this.id &&
          other.hadithId == this.hadithId &&
          other.bookName == this.bookName &&
          other.chapterId == this.chapterId &&
          other.folderId == this.folderId &&
          other.createdAt == this.createdAt);
}

class HadithBookmarksCompanion extends UpdateCompanion<HadithBookmarkData> {
  final Value<int> id;
  final Value<int> hadithId;
  final Value<String> bookName;
  final Value<int> chapterId;
  final Value<int> folderId;
  final Value<DateTime> createdAt;
  const HadithBookmarksCompanion({
    this.id = const Value.absent(),
    this.hadithId = const Value.absent(),
    this.bookName = const Value.absent(),
    this.chapterId = const Value.absent(),
    this.folderId = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  HadithBookmarksCompanion.insert({
    this.id = const Value.absent(),
    required int hadithId,
    required String bookName,
    required int chapterId,
    required int folderId,
    required DateTime createdAt,
  }) : hadithId = Value(hadithId),
       bookName = Value(bookName),
       chapterId = Value(chapterId),
       folderId = Value(folderId),
       createdAt = Value(createdAt);
  static Insertable<HadithBookmarkData> custom({
    Expression<int>? id,
    Expression<int>? hadithId,
    Expression<String>? bookName,
    Expression<int>? chapterId,
    Expression<int>? folderId,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (hadithId != null) 'hadith_id': hadithId,
      if (bookName != null) 'book_name': bookName,
      if (chapterId != null) 'chapter_id': chapterId,
      if (folderId != null) 'folder_id': folderId,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  HadithBookmarksCompanion copyWith({
    Value<int>? id,
    Value<int>? hadithId,
    Value<String>? bookName,
    Value<int>? chapterId,
    Value<int>? folderId,
    Value<DateTime>? createdAt,
  }) {
    return HadithBookmarksCompanion(
      id: id ?? this.id,
      hadithId: hadithId ?? this.hadithId,
      bookName: bookName ?? this.bookName,
      chapterId: chapterId ?? this.chapterId,
      folderId: folderId ?? this.folderId,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (hadithId.present) {
      map['hadith_id'] = Variable<int>(hadithId.value);
    }
    if (bookName.present) {
      map['book_name'] = Variable<String>(bookName.value);
    }
    if (chapterId.present) {
      map['chapter_id'] = Variable<int>(chapterId.value);
    }
    if (folderId.present) {
      map['folder_id'] = Variable<int>(folderId.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('HadithBookmarksCompanion(')
          ..write('id: $id, ')
          ..write('hadithId: $hadithId, ')
          ..write('bookName: $bookName, ')
          ..write('chapterId: $chapterId, ')
          ..write('folderId: $folderId, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $HadithPinFoldersTable extends HadithPinFolders
    with TableInfo<$HadithPinFoldersTable, HadithPinFolderData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $HadithPinFoldersTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _colorValueMeta = const VerificationMeta(
    'colorValue',
  );
  @override
  late final GeneratedColumn<int> colorValue = GeneratedColumn<int>(
    'color_value',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    colorValue,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'hadith_pin_folders';
  @override
  VerificationContext validateIntegrity(
    Insertable<HadithPinFolderData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('color_value')) {
      context.handle(
        _colorValueMeta,
        colorValue.isAcceptableOrUnknown(data['color_value']!, _colorValueMeta),
      );
    } else if (isInserting) {
      context.missing(_colorValueMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  HadithPinFolderData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return HadithPinFolderData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      colorValue: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}color_value'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $HadithPinFoldersTable createAlias(String alias) {
    return $HadithPinFoldersTable(attachedDatabase, alias);
  }
}

class HadithPinFolderData extends DataClass
    implements Insertable<HadithPinFolderData> {
  final int id;
  final String name;
  final int colorValue;
  final DateTime createdAt;
  final DateTime updatedAt;
  const HadithPinFolderData({
    required this.id,
    required this.name,
    required this.colorValue,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['color_value'] = Variable<int>(colorValue);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  HadithPinFoldersCompanion toCompanion(bool nullToAbsent) {
    return HadithPinFoldersCompanion(
      id: Value(id),
      name: Value(name),
      colorValue: Value(colorValue),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory HadithPinFolderData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return HadithPinFolderData(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      colorValue: serializer.fromJson<int>(json['colorValue']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'colorValue': serializer.toJson<int>(colorValue),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  HadithPinFolderData copyWith({
    int? id,
    String? name,
    int? colorValue,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => HadithPinFolderData(
    id: id ?? this.id,
    name: name ?? this.name,
    colorValue: colorValue ?? this.colorValue,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  HadithPinFolderData copyWithCompanion(HadithPinFoldersCompanion data) {
    return HadithPinFolderData(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      colorValue: data.colorValue.present
          ? data.colorValue.value
          : this.colorValue,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('HadithPinFolderData(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('colorValue: $colorValue, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name, colorValue, createdAt, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is HadithPinFolderData &&
          other.id == this.id &&
          other.name == this.name &&
          other.colorValue == this.colorValue &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class HadithPinFoldersCompanion extends UpdateCompanion<HadithPinFolderData> {
  final Value<int> id;
  final Value<String> name;
  final Value<int> colorValue;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  const HadithPinFoldersCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.colorValue = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  HadithPinFoldersCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    required int colorValue,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : name = Value(name),
       colorValue = Value(colorValue),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<HadithPinFolderData> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<int>? colorValue,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (colorValue != null) 'color_value': colorValue,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  HadithPinFoldersCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<int>? colorValue,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
  }) {
    return HadithPinFoldersCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      colorValue: colorValue ?? this.colorValue,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (colorValue.present) {
      map['color_value'] = Variable<int>(colorValue.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('HadithPinFoldersCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('colorValue: $colorValue, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $HadithPinsTable extends HadithPins
    with TableInfo<$HadithPinsTable, HadithPinData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $HadithPinsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _hadithIdMeta = const VerificationMeta(
    'hadithId',
  );
  @override
  late final GeneratedColumn<int> hadithId = GeneratedColumn<int>(
    'hadith_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _bookNameMeta = const VerificationMeta(
    'bookName',
  );
  @override
  late final GeneratedColumn<String> bookName = GeneratedColumn<String>(
    'book_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _chapterIdMeta = const VerificationMeta(
    'chapterId',
  );
  @override
  late final GeneratedColumn<int> chapterId = GeneratedColumn<int>(
    'chapter_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _folderIdMeta = const VerificationMeta(
    'folderId',
  );
  @override
  late final GeneratedColumn<int> folderId = GeneratedColumn<int>(
    'folder_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES hadith_pin_folders (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    hadithId,
    bookName,
    chapterId,
    folderId,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'hadith_pins';
  @override
  VerificationContext validateIntegrity(
    Insertable<HadithPinData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('hadith_id')) {
      context.handle(
        _hadithIdMeta,
        hadithId.isAcceptableOrUnknown(data['hadith_id']!, _hadithIdMeta),
      );
    } else if (isInserting) {
      context.missing(_hadithIdMeta);
    }
    if (data.containsKey('book_name')) {
      context.handle(
        _bookNameMeta,
        bookName.isAcceptableOrUnknown(data['book_name']!, _bookNameMeta),
      );
    } else if (isInserting) {
      context.missing(_bookNameMeta);
    }
    if (data.containsKey('chapter_id')) {
      context.handle(
        _chapterIdMeta,
        chapterId.isAcceptableOrUnknown(data['chapter_id']!, _chapterIdMeta),
      );
    } else if (isInserting) {
      context.missing(_chapterIdMeta);
    }
    if (data.containsKey('folder_id')) {
      context.handle(
        _folderIdMeta,
        folderId.isAcceptableOrUnknown(data['folder_id']!, _folderIdMeta),
      );
    } else if (isInserting) {
      context.missing(_folderIdMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {hadithId, bookName, chapterId, folderId},
  ];
  @override
  HadithPinData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return HadithPinData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      hadithId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}hadith_id'],
      )!,
      bookName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}book_name'],
      )!,
      chapterId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}chapter_id'],
      )!,
      folderId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}folder_id'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $HadithPinsTable createAlias(String alias) {
    return $HadithPinsTable(attachedDatabase, alias);
  }
}

class HadithPinData extends DataClass implements Insertable<HadithPinData> {
  final int id;
  final int hadithId;
  final String bookName;
  final int chapterId;
  final int folderId;
  final DateTime createdAt;
  const HadithPinData({
    required this.id,
    required this.hadithId,
    required this.bookName,
    required this.chapterId,
    required this.folderId,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['hadith_id'] = Variable<int>(hadithId);
    map['book_name'] = Variable<String>(bookName);
    map['chapter_id'] = Variable<int>(chapterId);
    map['folder_id'] = Variable<int>(folderId);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  HadithPinsCompanion toCompanion(bool nullToAbsent) {
    return HadithPinsCompanion(
      id: Value(id),
      hadithId: Value(hadithId),
      bookName: Value(bookName),
      chapterId: Value(chapterId),
      folderId: Value(folderId),
      createdAt: Value(createdAt),
    );
  }

  factory HadithPinData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return HadithPinData(
      id: serializer.fromJson<int>(json['id']),
      hadithId: serializer.fromJson<int>(json['hadithId']),
      bookName: serializer.fromJson<String>(json['bookName']),
      chapterId: serializer.fromJson<int>(json['chapterId']),
      folderId: serializer.fromJson<int>(json['folderId']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'hadithId': serializer.toJson<int>(hadithId),
      'bookName': serializer.toJson<String>(bookName),
      'chapterId': serializer.toJson<int>(chapterId),
      'folderId': serializer.toJson<int>(folderId),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  HadithPinData copyWith({
    int? id,
    int? hadithId,
    String? bookName,
    int? chapterId,
    int? folderId,
    DateTime? createdAt,
  }) => HadithPinData(
    id: id ?? this.id,
    hadithId: hadithId ?? this.hadithId,
    bookName: bookName ?? this.bookName,
    chapterId: chapterId ?? this.chapterId,
    folderId: folderId ?? this.folderId,
    createdAt: createdAt ?? this.createdAt,
  );
  HadithPinData copyWithCompanion(HadithPinsCompanion data) {
    return HadithPinData(
      id: data.id.present ? data.id.value : this.id,
      hadithId: data.hadithId.present ? data.hadithId.value : this.hadithId,
      bookName: data.bookName.present ? data.bookName.value : this.bookName,
      chapterId: data.chapterId.present ? data.chapterId.value : this.chapterId,
      folderId: data.folderId.present ? data.folderId.value : this.folderId,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('HadithPinData(')
          ..write('id: $id, ')
          ..write('hadithId: $hadithId, ')
          ..write('bookName: $bookName, ')
          ..write('chapterId: $chapterId, ')
          ..write('folderId: $folderId, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, hadithId, bookName, chapterId, folderId, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is HadithPinData &&
          other.id == this.id &&
          other.hadithId == this.hadithId &&
          other.bookName == this.bookName &&
          other.chapterId == this.chapterId &&
          other.folderId == this.folderId &&
          other.createdAt == this.createdAt);
}

class HadithPinsCompanion extends UpdateCompanion<HadithPinData> {
  final Value<int> id;
  final Value<int> hadithId;
  final Value<String> bookName;
  final Value<int> chapterId;
  final Value<int> folderId;
  final Value<DateTime> createdAt;
  const HadithPinsCompanion({
    this.id = const Value.absent(),
    this.hadithId = const Value.absent(),
    this.bookName = const Value.absent(),
    this.chapterId = const Value.absent(),
    this.folderId = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  HadithPinsCompanion.insert({
    this.id = const Value.absent(),
    required int hadithId,
    required String bookName,
    required int chapterId,
    required int folderId,
    required DateTime createdAt,
  }) : hadithId = Value(hadithId),
       bookName = Value(bookName),
       chapterId = Value(chapterId),
       folderId = Value(folderId),
       createdAt = Value(createdAt);
  static Insertable<HadithPinData> custom({
    Expression<int>? id,
    Expression<int>? hadithId,
    Expression<String>? bookName,
    Expression<int>? chapterId,
    Expression<int>? folderId,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (hadithId != null) 'hadith_id': hadithId,
      if (bookName != null) 'book_name': bookName,
      if (chapterId != null) 'chapter_id': chapterId,
      if (folderId != null) 'folder_id': folderId,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  HadithPinsCompanion copyWith({
    Value<int>? id,
    Value<int>? hadithId,
    Value<String>? bookName,
    Value<int>? chapterId,
    Value<int>? folderId,
    Value<DateTime>? createdAt,
  }) {
    return HadithPinsCompanion(
      id: id ?? this.id,
      hadithId: hadithId ?? this.hadithId,
      bookName: bookName ?? this.bookName,
      chapterId: chapterId ?? this.chapterId,
      folderId: folderId ?? this.folderId,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (hadithId.present) {
      map['hadith_id'] = Variable<int>(hadithId.value);
    }
    if (bookName.present) {
      map['book_name'] = Variable<String>(bookName.value);
    }
    if (chapterId.present) {
      map['chapter_id'] = Variable<int>(chapterId.value);
    }
    if (folderId.present) {
      map['folder_id'] = Variable<int>(folderId.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('HadithPinsCompanion(')
          ..write('id: $id, ')
          ..write('hadithId: $hadithId, ')
          ..write('bookName: $bookName, ')
          ..write('chapterId: $chapterId, ')
          ..write('folderId: $folderId, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $QuranBookmarkFoldersTable extends QuranBookmarkFolders
    with TableInfo<$QuranBookmarkFoldersTable, QuranBookmarkFolderData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $QuranBookmarkFoldersTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _colorValueMeta = const VerificationMeta(
    'colorValue',
  );
  @override
  late final GeneratedColumn<int> colorValue = GeneratedColumn<int>(
    'color_value',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    colorValue,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'quran_bookmark_folders';
  @override
  VerificationContext validateIntegrity(
    Insertable<QuranBookmarkFolderData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('color_value')) {
      context.handle(
        _colorValueMeta,
        colorValue.isAcceptableOrUnknown(data['color_value']!, _colorValueMeta),
      );
    } else if (isInserting) {
      context.missing(_colorValueMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  QuranBookmarkFolderData map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return QuranBookmarkFolderData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      colorValue: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}color_value'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $QuranBookmarkFoldersTable createAlias(String alias) {
    return $QuranBookmarkFoldersTable(attachedDatabase, alias);
  }
}

class QuranBookmarkFolderData extends DataClass
    implements Insertable<QuranBookmarkFolderData> {
  final int id;
  final String name;
  final int colorValue;
  final DateTime createdAt;
  final DateTime updatedAt;
  const QuranBookmarkFolderData({
    required this.id,
    required this.name,
    required this.colorValue,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['color_value'] = Variable<int>(colorValue);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  QuranBookmarkFoldersCompanion toCompanion(bool nullToAbsent) {
    return QuranBookmarkFoldersCompanion(
      id: Value(id),
      name: Value(name),
      colorValue: Value(colorValue),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory QuranBookmarkFolderData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return QuranBookmarkFolderData(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      colorValue: serializer.fromJson<int>(json['colorValue']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'colorValue': serializer.toJson<int>(colorValue),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  QuranBookmarkFolderData copyWith({
    int? id,
    String? name,
    int? colorValue,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => QuranBookmarkFolderData(
    id: id ?? this.id,
    name: name ?? this.name,
    colorValue: colorValue ?? this.colorValue,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  QuranBookmarkFolderData copyWithCompanion(
    QuranBookmarkFoldersCompanion data,
  ) {
    return QuranBookmarkFolderData(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      colorValue: data.colorValue.present
          ? data.colorValue.value
          : this.colorValue,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('QuranBookmarkFolderData(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('colorValue: $colorValue, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name, colorValue, createdAt, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is QuranBookmarkFolderData &&
          other.id == this.id &&
          other.name == this.name &&
          other.colorValue == this.colorValue &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class QuranBookmarkFoldersCompanion
    extends UpdateCompanion<QuranBookmarkFolderData> {
  final Value<int> id;
  final Value<String> name;
  final Value<int> colorValue;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  const QuranBookmarkFoldersCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.colorValue = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  QuranBookmarkFoldersCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    required int colorValue,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : name = Value(name),
       colorValue = Value(colorValue),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<QuranBookmarkFolderData> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<int>? colorValue,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (colorValue != null) 'color_value': colorValue,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  QuranBookmarkFoldersCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<int>? colorValue,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
  }) {
    return QuranBookmarkFoldersCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      colorValue: colorValue ?? this.colorValue,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (colorValue.present) {
      map['color_value'] = Variable<int>(colorValue.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('QuranBookmarkFoldersCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('colorValue: $colorValue, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $QuranBookmarksTable extends QuranBookmarks
    with TableInfo<$QuranBookmarksTable, QuranBookmarkData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $QuranBookmarksTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _folderIdMeta = const VerificationMeta(
    'folderId',
  );
  @override
  late final GeneratedColumn<int> folderId = GeneratedColumn<int>(
    'folder_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES quran_bookmark_folders (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    surahId,
    ayahId,
    folderId,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'quran_bookmarks';
  @override
  VerificationContext validateIntegrity(
    Insertable<QuranBookmarkData> instance, {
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
    if (data.containsKey('folder_id')) {
      context.handle(
        _folderIdMeta,
        folderId.isAcceptableOrUnknown(data['folder_id']!, _folderIdMeta),
      );
    } else if (isInserting) {
      context.missing(_folderIdMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {surahId, ayahId, folderId},
  ];
  @override
  QuranBookmarkData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return QuranBookmarkData(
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
      folderId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}folder_id'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $QuranBookmarksTable createAlias(String alias) {
    return $QuranBookmarksTable(attachedDatabase, alias);
  }
}

class QuranBookmarkData extends DataClass
    implements Insertable<QuranBookmarkData> {
  final int id;
  final int surahId;
  final int ayahId;
  final int folderId;
  final DateTime createdAt;
  const QuranBookmarkData({
    required this.id,
    required this.surahId,
    required this.ayahId,
    required this.folderId,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['surah_id'] = Variable<int>(surahId);
    map['ayah_id'] = Variable<int>(ayahId);
    map['folder_id'] = Variable<int>(folderId);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  QuranBookmarksCompanion toCompanion(bool nullToAbsent) {
    return QuranBookmarksCompanion(
      id: Value(id),
      surahId: Value(surahId),
      ayahId: Value(ayahId),
      folderId: Value(folderId),
      createdAt: Value(createdAt),
    );
  }

  factory QuranBookmarkData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return QuranBookmarkData(
      id: serializer.fromJson<int>(json['id']),
      surahId: serializer.fromJson<int>(json['surahId']),
      ayahId: serializer.fromJson<int>(json['ayahId']),
      folderId: serializer.fromJson<int>(json['folderId']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'surahId': serializer.toJson<int>(surahId),
      'ayahId': serializer.toJson<int>(ayahId),
      'folderId': serializer.toJson<int>(folderId),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  QuranBookmarkData copyWith({
    int? id,
    int? surahId,
    int? ayahId,
    int? folderId,
    DateTime? createdAt,
  }) => QuranBookmarkData(
    id: id ?? this.id,
    surahId: surahId ?? this.surahId,
    ayahId: ayahId ?? this.ayahId,
    folderId: folderId ?? this.folderId,
    createdAt: createdAt ?? this.createdAt,
  );
  QuranBookmarkData copyWithCompanion(QuranBookmarksCompanion data) {
    return QuranBookmarkData(
      id: data.id.present ? data.id.value : this.id,
      surahId: data.surahId.present ? data.surahId.value : this.surahId,
      ayahId: data.ayahId.present ? data.ayahId.value : this.ayahId,
      folderId: data.folderId.present ? data.folderId.value : this.folderId,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('QuranBookmarkData(')
          ..write('id: $id, ')
          ..write('surahId: $surahId, ')
          ..write('ayahId: $ayahId, ')
          ..write('folderId: $folderId, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, surahId, ayahId, folderId, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is QuranBookmarkData &&
          other.id == this.id &&
          other.surahId == this.surahId &&
          other.ayahId == this.ayahId &&
          other.folderId == this.folderId &&
          other.createdAt == this.createdAt);
}

class QuranBookmarksCompanion extends UpdateCompanion<QuranBookmarkData> {
  final Value<int> id;
  final Value<int> surahId;
  final Value<int> ayahId;
  final Value<int> folderId;
  final Value<DateTime> createdAt;
  const QuranBookmarksCompanion({
    this.id = const Value.absent(),
    this.surahId = const Value.absent(),
    this.ayahId = const Value.absent(),
    this.folderId = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  QuranBookmarksCompanion.insert({
    this.id = const Value.absent(),
    required int surahId,
    required int ayahId,
    required int folderId,
    required DateTime createdAt,
  }) : surahId = Value(surahId),
       ayahId = Value(ayahId),
       folderId = Value(folderId),
       createdAt = Value(createdAt);
  static Insertable<QuranBookmarkData> custom({
    Expression<int>? id,
    Expression<int>? surahId,
    Expression<int>? ayahId,
    Expression<int>? folderId,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (surahId != null) 'surah_id': surahId,
      if (ayahId != null) 'ayah_id': ayahId,
      if (folderId != null) 'folder_id': folderId,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  QuranBookmarksCompanion copyWith({
    Value<int>? id,
    Value<int>? surahId,
    Value<int>? ayahId,
    Value<int>? folderId,
    Value<DateTime>? createdAt,
  }) {
    return QuranBookmarksCompanion(
      id: id ?? this.id,
      surahId: surahId ?? this.surahId,
      ayahId: ayahId ?? this.ayahId,
      folderId: folderId ?? this.folderId,
      createdAt: createdAt ?? this.createdAt,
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
    if (folderId.present) {
      map['folder_id'] = Variable<int>(folderId.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('QuranBookmarksCompanion(')
          ..write('id: $id, ')
          ..write('surahId: $surahId, ')
          ..write('ayahId: $ayahId, ')
          ..write('folderId: $folderId, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $QuranPinFoldersTable extends QuranPinFolders
    with TableInfo<$QuranPinFoldersTable, QuranPinFolderData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $QuranPinFoldersTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _colorValueMeta = const VerificationMeta(
    'colorValue',
  );
  @override
  late final GeneratedColumn<int> colorValue = GeneratedColumn<int>(
    'color_value',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    colorValue,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'quran_pin_folders';
  @override
  VerificationContext validateIntegrity(
    Insertable<QuranPinFolderData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('color_value')) {
      context.handle(
        _colorValueMeta,
        colorValue.isAcceptableOrUnknown(data['color_value']!, _colorValueMeta),
      );
    } else if (isInserting) {
      context.missing(_colorValueMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  QuranPinFolderData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return QuranPinFolderData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      colorValue: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}color_value'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $QuranPinFoldersTable createAlias(String alias) {
    return $QuranPinFoldersTable(attachedDatabase, alias);
  }
}

class QuranPinFolderData extends DataClass
    implements Insertable<QuranPinFolderData> {
  final int id;
  final String name;
  final int colorValue;
  final DateTime createdAt;
  final DateTime updatedAt;
  const QuranPinFolderData({
    required this.id,
    required this.name,
    required this.colorValue,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['color_value'] = Variable<int>(colorValue);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  QuranPinFoldersCompanion toCompanion(bool nullToAbsent) {
    return QuranPinFoldersCompanion(
      id: Value(id),
      name: Value(name),
      colorValue: Value(colorValue),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory QuranPinFolderData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return QuranPinFolderData(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      colorValue: serializer.fromJson<int>(json['colorValue']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'colorValue': serializer.toJson<int>(colorValue),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  QuranPinFolderData copyWith({
    int? id,
    String? name,
    int? colorValue,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => QuranPinFolderData(
    id: id ?? this.id,
    name: name ?? this.name,
    colorValue: colorValue ?? this.colorValue,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  QuranPinFolderData copyWithCompanion(QuranPinFoldersCompanion data) {
    return QuranPinFolderData(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      colorValue: data.colorValue.present
          ? data.colorValue.value
          : this.colorValue,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('QuranPinFolderData(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('colorValue: $colorValue, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name, colorValue, createdAt, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is QuranPinFolderData &&
          other.id == this.id &&
          other.name == this.name &&
          other.colorValue == this.colorValue &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class QuranPinFoldersCompanion extends UpdateCompanion<QuranPinFolderData> {
  final Value<int> id;
  final Value<String> name;
  final Value<int> colorValue;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  const QuranPinFoldersCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.colorValue = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  QuranPinFoldersCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    required int colorValue,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : name = Value(name),
       colorValue = Value(colorValue),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<QuranPinFolderData> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<int>? colorValue,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (colorValue != null) 'color_value': colorValue,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  QuranPinFoldersCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<int>? colorValue,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
  }) {
    return QuranPinFoldersCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      colorValue: colorValue ?? this.colorValue,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (colorValue.present) {
      map['color_value'] = Variable<int>(colorValue.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('QuranPinFoldersCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('colorValue: $colorValue, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $QuranPinsTable extends QuranPins
    with TableInfo<$QuranPinsTable, QuranPinData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $QuranPinsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _folderIdMeta = const VerificationMeta(
    'folderId',
  );
  @override
  late final GeneratedColumn<int> folderId = GeneratedColumn<int>(
    'folder_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES quran_pin_folders (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    surahId,
    ayahId,
    folderId,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'quran_pins';
  @override
  VerificationContext validateIntegrity(
    Insertable<QuranPinData> instance, {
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
    if (data.containsKey('folder_id')) {
      context.handle(
        _folderIdMeta,
        folderId.isAcceptableOrUnknown(data['folder_id']!, _folderIdMeta),
      );
    } else if (isInserting) {
      context.missing(_folderIdMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {surahId, ayahId, folderId},
  ];
  @override
  QuranPinData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return QuranPinData(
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
      folderId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}folder_id'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $QuranPinsTable createAlias(String alias) {
    return $QuranPinsTable(attachedDatabase, alias);
  }
}

class QuranPinData extends DataClass implements Insertable<QuranPinData> {
  final int id;
  final int surahId;
  final int ayahId;
  final int folderId;
  final DateTime createdAt;
  const QuranPinData({
    required this.id,
    required this.surahId,
    required this.ayahId,
    required this.folderId,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['surah_id'] = Variable<int>(surahId);
    map['ayah_id'] = Variable<int>(ayahId);
    map['folder_id'] = Variable<int>(folderId);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  QuranPinsCompanion toCompanion(bool nullToAbsent) {
    return QuranPinsCompanion(
      id: Value(id),
      surahId: Value(surahId),
      ayahId: Value(ayahId),
      folderId: Value(folderId),
      createdAt: Value(createdAt),
    );
  }

  factory QuranPinData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return QuranPinData(
      id: serializer.fromJson<int>(json['id']),
      surahId: serializer.fromJson<int>(json['surahId']),
      ayahId: serializer.fromJson<int>(json['ayahId']),
      folderId: serializer.fromJson<int>(json['folderId']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'surahId': serializer.toJson<int>(surahId),
      'ayahId': serializer.toJson<int>(ayahId),
      'folderId': serializer.toJson<int>(folderId),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  QuranPinData copyWith({
    int? id,
    int? surahId,
    int? ayahId,
    int? folderId,
    DateTime? createdAt,
  }) => QuranPinData(
    id: id ?? this.id,
    surahId: surahId ?? this.surahId,
    ayahId: ayahId ?? this.ayahId,
    folderId: folderId ?? this.folderId,
    createdAt: createdAt ?? this.createdAt,
  );
  QuranPinData copyWithCompanion(QuranPinsCompanion data) {
    return QuranPinData(
      id: data.id.present ? data.id.value : this.id,
      surahId: data.surahId.present ? data.surahId.value : this.surahId,
      ayahId: data.ayahId.present ? data.ayahId.value : this.ayahId,
      folderId: data.folderId.present ? data.folderId.value : this.folderId,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('QuranPinData(')
          ..write('id: $id, ')
          ..write('surahId: $surahId, ')
          ..write('ayahId: $ayahId, ')
          ..write('folderId: $folderId, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, surahId, ayahId, folderId, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is QuranPinData &&
          other.id == this.id &&
          other.surahId == this.surahId &&
          other.ayahId == this.ayahId &&
          other.folderId == this.folderId &&
          other.createdAt == this.createdAt);
}

class QuranPinsCompanion extends UpdateCompanion<QuranPinData> {
  final Value<int> id;
  final Value<int> surahId;
  final Value<int> ayahId;
  final Value<int> folderId;
  final Value<DateTime> createdAt;
  const QuranPinsCompanion({
    this.id = const Value.absent(),
    this.surahId = const Value.absent(),
    this.ayahId = const Value.absent(),
    this.folderId = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  QuranPinsCompanion.insert({
    this.id = const Value.absent(),
    required int surahId,
    required int ayahId,
    required int folderId,
    required DateTime createdAt,
  }) : surahId = Value(surahId),
       ayahId = Value(ayahId),
       folderId = Value(folderId),
       createdAt = Value(createdAt);
  static Insertable<QuranPinData> custom({
    Expression<int>? id,
    Expression<int>? surahId,
    Expression<int>? ayahId,
    Expression<int>? folderId,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (surahId != null) 'surah_id': surahId,
      if (ayahId != null) 'ayah_id': ayahId,
      if (folderId != null) 'folder_id': folderId,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  QuranPinsCompanion copyWith({
    Value<int>? id,
    Value<int>? surahId,
    Value<int>? ayahId,
    Value<int>? folderId,
    Value<DateTime>? createdAt,
  }) {
    return QuranPinsCompanion(
      id: id ?? this.id,
      surahId: surahId ?? this.surahId,
      ayahId: ayahId ?? this.ayahId,
      folderId: folderId ?? this.folderId,
      createdAt: createdAt ?? this.createdAt,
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
    if (folderId.present) {
      map['folder_id'] = Variable<int>(folderId.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('QuranPinsCompanion(')
          ..write('id: $id, ')
          ..write('surahId: $surahId, ')
          ..write('ayahId: $ayahId, ')
          ..write('folderId: $folderId, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $SalahTrackersTable extends SalahTrackers
    with TableInfo<$SalahTrackersTable, SalahTrackerData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SalahTrackersTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _dateKeyMeta = const VerificationMeta(
    'dateKey',
  );
  @override
  late final GeneratedColumn<int> dateKey = GeneratedColumn<int>(
    'date_key',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _prayerTypeMeta = const VerificationMeta(
    'prayerType',
  );
  @override
  late final GeneratedColumn<int> prayerType = GeneratedColumn<int>(
    'prayer_type',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<int> status = GeneratedColumn<int>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _completedAtMeta = const VerificationMeta(
    'completedAt',
  );
  @override
  late final GeneratedColumn<DateTime> completedAt = GeneratedColumn<DateTime>(
    'completed_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    dateKey,
    prayerType,
    status,
    completedAt,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'salah_trackers';
  @override
  VerificationContext validateIntegrity(
    Insertable<SalahTrackerData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('date_key')) {
      context.handle(
        _dateKeyMeta,
        dateKey.isAcceptableOrUnknown(data['date_key']!, _dateKeyMeta),
      );
    } else if (isInserting) {
      context.missing(_dateKeyMeta);
    }
    if (data.containsKey('prayer_type')) {
      context.handle(
        _prayerTypeMeta,
        prayerType.isAcceptableOrUnknown(data['prayer_type']!, _prayerTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_prayerTypeMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    if (data.containsKey('completed_at')) {
      context.handle(
        _completedAtMeta,
        completedAt.isAcceptableOrUnknown(
          data['completed_at']!,
          _completedAtMeta,
        ),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {dateKey, prayerType},
  ];
  @override
  SalahTrackerData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SalahTrackerData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      dateKey: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}date_key'],
      )!,
      prayerType: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}prayer_type'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}status'],
      )!,
      completedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}completed_at'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $SalahTrackersTable createAlias(String alias) {
    return $SalahTrackersTable(attachedDatabase, alias);
  }
}

class SalahTrackerData extends DataClass
    implements Insertable<SalahTrackerData> {
  final int id;
  final int dateKey;
  final int prayerType;
  final int status;
  final DateTime? completedAt;
  final DateTime createdAt;
  final DateTime updatedAt;
  const SalahTrackerData({
    required this.id,
    required this.dateKey,
    required this.prayerType,
    required this.status,
    this.completedAt,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['date_key'] = Variable<int>(dateKey);
    map['prayer_type'] = Variable<int>(prayerType);
    map['status'] = Variable<int>(status);
    if (!nullToAbsent || completedAt != null) {
      map['completed_at'] = Variable<DateTime>(completedAt);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  SalahTrackersCompanion toCompanion(bool nullToAbsent) {
    return SalahTrackersCompanion(
      id: Value(id),
      dateKey: Value(dateKey),
      prayerType: Value(prayerType),
      status: Value(status),
      completedAt: completedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(completedAt),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory SalahTrackerData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SalahTrackerData(
      id: serializer.fromJson<int>(json['id']),
      dateKey: serializer.fromJson<int>(json['dateKey']),
      prayerType: serializer.fromJson<int>(json['prayerType']),
      status: serializer.fromJson<int>(json['status']),
      completedAt: serializer.fromJson<DateTime?>(json['completedAt']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'dateKey': serializer.toJson<int>(dateKey),
      'prayerType': serializer.toJson<int>(prayerType),
      'status': serializer.toJson<int>(status),
      'completedAt': serializer.toJson<DateTime?>(completedAt),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  SalahTrackerData copyWith({
    int? id,
    int? dateKey,
    int? prayerType,
    int? status,
    Value<DateTime?> completedAt = const Value.absent(),
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => SalahTrackerData(
    id: id ?? this.id,
    dateKey: dateKey ?? this.dateKey,
    prayerType: prayerType ?? this.prayerType,
    status: status ?? this.status,
    completedAt: completedAt.present ? completedAt.value : this.completedAt,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  SalahTrackerData copyWithCompanion(SalahTrackersCompanion data) {
    return SalahTrackerData(
      id: data.id.present ? data.id.value : this.id,
      dateKey: data.dateKey.present ? data.dateKey.value : this.dateKey,
      prayerType: data.prayerType.present
          ? data.prayerType.value
          : this.prayerType,
      status: data.status.present ? data.status.value : this.status,
      completedAt: data.completedAt.present
          ? data.completedAt.value
          : this.completedAt,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SalahTrackerData(')
          ..write('id: $id, ')
          ..write('dateKey: $dateKey, ')
          ..write('prayerType: $prayerType, ')
          ..write('status: $status, ')
          ..write('completedAt: $completedAt, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    dateKey,
    prayerType,
    status,
    completedAt,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SalahTrackerData &&
          other.id == this.id &&
          other.dateKey == this.dateKey &&
          other.prayerType == this.prayerType &&
          other.status == this.status &&
          other.completedAt == this.completedAt &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class SalahTrackersCompanion extends UpdateCompanion<SalahTrackerData> {
  final Value<int> id;
  final Value<int> dateKey;
  final Value<int> prayerType;
  final Value<int> status;
  final Value<DateTime?> completedAt;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  const SalahTrackersCompanion({
    this.id = const Value.absent(),
    this.dateKey = const Value.absent(),
    this.prayerType = const Value.absent(),
    this.status = const Value.absent(),
    this.completedAt = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  SalahTrackersCompanion.insert({
    this.id = const Value.absent(),
    required int dateKey,
    required int prayerType,
    this.status = const Value.absent(),
    this.completedAt = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : dateKey = Value(dateKey),
       prayerType = Value(prayerType),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<SalahTrackerData> custom({
    Expression<int>? id,
    Expression<int>? dateKey,
    Expression<int>? prayerType,
    Expression<int>? status,
    Expression<DateTime>? completedAt,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (dateKey != null) 'date_key': dateKey,
      if (prayerType != null) 'prayer_type': prayerType,
      if (status != null) 'status': status,
      if (completedAt != null) 'completed_at': completedAt,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  SalahTrackersCompanion copyWith({
    Value<int>? id,
    Value<int>? dateKey,
    Value<int>? prayerType,
    Value<int>? status,
    Value<DateTime?>? completedAt,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
  }) {
    return SalahTrackersCompanion(
      id: id ?? this.id,
      dateKey: dateKey ?? this.dateKey,
      prayerType: prayerType ?? this.prayerType,
      status: status ?? this.status,
      completedAt: completedAt ?? this.completedAt,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (dateKey.present) {
      map['date_key'] = Variable<int>(dateKey.value);
    }
    if (prayerType.present) {
      map['prayer_type'] = Variable<int>(prayerType.value);
    }
    if (status.present) {
      map['status'] = Variable<int>(status.value);
    }
    if (completedAt.present) {
      map['completed_at'] = Variable<DateTime>(completedAt.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SalahTrackersCompanion(')
          ..write('id: $id, ')
          ..write('dateKey: $dateKey, ')
          ..write('prayerType: $prayerType, ')
          ..write('status: $status, ')
          ..write('completedAt: $completedAt, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $SchedulePlansTable extends SchedulePlans
    with TableInfo<$SchedulePlansTable, SchedulePlanData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SchedulePlansTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _planNameMeta = const VerificationMeta(
    'planName',
  );
  @override
  late final GeneratedColumn<String> planName = GeneratedColumn<String>(
    'plan_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _descriptionMeta = const VerificationMeta(
    'description',
  );
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
    'description',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _planTimeMeta = const VerificationMeta(
    'planTime',
  );
  @override
  late final GeneratedColumn<String> planTime = GeneratedColumn<String>(
    'plan_time',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _hourMeta = const VerificationMeta('hour');
  @override
  late final GeneratedColumn<int> hour = GeneratedColumn<int>(
    'hour',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(9),
  );
  static const VerificationMeta _minuteMeta = const VerificationMeta('minute');
  @override
  late final GeneratedColumn<int> minute = GeneratedColumn<int>(
    'minute',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _notificationEnabledMeta =
      const VerificationMeta('notificationEnabled');
  @override
  late final GeneratedColumn<bool> notificationEnabled = GeneratedColumn<bool>(
    'notification_enabled',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("notification_enabled" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    planName,
    description,
    planTime,
    hour,
    minute,
    notificationEnabled,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'schedule_plans';
  @override
  VerificationContext validateIntegrity(
    Insertable<SchedulePlanData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('plan_name')) {
      context.handle(
        _planNameMeta,
        planName.isAcceptableOrUnknown(data['plan_name']!, _planNameMeta),
      );
    } else if (isInserting) {
      context.missing(_planNameMeta);
    }
    if (data.containsKey('description')) {
      context.handle(
        _descriptionMeta,
        description.isAcceptableOrUnknown(
          data['description']!,
          _descriptionMeta,
        ),
      );
    }
    if (data.containsKey('plan_time')) {
      context.handle(
        _planTimeMeta,
        planTime.isAcceptableOrUnknown(data['plan_time']!, _planTimeMeta),
      );
    }
    if (data.containsKey('hour')) {
      context.handle(
        _hourMeta,
        hour.isAcceptableOrUnknown(data['hour']!, _hourMeta),
      );
    }
    if (data.containsKey('minute')) {
      context.handle(
        _minuteMeta,
        minute.isAcceptableOrUnknown(data['minute']!, _minuteMeta),
      );
    }
    if (data.containsKey('notification_enabled')) {
      context.handle(
        _notificationEnabledMeta,
        notificationEnabled.isAcceptableOrUnknown(
          data['notification_enabled']!,
          _notificationEnabledMeta,
        ),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SchedulePlanData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SchedulePlanData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      planName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}plan_name'],
      )!,
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      ),
      planTime: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}plan_time'],
      ),
      hour: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}hour'],
      )!,
      minute: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}minute'],
      )!,
      notificationEnabled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}notification_enabled'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      ),
    );
  }

  @override
  $SchedulePlansTable createAlias(String alias) {
    return $SchedulePlansTable(attachedDatabase, alias);
  }
}

class SchedulePlanData extends DataClass
    implements Insertable<SchedulePlanData> {
  final int id;
  final String planName;
  final String? description;
  final String? planTime;
  final int hour;
  final int minute;
  final bool notificationEnabled;
  final DateTime createdAt;
  final DateTime? updatedAt;
  const SchedulePlanData({
    required this.id,
    required this.planName,
    this.description,
    this.planTime,
    required this.hour,
    required this.minute,
    required this.notificationEnabled,
    required this.createdAt,
    this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['plan_name'] = Variable<String>(planName);
    if (!nullToAbsent || description != null) {
      map['description'] = Variable<String>(description);
    }
    if (!nullToAbsent || planTime != null) {
      map['plan_time'] = Variable<String>(planTime);
    }
    map['hour'] = Variable<int>(hour);
    map['minute'] = Variable<int>(minute);
    map['notification_enabled'] = Variable<bool>(notificationEnabled);
    map['created_at'] = Variable<DateTime>(createdAt);
    if (!nullToAbsent || updatedAt != null) {
      map['updated_at'] = Variable<DateTime>(updatedAt);
    }
    return map;
  }

  SchedulePlansCompanion toCompanion(bool nullToAbsent) {
    return SchedulePlansCompanion(
      id: Value(id),
      planName: Value(planName),
      description: description == null && nullToAbsent
          ? const Value.absent()
          : Value(description),
      planTime: planTime == null && nullToAbsent
          ? const Value.absent()
          : Value(planTime),
      hour: Value(hour),
      minute: Value(minute),
      notificationEnabled: Value(notificationEnabled),
      createdAt: Value(createdAt),
      updatedAt: updatedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(updatedAt),
    );
  }

  factory SchedulePlanData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SchedulePlanData(
      id: serializer.fromJson<int>(json['id']),
      planName: serializer.fromJson<String>(json['planName']),
      description: serializer.fromJson<String?>(json['description']),
      planTime: serializer.fromJson<String?>(json['planTime']),
      hour: serializer.fromJson<int>(json['hour']),
      minute: serializer.fromJson<int>(json['minute']),
      notificationEnabled: serializer.fromJson<bool>(
        json['notificationEnabled'],
      ),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime?>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'planName': serializer.toJson<String>(planName),
      'description': serializer.toJson<String?>(description),
      'planTime': serializer.toJson<String?>(planTime),
      'hour': serializer.toJson<int>(hour),
      'minute': serializer.toJson<int>(minute),
      'notificationEnabled': serializer.toJson<bool>(notificationEnabled),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime?>(updatedAt),
    };
  }

  SchedulePlanData copyWith({
    int? id,
    String? planName,
    Value<String?> description = const Value.absent(),
    Value<String?> planTime = const Value.absent(),
    int? hour,
    int? minute,
    bool? notificationEnabled,
    DateTime? createdAt,
    Value<DateTime?> updatedAt = const Value.absent(),
  }) => SchedulePlanData(
    id: id ?? this.id,
    planName: planName ?? this.planName,
    description: description.present ? description.value : this.description,
    planTime: planTime.present ? planTime.value : this.planTime,
    hour: hour ?? this.hour,
    minute: minute ?? this.minute,
    notificationEnabled: notificationEnabled ?? this.notificationEnabled,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt.present ? updatedAt.value : this.updatedAt,
  );
  SchedulePlanData copyWithCompanion(SchedulePlansCompanion data) {
    return SchedulePlanData(
      id: data.id.present ? data.id.value : this.id,
      planName: data.planName.present ? data.planName.value : this.planName,
      description: data.description.present
          ? data.description.value
          : this.description,
      planTime: data.planTime.present ? data.planTime.value : this.planTime,
      hour: data.hour.present ? data.hour.value : this.hour,
      minute: data.minute.present ? data.minute.value : this.minute,
      notificationEnabled: data.notificationEnabled.present
          ? data.notificationEnabled.value
          : this.notificationEnabled,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SchedulePlanData(')
          ..write('id: $id, ')
          ..write('planName: $planName, ')
          ..write('description: $description, ')
          ..write('planTime: $planTime, ')
          ..write('hour: $hour, ')
          ..write('minute: $minute, ')
          ..write('notificationEnabled: $notificationEnabled, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    planName,
    description,
    planTime,
    hour,
    minute,
    notificationEnabled,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SchedulePlanData &&
          other.id == this.id &&
          other.planName == this.planName &&
          other.description == this.description &&
          other.planTime == this.planTime &&
          other.hour == this.hour &&
          other.minute == this.minute &&
          other.notificationEnabled == this.notificationEnabled &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class SchedulePlansCompanion extends UpdateCompanion<SchedulePlanData> {
  final Value<int> id;
  final Value<String> planName;
  final Value<String?> description;
  final Value<String?> planTime;
  final Value<int> hour;
  final Value<int> minute;
  final Value<bool> notificationEnabled;
  final Value<DateTime> createdAt;
  final Value<DateTime?> updatedAt;
  const SchedulePlansCompanion({
    this.id = const Value.absent(),
    this.planName = const Value.absent(),
    this.description = const Value.absent(),
    this.planTime = const Value.absent(),
    this.hour = const Value.absent(),
    this.minute = const Value.absent(),
    this.notificationEnabled = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  SchedulePlansCompanion.insert({
    this.id = const Value.absent(),
    required String planName,
    this.description = const Value.absent(),
    this.planTime = const Value.absent(),
    this.hour = const Value.absent(),
    this.minute = const Value.absent(),
    this.notificationEnabled = const Value.absent(),
    required DateTime createdAt,
    this.updatedAt = const Value.absent(),
  }) : planName = Value(planName),
       createdAt = Value(createdAt);
  static Insertable<SchedulePlanData> custom({
    Expression<int>? id,
    Expression<String>? planName,
    Expression<String>? description,
    Expression<String>? planTime,
    Expression<int>? hour,
    Expression<int>? minute,
    Expression<bool>? notificationEnabled,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (planName != null) 'plan_name': planName,
      if (description != null) 'description': description,
      if (planTime != null) 'plan_time': planTime,
      if (hour != null) 'hour': hour,
      if (minute != null) 'minute': minute,
      if (notificationEnabled != null)
        'notification_enabled': notificationEnabled,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  SchedulePlansCompanion copyWith({
    Value<int>? id,
    Value<String>? planName,
    Value<String?>? description,
    Value<String?>? planTime,
    Value<int>? hour,
    Value<int>? minute,
    Value<bool>? notificationEnabled,
    Value<DateTime>? createdAt,
    Value<DateTime?>? updatedAt,
  }) {
    return SchedulePlansCompanion(
      id: id ?? this.id,
      planName: planName ?? this.planName,
      description: description ?? this.description,
      planTime: planTime ?? this.planTime,
      hour: hour ?? this.hour,
      minute: minute ?? this.minute,
      notificationEnabled: notificationEnabled ?? this.notificationEnabled,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (planName.present) {
      map['plan_name'] = Variable<String>(planName.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (planTime.present) {
      map['plan_time'] = Variable<String>(planTime.value);
    }
    if (hour.present) {
      map['hour'] = Variable<int>(hour.value);
    }
    if (minute.present) {
      map['minute'] = Variable<int>(minute.value);
    }
    if (notificationEnabled.present) {
      map['notification_enabled'] = Variable<bool>(notificationEnabled.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SchedulePlansCompanion(')
          ..write('id: $id, ')
          ..write('planName: $planName, ')
          ..write('description: $description, ')
          ..write('planTime: $planTime, ')
          ..write('hour: $hour, ')
          ..write('minute: $minute, ')
          ..write('notificationEnabled: $notificationEnabled, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $ScheduleDuasTable extends ScheduleDuas
    with TableInfo<$ScheduleDuasTable, ScheduleDuaData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ScheduleDuasTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _duaIdMeta = const VerificationMeta('duaId');
  @override
  late final GeneratedColumn<int> duaId = GeneratedColumn<int>(
    'dua_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _planIdMeta = const VerificationMeta('planId');
  @override
  late final GeneratedColumn<int> planId = GeneratedColumn<int>(
    'plan_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES schedule_plans (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, duaId, planId, createdAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'schedule_duas';
  @override
  VerificationContext validateIntegrity(
    Insertable<ScheduleDuaData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('dua_id')) {
      context.handle(
        _duaIdMeta,
        duaId.isAcceptableOrUnknown(data['dua_id']!, _duaIdMeta),
      );
    } else if (isInserting) {
      context.missing(_duaIdMeta);
    }
    if (data.containsKey('plan_id')) {
      context.handle(
        _planIdMeta,
        planId.isAcceptableOrUnknown(data['plan_id']!, _planIdMeta),
      );
    } else if (isInserting) {
      context.missing(_planIdMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {duaId, planId},
  ];
  @override
  ScheduleDuaData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ScheduleDuaData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      duaId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}dua_id'],
      )!,
      planId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}plan_id'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $ScheduleDuasTable createAlias(String alias) {
    return $ScheduleDuasTable(attachedDatabase, alias);
  }
}

class ScheduleDuaData extends DataClass implements Insertable<ScheduleDuaData> {
  final int id;
  final int duaId;
  final int planId;
  final DateTime createdAt;
  const ScheduleDuaData({
    required this.id,
    required this.duaId,
    required this.planId,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['dua_id'] = Variable<int>(duaId);
    map['plan_id'] = Variable<int>(planId);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  ScheduleDuasCompanion toCompanion(bool nullToAbsent) {
    return ScheduleDuasCompanion(
      id: Value(id),
      duaId: Value(duaId),
      planId: Value(planId),
      createdAt: Value(createdAt),
    );
  }

  factory ScheduleDuaData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ScheduleDuaData(
      id: serializer.fromJson<int>(json['id']),
      duaId: serializer.fromJson<int>(json['duaId']),
      planId: serializer.fromJson<int>(json['planId']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'duaId': serializer.toJson<int>(duaId),
      'planId': serializer.toJson<int>(planId),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  ScheduleDuaData copyWith({
    int? id,
    int? duaId,
    int? planId,
    DateTime? createdAt,
  }) => ScheduleDuaData(
    id: id ?? this.id,
    duaId: duaId ?? this.duaId,
    planId: planId ?? this.planId,
    createdAt: createdAt ?? this.createdAt,
  );
  ScheduleDuaData copyWithCompanion(ScheduleDuasCompanion data) {
    return ScheduleDuaData(
      id: data.id.present ? data.id.value : this.id,
      duaId: data.duaId.present ? data.duaId.value : this.duaId,
      planId: data.planId.present ? data.planId.value : this.planId,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ScheduleDuaData(')
          ..write('id: $id, ')
          ..write('duaId: $duaId, ')
          ..write('planId: $planId, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, duaId, planId, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ScheduleDuaData &&
          other.id == this.id &&
          other.duaId == this.duaId &&
          other.planId == this.planId &&
          other.createdAt == this.createdAt);
}

class ScheduleDuasCompanion extends UpdateCompanion<ScheduleDuaData> {
  final Value<int> id;
  final Value<int> duaId;
  final Value<int> planId;
  final Value<DateTime> createdAt;
  const ScheduleDuasCompanion({
    this.id = const Value.absent(),
    this.duaId = const Value.absent(),
    this.planId = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  ScheduleDuasCompanion.insert({
    this.id = const Value.absent(),
    required int duaId,
    required int planId,
    required DateTime createdAt,
  }) : duaId = Value(duaId),
       planId = Value(planId),
       createdAt = Value(createdAt);
  static Insertable<ScheduleDuaData> custom({
    Expression<int>? id,
    Expression<int>? duaId,
    Expression<int>? planId,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (duaId != null) 'dua_id': duaId,
      if (planId != null) 'plan_id': planId,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  ScheduleDuasCompanion copyWith({
    Value<int>? id,
    Value<int>? duaId,
    Value<int>? planId,
    Value<DateTime>? createdAt,
  }) {
    return ScheduleDuasCompanion(
      id: id ?? this.id,
      duaId: duaId ?? this.duaId,
      planId: planId ?? this.planId,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (duaId.present) {
      map['dua_id'] = Variable<int>(duaId.value);
    }
    if (planId.present) {
      map['plan_id'] = Variable<int>(planId.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ScheduleDuasCompanion(')
          ..write('id: $id, ')
          ..write('duaId: $duaId, ')
          ..write('planId: $planId, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $AamalCategoriesTable extends AamalCategories
    with TableInfo<$AamalCategoriesTable, AamalCategoryData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AamalCategoriesTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _nameEnMeta = const VerificationMeta('nameEn');
  @override
  late final GeneratedColumn<String> nameEn = GeneratedColumn<String>(
    'name_en',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameBnMeta = const VerificationMeta('nameBn');
  @override
  late final GeneratedColumn<String> nameBn = GeneratedColumn<String>(
    'name_bn',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _iconMeta = const VerificationMeta('icon');
  @override
  late final GeneratedColumn<String> icon = GeneratedColumn<String>(
    'icon',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _colorValueMeta = const VerificationMeta(
    'colorValue',
  );
  @override
  late final GeneratedColumn<int> colorValue = GeneratedColumn<int>(
    'color_value',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sortOrderMeta = const VerificationMeta(
    'sortOrder',
  );
  @override
  late final GeneratedColumn<int> sortOrder = GeneratedColumn<int>(
    'sort_order',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _isSystemMeta = const VerificationMeta(
    'isSystem',
  );
  @override
  late final GeneratedColumn<bool> isSystem = GeneratedColumn<bool>(
    'is_system',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_system" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    nameEn,
    nameBn,
    icon,
    colorValue,
    sortOrder,
    isSystem,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'aamal_categories';
  @override
  VerificationContext validateIntegrity(
    Insertable<AamalCategoryData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name_en')) {
      context.handle(
        _nameEnMeta,
        nameEn.isAcceptableOrUnknown(data['name_en']!, _nameEnMeta),
      );
    } else if (isInserting) {
      context.missing(_nameEnMeta);
    }
    if (data.containsKey('name_bn')) {
      context.handle(
        _nameBnMeta,
        nameBn.isAcceptableOrUnknown(data['name_bn']!, _nameBnMeta),
      );
    } else if (isInserting) {
      context.missing(_nameBnMeta);
    }
    if (data.containsKey('icon')) {
      context.handle(
        _iconMeta,
        icon.isAcceptableOrUnknown(data['icon']!, _iconMeta),
      );
    }
    if (data.containsKey('color_value')) {
      context.handle(
        _colorValueMeta,
        colorValue.isAcceptableOrUnknown(data['color_value']!, _colorValueMeta),
      );
    } else if (isInserting) {
      context.missing(_colorValueMeta);
    }
    if (data.containsKey('sort_order')) {
      context.handle(
        _sortOrderMeta,
        sortOrder.isAcceptableOrUnknown(data['sort_order']!, _sortOrderMeta),
      );
    }
    if (data.containsKey('is_system')) {
      context.handle(
        _isSystemMeta,
        isSystem.isAcceptableOrUnknown(data['is_system']!, _isSystemMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AamalCategoryData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AamalCategoryData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      nameEn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name_en'],
      )!,
      nameBn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name_bn'],
      )!,
      icon: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}icon'],
      ),
      colorValue: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}color_value'],
      )!,
      sortOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sort_order'],
      )!,
      isSystem: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_system'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $AamalCategoriesTable createAlias(String alias) {
    return $AamalCategoriesTable(attachedDatabase, alias);
  }
}

class AamalCategoryData extends DataClass
    implements Insertable<AamalCategoryData> {
  final int id;
  final String nameEn;
  final String nameBn;
  final String? icon;
  final int colorValue;
  final int sortOrder;
  final bool isSystem;
  final DateTime createdAt;
  const AamalCategoryData({
    required this.id,
    required this.nameEn,
    required this.nameBn,
    this.icon,
    required this.colorValue,
    required this.sortOrder,
    required this.isSystem,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name_en'] = Variable<String>(nameEn);
    map['name_bn'] = Variable<String>(nameBn);
    if (!nullToAbsent || icon != null) {
      map['icon'] = Variable<String>(icon);
    }
    map['color_value'] = Variable<int>(colorValue);
    map['sort_order'] = Variable<int>(sortOrder);
    map['is_system'] = Variable<bool>(isSystem);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  AamalCategoriesCompanion toCompanion(bool nullToAbsent) {
    return AamalCategoriesCompanion(
      id: Value(id),
      nameEn: Value(nameEn),
      nameBn: Value(nameBn),
      icon: icon == null && nullToAbsent ? const Value.absent() : Value(icon),
      colorValue: Value(colorValue),
      sortOrder: Value(sortOrder),
      isSystem: Value(isSystem),
      createdAt: Value(createdAt),
    );
  }

  factory AamalCategoryData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AamalCategoryData(
      id: serializer.fromJson<int>(json['id']),
      nameEn: serializer.fromJson<String>(json['nameEn']),
      nameBn: serializer.fromJson<String>(json['nameBn']),
      icon: serializer.fromJson<String?>(json['icon']),
      colorValue: serializer.fromJson<int>(json['colorValue']),
      sortOrder: serializer.fromJson<int>(json['sortOrder']),
      isSystem: serializer.fromJson<bool>(json['isSystem']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'nameEn': serializer.toJson<String>(nameEn),
      'nameBn': serializer.toJson<String>(nameBn),
      'icon': serializer.toJson<String?>(icon),
      'colorValue': serializer.toJson<int>(colorValue),
      'sortOrder': serializer.toJson<int>(sortOrder),
      'isSystem': serializer.toJson<bool>(isSystem),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  AamalCategoryData copyWith({
    int? id,
    String? nameEn,
    String? nameBn,
    Value<String?> icon = const Value.absent(),
    int? colorValue,
    int? sortOrder,
    bool? isSystem,
    DateTime? createdAt,
  }) => AamalCategoryData(
    id: id ?? this.id,
    nameEn: nameEn ?? this.nameEn,
    nameBn: nameBn ?? this.nameBn,
    icon: icon.present ? icon.value : this.icon,
    colorValue: colorValue ?? this.colorValue,
    sortOrder: sortOrder ?? this.sortOrder,
    isSystem: isSystem ?? this.isSystem,
    createdAt: createdAt ?? this.createdAt,
  );
  AamalCategoryData copyWithCompanion(AamalCategoriesCompanion data) {
    return AamalCategoryData(
      id: data.id.present ? data.id.value : this.id,
      nameEn: data.nameEn.present ? data.nameEn.value : this.nameEn,
      nameBn: data.nameBn.present ? data.nameBn.value : this.nameBn,
      icon: data.icon.present ? data.icon.value : this.icon,
      colorValue: data.colorValue.present
          ? data.colorValue.value
          : this.colorValue,
      sortOrder: data.sortOrder.present ? data.sortOrder.value : this.sortOrder,
      isSystem: data.isSystem.present ? data.isSystem.value : this.isSystem,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AamalCategoryData(')
          ..write('id: $id, ')
          ..write('nameEn: $nameEn, ')
          ..write('nameBn: $nameBn, ')
          ..write('icon: $icon, ')
          ..write('colorValue: $colorValue, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('isSystem: $isSystem, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    nameEn,
    nameBn,
    icon,
    colorValue,
    sortOrder,
    isSystem,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AamalCategoryData &&
          other.id == this.id &&
          other.nameEn == this.nameEn &&
          other.nameBn == this.nameBn &&
          other.icon == this.icon &&
          other.colorValue == this.colorValue &&
          other.sortOrder == this.sortOrder &&
          other.isSystem == this.isSystem &&
          other.createdAt == this.createdAt);
}

class AamalCategoriesCompanion extends UpdateCompanion<AamalCategoryData> {
  final Value<int> id;
  final Value<String> nameEn;
  final Value<String> nameBn;
  final Value<String?> icon;
  final Value<int> colorValue;
  final Value<int> sortOrder;
  final Value<bool> isSystem;
  final Value<DateTime> createdAt;
  const AamalCategoriesCompanion({
    this.id = const Value.absent(),
    this.nameEn = const Value.absent(),
    this.nameBn = const Value.absent(),
    this.icon = const Value.absent(),
    this.colorValue = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.isSystem = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  AamalCategoriesCompanion.insert({
    this.id = const Value.absent(),
    required String nameEn,
    required String nameBn,
    this.icon = const Value.absent(),
    required int colorValue,
    this.sortOrder = const Value.absent(),
    this.isSystem = const Value.absent(),
    required DateTime createdAt,
  }) : nameEn = Value(nameEn),
       nameBn = Value(nameBn),
       colorValue = Value(colorValue),
       createdAt = Value(createdAt);
  static Insertable<AamalCategoryData> custom({
    Expression<int>? id,
    Expression<String>? nameEn,
    Expression<String>? nameBn,
    Expression<String>? icon,
    Expression<int>? colorValue,
    Expression<int>? sortOrder,
    Expression<bool>? isSystem,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (nameEn != null) 'name_en': nameEn,
      if (nameBn != null) 'name_bn': nameBn,
      if (icon != null) 'icon': icon,
      if (colorValue != null) 'color_value': colorValue,
      if (sortOrder != null) 'sort_order': sortOrder,
      if (isSystem != null) 'is_system': isSystem,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  AamalCategoriesCompanion copyWith({
    Value<int>? id,
    Value<String>? nameEn,
    Value<String>? nameBn,
    Value<String?>? icon,
    Value<int>? colorValue,
    Value<int>? sortOrder,
    Value<bool>? isSystem,
    Value<DateTime>? createdAt,
  }) {
    return AamalCategoriesCompanion(
      id: id ?? this.id,
      nameEn: nameEn ?? this.nameEn,
      nameBn: nameBn ?? this.nameBn,
      icon: icon ?? this.icon,
      colorValue: colorValue ?? this.colorValue,
      sortOrder: sortOrder ?? this.sortOrder,
      isSystem: isSystem ?? this.isSystem,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (nameEn.present) {
      map['name_en'] = Variable<String>(nameEn.value);
    }
    if (nameBn.present) {
      map['name_bn'] = Variable<String>(nameBn.value);
    }
    if (icon.present) {
      map['icon'] = Variable<String>(icon.value);
    }
    if (colorValue.present) {
      map['color_value'] = Variable<int>(colorValue.value);
    }
    if (sortOrder.present) {
      map['sort_order'] = Variable<int>(sortOrder.value);
    }
    if (isSystem.present) {
      map['is_system'] = Variable<bool>(isSystem.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AamalCategoriesCompanion(')
          ..write('id: $id, ')
          ..write('nameEn: $nameEn, ')
          ..write('nameBn: $nameBn, ')
          ..write('icon: $icon, ')
          ..write('colorValue: $colorValue, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('isSystem: $isSystem, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $AamalTasksTable extends AamalTasks
    with TableInfo<$AamalTasksTable, AamalTaskData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AamalTasksTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _categoryIdMeta = const VerificationMeta(
    'categoryId',
  );
  @override
  late final GeneratedColumn<int> categoryId = GeneratedColumn<int>(
    'category_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _nameEnMeta = const VerificationMeta('nameEn');
  @override
  late final GeneratedColumn<String> nameEn = GeneratedColumn<String>(
    'name_en',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameBnMeta = const VerificationMeta('nameBn');
  @override
  late final GeneratedColumn<String> nameBn = GeneratedColumn<String>(
    'name_bn',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _descriptionEnMeta = const VerificationMeta(
    'descriptionEn',
  );
  @override
  late final GeneratedColumn<String> descriptionEn = GeneratedColumn<String>(
    'description_en',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _descriptionBnMeta = const VerificationMeta(
    'descriptionBn',
  );
  @override
  late final GeneratedColumn<String> descriptionBn = GeneratedColumn<String>(
    'description_bn',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _imagePathMeta = const VerificationMeta(
    'imagePath',
  );
  @override
  late final GeneratedColumn<String> imagePath = GeneratedColumn<String>(
    'image_path',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _recurrenceTypeMeta = const VerificationMeta(
    'recurrenceType',
  );
  @override
  late final GeneratedColumn<int> recurrenceType = GeneratedColumn<int>(
    'recurrence_type',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _isSystemMeta = const VerificationMeta(
    'isSystem',
  );
  @override
  late final GeneratedColumn<bool> isSystem = GeneratedColumn<bool>(
    'is_system',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_system" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _isEnabledMeta = const VerificationMeta(
    'isEnabled',
  );
  @override
  late final GeneratedColumn<bool> isEnabled = GeneratedColumn<bool>(
    'is_enabled',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_enabled" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _sortOrderMeta = const VerificationMeta(
    'sortOrder',
  );
  @override
  late final GeneratedColumn<int> sortOrder = GeneratedColumn<int>(
    'sort_order',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _reminderHourMeta = const VerificationMeta(
    'reminderHour',
  );
  @override
  late final GeneratedColumn<int> reminderHour = GeneratedColumn<int>(
    'reminder_hour',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _reminderMinuteMeta = const VerificationMeta(
    'reminderMinute',
  );
  @override
  late final GeneratedColumn<int> reminderMinute = GeneratedColumn<int>(
    'reminder_minute',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _reminderEnabledMeta = const VerificationMeta(
    'reminderEnabled',
  );
  @override
  late final GeneratedColumn<bool> reminderEnabled = GeneratedColumn<bool>(
    'reminder_enabled',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("reminder_enabled" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    categoryId,
    nameEn,
    nameBn,
    descriptionEn,
    descriptionBn,
    imagePath,
    recurrenceType,
    isSystem,
    isEnabled,
    sortOrder,
    reminderHour,
    reminderMinute,
    reminderEnabled,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'aamal_tasks';
  @override
  VerificationContext validateIntegrity(
    Insertable<AamalTaskData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('category_id')) {
      context.handle(
        _categoryIdMeta,
        categoryId.isAcceptableOrUnknown(data['category_id']!, _categoryIdMeta),
      );
    }
    if (data.containsKey('name_en')) {
      context.handle(
        _nameEnMeta,
        nameEn.isAcceptableOrUnknown(data['name_en']!, _nameEnMeta),
      );
    } else if (isInserting) {
      context.missing(_nameEnMeta);
    }
    if (data.containsKey('name_bn')) {
      context.handle(
        _nameBnMeta,
        nameBn.isAcceptableOrUnknown(data['name_bn']!, _nameBnMeta),
      );
    } else if (isInserting) {
      context.missing(_nameBnMeta);
    }
    if (data.containsKey('description_en')) {
      context.handle(
        _descriptionEnMeta,
        descriptionEn.isAcceptableOrUnknown(
          data['description_en']!,
          _descriptionEnMeta,
        ),
      );
    }
    if (data.containsKey('description_bn')) {
      context.handle(
        _descriptionBnMeta,
        descriptionBn.isAcceptableOrUnknown(
          data['description_bn']!,
          _descriptionBnMeta,
        ),
      );
    }
    if (data.containsKey('image_path')) {
      context.handle(
        _imagePathMeta,
        imagePath.isAcceptableOrUnknown(data['image_path']!, _imagePathMeta),
      );
    }
    if (data.containsKey('recurrence_type')) {
      context.handle(
        _recurrenceTypeMeta,
        recurrenceType.isAcceptableOrUnknown(
          data['recurrence_type']!,
          _recurrenceTypeMeta,
        ),
      );
    }
    if (data.containsKey('is_system')) {
      context.handle(
        _isSystemMeta,
        isSystem.isAcceptableOrUnknown(data['is_system']!, _isSystemMeta),
      );
    }
    if (data.containsKey('is_enabled')) {
      context.handle(
        _isEnabledMeta,
        isEnabled.isAcceptableOrUnknown(data['is_enabled']!, _isEnabledMeta),
      );
    }
    if (data.containsKey('sort_order')) {
      context.handle(
        _sortOrderMeta,
        sortOrder.isAcceptableOrUnknown(data['sort_order']!, _sortOrderMeta),
      );
    }
    if (data.containsKey('reminder_hour')) {
      context.handle(
        _reminderHourMeta,
        reminderHour.isAcceptableOrUnknown(
          data['reminder_hour']!,
          _reminderHourMeta,
        ),
      );
    }
    if (data.containsKey('reminder_minute')) {
      context.handle(
        _reminderMinuteMeta,
        reminderMinute.isAcceptableOrUnknown(
          data['reminder_minute']!,
          _reminderMinuteMeta,
        ),
      );
    }
    if (data.containsKey('reminder_enabled')) {
      context.handle(
        _reminderEnabledMeta,
        reminderEnabled.isAcceptableOrUnknown(
          data['reminder_enabled']!,
          _reminderEnabledMeta,
        ),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AamalTaskData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AamalTaskData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      categoryId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}category_id'],
      ),
      nameEn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name_en'],
      )!,
      nameBn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name_bn'],
      )!,
      descriptionEn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description_en'],
      ),
      descriptionBn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description_bn'],
      ),
      imagePath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}image_path'],
      ),
      recurrenceType: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}recurrence_type'],
      )!,
      isSystem: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_system'],
      )!,
      isEnabled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_enabled'],
      )!,
      sortOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sort_order'],
      )!,
      reminderHour: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}reminder_hour'],
      ),
      reminderMinute: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}reminder_minute'],
      ),
      reminderEnabled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}reminder_enabled'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $AamalTasksTable createAlias(String alias) {
    return $AamalTasksTable(attachedDatabase, alias);
  }
}

class AamalTaskData extends DataClass implements Insertable<AamalTaskData> {
  final int id;
  final int? categoryId;
  final String nameEn;
  final String nameBn;
  final String? descriptionEn;
  final String? descriptionBn;
  final String? imagePath;
  final int recurrenceType;
  final bool isSystem;
  final bool isEnabled;
  final int sortOrder;
  final int? reminderHour;
  final int? reminderMinute;
  final bool reminderEnabled;
  final DateTime createdAt;
  const AamalTaskData({
    required this.id,
    this.categoryId,
    required this.nameEn,
    required this.nameBn,
    this.descriptionEn,
    this.descriptionBn,
    this.imagePath,
    required this.recurrenceType,
    required this.isSystem,
    required this.isEnabled,
    required this.sortOrder,
    this.reminderHour,
    this.reminderMinute,
    required this.reminderEnabled,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    if (!nullToAbsent || categoryId != null) {
      map['category_id'] = Variable<int>(categoryId);
    }
    map['name_en'] = Variable<String>(nameEn);
    map['name_bn'] = Variable<String>(nameBn);
    if (!nullToAbsent || descriptionEn != null) {
      map['description_en'] = Variable<String>(descriptionEn);
    }
    if (!nullToAbsent || descriptionBn != null) {
      map['description_bn'] = Variable<String>(descriptionBn);
    }
    if (!nullToAbsent || imagePath != null) {
      map['image_path'] = Variable<String>(imagePath);
    }
    map['recurrence_type'] = Variable<int>(recurrenceType);
    map['is_system'] = Variable<bool>(isSystem);
    map['is_enabled'] = Variable<bool>(isEnabled);
    map['sort_order'] = Variable<int>(sortOrder);
    if (!nullToAbsent || reminderHour != null) {
      map['reminder_hour'] = Variable<int>(reminderHour);
    }
    if (!nullToAbsent || reminderMinute != null) {
      map['reminder_minute'] = Variable<int>(reminderMinute);
    }
    map['reminder_enabled'] = Variable<bool>(reminderEnabled);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  AamalTasksCompanion toCompanion(bool nullToAbsent) {
    return AamalTasksCompanion(
      id: Value(id),
      categoryId: categoryId == null && nullToAbsent
          ? const Value.absent()
          : Value(categoryId),
      nameEn: Value(nameEn),
      nameBn: Value(nameBn),
      descriptionEn: descriptionEn == null && nullToAbsent
          ? const Value.absent()
          : Value(descriptionEn),
      descriptionBn: descriptionBn == null && nullToAbsent
          ? const Value.absent()
          : Value(descriptionBn),
      imagePath: imagePath == null && nullToAbsent
          ? const Value.absent()
          : Value(imagePath),
      recurrenceType: Value(recurrenceType),
      isSystem: Value(isSystem),
      isEnabled: Value(isEnabled),
      sortOrder: Value(sortOrder),
      reminderHour: reminderHour == null && nullToAbsent
          ? const Value.absent()
          : Value(reminderHour),
      reminderMinute: reminderMinute == null && nullToAbsent
          ? const Value.absent()
          : Value(reminderMinute),
      reminderEnabled: Value(reminderEnabled),
      createdAt: Value(createdAt),
    );
  }

  factory AamalTaskData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AamalTaskData(
      id: serializer.fromJson<int>(json['id']),
      categoryId: serializer.fromJson<int?>(json['categoryId']),
      nameEn: serializer.fromJson<String>(json['nameEn']),
      nameBn: serializer.fromJson<String>(json['nameBn']),
      descriptionEn: serializer.fromJson<String?>(json['descriptionEn']),
      descriptionBn: serializer.fromJson<String?>(json['descriptionBn']),
      imagePath: serializer.fromJson<String?>(json['imagePath']),
      recurrenceType: serializer.fromJson<int>(json['recurrenceType']),
      isSystem: serializer.fromJson<bool>(json['isSystem']),
      isEnabled: serializer.fromJson<bool>(json['isEnabled']),
      sortOrder: serializer.fromJson<int>(json['sortOrder']),
      reminderHour: serializer.fromJson<int?>(json['reminderHour']),
      reminderMinute: serializer.fromJson<int?>(json['reminderMinute']),
      reminderEnabled: serializer.fromJson<bool>(json['reminderEnabled']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'categoryId': serializer.toJson<int?>(categoryId),
      'nameEn': serializer.toJson<String>(nameEn),
      'nameBn': serializer.toJson<String>(nameBn),
      'descriptionEn': serializer.toJson<String?>(descriptionEn),
      'descriptionBn': serializer.toJson<String?>(descriptionBn),
      'imagePath': serializer.toJson<String?>(imagePath),
      'recurrenceType': serializer.toJson<int>(recurrenceType),
      'isSystem': serializer.toJson<bool>(isSystem),
      'isEnabled': serializer.toJson<bool>(isEnabled),
      'sortOrder': serializer.toJson<int>(sortOrder),
      'reminderHour': serializer.toJson<int?>(reminderHour),
      'reminderMinute': serializer.toJson<int?>(reminderMinute),
      'reminderEnabled': serializer.toJson<bool>(reminderEnabled),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  AamalTaskData copyWith({
    int? id,
    Value<int?> categoryId = const Value.absent(),
    String? nameEn,
    String? nameBn,
    Value<String?> descriptionEn = const Value.absent(),
    Value<String?> descriptionBn = const Value.absent(),
    Value<String?> imagePath = const Value.absent(),
    int? recurrenceType,
    bool? isSystem,
    bool? isEnabled,
    int? sortOrder,
    Value<int?> reminderHour = const Value.absent(),
    Value<int?> reminderMinute = const Value.absent(),
    bool? reminderEnabled,
    DateTime? createdAt,
  }) => AamalTaskData(
    id: id ?? this.id,
    categoryId: categoryId.present ? categoryId.value : this.categoryId,
    nameEn: nameEn ?? this.nameEn,
    nameBn: nameBn ?? this.nameBn,
    descriptionEn: descriptionEn.present
        ? descriptionEn.value
        : this.descriptionEn,
    descriptionBn: descriptionBn.present
        ? descriptionBn.value
        : this.descriptionBn,
    imagePath: imagePath.present ? imagePath.value : this.imagePath,
    recurrenceType: recurrenceType ?? this.recurrenceType,
    isSystem: isSystem ?? this.isSystem,
    isEnabled: isEnabled ?? this.isEnabled,
    sortOrder: sortOrder ?? this.sortOrder,
    reminderHour: reminderHour.present ? reminderHour.value : this.reminderHour,
    reminderMinute: reminderMinute.present
        ? reminderMinute.value
        : this.reminderMinute,
    reminderEnabled: reminderEnabled ?? this.reminderEnabled,
    createdAt: createdAt ?? this.createdAt,
  );
  AamalTaskData copyWithCompanion(AamalTasksCompanion data) {
    return AamalTaskData(
      id: data.id.present ? data.id.value : this.id,
      categoryId: data.categoryId.present
          ? data.categoryId.value
          : this.categoryId,
      nameEn: data.nameEn.present ? data.nameEn.value : this.nameEn,
      nameBn: data.nameBn.present ? data.nameBn.value : this.nameBn,
      descriptionEn: data.descriptionEn.present
          ? data.descriptionEn.value
          : this.descriptionEn,
      descriptionBn: data.descriptionBn.present
          ? data.descriptionBn.value
          : this.descriptionBn,
      imagePath: data.imagePath.present ? data.imagePath.value : this.imagePath,
      recurrenceType: data.recurrenceType.present
          ? data.recurrenceType.value
          : this.recurrenceType,
      isSystem: data.isSystem.present ? data.isSystem.value : this.isSystem,
      isEnabled: data.isEnabled.present ? data.isEnabled.value : this.isEnabled,
      sortOrder: data.sortOrder.present ? data.sortOrder.value : this.sortOrder,
      reminderHour: data.reminderHour.present
          ? data.reminderHour.value
          : this.reminderHour,
      reminderMinute: data.reminderMinute.present
          ? data.reminderMinute.value
          : this.reminderMinute,
      reminderEnabled: data.reminderEnabled.present
          ? data.reminderEnabled.value
          : this.reminderEnabled,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AamalTaskData(')
          ..write('id: $id, ')
          ..write('categoryId: $categoryId, ')
          ..write('nameEn: $nameEn, ')
          ..write('nameBn: $nameBn, ')
          ..write('descriptionEn: $descriptionEn, ')
          ..write('descriptionBn: $descriptionBn, ')
          ..write('imagePath: $imagePath, ')
          ..write('recurrenceType: $recurrenceType, ')
          ..write('isSystem: $isSystem, ')
          ..write('isEnabled: $isEnabled, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('reminderHour: $reminderHour, ')
          ..write('reminderMinute: $reminderMinute, ')
          ..write('reminderEnabled: $reminderEnabled, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    categoryId,
    nameEn,
    nameBn,
    descriptionEn,
    descriptionBn,
    imagePath,
    recurrenceType,
    isSystem,
    isEnabled,
    sortOrder,
    reminderHour,
    reminderMinute,
    reminderEnabled,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AamalTaskData &&
          other.id == this.id &&
          other.categoryId == this.categoryId &&
          other.nameEn == this.nameEn &&
          other.nameBn == this.nameBn &&
          other.descriptionEn == this.descriptionEn &&
          other.descriptionBn == this.descriptionBn &&
          other.imagePath == this.imagePath &&
          other.recurrenceType == this.recurrenceType &&
          other.isSystem == this.isSystem &&
          other.isEnabled == this.isEnabled &&
          other.sortOrder == this.sortOrder &&
          other.reminderHour == this.reminderHour &&
          other.reminderMinute == this.reminderMinute &&
          other.reminderEnabled == this.reminderEnabled &&
          other.createdAt == this.createdAt);
}

class AamalTasksCompanion extends UpdateCompanion<AamalTaskData> {
  final Value<int> id;
  final Value<int?> categoryId;
  final Value<String> nameEn;
  final Value<String> nameBn;
  final Value<String?> descriptionEn;
  final Value<String?> descriptionBn;
  final Value<String?> imagePath;
  final Value<int> recurrenceType;
  final Value<bool> isSystem;
  final Value<bool> isEnabled;
  final Value<int> sortOrder;
  final Value<int?> reminderHour;
  final Value<int?> reminderMinute;
  final Value<bool> reminderEnabled;
  final Value<DateTime> createdAt;
  const AamalTasksCompanion({
    this.id = const Value.absent(),
    this.categoryId = const Value.absent(),
    this.nameEn = const Value.absent(),
    this.nameBn = const Value.absent(),
    this.descriptionEn = const Value.absent(),
    this.descriptionBn = const Value.absent(),
    this.imagePath = const Value.absent(),
    this.recurrenceType = const Value.absent(),
    this.isSystem = const Value.absent(),
    this.isEnabled = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.reminderHour = const Value.absent(),
    this.reminderMinute = const Value.absent(),
    this.reminderEnabled = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  AamalTasksCompanion.insert({
    this.id = const Value.absent(),
    this.categoryId = const Value.absent(),
    required String nameEn,
    required String nameBn,
    this.descriptionEn = const Value.absent(),
    this.descriptionBn = const Value.absent(),
    this.imagePath = const Value.absent(),
    this.recurrenceType = const Value.absent(),
    this.isSystem = const Value.absent(),
    this.isEnabled = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.reminderHour = const Value.absent(),
    this.reminderMinute = const Value.absent(),
    this.reminderEnabled = const Value.absent(),
    required DateTime createdAt,
  }) : nameEn = Value(nameEn),
       nameBn = Value(nameBn),
       createdAt = Value(createdAt);
  static Insertable<AamalTaskData> custom({
    Expression<int>? id,
    Expression<int>? categoryId,
    Expression<String>? nameEn,
    Expression<String>? nameBn,
    Expression<String>? descriptionEn,
    Expression<String>? descriptionBn,
    Expression<String>? imagePath,
    Expression<int>? recurrenceType,
    Expression<bool>? isSystem,
    Expression<bool>? isEnabled,
    Expression<int>? sortOrder,
    Expression<int>? reminderHour,
    Expression<int>? reminderMinute,
    Expression<bool>? reminderEnabled,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (categoryId != null) 'category_id': categoryId,
      if (nameEn != null) 'name_en': nameEn,
      if (nameBn != null) 'name_bn': nameBn,
      if (descriptionEn != null) 'description_en': descriptionEn,
      if (descriptionBn != null) 'description_bn': descriptionBn,
      if (imagePath != null) 'image_path': imagePath,
      if (recurrenceType != null) 'recurrence_type': recurrenceType,
      if (isSystem != null) 'is_system': isSystem,
      if (isEnabled != null) 'is_enabled': isEnabled,
      if (sortOrder != null) 'sort_order': sortOrder,
      if (reminderHour != null) 'reminder_hour': reminderHour,
      if (reminderMinute != null) 'reminder_minute': reminderMinute,
      if (reminderEnabled != null) 'reminder_enabled': reminderEnabled,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  AamalTasksCompanion copyWith({
    Value<int>? id,
    Value<int?>? categoryId,
    Value<String>? nameEn,
    Value<String>? nameBn,
    Value<String?>? descriptionEn,
    Value<String?>? descriptionBn,
    Value<String?>? imagePath,
    Value<int>? recurrenceType,
    Value<bool>? isSystem,
    Value<bool>? isEnabled,
    Value<int>? sortOrder,
    Value<int?>? reminderHour,
    Value<int?>? reminderMinute,
    Value<bool>? reminderEnabled,
    Value<DateTime>? createdAt,
  }) {
    return AamalTasksCompanion(
      id: id ?? this.id,
      categoryId: categoryId ?? this.categoryId,
      nameEn: nameEn ?? this.nameEn,
      nameBn: nameBn ?? this.nameBn,
      descriptionEn: descriptionEn ?? this.descriptionEn,
      descriptionBn: descriptionBn ?? this.descriptionBn,
      imagePath: imagePath ?? this.imagePath,
      recurrenceType: recurrenceType ?? this.recurrenceType,
      isSystem: isSystem ?? this.isSystem,
      isEnabled: isEnabled ?? this.isEnabled,
      sortOrder: sortOrder ?? this.sortOrder,
      reminderHour: reminderHour ?? this.reminderHour,
      reminderMinute: reminderMinute ?? this.reminderMinute,
      reminderEnabled: reminderEnabled ?? this.reminderEnabled,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (categoryId.present) {
      map['category_id'] = Variable<int>(categoryId.value);
    }
    if (nameEn.present) {
      map['name_en'] = Variable<String>(nameEn.value);
    }
    if (nameBn.present) {
      map['name_bn'] = Variable<String>(nameBn.value);
    }
    if (descriptionEn.present) {
      map['description_en'] = Variable<String>(descriptionEn.value);
    }
    if (descriptionBn.present) {
      map['description_bn'] = Variable<String>(descriptionBn.value);
    }
    if (imagePath.present) {
      map['image_path'] = Variable<String>(imagePath.value);
    }
    if (recurrenceType.present) {
      map['recurrence_type'] = Variable<int>(recurrenceType.value);
    }
    if (isSystem.present) {
      map['is_system'] = Variable<bool>(isSystem.value);
    }
    if (isEnabled.present) {
      map['is_enabled'] = Variable<bool>(isEnabled.value);
    }
    if (sortOrder.present) {
      map['sort_order'] = Variable<int>(sortOrder.value);
    }
    if (reminderHour.present) {
      map['reminder_hour'] = Variable<int>(reminderHour.value);
    }
    if (reminderMinute.present) {
      map['reminder_minute'] = Variable<int>(reminderMinute.value);
    }
    if (reminderEnabled.present) {
      map['reminder_enabled'] = Variable<bool>(reminderEnabled.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AamalTasksCompanion(')
          ..write('id: $id, ')
          ..write('categoryId: $categoryId, ')
          ..write('nameEn: $nameEn, ')
          ..write('nameBn: $nameBn, ')
          ..write('descriptionEn: $descriptionEn, ')
          ..write('descriptionBn: $descriptionBn, ')
          ..write('imagePath: $imagePath, ')
          ..write('recurrenceType: $recurrenceType, ')
          ..write('isSystem: $isSystem, ')
          ..write('isEnabled: $isEnabled, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('reminderHour: $reminderHour, ')
          ..write('reminderMinute: $reminderMinute, ')
          ..write('reminderEnabled: $reminderEnabled, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $AamalCompletionsTable extends AamalCompletions
    with TableInfo<$AamalCompletionsTable, AamalCompletionData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AamalCompletionsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _taskIdMeta = const VerificationMeta('taskId');
  @override
  late final GeneratedColumn<int> taskId = GeneratedColumn<int>(
    'task_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dateKeyMeta = const VerificationMeta(
    'dateKey',
  );
  @override
  late final GeneratedColumn<int> dateKey = GeneratedColumn<int>(
    'date_key',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<int> status = GeneratedColumn<int>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _completedAtMeta = const VerificationMeta(
    'completedAt',
  );
  @override
  late final GeneratedColumn<DateTime> completedAt = GeneratedColumn<DateTime>(
    'completed_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    taskId,
    dateKey,
    status,
    completedAt,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'aamal_completions';
  @override
  VerificationContext validateIntegrity(
    Insertable<AamalCompletionData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('task_id')) {
      context.handle(
        _taskIdMeta,
        taskId.isAcceptableOrUnknown(data['task_id']!, _taskIdMeta),
      );
    } else if (isInserting) {
      context.missing(_taskIdMeta);
    }
    if (data.containsKey('date_key')) {
      context.handle(
        _dateKeyMeta,
        dateKey.isAcceptableOrUnknown(data['date_key']!, _dateKeyMeta),
      );
    } else if (isInserting) {
      context.missing(_dateKeyMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    if (data.containsKey('completed_at')) {
      context.handle(
        _completedAtMeta,
        completedAt.isAcceptableOrUnknown(
          data['completed_at']!,
          _completedAtMeta,
        ),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {taskId, dateKey},
  ];
  @override
  AamalCompletionData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AamalCompletionData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      taskId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}task_id'],
      )!,
      dateKey: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}date_key'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}status'],
      )!,
      completedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}completed_at'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $AamalCompletionsTable createAlias(String alias) {
    return $AamalCompletionsTable(attachedDatabase, alias);
  }
}

class AamalCompletionData extends DataClass
    implements Insertable<AamalCompletionData> {
  final int id;
  final int taskId;
  final int dateKey;
  final int status;
  final DateTime? completedAt;
  final DateTime createdAt;
  const AamalCompletionData({
    required this.id,
    required this.taskId,
    required this.dateKey,
    required this.status,
    this.completedAt,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['task_id'] = Variable<int>(taskId);
    map['date_key'] = Variable<int>(dateKey);
    map['status'] = Variable<int>(status);
    if (!nullToAbsent || completedAt != null) {
      map['completed_at'] = Variable<DateTime>(completedAt);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  AamalCompletionsCompanion toCompanion(bool nullToAbsent) {
    return AamalCompletionsCompanion(
      id: Value(id),
      taskId: Value(taskId),
      dateKey: Value(dateKey),
      status: Value(status),
      completedAt: completedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(completedAt),
      createdAt: Value(createdAt),
    );
  }

  factory AamalCompletionData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AamalCompletionData(
      id: serializer.fromJson<int>(json['id']),
      taskId: serializer.fromJson<int>(json['taskId']),
      dateKey: serializer.fromJson<int>(json['dateKey']),
      status: serializer.fromJson<int>(json['status']),
      completedAt: serializer.fromJson<DateTime?>(json['completedAt']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'taskId': serializer.toJson<int>(taskId),
      'dateKey': serializer.toJson<int>(dateKey),
      'status': serializer.toJson<int>(status),
      'completedAt': serializer.toJson<DateTime?>(completedAt),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  AamalCompletionData copyWith({
    int? id,
    int? taskId,
    int? dateKey,
    int? status,
    Value<DateTime?> completedAt = const Value.absent(),
    DateTime? createdAt,
  }) => AamalCompletionData(
    id: id ?? this.id,
    taskId: taskId ?? this.taskId,
    dateKey: dateKey ?? this.dateKey,
    status: status ?? this.status,
    completedAt: completedAt.present ? completedAt.value : this.completedAt,
    createdAt: createdAt ?? this.createdAt,
  );
  AamalCompletionData copyWithCompanion(AamalCompletionsCompanion data) {
    return AamalCompletionData(
      id: data.id.present ? data.id.value : this.id,
      taskId: data.taskId.present ? data.taskId.value : this.taskId,
      dateKey: data.dateKey.present ? data.dateKey.value : this.dateKey,
      status: data.status.present ? data.status.value : this.status,
      completedAt: data.completedAt.present
          ? data.completedAt.value
          : this.completedAt,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AamalCompletionData(')
          ..write('id: $id, ')
          ..write('taskId: $taskId, ')
          ..write('dateKey: $dateKey, ')
          ..write('status: $status, ')
          ..write('completedAt: $completedAt, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, taskId, dateKey, status, completedAt, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AamalCompletionData &&
          other.id == this.id &&
          other.taskId == this.taskId &&
          other.dateKey == this.dateKey &&
          other.status == this.status &&
          other.completedAt == this.completedAt &&
          other.createdAt == this.createdAt);
}

class AamalCompletionsCompanion extends UpdateCompanion<AamalCompletionData> {
  final Value<int> id;
  final Value<int> taskId;
  final Value<int> dateKey;
  final Value<int> status;
  final Value<DateTime?> completedAt;
  final Value<DateTime> createdAt;
  const AamalCompletionsCompanion({
    this.id = const Value.absent(),
    this.taskId = const Value.absent(),
    this.dateKey = const Value.absent(),
    this.status = const Value.absent(),
    this.completedAt = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  AamalCompletionsCompanion.insert({
    this.id = const Value.absent(),
    required int taskId,
    required int dateKey,
    this.status = const Value.absent(),
    this.completedAt = const Value.absent(),
    required DateTime createdAt,
  }) : taskId = Value(taskId),
       dateKey = Value(dateKey),
       createdAt = Value(createdAt);
  static Insertable<AamalCompletionData> custom({
    Expression<int>? id,
    Expression<int>? taskId,
    Expression<int>? dateKey,
    Expression<int>? status,
    Expression<DateTime>? completedAt,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (taskId != null) 'task_id': taskId,
      if (dateKey != null) 'date_key': dateKey,
      if (status != null) 'status': status,
      if (completedAt != null) 'completed_at': completedAt,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  AamalCompletionsCompanion copyWith({
    Value<int>? id,
    Value<int>? taskId,
    Value<int>? dateKey,
    Value<int>? status,
    Value<DateTime?>? completedAt,
    Value<DateTime>? createdAt,
  }) {
    return AamalCompletionsCompanion(
      id: id ?? this.id,
      taskId: taskId ?? this.taskId,
      dateKey: dateKey ?? this.dateKey,
      status: status ?? this.status,
      completedAt: completedAt ?? this.completedAt,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (taskId.present) {
      map['task_id'] = Variable<int>(taskId.value);
    }
    if (dateKey.present) {
      map['date_key'] = Variable<int>(dateKey.value);
    }
    if (status.present) {
      map['status'] = Variable<int>(status.value);
    }
    if (completedAt.present) {
      map['completed_at'] = Variable<DateTime>(completedAt.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AamalCompletionsCompanion(')
          ..write('id: $id, ')
          ..write('taskId: $taskId, ')
          ..write('dateKey: $dateKey, ')
          ..write('status: $status, ')
          ..write('completedAt: $completedAt, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $AamalChallengesTable extends AamalChallenges
    with TableInfo<$AamalChallengesTable, AamalChallengeData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AamalChallengesTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _nameEnMeta = const VerificationMeta('nameEn');
  @override
  late final GeneratedColumn<String> nameEn = GeneratedColumn<String>(
    'name_en',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameBnMeta = const VerificationMeta('nameBn');
  @override
  late final GeneratedColumn<String> nameBn = GeneratedColumn<String>(
    'name_bn',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _descriptionEnMeta = const VerificationMeta(
    'descriptionEn',
  );
  @override
  late final GeneratedColumn<String> descriptionEn = GeneratedColumn<String>(
    'description_en',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _descriptionBnMeta = const VerificationMeta(
    'descriptionBn',
  );
  @override
  late final GeneratedColumn<String> descriptionBn = GeneratedColumn<String>(
    'description_bn',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _imagePathMeta = const VerificationMeta(
    'imagePath',
  );
  @override
  late final GeneratedColumn<String> imagePath = GeneratedColumn<String>(
    'image_path',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _durationDaysMeta = const VerificationMeta(
    'durationDays',
  );
  @override
  late final GeneratedColumn<int> durationDays = GeneratedColumn<int>(
    'duration_days',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _participantCountMeta = const VerificationMeta(
    'participantCount',
  );
  @override
  late final GeneratedColumn<int> participantCount = GeneratedColumn<int>(
    'participant_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _taskIdsMeta = const VerificationMeta(
    'taskIds',
  );
  @override
  late final GeneratedColumn<String> taskIds = GeneratedColumn<String>(
    'task_ids',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isActiveMeta = const VerificationMeta(
    'isActive',
  );
  @override
  late final GeneratedColumn<bool> isActive = GeneratedColumn<bool>(
    'is_active',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_active" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    nameEn,
    nameBn,
    descriptionEn,
    descriptionBn,
    imagePath,
    durationDays,
    participantCount,
    taskIds,
    isActive,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'aamal_challenges';
  @override
  VerificationContext validateIntegrity(
    Insertable<AamalChallengeData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name_en')) {
      context.handle(
        _nameEnMeta,
        nameEn.isAcceptableOrUnknown(data['name_en']!, _nameEnMeta),
      );
    } else if (isInserting) {
      context.missing(_nameEnMeta);
    }
    if (data.containsKey('name_bn')) {
      context.handle(
        _nameBnMeta,
        nameBn.isAcceptableOrUnknown(data['name_bn']!, _nameBnMeta),
      );
    } else if (isInserting) {
      context.missing(_nameBnMeta);
    }
    if (data.containsKey('description_en')) {
      context.handle(
        _descriptionEnMeta,
        descriptionEn.isAcceptableOrUnknown(
          data['description_en']!,
          _descriptionEnMeta,
        ),
      );
    }
    if (data.containsKey('description_bn')) {
      context.handle(
        _descriptionBnMeta,
        descriptionBn.isAcceptableOrUnknown(
          data['description_bn']!,
          _descriptionBnMeta,
        ),
      );
    }
    if (data.containsKey('image_path')) {
      context.handle(
        _imagePathMeta,
        imagePath.isAcceptableOrUnknown(data['image_path']!, _imagePathMeta),
      );
    }
    if (data.containsKey('duration_days')) {
      context.handle(
        _durationDaysMeta,
        durationDays.isAcceptableOrUnknown(
          data['duration_days']!,
          _durationDaysMeta,
        ),
      );
    }
    if (data.containsKey('participant_count')) {
      context.handle(
        _participantCountMeta,
        participantCount.isAcceptableOrUnknown(
          data['participant_count']!,
          _participantCountMeta,
        ),
      );
    }
    if (data.containsKey('task_ids')) {
      context.handle(
        _taskIdsMeta,
        taskIds.isAcceptableOrUnknown(data['task_ids']!, _taskIdsMeta),
      );
    }
    if (data.containsKey('is_active')) {
      context.handle(
        _isActiveMeta,
        isActive.isAcceptableOrUnknown(data['is_active']!, _isActiveMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AamalChallengeData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AamalChallengeData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      nameEn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name_en'],
      )!,
      nameBn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name_bn'],
      )!,
      descriptionEn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description_en'],
      ),
      descriptionBn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description_bn'],
      ),
      imagePath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}image_path'],
      ),
      durationDays: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}duration_days'],
      ),
      participantCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}participant_count'],
      )!,
      taskIds: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}task_ids'],
      ),
      isActive: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_active'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $AamalChallengesTable createAlias(String alias) {
    return $AamalChallengesTable(attachedDatabase, alias);
  }
}

class AamalChallengeData extends DataClass
    implements Insertable<AamalChallengeData> {
  final int id;
  final String nameEn;
  final String nameBn;
  final String? descriptionEn;
  final String? descriptionBn;
  final String? imagePath;
  final int? durationDays;
  final int participantCount;
  final String? taskIds;
  final bool isActive;
  final DateTime createdAt;
  const AamalChallengeData({
    required this.id,
    required this.nameEn,
    required this.nameBn,
    this.descriptionEn,
    this.descriptionBn,
    this.imagePath,
    this.durationDays,
    required this.participantCount,
    this.taskIds,
    required this.isActive,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name_en'] = Variable<String>(nameEn);
    map['name_bn'] = Variable<String>(nameBn);
    if (!nullToAbsent || descriptionEn != null) {
      map['description_en'] = Variable<String>(descriptionEn);
    }
    if (!nullToAbsent || descriptionBn != null) {
      map['description_bn'] = Variable<String>(descriptionBn);
    }
    if (!nullToAbsent || imagePath != null) {
      map['image_path'] = Variable<String>(imagePath);
    }
    if (!nullToAbsent || durationDays != null) {
      map['duration_days'] = Variable<int>(durationDays);
    }
    map['participant_count'] = Variable<int>(participantCount);
    if (!nullToAbsent || taskIds != null) {
      map['task_ids'] = Variable<String>(taskIds);
    }
    map['is_active'] = Variable<bool>(isActive);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  AamalChallengesCompanion toCompanion(bool nullToAbsent) {
    return AamalChallengesCompanion(
      id: Value(id),
      nameEn: Value(nameEn),
      nameBn: Value(nameBn),
      descriptionEn: descriptionEn == null && nullToAbsent
          ? const Value.absent()
          : Value(descriptionEn),
      descriptionBn: descriptionBn == null && nullToAbsent
          ? const Value.absent()
          : Value(descriptionBn),
      imagePath: imagePath == null && nullToAbsent
          ? const Value.absent()
          : Value(imagePath),
      durationDays: durationDays == null && nullToAbsent
          ? const Value.absent()
          : Value(durationDays),
      participantCount: Value(participantCount),
      taskIds: taskIds == null && nullToAbsent
          ? const Value.absent()
          : Value(taskIds),
      isActive: Value(isActive),
      createdAt: Value(createdAt),
    );
  }

  factory AamalChallengeData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AamalChallengeData(
      id: serializer.fromJson<int>(json['id']),
      nameEn: serializer.fromJson<String>(json['nameEn']),
      nameBn: serializer.fromJson<String>(json['nameBn']),
      descriptionEn: serializer.fromJson<String?>(json['descriptionEn']),
      descriptionBn: serializer.fromJson<String?>(json['descriptionBn']),
      imagePath: serializer.fromJson<String?>(json['imagePath']),
      durationDays: serializer.fromJson<int?>(json['durationDays']),
      participantCount: serializer.fromJson<int>(json['participantCount']),
      taskIds: serializer.fromJson<String?>(json['taskIds']),
      isActive: serializer.fromJson<bool>(json['isActive']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'nameEn': serializer.toJson<String>(nameEn),
      'nameBn': serializer.toJson<String>(nameBn),
      'descriptionEn': serializer.toJson<String?>(descriptionEn),
      'descriptionBn': serializer.toJson<String?>(descriptionBn),
      'imagePath': serializer.toJson<String?>(imagePath),
      'durationDays': serializer.toJson<int?>(durationDays),
      'participantCount': serializer.toJson<int>(participantCount),
      'taskIds': serializer.toJson<String?>(taskIds),
      'isActive': serializer.toJson<bool>(isActive),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  AamalChallengeData copyWith({
    int? id,
    String? nameEn,
    String? nameBn,
    Value<String?> descriptionEn = const Value.absent(),
    Value<String?> descriptionBn = const Value.absent(),
    Value<String?> imagePath = const Value.absent(),
    Value<int?> durationDays = const Value.absent(),
    int? participantCount,
    Value<String?> taskIds = const Value.absent(),
    bool? isActive,
    DateTime? createdAt,
  }) => AamalChallengeData(
    id: id ?? this.id,
    nameEn: nameEn ?? this.nameEn,
    nameBn: nameBn ?? this.nameBn,
    descriptionEn: descriptionEn.present
        ? descriptionEn.value
        : this.descriptionEn,
    descriptionBn: descriptionBn.present
        ? descriptionBn.value
        : this.descriptionBn,
    imagePath: imagePath.present ? imagePath.value : this.imagePath,
    durationDays: durationDays.present ? durationDays.value : this.durationDays,
    participantCount: participantCount ?? this.participantCount,
    taskIds: taskIds.present ? taskIds.value : this.taskIds,
    isActive: isActive ?? this.isActive,
    createdAt: createdAt ?? this.createdAt,
  );
  AamalChallengeData copyWithCompanion(AamalChallengesCompanion data) {
    return AamalChallengeData(
      id: data.id.present ? data.id.value : this.id,
      nameEn: data.nameEn.present ? data.nameEn.value : this.nameEn,
      nameBn: data.nameBn.present ? data.nameBn.value : this.nameBn,
      descriptionEn: data.descriptionEn.present
          ? data.descriptionEn.value
          : this.descriptionEn,
      descriptionBn: data.descriptionBn.present
          ? data.descriptionBn.value
          : this.descriptionBn,
      imagePath: data.imagePath.present ? data.imagePath.value : this.imagePath,
      durationDays: data.durationDays.present
          ? data.durationDays.value
          : this.durationDays,
      participantCount: data.participantCount.present
          ? data.participantCount.value
          : this.participantCount,
      taskIds: data.taskIds.present ? data.taskIds.value : this.taskIds,
      isActive: data.isActive.present ? data.isActive.value : this.isActive,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AamalChallengeData(')
          ..write('id: $id, ')
          ..write('nameEn: $nameEn, ')
          ..write('nameBn: $nameBn, ')
          ..write('descriptionEn: $descriptionEn, ')
          ..write('descriptionBn: $descriptionBn, ')
          ..write('imagePath: $imagePath, ')
          ..write('durationDays: $durationDays, ')
          ..write('participantCount: $participantCount, ')
          ..write('taskIds: $taskIds, ')
          ..write('isActive: $isActive, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    nameEn,
    nameBn,
    descriptionEn,
    descriptionBn,
    imagePath,
    durationDays,
    participantCount,
    taskIds,
    isActive,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AamalChallengeData &&
          other.id == this.id &&
          other.nameEn == this.nameEn &&
          other.nameBn == this.nameBn &&
          other.descriptionEn == this.descriptionEn &&
          other.descriptionBn == this.descriptionBn &&
          other.imagePath == this.imagePath &&
          other.durationDays == this.durationDays &&
          other.participantCount == this.participantCount &&
          other.taskIds == this.taskIds &&
          other.isActive == this.isActive &&
          other.createdAt == this.createdAt);
}

class AamalChallengesCompanion extends UpdateCompanion<AamalChallengeData> {
  final Value<int> id;
  final Value<String> nameEn;
  final Value<String> nameBn;
  final Value<String?> descriptionEn;
  final Value<String?> descriptionBn;
  final Value<String?> imagePath;
  final Value<int?> durationDays;
  final Value<int> participantCount;
  final Value<String?> taskIds;
  final Value<bool> isActive;
  final Value<DateTime> createdAt;
  const AamalChallengesCompanion({
    this.id = const Value.absent(),
    this.nameEn = const Value.absent(),
    this.nameBn = const Value.absent(),
    this.descriptionEn = const Value.absent(),
    this.descriptionBn = const Value.absent(),
    this.imagePath = const Value.absent(),
    this.durationDays = const Value.absent(),
    this.participantCount = const Value.absent(),
    this.taskIds = const Value.absent(),
    this.isActive = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  AamalChallengesCompanion.insert({
    this.id = const Value.absent(),
    required String nameEn,
    required String nameBn,
    this.descriptionEn = const Value.absent(),
    this.descriptionBn = const Value.absent(),
    this.imagePath = const Value.absent(),
    this.durationDays = const Value.absent(),
    this.participantCount = const Value.absent(),
    this.taskIds = const Value.absent(),
    this.isActive = const Value.absent(),
    required DateTime createdAt,
  }) : nameEn = Value(nameEn),
       nameBn = Value(nameBn),
       createdAt = Value(createdAt);
  static Insertable<AamalChallengeData> custom({
    Expression<int>? id,
    Expression<String>? nameEn,
    Expression<String>? nameBn,
    Expression<String>? descriptionEn,
    Expression<String>? descriptionBn,
    Expression<String>? imagePath,
    Expression<int>? durationDays,
    Expression<int>? participantCount,
    Expression<String>? taskIds,
    Expression<bool>? isActive,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (nameEn != null) 'name_en': nameEn,
      if (nameBn != null) 'name_bn': nameBn,
      if (descriptionEn != null) 'description_en': descriptionEn,
      if (descriptionBn != null) 'description_bn': descriptionBn,
      if (imagePath != null) 'image_path': imagePath,
      if (durationDays != null) 'duration_days': durationDays,
      if (participantCount != null) 'participant_count': participantCount,
      if (taskIds != null) 'task_ids': taskIds,
      if (isActive != null) 'is_active': isActive,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  AamalChallengesCompanion copyWith({
    Value<int>? id,
    Value<String>? nameEn,
    Value<String>? nameBn,
    Value<String?>? descriptionEn,
    Value<String?>? descriptionBn,
    Value<String?>? imagePath,
    Value<int?>? durationDays,
    Value<int>? participantCount,
    Value<String?>? taskIds,
    Value<bool>? isActive,
    Value<DateTime>? createdAt,
  }) {
    return AamalChallengesCompanion(
      id: id ?? this.id,
      nameEn: nameEn ?? this.nameEn,
      nameBn: nameBn ?? this.nameBn,
      descriptionEn: descriptionEn ?? this.descriptionEn,
      descriptionBn: descriptionBn ?? this.descriptionBn,
      imagePath: imagePath ?? this.imagePath,
      durationDays: durationDays ?? this.durationDays,
      participantCount: participantCount ?? this.participantCount,
      taskIds: taskIds ?? this.taskIds,
      isActive: isActive ?? this.isActive,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (nameEn.present) {
      map['name_en'] = Variable<String>(nameEn.value);
    }
    if (nameBn.present) {
      map['name_bn'] = Variable<String>(nameBn.value);
    }
    if (descriptionEn.present) {
      map['description_en'] = Variable<String>(descriptionEn.value);
    }
    if (descriptionBn.present) {
      map['description_bn'] = Variable<String>(descriptionBn.value);
    }
    if (imagePath.present) {
      map['image_path'] = Variable<String>(imagePath.value);
    }
    if (durationDays.present) {
      map['duration_days'] = Variable<int>(durationDays.value);
    }
    if (participantCount.present) {
      map['participant_count'] = Variable<int>(participantCount.value);
    }
    if (taskIds.present) {
      map['task_ids'] = Variable<String>(taskIds.value);
    }
    if (isActive.present) {
      map['is_active'] = Variable<bool>(isActive.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AamalChallengesCompanion(')
          ..write('id: $id, ')
          ..write('nameEn: $nameEn, ')
          ..write('nameBn: $nameBn, ')
          ..write('descriptionEn: $descriptionEn, ')
          ..write('descriptionBn: $descriptionBn, ')
          ..write('imagePath: $imagePath, ')
          ..write('durationDays: $durationDays, ')
          ..write('participantCount: $participantCount, ')
          ..write('taskIds: $taskIds, ')
          ..write('isActive: $isActive, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $AamalUserChallengesTable extends AamalUserChallenges
    with TableInfo<$AamalUserChallengesTable, AamalUserChallengeData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AamalUserChallengesTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _challengeIdMeta = const VerificationMeta(
    'challengeId',
  );
  @override
  late final GeneratedColumn<int> challengeId = GeneratedColumn<int>(
    'challenge_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _joinedAtMeta = const VerificationMeta(
    'joinedAt',
  );
  @override
  late final GeneratedColumn<DateTime> joinedAt = GeneratedColumn<DateTime>(
    'joined_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isActiveMeta = const VerificationMeta(
    'isActive',
  );
  @override
  late final GeneratedColumn<bool> isActive = GeneratedColumn<bool>(
    'is_active',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_active" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _completedAtMeta = const VerificationMeta(
    'completedAt',
  );
  @override
  late final GeneratedColumn<DateTime> completedAt = GeneratedColumn<DateTime>(
    'completed_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    challengeId,
    joinedAt,
    isActive,
    completedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'aamal_user_challenges';
  @override
  VerificationContext validateIntegrity(
    Insertable<AamalUserChallengeData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('challenge_id')) {
      context.handle(
        _challengeIdMeta,
        challengeId.isAcceptableOrUnknown(
          data['challenge_id']!,
          _challengeIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_challengeIdMeta);
    }
    if (data.containsKey('joined_at')) {
      context.handle(
        _joinedAtMeta,
        joinedAt.isAcceptableOrUnknown(data['joined_at']!, _joinedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_joinedAtMeta);
    }
    if (data.containsKey('is_active')) {
      context.handle(
        _isActiveMeta,
        isActive.isAcceptableOrUnknown(data['is_active']!, _isActiveMeta),
      );
    }
    if (data.containsKey('completed_at')) {
      context.handle(
        _completedAtMeta,
        completedAt.isAcceptableOrUnknown(
          data['completed_at']!,
          _completedAtMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {challengeId},
  ];
  @override
  AamalUserChallengeData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AamalUserChallengeData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      challengeId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}challenge_id'],
      )!,
      joinedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}joined_at'],
      )!,
      isActive: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_active'],
      )!,
      completedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}completed_at'],
      ),
    );
  }

  @override
  $AamalUserChallengesTable createAlias(String alias) {
    return $AamalUserChallengesTable(attachedDatabase, alias);
  }
}

class AamalUserChallengeData extends DataClass
    implements Insertable<AamalUserChallengeData> {
  final int id;
  final int challengeId;
  final DateTime joinedAt;
  final bool isActive;
  final DateTime? completedAt;
  const AamalUserChallengeData({
    required this.id,
    required this.challengeId,
    required this.joinedAt,
    required this.isActive,
    this.completedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['challenge_id'] = Variable<int>(challengeId);
    map['joined_at'] = Variable<DateTime>(joinedAt);
    map['is_active'] = Variable<bool>(isActive);
    if (!nullToAbsent || completedAt != null) {
      map['completed_at'] = Variable<DateTime>(completedAt);
    }
    return map;
  }

  AamalUserChallengesCompanion toCompanion(bool nullToAbsent) {
    return AamalUserChallengesCompanion(
      id: Value(id),
      challengeId: Value(challengeId),
      joinedAt: Value(joinedAt),
      isActive: Value(isActive),
      completedAt: completedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(completedAt),
    );
  }

  factory AamalUserChallengeData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AamalUserChallengeData(
      id: serializer.fromJson<int>(json['id']),
      challengeId: serializer.fromJson<int>(json['challengeId']),
      joinedAt: serializer.fromJson<DateTime>(json['joinedAt']),
      isActive: serializer.fromJson<bool>(json['isActive']),
      completedAt: serializer.fromJson<DateTime?>(json['completedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'challengeId': serializer.toJson<int>(challengeId),
      'joinedAt': serializer.toJson<DateTime>(joinedAt),
      'isActive': serializer.toJson<bool>(isActive),
      'completedAt': serializer.toJson<DateTime?>(completedAt),
    };
  }

  AamalUserChallengeData copyWith({
    int? id,
    int? challengeId,
    DateTime? joinedAt,
    bool? isActive,
    Value<DateTime?> completedAt = const Value.absent(),
  }) => AamalUserChallengeData(
    id: id ?? this.id,
    challengeId: challengeId ?? this.challengeId,
    joinedAt: joinedAt ?? this.joinedAt,
    isActive: isActive ?? this.isActive,
    completedAt: completedAt.present ? completedAt.value : this.completedAt,
  );
  AamalUserChallengeData copyWithCompanion(AamalUserChallengesCompanion data) {
    return AamalUserChallengeData(
      id: data.id.present ? data.id.value : this.id,
      challengeId: data.challengeId.present
          ? data.challengeId.value
          : this.challengeId,
      joinedAt: data.joinedAt.present ? data.joinedAt.value : this.joinedAt,
      isActive: data.isActive.present ? data.isActive.value : this.isActive,
      completedAt: data.completedAt.present
          ? data.completedAt.value
          : this.completedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AamalUserChallengeData(')
          ..write('id: $id, ')
          ..write('challengeId: $challengeId, ')
          ..write('joinedAt: $joinedAt, ')
          ..write('isActive: $isActive, ')
          ..write('completedAt: $completedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, challengeId, joinedAt, isActive, completedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AamalUserChallengeData &&
          other.id == this.id &&
          other.challengeId == this.challengeId &&
          other.joinedAt == this.joinedAt &&
          other.isActive == this.isActive &&
          other.completedAt == this.completedAt);
}

class AamalUserChallengesCompanion
    extends UpdateCompanion<AamalUserChallengeData> {
  final Value<int> id;
  final Value<int> challengeId;
  final Value<DateTime> joinedAt;
  final Value<bool> isActive;
  final Value<DateTime?> completedAt;
  const AamalUserChallengesCompanion({
    this.id = const Value.absent(),
    this.challengeId = const Value.absent(),
    this.joinedAt = const Value.absent(),
    this.isActive = const Value.absent(),
    this.completedAt = const Value.absent(),
  });
  AamalUserChallengesCompanion.insert({
    this.id = const Value.absent(),
    required int challengeId,
    required DateTime joinedAt,
    this.isActive = const Value.absent(),
    this.completedAt = const Value.absent(),
  }) : challengeId = Value(challengeId),
       joinedAt = Value(joinedAt);
  static Insertable<AamalUserChallengeData> custom({
    Expression<int>? id,
    Expression<int>? challengeId,
    Expression<DateTime>? joinedAt,
    Expression<bool>? isActive,
    Expression<DateTime>? completedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (challengeId != null) 'challenge_id': challengeId,
      if (joinedAt != null) 'joined_at': joinedAt,
      if (isActive != null) 'is_active': isActive,
      if (completedAt != null) 'completed_at': completedAt,
    });
  }

  AamalUserChallengesCompanion copyWith({
    Value<int>? id,
    Value<int>? challengeId,
    Value<DateTime>? joinedAt,
    Value<bool>? isActive,
    Value<DateTime?>? completedAt,
  }) {
    return AamalUserChallengesCompanion(
      id: id ?? this.id,
      challengeId: challengeId ?? this.challengeId,
      joinedAt: joinedAt ?? this.joinedAt,
      isActive: isActive ?? this.isActive,
      completedAt: completedAt ?? this.completedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (challengeId.present) {
      map['challenge_id'] = Variable<int>(challengeId.value);
    }
    if (joinedAt.present) {
      map['joined_at'] = Variable<DateTime>(joinedAt.value);
    }
    if (isActive.present) {
      map['is_active'] = Variable<bool>(isActive.value);
    }
    if (completedAt.present) {
      map['completed_at'] = Variable<DateTime>(completedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AamalUserChallengesCompanion(')
          ..write('id: $id, ')
          ..write('challengeId: $challengeId, ')
          ..write('joinedAt: $joinedAt, ')
          ..write('isActive: $isActive, ')
          ..write('completedAt: $completedAt')
          ..write(')'))
        .toString();
  }
}

abstract class _$UserDataDatabase extends GeneratedDatabase {
  _$UserDataDatabase(QueryExecutor e) : super(e);
  $UserDataDatabaseManager get managers => $UserDataDatabaseManager(this);
  late final $DuaBookmarkFoldersTable duaBookmarkFolders =
      $DuaBookmarkFoldersTable(this);
  late final $DuaBookmarksTable duaBookmarks = $DuaBookmarksTable(this);
  late final $DuaPinFoldersTable duaPinFolders = $DuaPinFoldersTable(this);
  late final $DuaPinsTable duaPins = $DuaPinsTable(this);
  late final $HadithBookmarkFoldersTable hadithBookmarkFolders =
      $HadithBookmarkFoldersTable(this);
  late final $HadithBookmarksTable hadithBookmarks = $HadithBookmarksTable(
    this,
  );
  late final $HadithPinFoldersTable hadithPinFolders = $HadithPinFoldersTable(
    this,
  );
  late final $HadithPinsTable hadithPins = $HadithPinsTable(this);
  late final $QuranBookmarkFoldersTable quranBookmarkFolders =
      $QuranBookmarkFoldersTable(this);
  late final $QuranBookmarksTable quranBookmarks = $QuranBookmarksTable(this);
  late final $QuranPinFoldersTable quranPinFolders = $QuranPinFoldersTable(
    this,
  );
  late final $QuranPinsTable quranPins = $QuranPinsTable(this);
  late final $SalahTrackersTable salahTrackers = $SalahTrackersTable(this);
  late final $SchedulePlansTable schedulePlans = $SchedulePlansTable(this);
  late final $ScheduleDuasTable scheduleDuas = $ScheduleDuasTable(this);
  late final $AamalCategoriesTable aamalCategories = $AamalCategoriesTable(
    this,
  );
  late final $AamalTasksTable aamalTasks = $AamalTasksTable(this);
  late final $AamalCompletionsTable aamalCompletions = $AamalCompletionsTable(
    this,
  );
  late final $AamalChallengesTable aamalChallenges = $AamalChallengesTable(
    this,
  );
  late final $AamalUserChallengesTable aamalUserChallenges =
      $AamalUserChallengesTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    duaBookmarkFolders,
    duaBookmarks,
    duaPinFolders,
    duaPins,
    hadithBookmarkFolders,
    hadithBookmarks,
    hadithPinFolders,
    hadithPins,
    quranBookmarkFolders,
    quranBookmarks,
    quranPinFolders,
    quranPins,
    salahTrackers,
    schedulePlans,
    scheduleDuas,
    aamalCategories,
    aamalTasks,
    aamalCompletions,
    aamalChallenges,
    aamalUserChallenges,
  ];
  @override
  StreamQueryUpdateRules get streamUpdateRules => const StreamQueryUpdateRules([
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'dua_bookmark_folders',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('dua_bookmarks', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'dua_pin_folders',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('dua_pins', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'hadith_bookmark_folders',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('hadith_bookmarks', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'hadith_pin_folders',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('hadith_pins', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'quran_bookmark_folders',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('quran_bookmarks', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'quran_pin_folders',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('quran_pins', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'schedule_plans',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('schedule_duas', kind: UpdateKind.delete)],
    ),
  ]);
}

typedef $$DuaBookmarkFoldersTableCreateCompanionBuilder =
    DuaBookmarkFoldersCompanion Function({
      Value<int> id,
      required String name,
      required int colorValue,
      required DateTime createdAt,
      required DateTime updatedAt,
    });
typedef $$DuaBookmarkFoldersTableUpdateCompanionBuilder =
    DuaBookmarkFoldersCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<int> colorValue,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });

final class $$DuaBookmarkFoldersTableReferences
    extends
        BaseReferences<
          _$UserDataDatabase,
          $DuaBookmarkFoldersTable,
          DuaBookmarkFolderData
        > {
  $$DuaBookmarkFoldersTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static MultiTypedResultKey<$DuaBookmarksTable, List<DuaBookmarkData>>
  _duaBookmarksRefsTable(_$UserDataDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.duaBookmarks,
        aliasName: $_aliasNameGenerator(
          db.duaBookmarkFolders.id,
          db.duaBookmarks.folderId,
        ),
      );

  $$DuaBookmarksTableProcessedTableManager get duaBookmarksRefs {
    final manager = $$DuaBookmarksTableTableManager(
      $_db,
      $_db.duaBookmarks,
    ).filter((f) => f.folderId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_duaBookmarksRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$DuaBookmarkFoldersTableFilterComposer
    extends Composer<_$UserDataDatabase, $DuaBookmarkFoldersTable> {
  $$DuaBookmarkFoldersTableFilterComposer({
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

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get colorValue => $composableBuilder(
    column: $table.colorValue,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> duaBookmarksRefs(
    Expression<bool> Function($$DuaBookmarksTableFilterComposer f) f,
  ) {
    final $$DuaBookmarksTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.duaBookmarks,
      getReferencedColumn: (t) => t.folderId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DuaBookmarksTableFilterComposer(
            $db: $db,
            $table: $db.duaBookmarks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$DuaBookmarkFoldersTableOrderingComposer
    extends Composer<_$UserDataDatabase, $DuaBookmarkFoldersTable> {
  $$DuaBookmarkFoldersTableOrderingComposer({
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

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get colorValue => $composableBuilder(
    column: $table.colorValue,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$DuaBookmarkFoldersTableAnnotationComposer
    extends Composer<_$UserDataDatabase, $DuaBookmarkFoldersTable> {
  $$DuaBookmarkFoldersTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<int> get colorValue => $composableBuilder(
    column: $table.colorValue,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  Expression<T> duaBookmarksRefs<T extends Object>(
    Expression<T> Function($$DuaBookmarksTableAnnotationComposer a) f,
  ) {
    final $$DuaBookmarksTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.duaBookmarks,
      getReferencedColumn: (t) => t.folderId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DuaBookmarksTableAnnotationComposer(
            $db: $db,
            $table: $db.duaBookmarks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$DuaBookmarkFoldersTableTableManager
    extends
        RootTableManager<
          _$UserDataDatabase,
          $DuaBookmarkFoldersTable,
          DuaBookmarkFolderData,
          $$DuaBookmarkFoldersTableFilterComposer,
          $$DuaBookmarkFoldersTableOrderingComposer,
          $$DuaBookmarkFoldersTableAnnotationComposer,
          $$DuaBookmarkFoldersTableCreateCompanionBuilder,
          $$DuaBookmarkFoldersTableUpdateCompanionBuilder,
          (DuaBookmarkFolderData, $$DuaBookmarkFoldersTableReferences),
          DuaBookmarkFolderData,
          PrefetchHooks Function({bool duaBookmarksRefs})
        > {
  $$DuaBookmarkFoldersTableTableManager(
    _$UserDataDatabase db,
    $DuaBookmarkFoldersTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DuaBookmarkFoldersTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DuaBookmarkFoldersTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DuaBookmarkFoldersTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<int> colorValue = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => DuaBookmarkFoldersCompanion(
                id: id,
                name: name,
                colorValue: colorValue,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                required int colorValue,
                required DateTime createdAt,
                required DateTime updatedAt,
              }) => DuaBookmarkFoldersCompanion.insert(
                id: id,
                name: name,
                colorValue: colorValue,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$DuaBookmarkFoldersTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({duaBookmarksRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (duaBookmarksRefs) db.duaBookmarks],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (duaBookmarksRefs)
                    await $_getPrefetchedData<
                      DuaBookmarkFolderData,
                      $DuaBookmarkFoldersTable,
                      DuaBookmarkData
                    >(
                      currentTable: table,
                      referencedTable: $$DuaBookmarkFoldersTableReferences
                          ._duaBookmarksRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$DuaBookmarkFoldersTableReferences(
                            db,
                            table,
                            p0,
                          ).duaBookmarksRefs,
                      referencedItemsForCurrentItem: (item, referencedItems) =>
                          referencedItems.where((e) => e.folderId == item.id),
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$DuaBookmarkFoldersTableProcessedTableManager =
    ProcessedTableManager<
      _$UserDataDatabase,
      $DuaBookmarkFoldersTable,
      DuaBookmarkFolderData,
      $$DuaBookmarkFoldersTableFilterComposer,
      $$DuaBookmarkFoldersTableOrderingComposer,
      $$DuaBookmarkFoldersTableAnnotationComposer,
      $$DuaBookmarkFoldersTableCreateCompanionBuilder,
      $$DuaBookmarkFoldersTableUpdateCompanionBuilder,
      (DuaBookmarkFolderData, $$DuaBookmarkFoldersTableReferences),
      DuaBookmarkFolderData,
      PrefetchHooks Function({bool duaBookmarksRefs})
    >;
typedef $$DuaBookmarksTableCreateCompanionBuilder =
    DuaBookmarksCompanion Function({
      Value<int> id,
      required int duaId,
      required int folderId,
      required DateTime createdAt,
    });
typedef $$DuaBookmarksTableUpdateCompanionBuilder =
    DuaBookmarksCompanion Function({
      Value<int> id,
      Value<int> duaId,
      Value<int> folderId,
      Value<DateTime> createdAt,
    });

final class $$DuaBookmarksTableReferences
    extends
        BaseReferences<
          _$UserDataDatabase,
          $DuaBookmarksTable,
          DuaBookmarkData
        > {
  $$DuaBookmarksTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $DuaBookmarkFoldersTable _folderIdTable(_$UserDataDatabase db) =>
      db.duaBookmarkFolders.createAlias(
        $_aliasNameGenerator(
          db.duaBookmarks.folderId,
          db.duaBookmarkFolders.id,
        ),
      );

  $$DuaBookmarkFoldersTableProcessedTableManager get folderId {
    final $_column = $_itemColumn<int>('folder_id')!;

    final manager = $$DuaBookmarkFoldersTableTableManager(
      $_db,
      $_db.duaBookmarkFolders,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_folderIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$DuaBookmarksTableFilterComposer
    extends Composer<_$UserDataDatabase, $DuaBookmarksTable> {
  $$DuaBookmarksTableFilterComposer({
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

  ColumnFilters<int> get duaId => $composableBuilder(
    column: $table.duaId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  $$DuaBookmarkFoldersTableFilterComposer get folderId {
    final $$DuaBookmarkFoldersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.folderId,
      referencedTable: $db.duaBookmarkFolders,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DuaBookmarkFoldersTableFilterComposer(
            $db: $db,
            $table: $db.duaBookmarkFolders,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$DuaBookmarksTableOrderingComposer
    extends Composer<_$UserDataDatabase, $DuaBookmarksTable> {
  $$DuaBookmarksTableOrderingComposer({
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

  ColumnOrderings<int> get duaId => $composableBuilder(
    column: $table.duaId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$DuaBookmarkFoldersTableOrderingComposer get folderId {
    final $$DuaBookmarkFoldersTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.folderId,
      referencedTable: $db.duaBookmarkFolders,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DuaBookmarkFoldersTableOrderingComposer(
            $db: $db,
            $table: $db.duaBookmarkFolders,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$DuaBookmarksTableAnnotationComposer
    extends Composer<_$UserDataDatabase, $DuaBookmarksTable> {
  $$DuaBookmarksTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get duaId =>
      $composableBuilder(column: $table.duaId, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$DuaBookmarkFoldersTableAnnotationComposer get folderId {
    final $$DuaBookmarkFoldersTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.folderId,
          referencedTable: $db.duaBookmarkFolders,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$DuaBookmarkFoldersTableAnnotationComposer(
                $db: $db,
                $table: $db.duaBookmarkFolders,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$DuaBookmarksTableTableManager
    extends
        RootTableManager<
          _$UserDataDatabase,
          $DuaBookmarksTable,
          DuaBookmarkData,
          $$DuaBookmarksTableFilterComposer,
          $$DuaBookmarksTableOrderingComposer,
          $$DuaBookmarksTableAnnotationComposer,
          $$DuaBookmarksTableCreateCompanionBuilder,
          $$DuaBookmarksTableUpdateCompanionBuilder,
          (DuaBookmarkData, $$DuaBookmarksTableReferences),
          DuaBookmarkData,
          PrefetchHooks Function({bool folderId})
        > {
  $$DuaBookmarksTableTableManager(
    _$UserDataDatabase db,
    $DuaBookmarksTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DuaBookmarksTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DuaBookmarksTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DuaBookmarksTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> duaId = const Value.absent(),
                Value<int> folderId = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => DuaBookmarksCompanion(
                id: id,
                duaId: duaId,
                folderId: folderId,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int duaId,
                required int folderId,
                required DateTime createdAt,
              }) => DuaBookmarksCompanion.insert(
                id: id,
                duaId: duaId,
                folderId: folderId,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$DuaBookmarksTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({folderId = false}) {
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
                    if (folderId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.folderId,
                                referencedTable: $$DuaBookmarksTableReferences
                                    ._folderIdTable(db),
                                referencedColumn: $$DuaBookmarksTableReferences
                                    ._folderIdTable(db)
                                    .id,
                              )
                              as T;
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

typedef $$DuaBookmarksTableProcessedTableManager =
    ProcessedTableManager<
      _$UserDataDatabase,
      $DuaBookmarksTable,
      DuaBookmarkData,
      $$DuaBookmarksTableFilterComposer,
      $$DuaBookmarksTableOrderingComposer,
      $$DuaBookmarksTableAnnotationComposer,
      $$DuaBookmarksTableCreateCompanionBuilder,
      $$DuaBookmarksTableUpdateCompanionBuilder,
      (DuaBookmarkData, $$DuaBookmarksTableReferences),
      DuaBookmarkData,
      PrefetchHooks Function({bool folderId})
    >;
typedef $$DuaPinFoldersTableCreateCompanionBuilder =
    DuaPinFoldersCompanion Function({
      Value<int> id,
      required String name,
      required int colorValue,
      required DateTime createdAt,
      required DateTime updatedAt,
    });
typedef $$DuaPinFoldersTableUpdateCompanionBuilder =
    DuaPinFoldersCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<int> colorValue,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });

final class $$DuaPinFoldersTableReferences
    extends
        BaseReferences<
          _$UserDataDatabase,
          $DuaPinFoldersTable,
          DuaPinFolderData
        > {
  $$DuaPinFoldersTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static MultiTypedResultKey<$DuaPinsTable, List<DuaPinData>> _duaPinsRefsTable(
    _$UserDataDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.duaPins,
    aliasName: $_aliasNameGenerator(db.duaPinFolders.id, db.duaPins.folderId),
  );

  $$DuaPinsTableProcessedTableManager get duaPinsRefs {
    final manager = $$DuaPinsTableTableManager(
      $_db,
      $_db.duaPins,
    ).filter((f) => f.folderId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_duaPinsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$DuaPinFoldersTableFilterComposer
    extends Composer<_$UserDataDatabase, $DuaPinFoldersTable> {
  $$DuaPinFoldersTableFilterComposer({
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

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get colorValue => $composableBuilder(
    column: $table.colorValue,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> duaPinsRefs(
    Expression<bool> Function($$DuaPinsTableFilterComposer f) f,
  ) {
    final $$DuaPinsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.duaPins,
      getReferencedColumn: (t) => t.folderId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DuaPinsTableFilterComposer(
            $db: $db,
            $table: $db.duaPins,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$DuaPinFoldersTableOrderingComposer
    extends Composer<_$UserDataDatabase, $DuaPinFoldersTable> {
  $$DuaPinFoldersTableOrderingComposer({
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

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get colorValue => $composableBuilder(
    column: $table.colorValue,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$DuaPinFoldersTableAnnotationComposer
    extends Composer<_$UserDataDatabase, $DuaPinFoldersTable> {
  $$DuaPinFoldersTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<int> get colorValue => $composableBuilder(
    column: $table.colorValue,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  Expression<T> duaPinsRefs<T extends Object>(
    Expression<T> Function($$DuaPinsTableAnnotationComposer a) f,
  ) {
    final $$DuaPinsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.duaPins,
      getReferencedColumn: (t) => t.folderId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DuaPinsTableAnnotationComposer(
            $db: $db,
            $table: $db.duaPins,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$DuaPinFoldersTableTableManager
    extends
        RootTableManager<
          _$UserDataDatabase,
          $DuaPinFoldersTable,
          DuaPinFolderData,
          $$DuaPinFoldersTableFilterComposer,
          $$DuaPinFoldersTableOrderingComposer,
          $$DuaPinFoldersTableAnnotationComposer,
          $$DuaPinFoldersTableCreateCompanionBuilder,
          $$DuaPinFoldersTableUpdateCompanionBuilder,
          (DuaPinFolderData, $$DuaPinFoldersTableReferences),
          DuaPinFolderData,
          PrefetchHooks Function({bool duaPinsRefs})
        > {
  $$DuaPinFoldersTableTableManager(
    _$UserDataDatabase db,
    $DuaPinFoldersTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DuaPinFoldersTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DuaPinFoldersTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DuaPinFoldersTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<int> colorValue = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => DuaPinFoldersCompanion(
                id: id,
                name: name,
                colorValue: colorValue,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                required int colorValue,
                required DateTime createdAt,
                required DateTime updatedAt,
              }) => DuaPinFoldersCompanion.insert(
                id: id,
                name: name,
                colorValue: colorValue,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$DuaPinFoldersTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({duaPinsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (duaPinsRefs) db.duaPins],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (duaPinsRefs)
                    await $_getPrefetchedData<
                      DuaPinFolderData,
                      $DuaPinFoldersTable,
                      DuaPinData
                    >(
                      currentTable: table,
                      referencedTable: $$DuaPinFoldersTableReferences
                          ._duaPinsRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$DuaPinFoldersTableReferences(
                            db,
                            table,
                            p0,
                          ).duaPinsRefs,
                      referencedItemsForCurrentItem: (item, referencedItems) =>
                          referencedItems.where((e) => e.folderId == item.id),
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$DuaPinFoldersTableProcessedTableManager =
    ProcessedTableManager<
      _$UserDataDatabase,
      $DuaPinFoldersTable,
      DuaPinFolderData,
      $$DuaPinFoldersTableFilterComposer,
      $$DuaPinFoldersTableOrderingComposer,
      $$DuaPinFoldersTableAnnotationComposer,
      $$DuaPinFoldersTableCreateCompanionBuilder,
      $$DuaPinFoldersTableUpdateCompanionBuilder,
      (DuaPinFolderData, $$DuaPinFoldersTableReferences),
      DuaPinFolderData,
      PrefetchHooks Function({bool duaPinsRefs})
    >;
typedef $$DuaPinsTableCreateCompanionBuilder =
    DuaPinsCompanion Function({
      Value<int> id,
      required int duaId,
      required int folderId,
      required DateTime createdAt,
    });
typedef $$DuaPinsTableUpdateCompanionBuilder =
    DuaPinsCompanion Function({
      Value<int> id,
      Value<int> duaId,
      Value<int> folderId,
      Value<DateTime> createdAt,
    });

final class $$DuaPinsTableReferences
    extends BaseReferences<_$UserDataDatabase, $DuaPinsTable, DuaPinData> {
  $$DuaPinsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $DuaPinFoldersTable _folderIdTable(_$UserDataDatabase db) =>
      db.duaPinFolders.createAlias(
        $_aliasNameGenerator(db.duaPins.folderId, db.duaPinFolders.id),
      );

  $$DuaPinFoldersTableProcessedTableManager get folderId {
    final $_column = $_itemColumn<int>('folder_id')!;

    final manager = $$DuaPinFoldersTableTableManager(
      $_db,
      $_db.duaPinFolders,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_folderIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$DuaPinsTableFilterComposer
    extends Composer<_$UserDataDatabase, $DuaPinsTable> {
  $$DuaPinsTableFilterComposer({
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

  ColumnFilters<int> get duaId => $composableBuilder(
    column: $table.duaId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  $$DuaPinFoldersTableFilterComposer get folderId {
    final $$DuaPinFoldersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.folderId,
      referencedTable: $db.duaPinFolders,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DuaPinFoldersTableFilterComposer(
            $db: $db,
            $table: $db.duaPinFolders,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$DuaPinsTableOrderingComposer
    extends Composer<_$UserDataDatabase, $DuaPinsTable> {
  $$DuaPinsTableOrderingComposer({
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

  ColumnOrderings<int> get duaId => $composableBuilder(
    column: $table.duaId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$DuaPinFoldersTableOrderingComposer get folderId {
    final $$DuaPinFoldersTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.folderId,
      referencedTable: $db.duaPinFolders,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DuaPinFoldersTableOrderingComposer(
            $db: $db,
            $table: $db.duaPinFolders,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$DuaPinsTableAnnotationComposer
    extends Composer<_$UserDataDatabase, $DuaPinsTable> {
  $$DuaPinsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get duaId =>
      $composableBuilder(column: $table.duaId, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$DuaPinFoldersTableAnnotationComposer get folderId {
    final $$DuaPinFoldersTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.folderId,
      referencedTable: $db.duaPinFolders,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DuaPinFoldersTableAnnotationComposer(
            $db: $db,
            $table: $db.duaPinFolders,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$DuaPinsTableTableManager
    extends
        RootTableManager<
          _$UserDataDatabase,
          $DuaPinsTable,
          DuaPinData,
          $$DuaPinsTableFilterComposer,
          $$DuaPinsTableOrderingComposer,
          $$DuaPinsTableAnnotationComposer,
          $$DuaPinsTableCreateCompanionBuilder,
          $$DuaPinsTableUpdateCompanionBuilder,
          (DuaPinData, $$DuaPinsTableReferences),
          DuaPinData,
          PrefetchHooks Function({bool folderId})
        > {
  $$DuaPinsTableTableManager(_$UserDataDatabase db, $DuaPinsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DuaPinsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DuaPinsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DuaPinsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> duaId = const Value.absent(),
                Value<int> folderId = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => DuaPinsCompanion(
                id: id,
                duaId: duaId,
                folderId: folderId,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int duaId,
                required int folderId,
                required DateTime createdAt,
              }) => DuaPinsCompanion.insert(
                id: id,
                duaId: duaId,
                folderId: folderId,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$DuaPinsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({folderId = false}) {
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
                    if (folderId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.folderId,
                                referencedTable: $$DuaPinsTableReferences
                                    ._folderIdTable(db),
                                referencedColumn: $$DuaPinsTableReferences
                                    ._folderIdTable(db)
                                    .id,
                              )
                              as T;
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

typedef $$DuaPinsTableProcessedTableManager =
    ProcessedTableManager<
      _$UserDataDatabase,
      $DuaPinsTable,
      DuaPinData,
      $$DuaPinsTableFilterComposer,
      $$DuaPinsTableOrderingComposer,
      $$DuaPinsTableAnnotationComposer,
      $$DuaPinsTableCreateCompanionBuilder,
      $$DuaPinsTableUpdateCompanionBuilder,
      (DuaPinData, $$DuaPinsTableReferences),
      DuaPinData,
      PrefetchHooks Function({bool folderId})
    >;
typedef $$HadithBookmarkFoldersTableCreateCompanionBuilder =
    HadithBookmarkFoldersCompanion Function({
      Value<int> id,
      required String name,
      required int colorValue,
      required DateTime createdAt,
      required DateTime updatedAt,
    });
typedef $$HadithBookmarkFoldersTableUpdateCompanionBuilder =
    HadithBookmarkFoldersCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<int> colorValue,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });

final class $$HadithBookmarkFoldersTableReferences
    extends
        BaseReferences<
          _$UserDataDatabase,
          $HadithBookmarkFoldersTable,
          HadithBookmarkFolderData
        > {
  $$HadithBookmarkFoldersTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static MultiTypedResultKey<$HadithBookmarksTable, List<HadithBookmarkData>>
  _hadithBookmarksRefsTable(_$UserDataDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.hadithBookmarks,
        aliasName: $_aliasNameGenerator(
          db.hadithBookmarkFolders.id,
          db.hadithBookmarks.folderId,
        ),
      );

  $$HadithBookmarksTableProcessedTableManager get hadithBookmarksRefs {
    final manager = $$HadithBookmarksTableTableManager(
      $_db,
      $_db.hadithBookmarks,
    ).filter((f) => f.folderId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _hadithBookmarksRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$HadithBookmarkFoldersTableFilterComposer
    extends Composer<_$UserDataDatabase, $HadithBookmarkFoldersTable> {
  $$HadithBookmarkFoldersTableFilterComposer({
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

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get colorValue => $composableBuilder(
    column: $table.colorValue,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> hadithBookmarksRefs(
    Expression<bool> Function($$HadithBookmarksTableFilterComposer f) f,
  ) {
    final $$HadithBookmarksTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.hadithBookmarks,
      getReferencedColumn: (t) => t.folderId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$HadithBookmarksTableFilterComposer(
            $db: $db,
            $table: $db.hadithBookmarks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$HadithBookmarkFoldersTableOrderingComposer
    extends Composer<_$UserDataDatabase, $HadithBookmarkFoldersTable> {
  $$HadithBookmarkFoldersTableOrderingComposer({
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

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get colorValue => $composableBuilder(
    column: $table.colorValue,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$HadithBookmarkFoldersTableAnnotationComposer
    extends Composer<_$UserDataDatabase, $HadithBookmarkFoldersTable> {
  $$HadithBookmarkFoldersTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<int> get colorValue => $composableBuilder(
    column: $table.colorValue,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  Expression<T> hadithBookmarksRefs<T extends Object>(
    Expression<T> Function($$HadithBookmarksTableAnnotationComposer a) f,
  ) {
    final $$HadithBookmarksTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.hadithBookmarks,
      getReferencedColumn: (t) => t.folderId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$HadithBookmarksTableAnnotationComposer(
            $db: $db,
            $table: $db.hadithBookmarks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$HadithBookmarkFoldersTableTableManager
    extends
        RootTableManager<
          _$UserDataDatabase,
          $HadithBookmarkFoldersTable,
          HadithBookmarkFolderData,
          $$HadithBookmarkFoldersTableFilterComposer,
          $$HadithBookmarkFoldersTableOrderingComposer,
          $$HadithBookmarkFoldersTableAnnotationComposer,
          $$HadithBookmarkFoldersTableCreateCompanionBuilder,
          $$HadithBookmarkFoldersTableUpdateCompanionBuilder,
          (HadithBookmarkFolderData, $$HadithBookmarkFoldersTableReferences),
          HadithBookmarkFolderData,
          PrefetchHooks Function({bool hadithBookmarksRefs})
        > {
  $$HadithBookmarkFoldersTableTableManager(
    _$UserDataDatabase db,
    $HadithBookmarkFoldersTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$HadithBookmarkFoldersTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$HadithBookmarkFoldersTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$HadithBookmarkFoldersTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<int> colorValue = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => HadithBookmarkFoldersCompanion(
                id: id,
                name: name,
                colorValue: colorValue,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                required int colorValue,
                required DateTime createdAt,
                required DateTime updatedAt,
              }) => HadithBookmarkFoldersCompanion.insert(
                id: id,
                name: name,
                colorValue: colorValue,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$HadithBookmarkFoldersTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({hadithBookmarksRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (hadithBookmarksRefs) db.hadithBookmarks,
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (hadithBookmarksRefs)
                    await $_getPrefetchedData<
                      HadithBookmarkFolderData,
                      $HadithBookmarkFoldersTable,
                      HadithBookmarkData
                    >(
                      currentTable: table,
                      referencedTable: $$HadithBookmarkFoldersTableReferences
                          ._hadithBookmarksRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$HadithBookmarkFoldersTableReferences(
                            db,
                            table,
                            p0,
                          ).hadithBookmarksRefs,
                      referencedItemsForCurrentItem: (item, referencedItems) =>
                          referencedItems.where((e) => e.folderId == item.id),
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$HadithBookmarkFoldersTableProcessedTableManager =
    ProcessedTableManager<
      _$UserDataDatabase,
      $HadithBookmarkFoldersTable,
      HadithBookmarkFolderData,
      $$HadithBookmarkFoldersTableFilterComposer,
      $$HadithBookmarkFoldersTableOrderingComposer,
      $$HadithBookmarkFoldersTableAnnotationComposer,
      $$HadithBookmarkFoldersTableCreateCompanionBuilder,
      $$HadithBookmarkFoldersTableUpdateCompanionBuilder,
      (HadithBookmarkFolderData, $$HadithBookmarkFoldersTableReferences),
      HadithBookmarkFolderData,
      PrefetchHooks Function({bool hadithBookmarksRefs})
    >;
typedef $$HadithBookmarksTableCreateCompanionBuilder =
    HadithBookmarksCompanion Function({
      Value<int> id,
      required int hadithId,
      required String bookName,
      required int chapterId,
      required int folderId,
      required DateTime createdAt,
    });
typedef $$HadithBookmarksTableUpdateCompanionBuilder =
    HadithBookmarksCompanion Function({
      Value<int> id,
      Value<int> hadithId,
      Value<String> bookName,
      Value<int> chapterId,
      Value<int> folderId,
      Value<DateTime> createdAt,
    });

final class $$HadithBookmarksTableReferences
    extends
        BaseReferences<
          _$UserDataDatabase,
          $HadithBookmarksTable,
          HadithBookmarkData
        > {
  $$HadithBookmarksTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $HadithBookmarkFoldersTable _folderIdTable(_$UserDataDatabase db) =>
      db.hadithBookmarkFolders.createAlias(
        $_aliasNameGenerator(
          db.hadithBookmarks.folderId,
          db.hadithBookmarkFolders.id,
        ),
      );

  $$HadithBookmarkFoldersTableProcessedTableManager get folderId {
    final $_column = $_itemColumn<int>('folder_id')!;

    final manager = $$HadithBookmarkFoldersTableTableManager(
      $_db,
      $_db.hadithBookmarkFolders,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_folderIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$HadithBookmarksTableFilterComposer
    extends Composer<_$UserDataDatabase, $HadithBookmarksTable> {
  $$HadithBookmarksTableFilterComposer({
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

  ColumnFilters<int> get hadithId => $composableBuilder(
    column: $table.hadithId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get bookName => $composableBuilder(
    column: $table.bookName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get chapterId => $composableBuilder(
    column: $table.chapterId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  $$HadithBookmarkFoldersTableFilterComposer get folderId {
    final $$HadithBookmarkFoldersTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.folderId,
          referencedTable: $db.hadithBookmarkFolders,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$HadithBookmarkFoldersTableFilterComposer(
                $db: $db,
                $table: $db.hadithBookmarkFolders,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$HadithBookmarksTableOrderingComposer
    extends Composer<_$UserDataDatabase, $HadithBookmarksTable> {
  $$HadithBookmarksTableOrderingComposer({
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

  ColumnOrderings<int> get hadithId => $composableBuilder(
    column: $table.hadithId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get bookName => $composableBuilder(
    column: $table.bookName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get chapterId => $composableBuilder(
    column: $table.chapterId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$HadithBookmarkFoldersTableOrderingComposer get folderId {
    final $$HadithBookmarkFoldersTableOrderingComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.folderId,
          referencedTable: $db.hadithBookmarkFolders,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$HadithBookmarkFoldersTableOrderingComposer(
                $db: $db,
                $table: $db.hadithBookmarkFolders,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$HadithBookmarksTableAnnotationComposer
    extends Composer<_$UserDataDatabase, $HadithBookmarksTable> {
  $$HadithBookmarksTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get hadithId =>
      $composableBuilder(column: $table.hadithId, builder: (column) => column);

  GeneratedColumn<String> get bookName =>
      $composableBuilder(column: $table.bookName, builder: (column) => column);

  GeneratedColumn<int> get chapterId =>
      $composableBuilder(column: $table.chapterId, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$HadithBookmarkFoldersTableAnnotationComposer get folderId {
    final $$HadithBookmarkFoldersTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.folderId,
          referencedTable: $db.hadithBookmarkFolders,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$HadithBookmarkFoldersTableAnnotationComposer(
                $db: $db,
                $table: $db.hadithBookmarkFolders,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$HadithBookmarksTableTableManager
    extends
        RootTableManager<
          _$UserDataDatabase,
          $HadithBookmarksTable,
          HadithBookmarkData,
          $$HadithBookmarksTableFilterComposer,
          $$HadithBookmarksTableOrderingComposer,
          $$HadithBookmarksTableAnnotationComposer,
          $$HadithBookmarksTableCreateCompanionBuilder,
          $$HadithBookmarksTableUpdateCompanionBuilder,
          (HadithBookmarkData, $$HadithBookmarksTableReferences),
          HadithBookmarkData,
          PrefetchHooks Function({bool folderId})
        > {
  $$HadithBookmarksTableTableManager(
    _$UserDataDatabase db,
    $HadithBookmarksTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$HadithBookmarksTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$HadithBookmarksTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$HadithBookmarksTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> hadithId = const Value.absent(),
                Value<String> bookName = const Value.absent(),
                Value<int> chapterId = const Value.absent(),
                Value<int> folderId = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => HadithBookmarksCompanion(
                id: id,
                hadithId: hadithId,
                bookName: bookName,
                chapterId: chapterId,
                folderId: folderId,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int hadithId,
                required String bookName,
                required int chapterId,
                required int folderId,
                required DateTime createdAt,
              }) => HadithBookmarksCompanion.insert(
                id: id,
                hadithId: hadithId,
                bookName: bookName,
                chapterId: chapterId,
                folderId: folderId,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$HadithBookmarksTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({folderId = false}) {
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
                    if (folderId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.folderId,
                                referencedTable:
                                    $$HadithBookmarksTableReferences
                                        ._folderIdTable(db),
                                referencedColumn:
                                    $$HadithBookmarksTableReferences
                                        ._folderIdTable(db)
                                        .id,
                              )
                              as T;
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

typedef $$HadithBookmarksTableProcessedTableManager =
    ProcessedTableManager<
      _$UserDataDatabase,
      $HadithBookmarksTable,
      HadithBookmarkData,
      $$HadithBookmarksTableFilterComposer,
      $$HadithBookmarksTableOrderingComposer,
      $$HadithBookmarksTableAnnotationComposer,
      $$HadithBookmarksTableCreateCompanionBuilder,
      $$HadithBookmarksTableUpdateCompanionBuilder,
      (HadithBookmarkData, $$HadithBookmarksTableReferences),
      HadithBookmarkData,
      PrefetchHooks Function({bool folderId})
    >;
typedef $$HadithPinFoldersTableCreateCompanionBuilder =
    HadithPinFoldersCompanion Function({
      Value<int> id,
      required String name,
      required int colorValue,
      required DateTime createdAt,
      required DateTime updatedAt,
    });
typedef $$HadithPinFoldersTableUpdateCompanionBuilder =
    HadithPinFoldersCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<int> colorValue,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });

final class $$HadithPinFoldersTableReferences
    extends
        BaseReferences<
          _$UserDataDatabase,
          $HadithPinFoldersTable,
          HadithPinFolderData
        > {
  $$HadithPinFoldersTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static MultiTypedResultKey<$HadithPinsTable, List<HadithPinData>>
  _hadithPinsRefsTable(_$UserDataDatabase db) => MultiTypedResultKey.fromTable(
    db.hadithPins,
    aliasName: $_aliasNameGenerator(
      db.hadithPinFolders.id,
      db.hadithPins.folderId,
    ),
  );

  $$HadithPinsTableProcessedTableManager get hadithPinsRefs {
    final manager = $$HadithPinsTableTableManager(
      $_db,
      $_db.hadithPins,
    ).filter((f) => f.folderId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_hadithPinsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$HadithPinFoldersTableFilterComposer
    extends Composer<_$UserDataDatabase, $HadithPinFoldersTable> {
  $$HadithPinFoldersTableFilterComposer({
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

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get colorValue => $composableBuilder(
    column: $table.colorValue,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> hadithPinsRefs(
    Expression<bool> Function($$HadithPinsTableFilterComposer f) f,
  ) {
    final $$HadithPinsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.hadithPins,
      getReferencedColumn: (t) => t.folderId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$HadithPinsTableFilterComposer(
            $db: $db,
            $table: $db.hadithPins,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$HadithPinFoldersTableOrderingComposer
    extends Composer<_$UserDataDatabase, $HadithPinFoldersTable> {
  $$HadithPinFoldersTableOrderingComposer({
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

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get colorValue => $composableBuilder(
    column: $table.colorValue,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$HadithPinFoldersTableAnnotationComposer
    extends Composer<_$UserDataDatabase, $HadithPinFoldersTable> {
  $$HadithPinFoldersTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<int> get colorValue => $composableBuilder(
    column: $table.colorValue,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  Expression<T> hadithPinsRefs<T extends Object>(
    Expression<T> Function($$HadithPinsTableAnnotationComposer a) f,
  ) {
    final $$HadithPinsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.hadithPins,
      getReferencedColumn: (t) => t.folderId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$HadithPinsTableAnnotationComposer(
            $db: $db,
            $table: $db.hadithPins,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$HadithPinFoldersTableTableManager
    extends
        RootTableManager<
          _$UserDataDatabase,
          $HadithPinFoldersTable,
          HadithPinFolderData,
          $$HadithPinFoldersTableFilterComposer,
          $$HadithPinFoldersTableOrderingComposer,
          $$HadithPinFoldersTableAnnotationComposer,
          $$HadithPinFoldersTableCreateCompanionBuilder,
          $$HadithPinFoldersTableUpdateCompanionBuilder,
          (HadithPinFolderData, $$HadithPinFoldersTableReferences),
          HadithPinFolderData,
          PrefetchHooks Function({bool hadithPinsRefs})
        > {
  $$HadithPinFoldersTableTableManager(
    _$UserDataDatabase db,
    $HadithPinFoldersTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$HadithPinFoldersTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$HadithPinFoldersTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$HadithPinFoldersTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<int> colorValue = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => HadithPinFoldersCompanion(
                id: id,
                name: name,
                colorValue: colorValue,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                required int colorValue,
                required DateTime createdAt,
                required DateTime updatedAt,
              }) => HadithPinFoldersCompanion.insert(
                id: id,
                name: name,
                colorValue: colorValue,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$HadithPinFoldersTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({hadithPinsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (hadithPinsRefs) db.hadithPins],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (hadithPinsRefs)
                    await $_getPrefetchedData<
                      HadithPinFolderData,
                      $HadithPinFoldersTable,
                      HadithPinData
                    >(
                      currentTable: table,
                      referencedTable: $$HadithPinFoldersTableReferences
                          ._hadithPinsRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$HadithPinFoldersTableReferences(
                            db,
                            table,
                            p0,
                          ).hadithPinsRefs,
                      referencedItemsForCurrentItem: (item, referencedItems) =>
                          referencedItems.where((e) => e.folderId == item.id),
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$HadithPinFoldersTableProcessedTableManager =
    ProcessedTableManager<
      _$UserDataDatabase,
      $HadithPinFoldersTable,
      HadithPinFolderData,
      $$HadithPinFoldersTableFilterComposer,
      $$HadithPinFoldersTableOrderingComposer,
      $$HadithPinFoldersTableAnnotationComposer,
      $$HadithPinFoldersTableCreateCompanionBuilder,
      $$HadithPinFoldersTableUpdateCompanionBuilder,
      (HadithPinFolderData, $$HadithPinFoldersTableReferences),
      HadithPinFolderData,
      PrefetchHooks Function({bool hadithPinsRefs})
    >;
typedef $$HadithPinsTableCreateCompanionBuilder =
    HadithPinsCompanion Function({
      Value<int> id,
      required int hadithId,
      required String bookName,
      required int chapterId,
      required int folderId,
      required DateTime createdAt,
    });
typedef $$HadithPinsTableUpdateCompanionBuilder =
    HadithPinsCompanion Function({
      Value<int> id,
      Value<int> hadithId,
      Value<String> bookName,
      Value<int> chapterId,
      Value<int> folderId,
      Value<DateTime> createdAt,
    });

final class $$HadithPinsTableReferences
    extends
        BaseReferences<_$UserDataDatabase, $HadithPinsTable, HadithPinData> {
  $$HadithPinsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $HadithPinFoldersTable _folderIdTable(_$UserDataDatabase db) =>
      db.hadithPinFolders.createAlias(
        $_aliasNameGenerator(db.hadithPins.folderId, db.hadithPinFolders.id),
      );

  $$HadithPinFoldersTableProcessedTableManager get folderId {
    final $_column = $_itemColumn<int>('folder_id')!;

    final manager = $$HadithPinFoldersTableTableManager(
      $_db,
      $_db.hadithPinFolders,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_folderIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$HadithPinsTableFilterComposer
    extends Composer<_$UserDataDatabase, $HadithPinsTable> {
  $$HadithPinsTableFilterComposer({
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

  ColumnFilters<int> get hadithId => $composableBuilder(
    column: $table.hadithId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get bookName => $composableBuilder(
    column: $table.bookName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get chapterId => $composableBuilder(
    column: $table.chapterId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  $$HadithPinFoldersTableFilterComposer get folderId {
    final $$HadithPinFoldersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.folderId,
      referencedTable: $db.hadithPinFolders,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$HadithPinFoldersTableFilterComposer(
            $db: $db,
            $table: $db.hadithPinFolders,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$HadithPinsTableOrderingComposer
    extends Composer<_$UserDataDatabase, $HadithPinsTable> {
  $$HadithPinsTableOrderingComposer({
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

  ColumnOrderings<int> get hadithId => $composableBuilder(
    column: $table.hadithId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get bookName => $composableBuilder(
    column: $table.bookName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get chapterId => $composableBuilder(
    column: $table.chapterId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$HadithPinFoldersTableOrderingComposer get folderId {
    final $$HadithPinFoldersTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.folderId,
      referencedTable: $db.hadithPinFolders,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$HadithPinFoldersTableOrderingComposer(
            $db: $db,
            $table: $db.hadithPinFolders,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$HadithPinsTableAnnotationComposer
    extends Composer<_$UserDataDatabase, $HadithPinsTable> {
  $$HadithPinsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get hadithId =>
      $composableBuilder(column: $table.hadithId, builder: (column) => column);

  GeneratedColumn<String> get bookName =>
      $composableBuilder(column: $table.bookName, builder: (column) => column);

  GeneratedColumn<int> get chapterId =>
      $composableBuilder(column: $table.chapterId, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$HadithPinFoldersTableAnnotationComposer get folderId {
    final $$HadithPinFoldersTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.folderId,
      referencedTable: $db.hadithPinFolders,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$HadithPinFoldersTableAnnotationComposer(
            $db: $db,
            $table: $db.hadithPinFolders,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$HadithPinsTableTableManager
    extends
        RootTableManager<
          _$UserDataDatabase,
          $HadithPinsTable,
          HadithPinData,
          $$HadithPinsTableFilterComposer,
          $$HadithPinsTableOrderingComposer,
          $$HadithPinsTableAnnotationComposer,
          $$HadithPinsTableCreateCompanionBuilder,
          $$HadithPinsTableUpdateCompanionBuilder,
          (HadithPinData, $$HadithPinsTableReferences),
          HadithPinData,
          PrefetchHooks Function({bool folderId})
        > {
  $$HadithPinsTableTableManager(_$UserDataDatabase db, $HadithPinsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$HadithPinsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$HadithPinsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$HadithPinsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> hadithId = const Value.absent(),
                Value<String> bookName = const Value.absent(),
                Value<int> chapterId = const Value.absent(),
                Value<int> folderId = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => HadithPinsCompanion(
                id: id,
                hadithId: hadithId,
                bookName: bookName,
                chapterId: chapterId,
                folderId: folderId,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int hadithId,
                required String bookName,
                required int chapterId,
                required int folderId,
                required DateTime createdAt,
              }) => HadithPinsCompanion.insert(
                id: id,
                hadithId: hadithId,
                bookName: bookName,
                chapterId: chapterId,
                folderId: folderId,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$HadithPinsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({folderId = false}) {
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
                    if (folderId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.folderId,
                                referencedTable: $$HadithPinsTableReferences
                                    ._folderIdTable(db),
                                referencedColumn: $$HadithPinsTableReferences
                                    ._folderIdTable(db)
                                    .id,
                              )
                              as T;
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

typedef $$HadithPinsTableProcessedTableManager =
    ProcessedTableManager<
      _$UserDataDatabase,
      $HadithPinsTable,
      HadithPinData,
      $$HadithPinsTableFilterComposer,
      $$HadithPinsTableOrderingComposer,
      $$HadithPinsTableAnnotationComposer,
      $$HadithPinsTableCreateCompanionBuilder,
      $$HadithPinsTableUpdateCompanionBuilder,
      (HadithPinData, $$HadithPinsTableReferences),
      HadithPinData,
      PrefetchHooks Function({bool folderId})
    >;
typedef $$QuranBookmarkFoldersTableCreateCompanionBuilder =
    QuranBookmarkFoldersCompanion Function({
      Value<int> id,
      required String name,
      required int colorValue,
      required DateTime createdAt,
      required DateTime updatedAt,
    });
typedef $$QuranBookmarkFoldersTableUpdateCompanionBuilder =
    QuranBookmarkFoldersCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<int> colorValue,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });

final class $$QuranBookmarkFoldersTableReferences
    extends
        BaseReferences<
          _$UserDataDatabase,
          $QuranBookmarkFoldersTable,
          QuranBookmarkFolderData
        > {
  $$QuranBookmarkFoldersTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static MultiTypedResultKey<$QuranBookmarksTable, List<QuranBookmarkData>>
  _quranBookmarksRefsTable(_$UserDataDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.quranBookmarks,
        aliasName: $_aliasNameGenerator(
          db.quranBookmarkFolders.id,
          db.quranBookmarks.folderId,
        ),
      );

  $$QuranBookmarksTableProcessedTableManager get quranBookmarksRefs {
    final manager = $$QuranBookmarksTableTableManager(
      $_db,
      $_db.quranBookmarks,
    ).filter((f) => f.folderId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_quranBookmarksRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$QuranBookmarkFoldersTableFilterComposer
    extends Composer<_$UserDataDatabase, $QuranBookmarkFoldersTable> {
  $$QuranBookmarkFoldersTableFilterComposer({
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

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get colorValue => $composableBuilder(
    column: $table.colorValue,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> quranBookmarksRefs(
    Expression<bool> Function($$QuranBookmarksTableFilterComposer f) f,
  ) {
    final $$QuranBookmarksTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.quranBookmarks,
      getReferencedColumn: (t) => t.folderId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$QuranBookmarksTableFilterComposer(
            $db: $db,
            $table: $db.quranBookmarks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$QuranBookmarkFoldersTableOrderingComposer
    extends Composer<_$UserDataDatabase, $QuranBookmarkFoldersTable> {
  $$QuranBookmarkFoldersTableOrderingComposer({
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

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get colorValue => $composableBuilder(
    column: $table.colorValue,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$QuranBookmarkFoldersTableAnnotationComposer
    extends Composer<_$UserDataDatabase, $QuranBookmarkFoldersTable> {
  $$QuranBookmarkFoldersTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<int> get colorValue => $composableBuilder(
    column: $table.colorValue,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  Expression<T> quranBookmarksRefs<T extends Object>(
    Expression<T> Function($$QuranBookmarksTableAnnotationComposer a) f,
  ) {
    final $$QuranBookmarksTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.quranBookmarks,
      getReferencedColumn: (t) => t.folderId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$QuranBookmarksTableAnnotationComposer(
            $db: $db,
            $table: $db.quranBookmarks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$QuranBookmarkFoldersTableTableManager
    extends
        RootTableManager<
          _$UserDataDatabase,
          $QuranBookmarkFoldersTable,
          QuranBookmarkFolderData,
          $$QuranBookmarkFoldersTableFilterComposer,
          $$QuranBookmarkFoldersTableOrderingComposer,
          $$QuranBookmarkFoldersTableAnnotationComposer,
          $$QuranBookmarkFoldersTableCreateCompanionBuilder,
          $$QuranBookmarkFoldersTableUpdateCompanionBuilder,
          (QuranBookmarkFolderData, $$QuranBookmarkFoldersTableReferences),
          QuranBookmarkFolderData,
          PrefetchHooks Function({bool quranBookmarksRefs})
        > {
  $$QuranBookmarkFoldersTableTableManager(
    _$UserDataDatabase db,
    $QuranBookmarkFoldersTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$QuranBookmarkFoldersTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$QuranBookmarkFoldersTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$QuranBookmarkFoldersTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<int> colorValue = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => QuranBookmarkFoldersCompanion(
                id: id,
                name: name,
                colorValue: colorValue,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                required int colorValue,
                required DateTime createdAt,
                required DateTime updatedAt,
              }) => QuranBookmarkFoldersCompanion.insert(
                id: id,
                name: name,
                colorValue: colorValue,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$QuranBookmarkFoldersTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({quranBookmarksRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (quranBookmarksRefs) db.quranBookmarks,
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (quranBookmarksRefs)
                    await $_getPrefetchedData<
                      QuranBookmarkFolderData,
                      $QuranBookmarkFoldersTable,
                      QuranBookmarkData
                    >(
                      currentTable: table,
                      referencedTable: $$QuranBookmarkFoldersTableReferences
                          ._quranBookmarksRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$QuranBookmarkFoldersTableReferences(
                            db,
                            table,
                            p0,
                          ).quranBookmarksRefs,
                      referencedItemsForCurrentItem: (item, referencedItems) =>
                          referencedItems.where((e) => e.folderId == item.id),
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$QuranBookmarkFoldersTableProcessedTableManager =
    ProcessedTableManager<
      _$UserDataDatabase,
      $QuranBookmarkFoldersTable,
      QuranBookmarkFolderData,
      $$QuranBookmarkFoldersTableFilterComposer,
      $$QuranBookmarkFoldersTableOrderingComposer,
      $$QuranBookmarkFoldersTableAnnotationComposer,
      $$QuranBookmarkFoldersTableCreateCompanionBuilder,
      $$QuranBookmarkFoldersTableUpdateCompanionBuilder,
      (QuranBookmarkFolderData, $$QuranBookmarkFoldersTableReferences),
      QuranBookmarkFolderData,
      PrefetchHooks Function({bool quranBookmarksRefs})
    >;
typedef $$QuranBookmarksTableCreateCompanionBuilder =
    QuranBookmarksCompanion Function({
      Value<int> id,
      required int surahId,
      required int ayahId,
      required int folderId,
      required DateTime createdAt,
    });
typedef $$QuranBookmarksTableUpdateCompanionBuilder =
    QuranBookmarksCompanion Function({
      Value<int> id,
      Value<int> surahId,
      Value<int> ayahId,
      Value<int> folderId,
      Value<DateTime> createdAt,
    });

final class $$QuranBookmarksTableReferences
    extends
        BaseReferences<
          _$UserDataDatabase,
          $QuranBookmarksTable,
          QuranBookmarkData
        > {
  $$QuranBookmarksTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $QuranBookmarkFoldersTable _folderIdTable(_$UserDataDatabase db) =>
      db.quranBookmarkFolders.createAlias(
        $_aliasNameGenerator(
          db.quranBookmarks.folderId,
          db.quranBookmarkFolders.id,
        ),
      );

  $$QuranBookmarkFoldersTableProcessedTableManager get folderId {
    final $_column = $_itemColumn<int>('folder_id')!;

    final manager = $$QuranBookmarkFoldersTableTableManager(
      $_db,
      $_db.quranBookmarkFolders,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_folderIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$QuranBookmarksTableFilterComposer
    extends Composer<_$UserDataDatabase, $QuranBookmarksTable> {
  $$QuranBookmarksTableFilterComposer({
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

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  $$QuranBookmarkFoldersTableFilterComposer get folderId {
    final $$QuranBookmarkFoldersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.folderId,
      referencedTable: $db.quranBookmarkFolders,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$QuranBookmarkFoldersTableFilterComposer(
            $db: $db,
            $table: $db.quranBookmarkFolders,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$QuranBookmarksTableOrderingComposer
    extends Composer<_$UserDataDatabase, $QuranBookmarksTable> {
  $$QuranBookmarksTableOrderingComposer({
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

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$QuranBookmarkFoldersTableOrderingComposer get folderId {
    final $$QuranBookmarkFoldersTableOrderingComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.folderId,
          referencedTable: $db.quranBookmarkFolders,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$QuranBookmarkFoldersTableOrderingComposer(
                $db: $db,
                $table: $db.quranBookmarkFolders,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$QuranBookmarksTableAnnotationComposer
    extends Composer<_$UserDataDatabase, $QuranBookmarksTable> {
  $$QuranBookmarksTableAnnotationComposer({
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

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$QuranBookmarkFoldersTableAnnotationComposer get folderId {
    final $$QuranBookmarkFoldersTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.folderId,
          referencedTable: $db.quranBookmarkFolders,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$QuranBookmarkFoldersTableAnnotationComposer(
                $db: $db,
                $table: $db.quranBookmarkFolders,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$QuranBookmarksTableTableManager
    extends
        RootTableManager<
          _$UserDataDatabase,
          $QuranBookmarksTable,
          QuranBookmarkData,
          $$QuranBookmarksTableFilterComposer,
          $$QuranBookmarksTableOrderingComposer,
          $$QuranBookmarksTableAnnotationComposer,
          $$QuranBookmarksTableCreateCompanionBuilder,
          $$QuranBookmarksTableUpdateCompanionBuilder,
          (QuranBookmarkData, $$QuranBookmarksTableReferences),
          QuranBookmarkData,
          PrefetchHooks Function({bool folderId})
        > {
  $$QuranBookmarksTableTableManager(
    _$UserDataDatabase db,
    $QuranBookmarksTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$QuranBookmarksTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$QuranBookmarksTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$QuranBookmarksTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> surahId = const Value.absent(),
                Value<int> ayahId = const Value.absent(),
                Value<int> folderId = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => QuranBookmarksCompanion(
                id: id,
                surahId: surahId,
                ayahId: ayahId,
                folderId: folderId,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int surahId,
                required int ayahId,
                required int folderId,
                required DateTime createdAt,
              }) => QuranBookmarksCompanion.insert(
                id: id,
                surahId: surahId,
                ayahId: ayahId,
                folderId: folderId,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$QuranBookmarksTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({folderId = false}) {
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
                    if (folderId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.folderId,
                                referencedTable: $$QuranBookmarksTableReferences
                                    ._folderIdTable(db),
                                referencedColumn:
                                    $$QuranBookmarksTableReferences
                                        ._folderIdTable(db)
                                        .id,
                              )
                              as T;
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

typedef $$QuranBookmarksTableProcessedTableManager =
    ProcessedTableManager<
      _$UserDataDatabase,
      $QuranBookmarksTable,
      QuranBookmarkData,
      $$QuranBookmarksTableFilterComposer,
      $$QuranBookmarksTableOrderingComposer,
      $$QuranBookmarksTableAnnotationComposer,
      $$QuranBookmarksTableCreateCompanionBuilder,
      $$QuranBookmarksTableUpdateCompanionBuilder,
      (QuranBookmarkData, $$QuranBookmarksTableReferences),
      QuranBookmarkData,
      PrefetchHooks Function({bool folderId})
    >;
typedef $$QuranPinFoldersTableCreateCompanionBuilder =
    QuranPinFoldersCompanion Function({
      Value<int> id,
      required String name,
      required int colorValue,
      required DateTime createdAt,
      required DateTime updatedAt,
    });
typedef $$QuranPinFoldersTableUpdateCompanionBuilder =
    QuranPinFoldersCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<int> colorValue,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });

final class $$QuranPinFoldersTableReferences
    extends
        BaseReferences<
          _$UserDataDatabase,
          $QuranPinFoldersTable,
          QuranPinFolderData
        > {
  $$QuranPinFoldersTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static MultiTypedResultKey<$QuranPinsTable, List<QuranPinData>>
  _quranPinsRefsTable(_$UserDataDatabase db) => MultiTypedResultKey.fromTable(
    db.quranPins,
    aliasName: $_aliasNameGenerator(
      db.quranPinFolders.id,
      db.quranPins.folderId,
    ),
  );

  $$QuranPinsTableProcessedTableManager get quranPinsRefs {
    final manager = $$QuranPinsTableTableManager(
      $_db,
      $_db.quranPins,
    ).filter((f) => f.folderId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_quranPinsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$QuranPinFoldersTableFilterComposer
    extends Composer<_$UserDataDatabase, $QuranPinFoldersTable> {
  $$QuranPinFoldersTableFilterComposer({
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

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get colorValue => $composableBuilder(
    column: $table.colorValue,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> quranPinsRefs(
    Expression<bool> Function($$QuranPinsTableFilterComposer f) f,
  ) {
    final $$QuranPinsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.quranPins,
      getReferencedColumn: (t) => t.folderId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$QuranPinsTableFilterComposer(
            $db: $db,
            $table: $db.quranPins,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$QuranPinFoldersTableOrderingComposer
    extends Composer<_$UserDataDatabase, $QuranPinFoldersTable> {
  $$QuranPinFoldersTableOrderingComposer({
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

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get colorValue => $composableBuilder(
    column: $table.colorValue,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$QuranPinFoldersTableAnnotationComposer
    extends Composer<_$UserDataDatabase, $QuranPinFoldersTable> {
  $$QuranPinFoldersTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<int> get colorValue => $composableBuilder(
    column: $table.colorValue,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  Expression<T> quranPinsRefs<T extends Object>(
    Expression<T> Function($$QuranPinsTableAnnotationComposer a) f,
  ) {
    final $$QuranPinsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.quranPins,
      getReferencedColumn: (t) => t.folderId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$QuranPinsTableAnnotationComposer(
            $db: $db,
            $table: $db.quranPins,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$QuranPinFoldersTableTableManager
    extends
        RootTableManager<
          _$UserDataDatabase,
          $QuranPinFoldersTable,
          QuranPinFolderData,
          $$QuranPinFoldersTableFilterComposer,
          $$QuranPinFoldersTableOrderingComposer,
          $$QuranPinFoldersTableAnnotationComposer,
          $$QuranPinFoldersTableCreateCompanionBuilder,
          $$QuranPinFoldersTableUpdateCompanionBuilder,
          (QuranPinFolderData, $$QuranPinFoldersTableReferences),
          QuranPinFolderData,
          PrefetchHooks Function({bool quranPinsRefs})
        > {
  $$QuranPinFoldersTableTableManager(
    _$UserDataDatabase db,
    $QuranPinFoldersTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$QuranPinFoldersTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$QuranPinFoldersTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$QuranPinFoldersTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<int> colorValue = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => QuranPinFoldersCompanion(
                id: id,
                name: name,
                colorValue: colorValue,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                required int colorValue,
                required DateTime createdAt,
                required DateTime updatedAt,
              }) => QuranPinFoldersCompanion.insert(
                id: id,
                name: name,
                colorValue: colorValue,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$QuranPinFoldersTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({quranPinsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (quranPinsRefs) db.quranPins],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (quranPinsRefs)
                    await $_getPrefetchedData<
                      QuranPinFolderData,
                      $QuranPinFoldersTable,
                      QuranPinData
                    >(
                      currentTable: table,
                      referencedTable: $$QuranPinFoldersTableReferences
                          ._quranPinsRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$QuranPinFoldersTableReferences(
                            db,
                            table,
                            p0,
                          ).quranPinsRefs,
                      referencedItemsForCurrentItem: (item, referencedItems) =>
                          referencedItems.where((e) => e.folderId == item.id),
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$QuranPinFoldersTableProcessedTableManager =
    ProcessedTableManager<
      _$UserDataDatabase,
      $QuranPinFoldersTable,
      QuranPinFolderData,
      $$QuranPinFoldersTableFilterComposer,
      $$QuranPinFoldersTableOrderingComposer,
      $$QuranPinFoldersTableAnnotationComposer,
      $$QuranPinFoldersTableCreateCompanionBuilder,
      $$QuranPinFoldersTableUpdateCompanionBuilder,
      (QuranPinFolderData, $$QuranPinFoldersTableReferences),
      QuranPinFolderData,
      PrefetchHooks Function({bool quranPinsRefs})
    >;
typedef $$QuranPinsTableCreateCompanionBuilder =
    QuranPinsCompanion Function({
      Value<int> id,
      required int surahId,
      required int ayahId,
      required int folderId,
      required DateTime createdAt,
    });
typedef $$QuranPinsTableUpdateCompanionBuilder =
    QuranPinsCompanion Function({
      Value<int> id,
      Value<int> surahId,
      Value<int> ayahId,
      Value<int> folderId,
      Value<DateTime> createdAt,
    });

final class $$QuranPinsTableReferences
    extends BaseReferences<_$UserDataDatabase, $QuranPinsTable, QuranPinData> {
  $$QuranPinsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $QuranPinFoldersTable _folderIdTable(_$UserDataDatabase db) =>
      db.quranPinFolders.createAlias(
        $_aliasNameGenerator(db.quranPins.folderId, db.quranPinFolders.id),
      );

  $$QuranPinFoldersTableProcessedTableManager get folderId {
    final $_column = $_itemColumn<int>('folder_id')!;

    final manager = $$QuranPinFoldersTableTableManager(
      $_db,
      $_db.quranPinFolders,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_folderIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$QuranPinsTableFilterComposer
    extends Composer<_$UserDataDatabase, $QuranPinsTable> {
  $$QuranPinsTableFilterComposer({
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

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  $$QuranPinFoldersTableFilterComposer get folderId {
    final $$QuranPinFoldersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.folderId,
      referencedTable: $db.quranPinFolders,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$QuranPinFoldersTableFilterComposer(
            $db: $db,
            $table: $db.quranPinFolders,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$QuranPinsTableOrderingComposer
    extends Composer<_$UserDataDatabase, $QuranPinsTable> {
  $$QuranPinsTableOrderingComposer({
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

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$QuranPinFoldersTableOrderingComposer get folderId {
    final $$QuranPinFoldersTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.folderId,
      referencedTable: $db.quranPinFolders,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$QuranPinFoldersTableOrderingComposer(
            $db: $db,
            $table: $db.quranPinFolders,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$QuranPinsTableAnnotationComposer
    extends Composer<_$UserDataDatabase, $QuranPinsTable> {
  $$QuranPinsTableAnnotationComposer({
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

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$QuranPinFoldersTableAnnotationComposer get folderId {
    final $$QuranPinFoldersTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.folderId,
      referencedTable: $db.quranPinFolders,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$QuranPinFoldersTableAnnotationComposer(
            $db: $db,
            $table: $db.quranPinFolders,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$QuranPinsTableTableManager
    extends
        RootTableManager<
          _$UserDataDatabase,
          $QuranPinsTable,
          QuranPinData,
          $$QuranPinsTableFilterComposer,
          $$QuranPinsTableOrderingComposer,
          $$QuranPinsTableAnnotationComposer,
          $$QuranPinsTableCreateCompanionBuilder,
          $$QuranPinsTableUpdateCompanionBuilder,
          (QuranPinData, $$QuranPinsTableReferences),
          QuranPinData,
          PrefetchHooks Function({bool folderId})
        > {
  $$QuranPinsTableTableManager(_$UserDataDatabase db, $QuranPinsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$QuranPinsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$QuranPinsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$QuranPinsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> surahId = const Value.absent(),
                Value<int> ayahId = const Value.absent(),
                Value<int> folderId = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => QuranPinsCompanion(
                id: id,
                surahId: surahId,
                ayahId: ayahId,
                folderId: folderId,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int surahId,
                required int ayahId,
                required int folderId,
                required DateTime createdAt,
              }) => QuranPinsCompanion.insert(
                id: id,
                surahId: surahId,
                ayahId: ayahId,
                folderId: folderId,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$QuranPinsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({folderId = false}) {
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
                    if (folderId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.folderId,
                                referencedTable: $$QuranPinsTableReferences
                                    ._folderIdTable(db),
                                referencedColumn: $$QuranPinsTableReferences
                                    ._folderIdTable(db)
                                    .id,
                              )
                              as T;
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

typedef $$QuranPinsTableProcessedTableManager =
    ProcessedTableManager<
      _$UserDataDatabase,
      $QuranPinsTable,
      QuranPinData,
      $$QuranPinsTableFilterComposer,
      $$QuranPinsTableOrderingComposer,
      $$QuranPinsTableAnnotationComposer,
      $$QuranPinsTableCreateCompanionBuilder,
      $$QuranPinsTableUpdateCompanionBuilder,
      (QuranPinData, $$QuranPinsTableReferences),
      QuranPinData,
      PrefetchHooks Function({bool folderId})
    >;
typedef $$SalahTrackersTableCreateCompanionBuilder =
    SalahTrackersCompanion Function({
      Value<int> id,
      required int dateKey,
      required int prayerType,
      Value<int> status,
      Value<DateTime?> completedAt,
      required DateTime createdAt,
      required DateTime updatedAt,
    });
typedef $$SalahTrackersTableUpdateCompanionBuilder =
    SalahTrackersCompanion Function({
      Value<int> id,
      Value<int> dateKey,
      Value<int> prayerType,
      Value<int> status,
      Value<DateTime?> completedAt,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });

class $$SalahTrackersTableFilterComposer
    extends Composer<_$UserDataDatabase, $SalahTrackersTable> {
  $$SalahTrackersTableFilterComposer({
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

  ColumnFilters<int> get dateKey => $composableBuilder(
    column: $table.dateKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get prayerType => $composableBuilder(
    column: $table.prayerType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SalahTrackersTableOrderingComposer
    extends Composer<_$UserDataDatabase, $SalahTrackersTable> {
  $$SalahTrackersTableOrderingComposer({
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

  ColumnOrderings<int> get dateKey => $composableBuilder(
    column: $table.dateKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get prayerType => $composableBuilder(
    column: $table.prayerType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SalahTrackersTableAnnotationComposer
    extends Composer<_$UserDataDatabase, $SalahTrackersTable> {
  $$SalahTrackersTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get dateKey =>
      $composableBuilder(column: $table.dateKey, builder: (column) => column);

  GeneratedColumn<int> get prayerType => $composableBuilder(
    column: $table.prayerType,
    builder: (column) => column,
  );

  GeneratedColumn<int> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<DateTime> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$SalahTrackersTableTableManager
    extends
        RootTableManager<
          _$UserDataDatabase,
          $SalahTrackersTable,
          SalahTrackerData,
          $$SalahTrackersTableFilterComposer,
          $$SalahTrackersTableOrderingComposer,
          $$SalahTrackersTableAnnotationComposer,
          $$SalahTrackersTableCreateCompanionBuilder,
          $$SalahTrackersTableUpdateCompanionBuilder,
          (
            SalahTrackerData,
            BaseReferences<
              _$UserDataDatabase,
              $SalahTrackersTable,
              SalahTrackerData
            >,
          ),
          SalahTrackerData,
          PrefetchHooks Function()
        > {
  $$SalahTrackersTableTableManager(
    _$UserDataDatabase db,
    $SalahTrackersTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SalahTrackersTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SalahTrackersTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SalahTrackersTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> dateKey = const Value.absent(),
                Value<int> prayerType = const Value.absent(),
                Value<int> status = const Value.absent(),
                Value<DateTime?> completedAt = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => SalahTrackersCompanion(
                id: id,
                dateKey: dateKey,
                prayerType: prayerType,
                status: status,
                completedAt: completedAt,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int dateKey,
                required int prayerType,
                Value<int> status = const Value.absent(),
                Value<DateTime?> completedAt = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
              }) => SalahTrackersCompanion.insert(
                id: id,
                dateKey: dateKey,
                prayerType: prayerType,
                status: status,
                completedAt: completedAt,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SalahTrackersTableProcessedTableManager =
    ProcessedTableManager<
      _$UserDataDatabase,
      $SalahTrackersTable,
      SalahTrackerData,
      $$SalahTrackersTableFilterComposer,
      $$SalahTrackersTableOrderingComposer,
      $$SalahTrackersTableAnnotationComposer,
      $$SalahTrackersTableCreateCompanionBuilder,
      $$SalahTrackersTableUpdateCompanionBuilder,
      (
        SalahTrackerData,
        BaseReferences<
          _$UserDataDatabase,
          $SalahTrackersTable,
          SalahTrackerData
        >,
      ),
      SalahTrackerData,
      PrefetchHooks Function()
    >;
typedef $$SchedulePlansTableCreateCompanionBuilder =
    SchedulePlansCompanion Function({
      Value<int> id,
      required String planName,
      Value<String?> description,
      Value<String?> planTime,
      Value<int> hour,
      Value<int> minute,
      Value<bool> notificationEnabled,
      required DateTime createdAt,
      Value<DateTime?> updatedAt,
    });
typedef $$SchedulePlansTableUpdateCompanionBuilder =
    SchedulePlansCompanion Function({
      Value<int> id,
      Value<String> planName,
      Value<String?> description,
      Value<String?> planTime,
      Value<int> hour,
      Value<int> minute,
      Value<bool> notificationEnabled,
      Value<DateTime> createdAt,
      Value<DateTime?> updatedAt,
    });

final class $$SchedulePlansTableReferences
    extends
        BaseReferences<
          _$UserDataDatabase,
          $SchedulePlansTable,
          SchedulePlanData
        > {
  $$SchedulePlansTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static MultiTypedResultKey<$ScheduleDuasTable, List<ScheduleDuaData>>
  _scheduleDuasRefsTable(_$UserDataDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.scheduleDuas,
        aliasName: $_aliasNameGenerator(
          db.schedulePlans.id,
          db.scheduleDuas.planId,
        ),
      );

  $$ScheduleDuasTableProcessedTableManager get scheduleDuasRefs {
    final manager = $$ScheduleDuasTableTableManager(
      $_db,
      $_db.scheduleDuas,
    ).filter((f) => f.planId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_scheduleDuasRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$SchedulePlansTableFilterComposer
    extends Composer<_$UserDataDatabase, $SchedulePlansTable> {
  $$SchedulePlansTableFilterComposer({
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

  ColumnFilters<String> get planName => $composableBuilder(
    column: $table.planName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get planTime => $composableBuilder(
    column: $table.planTime,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get hour => $composableBuilder(
    column: $table.hour,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get minute => $composableBuilder(
    column: $table.minute,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get notificationEnabled => $composableBuilder(
    column: $table.notificationEnabled,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> scheduleDuasRefs(
    Expression<bool> Function($$ScheduleDuasTableFilterComposer f) f,
  ) {
    final $$ScheduleDuasTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.scheduleDuas,
      getReferencedColumn: (t) => t.planId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ScheduleDuasTableFilterComposer(
            $db: $db,
            $table: $db.scheduleDuas,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$SchedulePlansTableOrderingComposer
    extends Composer<_$UserDataDatabase, $SchedulePlansTable> {
  $$SchedulePlansTableOrderingComposer({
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

  ColumnOrderings<String> get planName => $composableBuilder(
    column: $table.planName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get planTime => $composableBuilder(
    column: $table.planTime,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get hour => $composableBuilder(
    column: $table.hour,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get minute => $composableBuilder(
    column: $table.minute,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get notificationEnabled => $composableBuilder(
    column: $table.notificationEnabled,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SchedulePlansTableAnnotationComposer
    extends Composer<_$UserDataDatabase, $SchedulePlansTable> {
  $$SchedulePlansTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get planName =>
      $composableBuilder(column: $table.planName, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<String> get planTime =>
      $composableBuilder(column: $table.planTime, builder: (column) => column);

  GeneratedColumn<int> get hour =>
      $composableBuilder(column: $table.hour, builder: (column) => column);

  GeneratedColumn<int> get minute =>
      $composableBuilder(column: $table.minute, builder: (column) => column);

  GeneratedColumn<bool> get notificationEnabled => $composableBuilder(
    column: $table.notificationEnabled,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  Expression<T> scheduleDuasRefs<T extends Object>(
    Expression<T> Function($$ScheduleDuasTableAnnotationComposer a) f,
  ) {
    final $$ScheduleDuasTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.scheduleDuas,
      getReferencedColumn: (t) => t.planId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ScheduleDuasTableAnnotationComposer(
            $db: $db,
            $table: $db.scheduleDuas,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$SchedulePlansTableTableManager
    extends
        RootTableManager<
          _$UserDataDatabase,
          $SchedulePlansTable,
          SchedulePlanData,
          $$SchedulePlansTableFilterComposer,
          $$SchedulePlansTableOrderingComposer,
          $$SchedulePlansTableAnnotationComposer,
          $$SchedulePlansTableCreateCompanionBuilder,
          $$SchedulePlansTableUpdateCompanionBuilder,
          (SchedulePlanData, $$SchedulePlansTableReferences),
          SchedulePlanData,
          PrefetchHooks Function({bool scheduleDuasRefs})
        > {
  $$SchedulePlansTableTableManager(
    _$UserDataDatabase db,
    $SchedulePlansTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SchedulePlansTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SchedulePlansTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SchedulePlansTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> planName = const Value.absent(),
                Value<String?> description = const Value.absent(),
                Value<String?> planTime = const Value.absent(),
                Value<int> hour = const Value.absent(),
                Value<int> minute = const Value.absent(),
                Value<bool> notificationEnabled = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime?> updatedAt = const Value.absent(),
              }) => SchedulePlansCompanion(
                id: id,
                planName: planName,
                description: description,
                planTime: planTime,
                hour: hour,
                minute: minute,
                notificationEnabled: notificationEnabled,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String planName,
                Value<String?> description = const Value.absent(),
                Value<String?> planTime = const Value.absent(),
                Value<int> hour = const Value.absent(),
                Value<int> minute = const Value.absent(),
                Value<bool> notificationEnabled = const Value.absent(),
                required DateTime createdAt,
                Value<DateTime?> updatedAt = const Value.absent(),
              }) => SchedulePlansCompanion.insert(
                id: id,
                planName: planName,
                description: description,
                planTime: planTime,
                hour: hour,
                minute: minute,
                notificationEnabled: notificationEnabled,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$SchedulePlansTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({scheduleDuasRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (scheduleDuasRefs) db.scheduleDuas],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (scheduleDuasRefs)
                    await $_getPrefetchedData<
                      SchedulePlanData,
                      $SchedulePlansTable,
                      ScheduleDuaData
                    >(
                      currentTable: table,
                      referencedTable: $$SchedulePlansTableReferences
                          ._scheduleDuasRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$SchedulePlansTableReferences(
                            db,
                            table,
                            p0,
                          ).scheduleDuasRefs,
                      referencedItemsForCurrentItem: (item, referencedItems) =>
                          referencedItems.where((e) => e.planId == item.id),
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$SchedulePlansTableProcessedTableManager =
    ProcessedTableManager<
      _$UserDataDatabase,
      $SchedulePlansTable,
      SchedulePlanData,
      $$SchedulePlansTableFilterComposer,
      $$SchedulePlansTableOrderingComposer,
      $$SchedulePlansTableAnnotationComposer,
      $$SchedulePlansTableCreateCompanionBuilder,
      $$SchedulePlansTableUpdateCompanionBuilder,
      (SchedulePlanData, $$SchedulePlansTableReferences),
      SchedulePlanData,
      PrefetchHooks Function({bool scheduleDuasRefs})
    >;
typedef $$ScheduleDuasTableCreateCompanionBuilder =
    ScheduleDuasCompanion Function({
      Value<int> id,
      required int duaId,
      required int planId,
      required DateTime createdAt,
    });
typedef $$ScheduleDuasTableUpdateCompanionBuilder =
    ScheduleDuasCompanion Function({
      Value<int> id,
      Value<int> duaId,
      Value<int> planId,
      Value<DateTime> createdAt,
    });

final class $$ScheduleDuasTableReferences
    extends
        BaseReferences<
          _$UserDataDatabase,
          $ScheduleDuasTable,
          ScheduleDuaData
        > {
  $$ScheduleDuasTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $SchedulePlansTable _planIdTable(_$UserDataDatabase db) =>
      db.schedulePlans.createAlias(
        $_aliasNameGenerator(db.scheduleDuas.planId, db.schedulePlans.id),
      );

  $$SchedulePlansTableProcessedTableManager get planId {
    final $_column = $_itemColumn<int>('plan_id')!;

    final manager = $$SchedulePlansTableTableManager(
      $_db,
      $_db.schedulePlans,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_planIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ScheduleDuasTableFilterComposer
    extends Composer<_$UserDataDatabase, $ScheduleDuasTable> {
  $$ScheduleDuasTableFilterComposer({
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

  ColumnFilters<int> get duaId => $composableBuilder(
    column: $table.duaId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  $$SchedulePlansTableFilterComposer get planId {
    final $$SchedulePlansTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.planId,
      referencedTable: $db.schedulePlans,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SchedulePlansTableFilterComposer(
            $db: $db,
            $table: $db.schedulePlans,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ScheduleDuasTableOrderingComposer
    extends Composer<_$UserDataDatabase, $ScheduleDuasTable> {
  $$ScheduleDuasTableOrderingComposer({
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

  ColumnOrderings<int> get duaId => $composableBuilder(
    column: $table.duaId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$SchedulePlansTableOrderingComposer get planId {
    final $$SchedulePlansTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.planId,
      referencedTable: $db.schedulePlans,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SchedulePlansTableOrderingComposer(
            $db: $db,
            $table: $db.schedulePlans,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ScheduleDuasTableAnnotationComposer
    extends Composer<_$UserDataDatabase, $ScheduleDuasTable> {
  $$ScheduleDuasTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get duaId =>
      $composableBuilder(column: $table.duaId, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$SchedulePlansTableAnnotationComposer get planId {
    final $$SchedulePlansTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.planId,
      referencedTable: $db.schedulePlans,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SchedulePlansTableAnnotationComposer(
            $db: $db,
            $table: $db.schedulePlans,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ScheduleDuasTableTableManager
    extends
        RootTableManager<
          _$UserDataDatabase,
          $ScheduleDuasTable,
          ScheduleDuaData,
          $$ScheduleDuasTableFilterComposer,
          $$ScheduleDuasTableOrderingComposer,
          $$ScheduleDuasTableAnnotationComposer,
          $$ScheduleDuasTableCreateCompanionBuilder,
          $$ScheduleDuasTableUpdateCompanionBuilder,
          (ScheduleDuaData, $$ScheduleDuasTableReferences),
          ScheduleDuaData,
          PrefetchHooks Function({bool planId})
        > {
  $$ScheduleDuasTableTableManager(
    _$UserDataDatabase db,
    $ScheduleDuasTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ScheduleDuasTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ScheduleDuasTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ScheduleDuasTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> duaId = const Value.absent(),
                Value<int> planId = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => ScheduleDuasCompanion(
                id: id,
                duaId: duaId,
                planId: planId,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int duaId,
                required int planId,
                required DateTime createdAt,
              }) => ScheduleDuasCompanion.insert(
                id: id,
                duaId: duaId,
                planId: planId,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$ScheduleDuasTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({planId = false}) {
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
                    if (planId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.planId,
                                referencedTable: $$ScheduleDuasTableReferences
                                    ._planIdTable(db),
                                referencedColumn: $$ScheduleDuasTableReferences
                                    ._planIdTable(db)
                                    .id,
                              )
                              as T;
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

typedef $$ScheduleDuasTableProcessedTableManager =
    ProcessedTableManager<
      _$UserDataDatabase,
      $ScheduleDuasTable,
      ScheduleDuaData,
      $$ScheduleDuasTableFilterComposer,
      $$ScheduleDuasTableOrderingComposer,
      $$ScheduleDuasTableAnnotationComposer,
      $$ScheduleDuasTableCreateCompanionBuilder,
      $$ScheduleDuasTableUpdateCompanionBuilder,
      (ScheduleDuaData, $$ScheduleDuasTableReferences),
      ScheduleDuaData,
      PrefetchHooks Function({bool planId})
    >;
typedef $$AamalCategoriesTableCreateCompanionBuilder =
    AamalCategoriesCompanion Function({
      Value<int> id,
      required String nameEn,
      required String nameBn,
      Value<String?> icon,
      required int colorValue,
      Value<int> sortOrder,
      Value<bool> isSystem,
      required DateTime createdAt,
    });
typedef $$AamalCategoriesTableUpdateCompanionBuilder =
    AamalCategoriesCompanion Function({
      Value<int> id,
      Value<String> nameEn,
      Value<String> nameBn,
      Value<String?> icon,
      Value<int> colorValue,
      Value<int> sortOrder,
      Value<bool> isSystem,
      Value<DateTime> createdAt,
    });

class $$AamalCategoriesTableFilterComposer
    extends Composer<_$UserDataDatabase, $AamalCategoriesTable> {
  $$AamalCategoriesTableFilterComposer({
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

  ColumnFilters<String> get nameEn => $composableBuilder(
    column: $table.nameEn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nameBn => $composableBuilder(
    column: $table.nameBn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get icon => $composableBuilder(
    column: $table.icon,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get colorValue => $composableBuilder(
    column: $table.colorValue,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isSystem => $composableBuilder(
    column: $table.isSystem,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$AamalCategoriesTableOrderingComposer
    extends Composer<_$UserDataDatabase, $AamalCategoriesTable> {
  $$AamalCategoriesTableOrderingComposer({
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

  ColumnOrderings<String> get nameEn => $composableBuilder(
    column: $table.nameEn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nameBn => $composableBuilder(
    column: $table.nameBn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get icon => $composableBuilder(
    column: $table.icon,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get colorValue => $composableBuilder(
    column: $table.colorValue,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isSystem => $composableBuilder(
    column: $table.isSystem,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AamalCategoriesTableAnnotationComposer
    extends Composer<_$UserDataDatabase, $AamalCategoriesTable> {
  $$AamalCategoriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get nameEn =>
      $composableBuilder(column: $table.nameEn, builder: (column) => column);

  GeneratedColumn<String> get nameBn =>
      $composableBuilder(column: $table.nameBn, builder: (column) => column);

  GeneratedColumn<String> get icon =>
      $composableBuilder(column: $table.icon, builder: (column) => column);

  GeneratedColumn<int> get colorValue => $composableBuilder(
    column: $table.colorValue,
    builder: (column) => column,
  );

  GeneratedColumn<int> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => column);

  GeneratedColumn<bool> get isSystem =>
      $composableBuilder(column: $table.isSystem, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$AamalCategoriesTableTableManager
    extends
        RootTableManager<
          _$UserDataDatabase,
          $AamalCategoriesTable,
          AamalCategoryData,
          $$AamalCategoriesTableFilterComposer,
          $$AamalCategoriesTableOrderingComposer,
          $$AamalCategoriesTableAnnotationComposer,
          $$AamalCategoriesTableCreateCompanionBuilder,
          $$AamalCategoriesTableUpdateCompanionBuilder,
          (
            AamalCategoryData,
            BaseReferences<
              _$UserDataDatabase,
              $AamalCategoriesTable,
              AamalCategoryData
            >,
          ),
          AamalCategoryData,
          PrefetchHooks Function()
        > {
  $$AamalCategoriesTableTableManager(
    _$UserDataDatabase db,
    $AamalCategoriesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AamalCategoriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AamalCategoriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AamalCategoriesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> nameEn = const Value.absent(),
                Value<String> nameBn = const Value.absent(),
                Value<String?> icon = const Value.absent(),
                Value<int> colorValue = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                Value<bool> isSystem = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => AamalCategoriesCompanion(
                id: id,
                nameEn: nameEn,
                nameBn: nameBn,
                icon: icon,
                colorValue: colorValue,
                sortOrder: sortOrder,
                isSystem: isSystem,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String nameEn,
                required String nameBn,
                Value<String?> icon = const Value.absent(),
                required int colorValue,
                Value<int> sortOrder = const Value.absent(),
                Value<bool> isSystem = const Value.absent(),
                required DateTime createdAt,
              }) => AamalCategoriesCompanion.insert(
                id: id,
                nameEn: nameEn,
                nameBn: nameBn,
                icon: icon,
                colorValue: colorValue,
                sortOrder: sortOrder,
                isSystem: isSystem,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AamalCategoriesTableProcessedTableManager =
    ProcessedTableManager<
      _$UserDataDatabase,
      $AamalCategoriesTable,
      AamalCategoryData,
      $$AamalCategoriesTableFilterComposer,
      $$AamalCategoriesTableOrderingComposer,
      $$AamalCategoriesTableAnnotationComposer,
      $$AamalCategoriesTableCreateCompanionBuilder,
      $$AamalCategoriesTableUpdateCompanionBuilder,
      (
        AamalCategoryData,
        BaseReferences<
          _$UserDataDatabase,
          $AamalCategoriesTable,
          AamalCategoryData
        >,
      ),
      AamalCategoryData,
      PrefetchHooks Function()
    >;
typedef $$AamalTasksTableCreateCompanionBuilder =
    AamalTasksCompanion Function({
      Value<int> id,
      Value<int?> categoryId,
      required String nameEn,
      required String nameBn,
      Value<String?> descriptionEn,
      Value<String?> descriptionBn,
      Value<String?> imagePath,
      Value<int> recurrenceType,
      Value<bool> isSystem,
      Value<bool> isEnabled,
      Value<int> sortOrder,
      Value<int?> reminderHour,
      Value<int?> reminderMinute,
      Value<bool> reminderEnabled,
      required DateTime createdAt,
    });
typedef $$AamalTasksTableUpdateCompanionBuilder =
    AamalTasksCompanion Function({
      Value<int> id,
      Value<int?> categoryId,
      Value<String> nameEn,
      Value<String> nameBn,
      Value<String?> descriptionEn,
      Value<String?> descriptionBn,
      Value<String?> imagePath,
      Value<int> recurrenceType,
      Value<bool> isSystem,
      Value<bool> isEnabled,
      Value<int> sortOrder,
      Value<int?> reminderHour,
      Value<int?> reminderMinute,
      Value<bool> reminderEnabled,
      Value<DateTime> createdAt,
    });

class $$AamalTasksTableFilterComposer
    extends Composer<_$UserDataDatabase, $AamalTasksTable> {
  $$AamalTasksTableFilterComposer({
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

  ColumnFilters<int> get categoryId => $composableBuilder(
    column: $table.categoryId,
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

  ColumnFilters<String> get descriptionEn => $composableBuilder(
    column: $table.descriptionEn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get descriptionBn => $composableBuilder(
    column: $table.descriptionBn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get imagePath => $composableBuilder(
    column: $table.imagePath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get recurrenceType => $composableBuilder(
    column: $table.recurrenceType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isSystem => $composableBuilder(
    column: $table.isSystem,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isEnabled => $composableBuilder(
    column: $table.isEnabled,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get reminderHour => $composableBuilder(
    column: $table.reminderHour,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get reminderMinute => $composableBuilder(
    column: $table.reminderMinute,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get reminderEnabled => $composableBuilder(
    column: $table.reminderEnabled,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$AamalTasksTableOrderingComposer
    extends Composer<_$UserDataDatabase, $AamalTasksTable> {
  $$AamalTasksTableOrderingComposer({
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

  ColumnOrderings<int> get categoryId => $composableBuilder(
    column: $table.categoryId,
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

  ColumnOrderings<String> get descriptionEn => $composableBuilder(
    column: $table.descriptionEn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get descriptionBn => $composableBuilder(
    column: $table.descriptionBn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get imagePath => $composableBuilder(
    column: $table.imagePath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get recurrenceType => $composableBuilder(
    column: $table.recurrenceType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isSystem => $composableBuilder(
    column: $table.isSystem,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isEnabled => $composableBuilder(
    column: $table.isEnabled,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get reminderHour => $composableBuilder(
    column: $table.reminderHour,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get reminderMinute => $composableBuilder(
    column: $table.reminderMinute,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get reminderEnabled => $composableBuilder(
    column: $table.reminderEnabled,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AamalTasksTableAnnotationComposer
    extends Composer<_$UserDataDatabase, $AamalTasksTable> {
  $$AamalTasksTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get categoryId => $composableBuilder(
    column: $table.categoryId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get nameEn =>
      $composableBuilder(column: $table.nameEn, builder: (column) => column);

  GeneratedColumn<String> get nameBn =>
      $composableBuilder(column: $table.nameBn, builder: (column) => column);

  GeneratedColumn<String> get descriptionEn => $composableBuilder(
    column: $table.descriptionEn,
    builder: (column) => column,
  );

  GeneratedColumn<String> get descriptionBn => $composableBuilder(
    column: $table.descriptionBn,
    builder: (column) => column,
  );

  GeneratedColumn<String> get imagePath =>
      $composableBuilder(column: $table.imagePath, builder: (column) => column);

  GeneratedColumn<int> get recurrenceType => $composableBuilder(
    column: $table.recurrenceType,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isSystem =>
      $composableBuilder(column: $table.isSystem, builder: (column) => column);

  GeneratedColumn<bool> get isEnabled =>
      $composableBuilder(column: $table.isEnabled, builder: (column) => column);

  GeneratedColumn<int> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => column);

  GeneratedColumn<int> get reminderHour => $composableBuilder(
    column: $table.reminderHour,
    builder: (column) => column,
  );

  GeneratedColumn<int> get reminderMinute => $composableBuilder(
    column: $table.reminderMinute,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get reminderEnabled => $composableBuilder(
    column: $table.reminderEnabled,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$AamalTasksTableTableManager
    extends
        RootTableManager<
          _$UserDataDatabase,
          $AamalTasksTable,
          AamalTaskData,
          $$AamalTasksTableFilterComposer,
          $$AamalTasksTableOrderingComposer,
          $$AamalTasksTableAnnotationComposer,
          $$AamalTasksTableCreateCompanionBuilder,
          $$AamalTasksTableUpdateCompanionBuilder,
          (
            AamalTaskData,
            BaseReferences<_$UserDataDatabase, $AamalTasksTable, AamalTaskData>,
          ),
          AamalTaskData,
          PrefetchHooks Function()
        > {
  $$AamalTasksTableTableManager(_$UserDataDatabase db, $AamalTasksTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AamalTasksTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AamalTasksTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AamalTasksTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int?> categoryId = const Value.absent(),
                Value<String> nameEn = const Value.absent(),
                Value<String> nameBn = const Value.absent(),
                Value<String?> descriptionEn = const Value.absent(),
                Value<String?> descriptionBn = const Value.absent(),
                Value<String?> imagePath = const Value.absent(),
                Value<int> recurrenceType = const Value.absent(),
                Value<bool> isSystem = const Value.absent(),
                Value<bool> isEnabled = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                Value<int?> reminderHour = const Value.absent(),
                Value<int?> reminderMinute = const Value.absent(),
                Value<bool> reminderEnabled = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => AamalTasksCompanion(
                id: id,
                categoryId: categoryId,
                nameEn: nameEn,
                nameBn: nameBn,
                descriptionEn: descriptionEn,
                descriptionBn: descriptionBn,
                imagePath: imagePath,
                recurrenceType: recurrenceType,
                isSystem: isSystem,
                isEnabled: isEnabled,
                sortOrder: sortOrder,
                reminderHour: reminderHour,
                reminderMinute: reminderMinute,
                reminderEnabled: reminderEnabled,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int?> categoryId = const Value.absent(),
                required String nameEn,
                required String nameBn,
                Value<String?> descriptionEn = const Value.absent(),
                Value<String?> descriptionBn = const Value.absent(),
                Value<String?> imagePath = const Value.absent(),
                Value<int> recurrenceType = const Value.absent(),
                Value<bool> isSystem = const Value.absent(),
                Value<bool> isEnabled = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                Value<int?> reminderHour = const Value.absent(),
                Value<int?> reminderMinute = const Value.absent(),
                Value<bool> reminderEnabled = const Value.absent(),
                required DateTime createdAt,
              }) => AamalTasksCompanion.insert(
                id: id,
                categoryId: categoryId,
                nameEn: nameEn,
                nameBn: nameBn,
                descriptionEn: descriptionEn,
                descriptionBn: descriptionBn,
                imagePath: imagePath,
                recurrenceType: recurrenceType,
                isSystem: isSystem,
                isEnabled: isEnabled,
                sortOrder: sortOrder,
                reminderHour: reminderHour,
                reminderMinute: reminderMinute,
                reminderEnabled: reminderEnabled,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AamalTasksTableProcessedTableManager =
    ProcessedTableManager<
      _$UserDataDatabase,
      $AamalTasksTable,
      AamalTaskData,
      $$AamalTasksTableFilterComposer,
      $$AamalTasksTableOrderingComposer,
      $$AamalTasksTableAnnotationComposer,
      $$AamalTasksTableCreateCompanionBuilder,
      $$AamalTasksTableUpdateCompanionBuilder,
      (
        AamalTaskData,
        BaseReferences<_$UserDataDatabase, $AamalTasksTable, AamalTaskData>,
      ),
      AamalTaskData,
      PrefetchHooks Function()
    >;
typedef $$AamalCompletionsTableCreateCompanionBuilder =
    AamalCompletionsCompanion Function({
      Value<int> id,
      required int taskId,
      required int dateKey,
      Value<int> status,
      Value<DateTime?> completedAt,
      required DateTime createdAt,
    });
typedef $$AamalCompletionsTableUpdateCompanionBuilder =
    AamalCompletionsCompanion Function({
      Value<int> id,
      Value<int> taskId,
      Value<int> dateKey,
      Value<int> status,
      Value<DateTime?> completedAt,
      Value<DateTime> createdAt,
    });

class $$AamalCompletionsTableFilterComposer
    extends Composer<_$UserDataDatabase, $AamalCompletionsTable> {
  $$AamalCompletionsTableFilterComposer({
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

  ColumnFilters<int> get taskId => $composableBuilder(
    column: $table.taskId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get dateKey => $composableBuilder(
    column: $table.dateKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$AamalCompletionsTableOrderingComposer
    extends Composer<_$UserDataDatabase, $AamalCompletionsTable> {
  $$AamalCompletionsTableOrderingComposer({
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

  ColumnOrderings<int> get taskId => $composableBuilder(
    column: $table.taskId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get dateKey => $composableBuilder(
    column: $table.dateKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AamalCompletionsTableAnnotationComposer
    extends Composer<_$UserDataDatabase, $AamalCompletionsTable> {
  $$AamalCompletionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get taskId =>
      $composableBuilder(column: $table.taskId, builder: (column) => column);

  GeneratedColumn<int> get dateKey =>
      $composableBuilder(column: $table.dateKey, builder: (column) => column);

  GeneratedColumn<int> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<DateTime> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$AamalCompletionsTableTableManager
    extends
        RootTableManager<
          _$UserDataDatabase,
          $AamalCompletionsTable,
          AamalCompletionData,
          $$AamalCompletionsTableFilterComposer,
          $$AamalCompletionsTableOrderingComposer,
          $$AamalCompletionsTableAnnotationComposer,
          $$AamalCompletionsTableCreateCompanionBuilder,
          $$AamalCompletionsTableUpdateCompanionBuilder,
          (
            AamalCompletionData,
            BaseReferences<
              _$UserDataDatabase,
              $AamalCompletionsTable,
              AamalCompletionData
            >,
          ),
          AamalCompletionData,
          PrefetchHooks Function()
        > {
  $$AamalCompletionsTableTableManager(
    _$UserDataDatabase db,
    $AamalCompletionsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AamalCompletionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AamalCompletionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AamalCompletionsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> taskId = const Value.absent(),
                Value<int> dateKey = const Value.absent(),
                Value<int> status = const Value.absent(),
                Value<DateTime?> completedAt = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => AamalCompletionsCompanion(
                id: id,
                taskId: taskId,
                dateKey: dateKey,
                status: status,
                completedAt: completedAt,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int taskId,
                required int dateKey,
                Value<int> status = const Value.absent(),
                Value<DateTime?> completedAt = const Value.absent(),
                required DateTime createdAt,
              }) => AamalCompletionsCompanion.insert(
                id: id,
                taskId: taskId,
                dateKey: dateKey,
                status: status,
                completedAt: completedAt,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AamalCompletionsTableProcessedTableManager =
    ProcessedTableManager<
      _$UserDataDatabase,
      $AamalCompletionsTable,
      AamalCompletionData,
      $$AamalCompletionsTableFilterComposer,
      $$AamalCompletionsTableOrderingComposer,
      $$AamalCompletionsTableAnnotationComposer,
      $$AamalCompletionsTableCreateCompanionBuilder,
      $$AamalCompletionsTableUpdateCompanionBuilder,
      (
        AamalCompletionData,
        BaseReferences<
          _$UserDataDatabase,
          $AamalCompletionsTable,
          AamalCompletionData
        >,
      ),
      AamalCompletionData,
      PrefetchHooks Function()
    >;
typedef $$AamalChallengesTableCreateCompanionBuilder =
    AamalChallengesCompanion Function({
      Value<int> id,
      required String nameEn,
      required String nameBn,
      Value<String?> descriptionEn,
      Value<String?> descriptionBn,
      Value<String?> imagePath,
      Value<int?> durationDays,
      Value<int> participantCount,
      Value<String?> taskIds,
      Value<bool> isActive,
      required DateTime createdAt,
    });
typedef $$AamalChallengesTableUpdateCompanionBuilder =
    AamalChallengesCompanion Function({
      Value<int> id,
      Value<String> nameEn,
      Value<String> nameBn,
      Value<String?> descriptionEn,
      Value<String?> descriptionBn,
      Value<String?> imagePath,
      Value<int?> durationDays,
      Value<int> participantCount,
      Value<String?> taskIds,
      Value<bool> isActive,
      Value<DateTime> createdAt,
    });

class $$AamalChallengesTableFilterComposer
    extends Composer<_$UserDataDatabase, $AamalChallengesTable> {
  $$AamalChallengesTableFilterComposer({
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

  ColumnFilters<String> get nameEn => $composableBuilder(
    column: $table.nameEn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nameBn => $composableBuilder(
    column: $table.nameBn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get descriptionEn => $composableBuilder(
    column: $table.descriptionEn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get descriptionBn => $composableBuilder(
    column: $table.descriptionBn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get imagePath => $composableBuilder(
    column: $table.imagePath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get durationDays => $composableBuilder(
    column: $table.durationDays,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get participantCount => $composableBuilder(
    column: $table.participantCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get taskIds => $composableBuilder(
    column: $table.taskIds,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$AamalChallengesTableOrderingComposer
    extends Composer<_$UserDataDatabase, $AamalChallengesTable> {
  $$AamalChallengesTableOrderingComposer({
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

  ColumnOrderings<String> get nameEn => $composableBuilder(
    column: $table.nameEn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nameBn => $composableBuilder(
    column: $table.nameBn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get descriptionEn => $composableBuilder(
    column: $table.descriptionEn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get descriptionBn => $composableBuilder(
    column: $table.descriptionBn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get imagePath => $composableBuilder(
    column: $table.imagePath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get durationDays => $composableBuilder(
    column: $table.durationDays,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get participantCount => $composableBuilder(
    column: $table.participantCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get taskIds => $composableBuilder(
    column: $table.taskIds,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AamalChallengesTableAnnotationComposer
    extends Composer<_$UserDataDatabase, $AamalChallengesTable> {
  $$AamalChallengesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get nameEn =>
      $composableBuilder(column: $table.nameEn, builder: (column) => column);

  GeneratedColumn<String> get nameBn =>
      $composableBuilder(column: $table.nameBn, builder: (column) => column);

  GeneratedColumn<String> get descriptionEn => $composableBuilder(
    column: $table.descriptionEn,
    builder: (column) => column,
  );

  GeneratedColumn<String> get descriptionBn => $composableBuilder(
    column: $table.descriptionBn,
    builder: (column) => column,
  );

  GeneratedColumn<String> get imagePath =>
      $composableBuilder(column: $table.imagePath, builder: (column) => column);

  GeneratedColumn<int> get durationDays => $composableBuilder(
    column: $table.durationDays,
    builder: (column) => column,
  );

  GeneratedColumn<int> get participantCount => $composableBuilder(
    column: $table.participantCount,
    builder: (column) => column,
  );

  GeneratedColumn<String> get taskIds =>
      $composableBuilder(column: $table.taskIds, builder: (column) => column);

  GeneratedColumn<bool> get isActive =>
      $composableBuilder(column: $table.isActive, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$AamalChallengesTableTableManager
    extends
        RootTableManager<
          _$UserDataDatabase,
          $AamalChallengesTable,
          AamalChallengeData,
          $$AamalChallengesTableFilterComposer,
          $$AamalChallengesTableOrderingComposer,
          $$AamalChallengesTableAnnotationComposer,
          $$AamalChallengesTableCreateCompanionBuilder,
          $$AamalChallengesTableUpdateCompanionBuilder,
          (
            AamalChallengeData,
            BaseReferences<
              _$UserDataDatabase,
              $AamalChallengesTable,
              AamalChallengeData
            >,
          ),
          AamalChallengeData,
          PrefetchHooks Function()
        > {
  $$AamalChallengesTableTableManager(
    _$UserDataDatabase db,
    $AamalChallengesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AamalChallengesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AamalChallengesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AamalChallengesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> nameEn = const Value.absent(),
                Value<String> nameBn = const Value.absent(),
                Value<String?> descriptionEn = const Value.absent(),
                Value<String?> descriptionBn = const Value.absent(),
                Value<String?> imagePath = const Value.absent(),
                Value<int?> durationDays = const Value.absent(),
                Value<int> participantCount = const Value.absent(),
                Value<String?> taskIds = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => AamalChallengesCompanion(
                id: id,
                nameEn: nameEn,
                nameBn: nameBn,
                descriptionEn: descriptionEn,
                descriptionBn: descriptionBn,
                imagePath: imagePath,
                durationDays: durationDays,
                participantCount: participantCount,
                taskIds: taskIds,
                isActive: isActive,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String nameEn,
                required String nameBn,
                Value<String?> descriptionEn = const Value.absent(),
                Value<String?> descriptionBn = const Value.absent(),
                Value<String?> imagePath = const Value.absent(),
                Value<int?> durationDays = const Value.absent(),
                Value<int> participantCount = const Value.absent(),
                Value<String?> taskIds = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
                required DateTime createdAt,
              }) => AamalChallengesCompanion.insert(
                id: id,
                nameEn: nameEn,
                nameBn: nameBn,
                descriptionEn: descriptionEn,
                descriptionBn: descriptionBn,
                imagePath: imagePath,
                durationDays: durationDays,
                participantCount: participantCount,
                taskIds: taskIds,
                isActive: isActive,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AamalChallengesTableProcessedTableManager =
    ProcessedTableManager<
      _$UserDataDatabase,
      $AamalChallengesTable,
      AamalChallengeData,
      $$AamalChallengesTableFilterComposer,
      $$AamalChallengesTableOrderingComposer,
      $$AamalChallengesTableAnnotationComposer,
      $$AamalChallengesTableCreateCompanionBuilder,
      $$AamalChallengesTableUpdateCompanionBuilder,
      (
        AamalChallengeData,
        BaseReferences<
          _$UserDataDatabase,
          $AamalChallengesTable,
          AamalChallengeData
        >,
      ),
      AamalChallengeData,
      PrefetchHooks Function()
    >;
typedef $$AamalUserChallengesTableCreateCompanionBuilder =
    AamalUserChallengesCompanion Function({
      Value<int> id,
      required int challengeId,
      required DateTime joinedAt,
      Value<bool> isActive,
      Value<DateTime?> completedAt,
    });
typedef $$AamalUserChallengesTableUpdateCompanionBuilder =
    AamalUserChallengesCompanion Function({
      Value<int> id,
      Value<int> challengeId,
      Value<DateTime> joinedAt,
      Value<bool> isActive,
      Value<DateTime?> completedAt,
    });

class $$AamalUserChallengesTableFilterComposer
    extends Composer<_$UserDataDatabase, $AamalUserChallengesTable> {
  $$AamalUserChallengesTableFilterComposer({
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

  ColumnFilters<int> get challengeId => $composableBuilder(
    column: $table.challengeId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get joinedAt => $composableBuilder(
    column: $table.joinedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$AamalUserChallengesTableOrderingComposer
    extends Composer<_$UserDataDatabase, $AamalUserChallengesTable> {
  $$AamalUserChallengesTableOrderingComposer({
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

  ColumnOrderings<int> get challengeId => $composableBuilder(
    column: $table.challengeId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get joinedAt => $composableBuilder(
    column: $table.joinedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AamalUserChallengesTableAnnotationComposer
    extends Composer<_$UserDataDatabase, $AamalUserChallengesTable> {
  $$AamalUserChallengesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get challengeId => $composableBuilder(
    column: $table.challengeId,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get joinedAt =>
      $composableBuilder(column: $table.joinedAt, builder: (column) => column);

  GeneratedColumn<bool> get isActive =>
      $composableBuilder(column: $table.isActive, builder: (column) => column);

  GeneratedColumn<DateTime> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => column,
  );
}

class $$AamalUserChallengesTableTableManager
    extends
        RootTableManager<
          _$UserDataDatabase,
          $AamalUserChallengesTable,
          AamalUserChallengeData,
          $$AamalUserChallengesTableFilterComposer,
          $$AamalUserChallengesTableOrderingComposer,
          $$AamalUserChallengesTableAnnotationComposer,
          $$AamalUserChallengesTableCreateCompanionBuilder,
          $$AamalUserChallengesTableUpdateCompanionBuilder,
          (
            AamalUserChallengeData,
            BaseReferences<
              _$UserDataDatabase,
              $AamalUserChallengesTable,
              AamalUserChallengeData
            >,
          ),
          AamalUserChallengeData,
          PrefetchHooks Function()
        > {
  $$AamalUserChallengesTableTableManager(
    _$UserDataDatabase db,
    $AamalUserChallengesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AamalUserChallengesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AamalUserChallengesTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$AamalUserChallengesTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> challengeId = const Value.absent(),
                Value<DateTime> joinedAt = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
                Value<DateTime?> completedAt = const Value.absent(),
              }) => AamalUserChallengesCompanion(
                id: id,
                challengeId: challengeId,
                joinedAt: joinedAt,
                isActive: isActive,
                completedAt: completedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int challengeId,
                required DateTime joinedAt,
                Value<bool> isActive = const Value.absent(),
                Value<DateTime?> completedAt = const Value.absent(),
              }) => AamalUserChallengesCompanion.insert(
                id: id,
                challengeId: challengeId,
                joinedAt: joinedAt,
                isActive: isActive,
                completedAt: completedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AamalUserChallengesTableProcessedTableManager =
    ProcessedTableManager<
      _$UserDataDatabase,
      $AamalUserChallengesTable,
      AamalUserChallengeData,
      $$AamalUserChallengesTableFilterComposer,
      $$AamalUserChallengesTableOrderingComposer,
      $$AamalUserChallengesTableAnnotationComposer,
      $$AamalUserChallengesTableCreateCompanionBuilder,
      $$AamalUserChallengesTableUpdateCompanionBuilder,
      (
        AamalUserChallengeData,
        BaseReferences<
          _$UserDataDatabase,
          $AamalUserChallengesTable,
          AamalUserChallengeData
        >,
      ),
      AamalUserChallengeData,
      PrefetchHooks Function()
    >;

class $UserDataDatabaseManager {
  final _$UserDataDatabase _db;
  $UserDataDatabaseManager(this._db);
  $$DuaBookmarkFoldersTableTableManager get duaBookmarkFolders =>
      $$DuaBookmarkFoldersTableTableManager(_db, _db.duaBookmarkFolders);
  $$DuaBookmarksTableTableManager get duaBookmarks =>
      $$DuaBookmarksTableTableManager(_db, _db.duaBookmarks);
  $$DuaPinFoldersTableTableManager get duaPinFolders =>
      $$DuaPinFoldersTableTableManager(_db, _db.duaPinFolders);
  $$DuaPinsTableTableManager get duaPins =>
      $$DuaPinsTableTableManager(_db, _db.duaPins);
  $$HadithBookmarkFoldersTableTableManager get hadithBookmarkFolders =>
      $$HadithBookmarkFoldersTableTableManager(_db, _db.hadithBookmarkFolders);
  $$HadithBookmarksTableTableManager get hadithBookmarks =>
      $$HadithBookmarksTableTableManager(_db, _db.hadithBookmarks);
  $$HadithPinFoldersTableTableManager get hadithPinFolders =>
      $$HadithPinFoldersTableTableManager(_db, _db.hadithPinFolders);
  $$HadithPinsTableTableManager get hadithPins =>
      $$HadithPinsTableTableManager(_db, _db.hadithPins);
  $$QuranBookmarkFoldersTableTableManager get quranBookmarkFolders =>
      $$QuranBookmarkFoldersTableTableManager(_db, _db.quranBookmarkFolders);
  $$QuranBookmarksTableTableManager get quranBookmarks =>
      $$QuranBookmarksTableTableManager(_db, _db.quranBookmarks);
  $$QuranPinFoldersTableTableManager get quranPinFolders =>
      $$QuranPinFoldersTableTableManager(_db, _db.quranPinFolders);
  $$QuranPinsTableTableManager get quranPins =>
      $$QuranPinsTableTableManager(_db, _db.quranPins);
  $$SalahTrackersTableTableManager get salahTrackers =>
      $$SalahTrackersTableTableManager(_db, _db.salahTrackers);
  $$SchedulePlansTableTableManager get schedulePlans =>
      $$SchedulePlansTableTableManager(_db, _db.schedulePlans);
  $$ScheduleDuasTableTableManager get scheduleDuas =>
      $$ScheduleDuasTableTableManager(_db, _db.scheduleDuas);
  $$AamalCategoriesTableTableManager get aamalCategories =>
      $$AamalCategoriesTableTableManager(_db, _db.aamalCategories);
  $$AamalTasksTableTableManager get aamalTasks =>
      $$AamalTasksTableTableManager(_db, _db.aamalTasks);
  $$AamalCompletionsTableTableManager get aamalCompletions =>
      $$AamalCompletionsTableTableManager(_db, _db.aamalCompletions);
  $$AamalChallengesTableTableManager get aamalChallenges =>
      $$AamalChallengesTableTableManager(_db, _db.aamalChallenges);
  $$AamalUserChallengesTableTableManager get aamalUserChallenges =>
      $$AamalUserChallengesTableTableManager(_db, _db.aamalUserChallenges);
}
