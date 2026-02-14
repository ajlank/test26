// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dua_database.dart';

// ignore_for_file: type=lint
class $CategoriesTable extends Categories
    with TableInfo<$CategoriesTable, CategoryData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CategoriesTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _iconMeta = const VerificationMeta('icon');
  @override
  late final GeneratedColumn<String> icon = GeneratedColumn<String>(
    'icon',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _duaCountMeta = const VerificationMeta(
    'duaCount',
  );
  @override
  late final GeneratedColumn<int> duaCount = GeneratedColumn<int>(
    'dua_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _subcatCountMeta = const VerificationMeta(
    'subcatCount',
  );
  @override
  late final GeneratedColumn<int> subcatCount = GeneratedColumn<int>(
    'subcat_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    nameEn,
    nameBn,
    icon,
    duaCount,
    subcatCount,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'categories';
  @override
  VerificationContext validateIntegrity(
    Insertable<CategoryData> instance, {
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
    }
    if (data.containsKey('name_bn')) {
      context.handle(
        _nameBnMeta,
        nameBn.isAcceptableOrUnknown(data['name_bn']!, _nameBnMeta),
      );
    }
    if (data.containsKey('icon')) {
      context.handle(
        _iconMeta,
        icon.isAcceptableOrUnknown(data['icon']!, _iconMeta),
      );
    }
    if (data.containsKey('dua_count')) {
      context.handle(
        _duaCountMeta,
        duaCount.isAcceptableOrUnknown(data['dua_count']!, _duaCountMeta),
      );
    }
    if (data.containsKey('subcat_count')) {
      context.handle(
        _subcatCountMeta,
        subcatCount.isAcceptableOrUnknown(
          data['subcat_count']!,
          _subcatCountMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CategoryData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CategoryData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      nameEn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name_en'],
      ),
      nameBn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name_bn'],
      ),
      icon: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}icon'],
      ),
      duaCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}dua_count'],
      )!,
      subcatCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}subcat_count'],
      )!,
    );
  }

  @override
  $CategoriesTable createAlias(String alias) {
    return $CategoriesTable(attachedDatabase, alias);
  }
}

class CategoryData extends DataClass implements Insertable<CategoryData> {
  final int id;
  final String? nameEn;
  final String? nameBn;
  final String? icon;
  final int duaCount;
  final int subcatCount;
  const CategoryData({
    required this.id,
    this.nameEn,
    this.nameBn,
    this.icon,
    required this.duaCount,
    required this.subcatCount,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    if (!nullToAbsent || nameEn != null) {
      map['name_en'] = Variable<String>(nameEn);
    }
    if (!nullToAbsent || nameBn != null) {
      map['name_bn'] = Variable<String>(nameBn);
    }
    if (!nullToAbsent || icon != null) {
      map['icon'] = Variable<String>(icon);
    }
    map['dua_count'] = Variable<int>(duaCount);
    map['subcat_count'] = Variable<int>(subcatCount);
    return map;
  }

  CategoriesCompanion toCompanion(bool nullToAbsent) {
    return CategoriesCompanion(
      id: Value(id),
      nameEn: nameEn == null && nullToAbsent
          ? const Value.absent()
          : Value(nameEn),
      nameBn: nameBn == null && nullToAbsent
          ? const Value.absent()
          : Value(nameBn),
      icon: icon == null && nullToAbsent ? const Value.absent() : Value(icon),
      duaCount: Value(duaCount),
      subcatCount: Value(subcatCount),
    );
  }

  factory CategoryData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CategoryData(
      id: serializer.fromJson<int>(json['id']),
      nameEn: serializer.fromJson<String?>(json['nameEn']),
      nameBn: serializer.fromJson<String?>(json['nameBn']),
      icon: serializer.fromJson<String?>(json['icon']),
      duaCount: serializer.fromJson<int>(json['duaCount']),
      subcatCount: serializer.fromJson<int>(json['subcatCount']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'nameEn': serializer.toJson<String?>(nameEn),
      'nameBn': serializer.toJson<String?>(nameBn),
      'icon': serializer.toJson<String?>(icon),
      'duaCount': serializer.toJson<int>(duaCount),
      'subcatCount': serializer.toJson<int>(subcatCount),
    };
  }

  CategoryData copyWith({
    int? id,
    Value<String?> nameEn = const Value.absent(),
    Value<String?> nameBn = const Value.absent(),
    Value<String?> icon = const Value.absent(),
    int? duaCount,
    int? subcatCount,
  }) => CategoryData(
    id: id ?? this.id,
    nameEn: nameEn.present ? nameEn.value : this.nameEn,
    nameBn: nameBn.present ? nameBn.value : this.nameBn,
    icon: icon.present ? icon.value : this.icon,
    duaCount: duaCount ?? this.duaCount,
    subcatCount: subcatCount ?? this.subcatCount,
  );
  CategoryData copyWithCompanion(CategoriesCompanion data) {
    return CategoryData(
      id: data.id.present ? data.id.value : this.id,
      nameEn: data.nameEn.present ? data.nameEn.value : this.nameEn,
      nameBn: data.nameBn.present ? data.nameBn.value : this.nameBn,
      icon: data.icon.present ? data.icon.value : this.icon,
      duaCount: data.duaCount.present ? data.duaCount.value : this.duaCount,
      subcatCount: data.subcatCount.present
          ? data.subcatCount.value
          : this.subcatCount,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CategoryData(')
          ..write('id: $id, ')
          ..write('nameEn: $nameEn, ')
          ..write('nameBn: $nameBn, ')
          ..write('icon: $icon, ')
          ..write('duaCount: $duaCount, ')
          ..write('subcatCount: $subcatCount')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, nameEn, nameBn, icon, duaCount, subcatCount);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CategoryData &&
          other.id == this.id &&
          other.nameEn == this.nameEn &&
          other.nameBn == this.nameBn &&
          other.icon == this.icon &&
          other.duaCount == this.duaCount &&
          other.subcatCount == this.subcatCount);
}

class CategoriesCompanion extends UpdateCompanion<CategoryData> {
  final Value<int> id;
  final Value<String?> nameEn;
  final Value<String?> nameBn;
  final Value<String?> icon;
  final Value<int> duaCount;
  final Value<int> subcatCount;
  const CategoriesCompanion({
    this.id = const Value.absent(),
    this.nameEn = const Value.absent(),
    this.nameBn = const Value.absent(),
    this.icon = const Value.absent(),
    this.duaCount = const Value.absent(),
    this.subcatCount = const Value.absent(),
  });
  CategoriesCompanion.insert({
    this.id = const Value.absent(),
    this.nameEn = const Value.absent(),
    this.nameBn = const Value.absent(),
    this.icon = const Value.absent(),
    this.duaCount = const Value.absent(),
    this.subcatCount = const Value.absent(),
  });
  static Insertable<CategoryData> custom({
    Expression<int>? id,
    Expression<String>? nameEn,
    Expression<String>? nameBn,
    Expression<String>? icon,
    Expression<int>? duaCount,
    Expression<int>? subcatCount,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (nameEn != null) 'name_en': nameEn,
      if (nameBn != null) 'name_bn': nameBn,
      if (icon != null) 'icon': icon,
      if (duaCount != null) 'dua_count': duaCount,
      if (subcatCount != null) 'subcat_count': subcatCount,
    });
  }

  CategoriesCompanion copyWith({
    Value<int>? id,
    Value<String?>? nameEn,
    Value<String?>? nameBn,
    Value<String?>? icon,
    Value<int>? duaCount,
    Value<int>? subcatCount,
  }) {
    return CategoriesCompanion(
      id: id ?? this.id,
      nameEn: nameEn ?? this.nameEn,
      nameBn: nameBn ?? this.nameBn,
      icon: icon ?? this.icon,
      duaCount: duaCount ?? this.duaCount,
      subcatCount: subcatCount ?? this.subcatCount,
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
    if (duaCount.present) {
      map['dua_count'] = Variable<int>(duaCount.value);
    }
    if (subcatCount.present) {
      map['subcat_count'] = Variable<int>(subcatCount.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CategoriesCompanion(')
          ..write('id: $id, ')
          ..write('nameEn: $nameEn, ')
          ..write('nameBn: $nameBn, ')
          ..write('icon: $icon, ')
          ..write('duaCount: $duaCount, ')
          ..write('subcatCount: $subcatCount')
          ..write(')'))
        .toString();
  }
}

class $SubcategoriesTable extends Subcategories
    with TableInfo<$SubcategoriesTable, SubcategoryData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SubcategoriesTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _catIdMeta = const VerificationMeta('catId');
  @override
  late final GeneratedColumn<int> catId = GeneratedColumn<int>(
    'cat_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [id, nameEn, nameBn, catId];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'subcategories';
  @override
  VerificationContext validateIntegrity(
    Insertable<SubcategoryData> instance, {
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
    }
    if (data.containsKey('name_bn')) {
      context.handle(
        _nameBnMeta,
        nameBn.isAcceptableOrUnknown(data['name_bn']!, _nameBnMeta),
      );
    }
    if (data.containsKey('cat_id')) {
      context.handle(
        _catIdMeta,
        catId.isAcceptableOrUnknown(data['cat_id']!, _catIdMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SubcategoryData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SubcategoryData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      nameEn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name_en'],
      ),
      nameBn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name_bn'],
      ),
      catId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}cat_id'],
      ),
    );
  }

  @override
  $SubcategoriesTable createAlias(String alias) {
    return $SubcategoriesTable(attachedDatabase, alias);
  }
}

class SubcategoryData extends DataClass implements Insertable<SubcategoryData> {
  final int id;
  final String? nameEn;
  final String? nameBn;
  final int? catId;
  const SubcategoryData({
    required this.id,
    this.nameEn,
    this.nameBn,
    this.catId,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    if (!nullToAbsent || nameEn != null) {
      map['name_en'] = Variable<String>(nameEn);
    }
    if (!nullToAbsent || nameBn != null) {
      map['name_bn'] = Variable<String>(nameBn);
    }
    if (!nullToAbsent || catId != null) {
      map['cat_id'] = Variable<int>(catId);
    }
    return map;
  }

  SubcategoriesCompanion toCompanion(bool nullToAbsent) {
    return SubcategoriesCompanion(
      id: Value(id),
      nameEn: nameEn == null && nullToAbsent
          ? const Value.absent()
          : Value(nameEn),
      nameBn: nameBn == null && nullToAbsent
          ? const Value.absent()
          : Value(nameBn),
      catId: catId == null && nullToAbsent
          ? const Value.absent()
          : Value(catId),
    );
  }

  factory SubcategoryData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SubcategoryData(
      id: serializer.fromJson<int>(json['id']),
      nameEn: serializer.fromJson<String?>(json['nameEn']),
      nameBn: serializer.fromJson<String?>(json['nameBn']),
      catId: serializer.fromJson<int?>(json['catId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'nameEn': serializer.toJson<String?>(nameEn),
      'nameBn': serializer.toJson<String?>(nameBn),
      'catId': serializer.toJson<int?>(catId),
    };
  }

  SubcategoryData copyWith({
    int? id,
    Value<String?> nameEn = const Value.absent(),
    Value<String?> nameBn = const Value.absent(),
    Value<int?> catId = const Value.absent(),
  }) => SubcategoryData(
    id: id ?? this.id,
    nameEn: nameEn.present ? nameEn.value : this.nameEn,
    nameBn: nameBn.present ? nameBn.value : this.nameBn,
    catId: catId.present ? catId.value : this.catId,
  );
  SubcategoryData copyWithCompanion(SubcategoriesCompanion data) {
    return SubcategoryData(
      id: data.id.present ? data.id.value : this.id,
      nameEn: data.nameEn.present ? data.nameEn.value : this.nameEn,
      nameBn: data.nameBn.present ? data.nameBn.value : this.nameBn,
      catId: data.catId.present ? data.catId.value : this.catId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SubcategoryData(')
          ..write('id: $id, ')
          ..write('nameEn: $nameEn, ')
          ..write('nameBn: $nameBn, ')
          ..write('catId: $catId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, nameEn, nameBn, catId);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SubcategoryData &&
          other.id == this.id &&
          other.nameEn == this.nameEn &&
          other.nameBn == this.nameBn &&
          other.catId == this.catId);
}

class SubcategoriesCompanion extends UpdateCompanion<SubcategoryData> {
  final Value<int> id;
  final Value<String?> nameEn;
  final Value<String?> nameBn;
  final Value<int?> catId;
  const SubcategoriesCompanion({
    this.id = const Value.absent(),
    this.nameEn = const Value.absent(),
    this.nameBn = const Value.absent(),
    this.catId = const Value.absent(),
  });
  SubcategoriesCompanion.insert({
    this.id = const Value.absent(),
    this.nameEn = const Value.absent(),
    this.nameBn = const Value.absent(),
    this.catId = const Value.absent(),
  });
  static Insertable<SubcategoryData> custom({
    Expression<int>? id,
    Expression<String>? nameEn,
    Expression<String>? nameBn,
    Expression<int>? catId,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (nameEn != null) 'name_en': nameEn,
      if (nameBn != null) 'name_bn': nameBn,
      if (catId != null) 'cat_id': catId,
    });
  }

  SubcategoriesCompanion copyWith({
    Value<int>? id,
    Value<String?>? nameEn,
    Value<String?>? nameBn,
    Value<int?>? catId,
  }) {
    return SubcategoriesCompanion(
      id: id ?? this.id,
      nameEn: nameEn ?? this.nameEn,
      nameBn: nameBn ?? this.nameBn,
      catId: catId ?? this.catId,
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
    if (catId.present) {
      map['cat_id'] = Variable<int>(catId.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SubcategoriesCompanion(')
          ..write('id: $id, ')
          ..write('nameEn: $nameEn, ')
          ..write('nameBn: $nameBn, ')
          ..write('catId: $catId')
          ..write(')'))
        .toString();
  }
}

class $DuasTable extends Duas with TableInfo<$DuasTable, DuaData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DuasTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _groupsMeta = const VerificationMeta('groups');
  @override
  late final GeneratedColumn<String> groups = GeneratedColumn<String>(
    'groups',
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
  static const VerificationMeta _contentEnMeta = const VerificationMeta(
    'contentEn',
  );
  @override
  late final GeneratedColumn<String> contentEn = GeneratedColumn<String>(
    'content_en',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _contentBnMeta = const VerificationMeta(
    'contentBn',
  );
  @override
  late final GeneratedColumn<String> contentBn = GeneratedColumn<String>(
    'content_bn',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _uthmaniMeta = const VerificationMeta(
    'uthmani',
  );
  @override
  late final GeneratedColumn<String> uthmani = GeneratedColumn<String>(
    'uthmani',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _indopakMeta = const VerificationMeta(
    'indopak',
  );
  @override
  late final GeneratedColumn<String> indopak = GeneratedColumn<String>(
    'indopak',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _cleanMeta = const VerificationMeta('clean');
  @override
  late final GeneratedColumn<String> clean = GeneratedColumn<String>(
    'clean',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _transliterationMeta = const VerificationMeta(
    'transliteration',
  );
  @override
  late final GeneratedColumn<String> transliteration = GeneratedColumn<String>(
    'transliteration',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _transliterationBnMeta = const VerificationMeta(
    'transliterationBn',
  );
  @override
  late final GeneratedColumn<String> transliterationBn =
      GeneratedColumn<String>(
        'transliteration_bn',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _translationEnMeta = const VerificationMeta(
    'translationEn',
  );
  @override
  late final GeneratedColumn<String> translationEn = GeneratedColumn<String>(
    'translation_en',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _translationBnMeta = const VerificationMeta(
    'translationBn',
  );
  @override
  late final GeneratedColumn<String> translationBn = GeneratedColumn<String>(
    'translation_bn',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _noteEnMeta = const VerificationMeta('noteEn');
  @override
  late final GeneratedColumn<String> noteEn = GeneratedColumn<String>(
    'note_en',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _noteBnMeta = const VerificationMeta('noteBn');
  @override
  late final GeneratedColumn<String> noteBn = GeneratedColumn<String>(
    'note_bn',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _referenceEnMeta = const VerificationMeta(
    'referenceEn',
  );
  @override
  late final GeneratedColumn<String> referenceEn = GeneratedColumn<String>(
    'reference_en',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _referenceBnMeta = const VerificationMeta(
    'referenceBn',
  );
  @override
  late final GeneratedColumn<String> referenceBn = GeneratedColumn<String>(
    'reference_bn',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _audioMeta = const VerificationMeta('audio');
  @override
  late final GeneratedColumn<int> audio = GeneratedColumn<int>(
    'audio',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _catIdMeta = const VerificationMeta('catId');
  @override
  late final GeneratedColumn<int> catId = GeneratedColumn<int>(
    'cat_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _subcatIdMeta = const VerificationMeta(
    'subcatId',
  );
  @override
  late final GeneratedColumn<int> subcatId = GeneratedColumn<int>(
    'subcat_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    groups,
    nameEn,
    nameBn,
    contentEn,
    contentBn,
    uthmani,
    indopak,
    clean,
    transliteration,
    transliterationBn,
    translationEn,
    translationBn,
    noteEn,
    noteBn,
    referenceEn,
    referenceBn,
    audio,
    catId,
    subcatId,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'duas';
  @override
  VerificationContext validateIntegrity(
    Insertable<DuaData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('groups')) {
      context.handle(
        _groupsMeta,
        groups.isAcceptableOrUnknown(data['groups']!, _groupsMeta),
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
    if (data.containsKey('content_en')) {
      context.handle(
        _contentEnMeta,
        contentEn.isAcceptableOrUnknown(data['content_en']!, _contentEnMeta),
      );
    }
    if (data.containsKey('content_bn')) {
      context.handle(
        _contentBnMeta,
        contentBn.isAcceptableOrUnknown(data['content_bn']!, _contentBnMeta),
      );
    }
    if (data.containsKey('uthmani')) {
      context.handle(
        _uthmaniMeta,
        uthmani.isAcceptableOrUnknown(data['uthmani']!, _uthmaniMeta),
      );
    }
    if (data.containsKey('indopak')) {
      context.handle(
        _indopakMeta,
        indopak.isAcceptableOrUnknown(data['indopak']!, _indopakMeta),
      );
    }
    if (data.containsKey('clean')) {
      context.handle(
        _cleanMeta,
        clean.isAcceptableOrUnknown(data['clean']!, _cleanMeta),
      );
    }
    if (data.containsKey('transliteration')) {
      context.handle(
        _transliterationMeta,
        transliteration.isAcceptableOrUnknown(
          data['transliteration']!,
          _transliterationMeta,
        ),
      );
    }
    if (data.containsKey('transliteration_bn')) {
      context.handle(
        _transliterationBnMeta,
        transliterationBn.isAcceptableOrUnknown(
          data['transliteration_bn']!,
          _transliterationBnMeta,
        ),
      );
    }
    if (data.containsKey('translation_en')) {
      context.handle(
        _translationEnMeta,
        translationEn.isAcceptableOrUnknown(
          data['translation_en']!,
          _translationEnMeta,
        ),
      );
    }
    if (data.containsKey('translation_bn')) {
      context.handle(
        _translationBnMeta,
        translationBn.isAcceptableOrUnknown(
          data['translation_bn']!,
          _translationBnMeta,
        ),
      );
    }
    if (data.containsKey('note_en')) {
      context.handle(
        _noteEnMeta,
        noteEn.isAcceptableOrUnknown(data['note_en']!, _noteEnMeta),
      );
    }
    if (data.containsKey('note_bn')) {
      context.handle(
        _noteBnMeta,
        noteBn.isAcceptableOrUnknown(data['note_bn']!, _noteBnMeta),
      );
    }
    if (data.containsKey('reference_en')) {
      context.handle(
        _referenceEnMeta,
        referenceEn.isAcceptableOrUnknown(
          data['reference_en']!,
          _referenceEnMeta,
        ),
      );
    }
    if (data.containsKey('reference_bn')) {
      context.handle(
        _referenceBnMeta,
        referenceBn.isAcceptableOrUnknown(
          data['reference_bn']!,
          _referenceBnMeta,
        ),
      );
    }
    if (data.containsKey('audio')) {
      context.handle(
        _audioMeta,
        audio.isAcceptableOrUnknown(data['audio']!, _audioMeta),
      );
    }
    if (data.containsKey('cat_id')) {
      context.handle(
        _catIdMeta,
        catId.isAcceptableOrUnknown(data['cat_id']!, _catIdMeta),
      );
    }
    if (data.containsKey('subcat_id')) {
      context.handle(
        _subcatIdMeta,
        subcatId.isAcceptableOrUnknown(data['subcat_id']!, _subcatIdMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  DuaData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DuaData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      groups: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}groups'],
      ),
      nameEn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name_en'],
      ),
      nameBn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name_bn'],
      ),
      contentEn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}content_en'],
      ),
      contentBn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}content_bn'],
      ),
      uthmani: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}uthmani'],
      ),
      indopak: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}indopak'],
      ),
      clean: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}clean'],
      ),
      transliteration: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}transliteration'],
      ),
      transliterationBn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}transliteration_bn'],
      ),
      translationEn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}translation_en'],
      ),
      translationBn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}translation_bn'],
      ),
      noteEn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note_en'],
      ),
      noteBn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note_bn'],
      ),
      referenceEn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}reference_en'],
      ),
      referenceBn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}reference_bn'],
      ),
      audio: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}audio'],
      ),
      catId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}cat_id'],
      ),
      subcatId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}subcat_id'],
      ),
    );
  }

  @override
  $DuasTable createAlias(String alias) {
    return $DuasTable(attachedDatabase, alias);
  }
}

class DuaData extends DataClass implements Insertable<DuaData> {
  final int id;
  final String? groups;
  final String? nameEn;
  final String? nameBn;
  final String? contentEn;
  final String? contentBn;
  final String? uthmani;
  final String? indopak;
  final String? clean;
  final String? transliteration;
  final String? transliterationBn;
  final String? translationEn;
  final String? translationBn;
  final String? noteEn;
  final String? noteBn;
  final String? referenceEn;
  final String? referenceBn;
  final int? audio;
  final int? catId;
  final int? subcatId;
  const DuaData({
    required this.id,
    this.groups,
    this.nameEn,
    this.nameBn,
    this.contentEn,
    this.contentBn,
    this.uthmani,
    this.indopak,
    this.clean,
    this.transliteration,
    this.transliterationBn,
    this.translationEn,
    this.translationBn,
    this.noteEn,
    this.noteBn,
    this.referenceEn,
    this.referenceBn,
    this.audio,
    this.catId,
    this.subcatId,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    if (!nullToAbsent || groups != null) {
      map['groups'] = Variable<String>(groups);
    }
    if (!nullToAbsent || nameEn != null) {
      map['name_en'] = Variable<String>(nameEn);
    }
    if (!nullToAbsent || nameBn != null) {
      map['name_bn'] = Variable<String>(nameBn);
    }
    if (!nullToAbsent || contentEn != null) {
      map['content_en'] = Variable<String>(contentEn);
    }
    if (!nullToAbsent || contentBn != null) {
      map['content_bn'] = Variable<String>(contentBn);
    }
    if (!nullToAbsent || uthmani != null) {
      map['uthmani'] = Variable<String>(uthmani);
    }
    if (!nullToAbsent || indopak != null) {
      map['indopak'] = Variable<String>(indopak);
    }
    if (!nullToAbsent || clean != null) {
      map['clean'] = Variable<String>(clean);
    }
    if (!nullToAbsent || transliteration != null) {
      map['transliteration'] = Variable<String>(transliteration);
    }
    if (!nullToAbsent || transliterationBn != null) {
      map['transliteration_bn'] = Variable<String>(transliterationBn);
    }
    if (!nullToAbsent || translationEn != null) {
      map['translation_en'] = Variable<String>(translationEn);
    }
    if (!nullToAbsent || translationBn != null) {
      map['translation_bn'] = Variable<String>(translationBn);
    }
    if (!nullToAbsent || noteEn != null) {
      map['note_en'] = Variable<String>(noteEn);
    }
    if (!nullToAbsent || noteBn != null) {
      map['note_bn'] = Variable<String>(noteBn);
    }
    if (!nullToAbsent || referenceEn != null) {
      map['reference_en'] = Variable<String>(referenceEn);
    }
    if (!nullToAbsent || referenceBn != null) {
      map['reference_bn'] = Variable<String>(referenceBn);
    }
    if (!nullToAbsent || audio != null) {
      map['audio'] = Variable<int>(audio);
    }
    if (!nullToAbsent || catId != null) {
      map['cat_id'] = Variable<int>(catId);
    }
    if (!nullToAbsent || subcatId != null) {
      map['subcat_id'] = Variable<int>(subcatId);
    }
    return map;
  }

  DuasCompanion toCompanion(bool nullToAbsent) {
    return DuasCompanion(
      id: Value(id),
      groups: groups == null && nullToAbsent
          ? const Value.absent()
          : Value(groups),
      nameEn: nameEn == null && nullToAbsent
          ? const Value.absent()
          : Value(nameEn),
      nameBn: nameBn == null && nullToAbsent
          ? const Value.absent()
          : Value(nameBn),
      contentEn: contentEn == null && nullToAbsent
          ? const Value.absent()
          : Value(contentEn),
      contentBn: contentBn == null && nullToAbsent
          ? const Value.absent()
          : Value(contentBn),
      uthmani: uthmani == null && nullToAbsent
          ? const Value.absent()
          : Value(uthmani),
      indopak: indopak == null && nullToAbsent
          ? const Value.absent()
          : Value(indopak),
      clean: clean == null && nullToAbsent
          ? const Value.absent()
          : Value(clean),
      transliteration: transliteration == null && nullToAbsent
          ? const Value.absent()
          : Value(transliteration),
      transliterationBn: transliterationBn == null && nullToAbsent
          ? const Value.absent()
          : Value(transliterationBn),
      translationEn: translationEn == null && nullToAbsent
          ? const Value.absent()
          : Value(translationEn),
      translationBn: translationBn == null && nullToAbsent
          ? const Value.absent()
          : Value(translationBn),
      noteEn: noteEn == null && nullToAbsent
          ? const Value.absent()
          : Value(noteEn),
      noteBn: noteBn == null && nullToAbsent
          ? const Value.absent()
          : Value(noteBn),
      referenceEn: referenceEn == null && nullToAbsent
          ? const Value.absent()
          : Value(referenceEn),
      referenceBn: referenceBn == null && nullToAbsent
          ? const Value.absent()
          : Value(referenceBn),
      audio: audio == null && nullToAbsent
          ? const Value.absent()
          : Value(audio),
      catId: catId == null && nullToAbsent
          ? const Value.absent()
          : Value(catId),
      subcatId: subcatId == null && nullToAbsent
          ? const Value.absent()
          : Value(subcatId),
    );
  }

  factory DuaData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DuaData(
      id: serializer.fromJson<int>(json['id']),
      groups: serializer.fromJson<String?>(json['groups']),
      nameEn: serializer.fromJson<String?>(json['nameEn']),
      nameBn: serializer.fromJson<String?>(json['nameBn']),
      contentEn: serializer.fromJson<String?>(json['contentEn']),
      contentBn: serializer.fromJson<String?>(json['contentBn']),
      uthmani: serializer.fromJson<String?>(json['uthmani']),
      indopak: serializer.fromJson<String?>(json['indopak']),
      clean: serializer.fromJson<String?>(json['clean']),
      transliteration: serializer.fromJson<String?>(json['transliteration']),
      transliterationBn: serializer.fromJson<String?>(
        json['transliterationBn'],
      ),
      translationEn: serializer.fromJson<String?>(json['translationEn']),
      translationBn: serializer.fromJson<String?>(json['translationBn']),
      noteEn: serializer.fromJson<String?>(json['noteEn']),
      noteBn: serializer.fromJson<String?>(json['noteBn']),
      referenceEn: serializer.fromJson<String?>(json['referenceEn']),
      referenceBn: serializer.fromJson<String?>(json['referenceBn']),
      audio: serializer.fromJson<int?>(json['audio']),
      catId: serializer.fromJson<int?>(json['catId']),
      subcatId: serializer.fromJson<int?>(json['subcatId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'groups': serializer.toJson<String?>(groups),
      'nameEn': serializer.toJson<String?>(nameEn),
      'nameBn': serializer.toJson<String?>(nameBn),
      'contentEn': serializer.toJson<String?>(contentEn),
      'contentBn': serializer.toJson<String?>(contentBn),
      'uthmani': serializer.toJson<String?>(uthmani),
      'indopak': serializer.toJson<String?>(indopak),
      'clean': serializer.toJson<String?>(clean),
      'transliteration': serializer.toJson<String?>(transliteration),
      'transliterationBn': serializer.toJson<String?>(transliterationBn),
      'translationEn': serializer.toJson<String?>(translationEn),
      'translationBn': serializer.toJson<String?>(translationBn),
      'noteEn': serializer.toJson<String?>(noteEn),
      'noteBn': serializer.toJson<String?>(noteBn),
      'referenceEn': serializer.toJson<String?>(referenceEn),
      'referenceBn': serializer.toJson<String?>(referenceBn),
      'audio': serializer.toJson<int?>(audio),
      'catId': serializer.toJson<int?>(catId),
      'subcatId': serializer.toJson<int?>(subcatId),
    };
  }

  DuaData copyWith({
    int? id,
    Value<String?> groups = const Value.absent(),
    Value<String?> nameEn = const Value.absent(),
    Value<String?> nameBn = const Value.absent(),
    Value<String?> contentEn = const Value.absent(),
    Value<String?> contentBn = const Value.absent(),
    Value<String?> uthmani = const Value.absent(),
    Value<String?> indopak = const Value.absent(),
    Value<String?> clean = const Value.absent(),
    Value<String?> transliteration = const Value.absent(),
    Value<String?> transliterationBn = const Value.absent(),
    Value<String?> translationEn = const Value.absent(),
    Value<String?> translationBn = const Value.absent(),
    Value<String?> noteEn = const Value.absent(),
    Value<String?> noteBn = const Value.absent(),
    Value<String?> referenceEn = const Value.absent(),
    Value<String?> referenceBn = const Value.absent(),
    Value<int?> audio = const Value.absent(),
    Value<int?> catId = const Value.absent(),
    Value<int?> subcatId = const Value.absent(),
  }) => DuaData(
    id: id ?? this.id,
    groups: groups.present ? groups.value : this.groups,
    nameEn: nameEn.present ? nameEn.value : this.nameEn,
    nameBn: nameBn.present ? nameBn.value : this.nameBn,
    contentEn: contentEn.present ? contentEn.value : this.contentEn,
    contentBn: contentBn.present ? contentBn.value : this.contentBn,
    uthmani: uthmani.present ? uthmani.value : this.uthmani,
    indopak: indopak.present ? indopak.value : this.indopak,
    clean: clean.present ? clean.value : this.clean,
    transliteration: transliteration.present
        ? transliteration.value
        : this.transliteration,
    transliterationBn: transliterationBn.present
        ? transliterationBn.value
        : this.transliterationBn,
    translationEn: translationEn.present
        ? translationEn.value
        : this.translationEn,
    translationBn: translationBn.present
        ? translationBn.value
        : this.translationBn,
    noteEn: noteEn.present ? noteEn.value : this.noteEn,
    noteBn: noteBn.present ? noteBn.value : this.noteBn,
    referenceEn: referenceEn.present ? referenceEn.value : this.referenceEn,
    referenceBn: referenceBn.present ? referenceBn.value : this.referenceBn,
    audio: audio.present ? audio.value : this.audio,
    catId: catId.present ? catId.value : this.catId,
    subcatId: subcatId.present ? subcatId.value : this.subcatId,
  );
  DuaData copyWithCompanion(DuasCompanion data) {
    return DuaData(
      id: data.id.present ? data.id.value : this.id,
      groups: data.groups.present ? data.groups.value : this.groups,
      nameEn: data.nameEn.present ? data.nameEn.value : this.nameEn,
      nameBn: data.nameBn.present ? data.nameBn.value : this.nameBn,
      contentEn: data.contentEn.present ? data.contentEn.value : this.contentEn,
      contentBn: data.contentBn.present ? data.contentBn.value : this.contentBn,
      uthmani: data.uthmani.present ? data.uthmani.value : this.uthmani,
      indopak: data.indopak.present ? data.indopak.value : this.indopak,
      clean: data.clean.present ? data.clean.value : this.clean,
      transliteration: data.transliteration.present
          ? data.transliteration.value
          : this.transliteration,
      transliterationBn: data.transliterationBn.present
          ? data.transliterationBn.value
          : this.transliterationBn,
      translationEn: data.translationEn.present
          ? data.translationEn.value
          : this.translationEn,
      translationBn: data.translationBn.present
          ? data.translationBn.value
          : this.translationBn,
      noteEn: data.noteEn.present ? data.noteEn.value : this.noteEn,
      noteBn: data.noteBn.present ? data.noteBn.value : this.noteBn,
      referenceEn: data.referenceEn.present
          ? data.referenceEn.value
          : this.referenceEn,
      referenceBn: data.referenceBn.present
          ? data.referenceBn.value
          : this.referenceBn,
      audio: data.audio.present ? data.audio.value : this.audio,
      catId: data.catId.present ? data.catId.value : this.catId,
      subcatId: data.subcatId.present ? data.subcatId.value : this.subcatId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DuaData(')
          ..write('id: $id, ')
          ..write('groups: $groups, ')
          ..write('nameEn: $nameEn, ')
          ..write('nameBn: $nameBn, ')
          ..write('contentEn: $contentEn, ')
          ..write('contentBn: $contentBn, ')
          ..write('uthmani: $uthmani, ')
          ..write('indopak: $indopak, ')
          ..write('clean: $clean, ')
          ..write('transliteration: $transliteration, ')
          ..write('transliterationBn: $transliterationBn, ')
          ..write('translationEn: $translationEn, ')
          ..write('translationBn: $translationBn, ')
          ..write('noteEn: $noteEn, ')
          ..write('noteBn: $noteBn, ')
          ..write('referenceEn: $referenceEn, ')
          ..write('referenceBn: $referenceBn, ')
          ..write('audio: $audio, ')
          ..write('catId: $catId, ')
          ..write('subcatId: $subcatId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    groups,
    nameEn,
    nameBn,
    contentEn,
    contentBn,
    uthmani,
    indopak,
    clean,
    transliteration,
    transliterationBn,
    translationEn,
    translationBn,
    noteEn,
    noteBn,
    referenceEn,
    referenceBn,
    audio,
    catId,
    subcatId,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DuaData &&
          other.id == this.id &&
          other.groups == this.groups &&
          other.nameEn == this.nameEn &&
          other.nameBn == this.nameBn &&
          other.contentEn == this.contentEn &&
          other.contentBn == this.contentBn &&
          other.uthmani == this.uthmani &&
          other.indopak == this.indopak &&
          other.clean == this.clean &&
          other.transliteration == this.transliteration &&
          other.transliterationBn == this.transliterationBn &&
          other.translationEn == this.translationEn &&
          other.translationBn == this.translationBn &&
          other.noteEn == this.noteEn &&
          other.noteBn == this.noteBn &&
          other.referenceEn == this.referenceEn &&
          other.referenceBn == this.referenceBn &&
          other.audio == this.audio &&
          other.catId == this.catId &&
          other.subcatId == this.subcatId);
}

class DuasCompanion extends UpdateCompanion<DuaData> {
  final Value<int> id;
  final Value<String?> groups;
  final Value<String?> nameEn;
  final Value<String?> nameBn;
  final Value<String?> contentEn;
  final Value<String?> contentBn;
  final Value<String?> uthmani;
  final Value<String?> indopak;
  final Value<String?> clean;
  final Value<String?> transliteration;
  final Value<String?> transliterationBn;
  final Value<String?> translationEn;
  final Value<String?> translationBn;
  final Value<String?> noteEn;
  final Value<String?> noteBn;
  final Value<String?> referenceEn;
  final Value<String?> referenceBn;
  final Value<int?> audio;
  final Value<int?> catId;
  final Value<int?> subcatId;
  const DuasCompanion({
    this.id = const Value.absent(),
    this.groups = const Value.absent(),
    this.nameEn = const Value.absent(),
    this.nameBn = const Value.absent(),
    this.contentEn = const Value.absent(),
    this.contentBn = const Value.absent(),
    this.uthmani = const Value.absent(),
    this.indopak = const Value.absent(),
    this.clean = const Value.absent(),
    this.transliteration = const Value.absent(),
    this.transliterationBn = const Value.absent(),
    this.translationEn = const Value.absent(),
    this.translationBn = const Value.absent(),
    this.noteEn = const Value.absent(),
    this.noteBn = const Value.absent(),
    this.referenceEn = const Value.absent(),
    this.referenceBn = const Value.absent(),
    this.audio = const Value.absent(),
    this.catId = const Value.absent(),
    this.subcatId = const Value.absent(),
  });
  DuasCompanion.insert({
    this.id = const Value.absent(),
    this.groups = const Value.absent(),
    this.nameEn = const Value.absent(),
    this.nameBn = const Value.absent(),
    this.contentEn = const Value.absent(),
    this.contentBn = const Value.absent(),
    this.uthmani = const Value.absent(),
    this.indopak = const Value.absent(),
    this.clean = const Value.absent(),
    this.transliteration = const Value.absent(),
    this.transliterationBn = const Value.absent(),
    this.translationEn = const Value.absent(),
    this.translationBn = const Value.absent(),
    this.noteEn = const Value.absent(),
    this.noteBn = const Value.absent(),
    this.referenceEn = const Value.absent(),
    this.referenceBn = const Value.absent(),
    this.audio = const Value.absent(),
    this.catId = const Value.absent(),
    this.subcatId = const Value.absent(),
  });
  static Insertable<DuaData> custom({
    Expression<int>? id,
    Expression<String>? groups,
    Expression<String>? nameEn,
    Expression<String>? nameBn,
    Expression<String>? contentEn,
    Expression<String>? contentBn,
    Expression<String>? uthmani,
    Expression<String>? indopak,
    Expression<String>? clean,
    Expression<String>? transliteration,
    Expression<String>? transliterationBn,
    Expression<String>? translationEn,
    Expression<String>? translationBn,
    Expression<String>? noteEn,
    Expression<String>? noteBn,
    Expression<String>? referenceEn,
    Expression<String>? referenceBn,
    Expression<int>? audio,
    Expression<int>? catId,
    Expression<int>? subcatId,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (groups != null) 'groups': groups,
      if (nameEn != null) 'name_en': nameEn,
      if (nameBn != null) 'name_bn': nameBn,
      if (contentEn != null) 'content_en': contentEn,
      if (contentBn != null) 'content_bn': contentBn,
      if (uthmani != null) 'uthmani': uthmani,
      if (indopak != null) 'indopak': indopak,
      if (clean != null) 'clean': clean,
      if (transliteration != null) 'transliteration': transliteration,
      if (transliterationBn != null) 'transliteration_bn': transliterationBn,
      if (translationEn != null) 'translation_en': translationEn,
      if (translationBn != null) 'translation_bn': translationBn,
      if (noteEn != null) 'note_en': noteEn,
      if (noteBn != null) 'note_bn': noteBn,
      if (referenceEn != null) 'reference_en': referenceEn,
      if (referenceBn != null) 'reference_bn': referenceBn,
      if (audio != null) 'audio': audio,
      if (catId != null) 'cat_id': catId,
      if (subcatId != null) 'subcat_id': subcatId,
    });
  }

  DuasCompanion copyWith({
    Value<int>? id,
    Value<String?>? groups,
    Value<String?>? nameEn,
    Value<String?>? nameBn,
    Value<String?>? contentEn,
    Value<String?>? contentBn,
    Value<String?>? uthmani,
    Value<String?>? indopak,
    Value<String?>? clean,
    Value<String?>? transliteration,
    Value<String?>? transliterationBn,
    Value<String?>? translationEn,
    Value<String?>? translationBn,
    Value<String?>? noteEn,
    Value<String?>? noteBn,
    Value<String?>? referenceEn,
    Value<String?>? referenceBn,
    Value<int?>? audio,
    Value<int?>? catId,
    Value<int?>? subcatId,
  }) {
    return DuasCompanion(
      id: id ?? this.id,
      groups: groups ?? this.groups,
      nameEn: nameEn ?? this.nameEn,
      nameBn: nameBn ?? this.nameBn,
      contentEn: contentEn ?? this.contentEn,
      contentBn: contentBn ?? this.contentBn,
      uthmani: uthmani ?? this.uthmani,
      indopak: indopak ?? this.indopak,
      clean: clean ?? this.clean,
      transliteration: transliteration ?? this.transliteration,
      transliterationBn: transliterationBn ?? this.transliterationBn,
      translationEn: translationEn ?? this.translationEn,
      translationBn: translationBn ?? this.translationBn,
      noteEn: noteEn ?? this.noteEn,
      noteBn: noteBn ?? this.noteBn,
      referenceEn: referenceEn ?? this.referenceEn,
      referenceBn: referenceBn ?? this.referenceBn,
      audio: audio ?? this.audio,
      catId: catId ?? this.catId,
      subcatId: subcatId ?? this.subcatId,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (groups.present) {
      map['groups'] = Variable<String>(groups.value);
    }
    if (nameEn.present) {
      map['name_en'] = Variable<String>(nameEn.value);
    }
    if (nameBn.present) {
      map['name_bn'] = Variable<String>(nameBn.value);
    }
    if (contentEn.present) {
      map['content_en'] = Variable<String>(contentEn.value);
    }
    if (contentBn.present) {
      map['content_bn'] = Variable<String>(contentBn.value);
    }
    if (uthmani.present) {
      map['uthmani'] = Variable<String>(uthmani.value);
    }
    if (indopak.present) {
      map['indopak'] = Variable<String>(indopak.value);
    }
    if (clean.present) {
      map['clean'] = Variable<String>(clean.value);
    }
    if (transliteration.present) {
      map['transliteration'] = Variable<String>(transliteration.value);
    }
    if (transliterationBn.present) {
      map['transliteration_bn'] = Variable<String>(transliterationBn.value);
    }
    if (translationEn.present) {
      map['translation_en'] = Variable<String>(translationEn.value);
    }
    if (translationBn.present) {
      map['translation_bn'] = Variable<String>(translationBn.value);
    }
    if (noteEn.present) {
      map['note_en'] = Variable<String>(noteEn.value);
    }
    if (noteBn.present) {
      map['note_bn'] = Variable<String>(noteBn.value);
    }
    if (referenceEn.present) {
      map['reference_en'] = Variable<String>(referenceEn.value);
    }
    if (referenceBn.present) {
      map['reference_bn'] = Variable<String>(referenceBn.value);
    }
    if (audio.present) {
      map['audio'] = Variable<int>(audio.value);
    }
    if (catId.present) {
      map['cat_id'] = Variable<int>(catId.value);
    }
    if (subcatId.present) {
      map['subcat_id'] = Variable<int>(subcatId.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DuasCompanion(')
          ..write('id: $id, ')
          ..write('groups: $groups, ')
          ..write('nameEn: $nameEn, ')
          ..write('nameBn: $nameBn, ')
          ..write('contentEn: $contentEn, ')
          ..write('contentBn: $contentBn, ')
          ..write('uthmani: $uthmani, ')
          ..write('indopak: $indopak, ')
          ..write('clean: $clean, ')
          ..write('transliteration: $transliteration, ')
          ..write('transliterationBn: $transliterationBn, ')
          ..write('translationEn: $translationEn, ')
          ..write('translationBn: $translationBn, ')
          ..write('noteEn: $noteEn, ')
          ..write('noteBn: $noteBn, ')
          ..write('referenceEn: $referenceEn, ')
          ..write('referenceBn: $referenceBn, ')
          ..write('audio: $audio, ')
          ..write('catId: $catId, ')
          ..write('subcatId: $subcatId')
          ..write(')'))
        .toString();
  }
}

class $RuqyahCategoriesTable extends RuqyahCategories
    with TableInfo<$RuqyahCategoriesTable, RuqyahCategoryData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RuqyahCategoriesTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _typeMeta = const VerificationMeta('type');
  @override
  late final GeneratedColumn<String> type = GeneratedColumn<String>(
    'type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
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
  static const VerificationMeta _iconMeta = const VerificationMeta('icon');
  @override
  late final GeneratedColumn<String> icon = GeneratedColumn<String>(
    'icon',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [id, type, nameEn, nameBn, icon];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'ruqyah_categories';
  @override
  VerificationContext validateIntegrity(
    Insertable<RuqyahCategoryData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('type')) {
      context.handle(
        _typeMeta,
        type.isAcceptableOrUnknown(data['type']!, _typeMeta),
      );
    } else if (isInserting) {
      context.missing(_typeMeta);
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
    if (data.containsKey('icon')) {
      context.handle(
        _iconMeta,
        icon.isAcceptableOrUnknown(data['icon']!, _iconMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  RuqyahCategoryData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return RuqyahCategoryData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      type: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}type'],
      )!,
      nameEn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name_en'],
      ),
      nameBn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name_bn'],
      ),
      icon: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}icon'],
      ),
    );
  }

  @override
  $RuqyahCategoriesTable createAlias(String alias) {
    return $RuqyahCategoriesTable(attachedDatabase, alias);
  }
}

class RuqyahCategoryData extends DataClass
    implements Insertable<RuqyahCategoryData> {
  final int id;
  final String type;
  final String? nameEn;
  final String? nameBn;
  final String? icon;
  const RuqyahCategoryData({
    required this.id,
    required this.type,
    this.nameEn,
    this.nameBn,
    this.icon,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['type'] = Variable<String>(type);
    if (!nullToAbsent || nameEn != null) {
      map['name_en'] = Variable<String>(nameEn);
    }
    if (!nullToAbsent || nameBn != null) {
      map['name_bn'] = Variable<String>(nameBn);
    }
    if (!nullToAbsent || icon != null) {
      map['icon'] = Variable<String>(icon);
    }
    return map;
  }

  RuqyahCategoriesCompanion toCompanion(bool nullToAbsent) {
    return RuqyahCategoriesCompanion(
      id: Value(id),
      type: Value(type),
      nameEn: nameEn == null && nullToAbsent
          ? const Value.absent()
          : Value(nameEn),
      nameBn: nameBn == null && nullToAbsent
          ? const Value.absent()
          : Value(nameBn),
      icon: icon == null && nullToAbsent ? const Value.absent() : Value(icon),
    );
  }

  factory RuqyahCategoryData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return RuqyahCategoryData(
      id: serializer.fromJson<int>(json['id']),
      type: serializer.fromJson<String>(json['type']),
      nameEn: serializer.fromJson<String?>(json['nameEn']),
      nameBn: serializer.fromJson<String?>(json['nameBn']),
      icon: serializer.fromJson<String?>(json['icon']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'type': serializer.toJson<String>(type),
      'nameEn': serializer.toJson<String?>(nameEn),
      'nameBn': serializer.toJson<String?>(nameBn),
      'icon': serializer.toJson<String?>(icon),
    };
  }

  RuqyahCategoryData copyWith({
    int? id,
    String? type,
    Value<String?> nameEn = const Value.absent(),
    Value<String?> nameBn = const Value.absent(),
    Value<String?> icon = const Value.absent(),
  }) => RuqyahCategoryData(
    id: id ?? this.id,
    type: type ?? this.type,
    nameEn: nameEn.present ? nameEn.value : this.nameEn,
    nameBn: nameBn.present ? nameBn.value : this.nameBn,
    icon: icon.present ? icon.value : this.icon,
  );
  RuqyahCategoryData copyWithCompanion(RuqyahCategoriesCompanion data) {
    return RuqyahCategoryData(
      id: data.id.present ? data.id.value : this.id,
      type: data.type.present ? data.type.value : this.type,
      nameEn: data.nameEn.present ? data.nameEn.value : this.nameEn,
      nameBn: data.nameBn.present ? data.nameBn.value : this.nameBn,
      icon: data.icon.present ? data.icon.value : this.icon,
    );
  }

  @override
  String toString() {
    return (StringBuffer('RuqyahCategoryData(')
          ..write('id: $id, ')
          ..write('type: $type, ')
          ..write('nameEn: $nameEn, ')
          ..write('nameBn: $nameBn, ')
          ..write('icon: $icon')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, type, nameEn, nameBn, icon);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RuqyahCategoryData &&
          other.id == this.id &&
          other.type == this.type &&
          other.nameEn == this.nameEn &&
          other.nameBn == this.nameBn &&
          other.icon == this.icon);
}

class RuqyahCategoriesCompanion extends UpdateCompanion<RuqyahCategoryData> {
  final Value<int> id;
  final Value<String> type;
  final Value<String?> nameEn;
  final Value<String?> nameBn;
  final Value<String?> icon;
  const RuqyahCategoriesCompanion({
    this.id = const Value.absent(),
    this.type = const Value.absent(),
    this.nameEn = const Value.absent(),
    this.nameBn = const Value.absent(),
    this.icon = const Value.absent(),
  });
  RuqyahCategoriesCompanion.insert({
    this.id = const Value.absent(),
    required String type,
    this.nameEn = const Value.absent(),
    this.nameBn = const Value.absent(),
    this.icon = const Value.absent(),
  }) : type = Value(type);
  static Insertable<RuqyahCategoryData> custom({
    Expression<int>? id,
    Expression<String>? type,
    Expression<String>? nameEn,
    Expression<String>? nameBn,
    Expression<String>? icon,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (type != null) 'type': type,
      if (nameEn != null) 'name_en': nameEn,
      if (nameBn != null) 'name_bn': nameBn,
      if (icon != null) 'icon': icon,
    });
  }

  RuqyahCategoriesCompanion copyWith({
    Value<int>? id,
    Value<String>? type,
    Value<String?>? nameEn,
    Value<String?>? nameBn,
    Value<String?>? icon,
  }) {
    return RuqyahCategoriesCompanion(
      id: id ?? this.id,
      type: type ?? this.type,
      nameEn: nameEn ?? this.nameEn,
      nameBn: nameBn ?? this.nameBn,
      icon: icon ?? this.icon,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (type.present) {
      map['type'] = Variable<String>(type.value);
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
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RuqyahCategoriesCompanion(')
          ..write('id: $id, ')
          ..write('type: $type, ')
          ..write('nameEn: $nameEn, ')
          ..write('nameBn: $nameBn, ')
          ..write('icon: $icon')
          ..write(')'))
        .toString();
  }
}

class $RuqyahSubcategoriesTable extends RuqyahSubcategories
    with TableInfo<$RuqyahSubcategoriesTable, RuqyahSubcategoryData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RuqyahSubcategoriesTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _typeMeta = const VerificationMeta('type');
  @override
  late final GeneratedColumn<String> type = GeneratedColumn<String>(
    'type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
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
  static const VerificationMeta _catIdMeta = const VerificationMeta('catId');
  @override
  late final GeneratedColumn<int> catId = GeneratedColumn<int>(
    'cat_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [id, type, nameEn, nameBn, catId];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'ruqyah_subcategories';
  @override
  VerificationContext validateIntegrity(
    Insertable<RuqyahSubcategoryData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('type')) {
      context.handle(
        _typeMeta,
        type.isAcceptableOrUnknown(data['type']!, _typeMeta),
      );
    } else if (isInserting) {
      context.missing(_typeMeta);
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
    if (data.containsKey('cat_id')) {
      context.handle(
        _catIdMeta,
        catId.isAcceptableOrUnknown(data['cat_id']!, _catIdMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  RuqyahSubcategoryData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return RuqyahSubcategoryData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      type: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}type'],
      )!,
      nameEn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name_en'],
      ),
      nameBn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name_bn'],
      ),
      catId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}cat_id'],
      ),
    );
  }

  @override
  $RuqyahSubcategoriesTable createAlias(String alias) {
    return $RuqyahSubcategoriesTable(attachedDatabase, alias);
  }
}

class RuqyahSubcategoryData extends DataClass
    implements Insertable<RuqyahSubcategoryData> {
  final int id;
  final String type;
  final String? nameEn;
  final String? nameBn;
  final int? catId;
  const RuqyahSubcategoryData({
    required this.id,
    required this.type,
    this.nameEn,
    this.nameBn,
    this.catId,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['type'] = Variable<String>(type);
    if (!nullToAbsent || nameEn != null) {
      map['name_en'] = Variable<String>(nameEn);
    }
    if (!nullToAbsent || nameBn != null) {
      map['name_bn'] = Variable<String>(nameBn);
    }
    if (!nullToAbsent || catId != null) {
      map['cat_id'] = Variable<int>(catId);
    }
    return map;
  }

  RuqyahSubcategoriesCompanion toCompanion(bool nullToAbsent) {
    return RuqyahSubcategoriesCompanion(
      id: Value(id),
      type: Value(type),
      nameEn: nameEn == null && nullToAbsent
          ? const Value.absent()
          : Value(nameEn),
      nameBn: nameBn == null && nullToAbsent
          ? const Value.absent()
          : Value(nameBn),
      catId: catId == null && nullToAbsent
          ? const Value.absent()
          : Value(catId),
    );
  }

  factory RuqyahSubcategoryData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return RuqyahSubcategoryData(
      id: serializer.fromJson<int>(json['id']),
      type: serializer.fromJson<String>(json['type']),
      nameEn: serializer.fromJson<String?>(json['nameEn']),
      nameBn: serializer.fromJson<String?>(json['nameBn']),
      catId: serializer.fromJson<int?>(json['catId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'type': serializer.toJson<String>(type),
      'nameEn': serializer.toJson<String?>(nameEn),
      'nameBn': serializer.toJson<String?>(nameBn),
      'catId': serializer.toJson<int?>(catId),
    };
  }

  RuqyahSubcategoryData copyWith({
    int? id,
    String? type,
    Value<String?> nameEn = const Value.absent(),
    Value<String?> nameBn = const Value.absent(),
    Value<int?> catId = const Value.absent(),
  }) => RuqyahSubcategoryData(
    id: id ?? this.id,
    type: type ?? this.type,
    nameEn: nameEn.present ? nameEn.value : this.nameEn,
    nameBn: nameBn.present ? nameBn.value : this.nameBn,
    catId: catId.present ? catId.value : this.catId,
  );
  RuqyahSubcategoryData copyWithCompanion(RuqyahSubcategoriesCompanion data) {
    return RuqyahSubcategoryData(
      id: data.id.present ? data.id.value : this.id,
      type: data.type.present ? data.type.value : this.type,
      nameEn: data.nameEn.present ? data.nameEn.value : this.nameEn,
      nameBn: data.nameBn.present ? data.nameBn.value : this.nameBn,
      catId: data.catId.present ? data.catId.value : this.catId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('RuqyahSubcategoryData(')
          ..write('id: $id, ')
          ..write('type: $type, ')
          ..write('nameEn: $nameEn, ')
          ..write('nameBn: $nameBn, ')
          ..write('catId: $catId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, type, nameEn, nameBn, catId);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RuqyahSubcategoryData &&
          other.id == this.id &&
          other.type == this.type &&
          other.nameEn == this.nameEn &&
          other.nameBn == this.nameBn &&
          other.catId == this.catId);
}

class RuqyahSubcategoriesCompanion
    extends UpdateCompanion<RuqyahSubcategoryData> {
  final Value<int> id;
  final Value<String> type;
  final Value<String?> nameEn;
  final Value<String?> nameBn;
  final Value<int?> catId;
  const RuqyahSubcategoriesCompanion({
    this.id = const Value.absent(),
    this.type = const Value.absent(),
    this.nameEn = const Value.absent(),
    this.nameBn = const Value.absent(),
    this.catId = const Value.absent(),
  });
  RuqyahSubcategoriesCompanion.insert({
    this.id = const Value.absent(),
    required String type,
    this.nameEn = const Value.absent(),
    this.nameBn = const Value.absent(),
    this.catId = const Value.absent(),
  }) : type = Value(type);
  static Insertable<RuqyahSubcategoryData> custom({
    Expression<int>? id,
    Expression<String>? type,
    Expression<String>? nameEn,
    Expression<String>? nameBn,
    Expression<int>? catId,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (type != null) 'type': type,
      if (nameEn != null) 'name_en': nameEn,
      if (nameBn != null) 'name_bn': nameBn,
      if (catId != null) 'cat_id': catId,
    });
  }

  RuqyahSubcategoriesCompanion copyWith({
    Value<int>? id,
    Value<String>? type,
    Value<String?>? nameEn,
    Value<String?>? nameBn,
    Value<int?>? catId,
  }) {
    return RuqyahSubcategoriesCompanion(
      id: id ?? this.id,
      type: type ?? this.type,
      nameEn: nameEn ?? this.nameEn,
      nameBn: nameBn ?? this.nameBn,
      catId: catId ?? this.catId,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (type.present) {
      map['type'] = Variable<String>(type.value);
    }
    if (nameEn.present) {
      map['name_en'] = Variable<String>(nameEn.value);
    }
    if (nameBn.present) {
      map['name_bn'] = Variable<String>(nameBn.value);
    }
    if (catId.present) {
      map['cat_id'] = Variable<int>(catId.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RuqyahSubcategoriesCompanion(')
          ..write('id: $id, ')
          ..write('type: $type, ')
          ..write('nameEn: $nameEn, ')
          ..write('nameBn: $nameBn, ')
          ..write('catId: $catId')
          ..write(')'))
        .toString();
  }
}

class $RuqyahDetailsTable extends RuqyahDetails
    with TableInfo<$RuqyahDetailsTable, RuqyahDetailData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RuqyahDetailsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _topicIdMeta = const VerificationMeta(
    'topicId',
  );
  @override
  late final GeneratedColumn<int> topicId = GeneratedColumn<int>(
    'topic_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _topicNameEnMeta = const VerificationMeta(
    'topicNameEn',
  );
  @override
  late final GeneratedColumn<String> topicNameEn = GeneratedColumn<String>(
    'topic_name_en',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _topicNameBnMeta = const VerificationMeta(
    'topicNameBn',
  );
  @override
  late final GeneratedColumn<String> topicNameBn = GeneratedColumn<String>(
    'topic_name_bn',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _textEnMeta = const VerificationMeta('textEn');
  @override
  late final GeneratedColumn<String> textEn = GeneratedColumn<String>(
    'text_en',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _textBnMeta = const VerificationMeta('textBn');
  @override
  late final GeneratedColumn<String> textBn = GeneratedColumn<String>(
    'text_bn',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _catIdMeta = const VerificationMeta('catId');
  @override
  late final GeneratedColumn<int> catId = GeneratedColumn<int>(
    'cat_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _subcatIdMeta = const VerificationMeta(
    'subcatId',
  );
  @override
  late final GeneratedColumn<int> subcatId = GeneratedColumn<int>(
    'subcat_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    topicId,
    topicNameEn,
    topicNameBn,
    textEn,
    textBn,
    catId,
    subcatId,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'ruqyah_details';
  @override
  VerificationContext validateIntegrity(
    Insertable<RuqyahDetailData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('topic_id')) {
      context.handle(
        _topicIdMeta,
        topicId.isAcceptableOrUnknown(data['topic_id']!, _topicIdMeta),
      );
    }
    if (data.containsKey('topic_name_en')) {
      context.handle(
        _topicNameEnMeta,
        topicNameEn.isAcceptableOrUnknown(
          data['topic_name_en']!,
          _topicNameEnMeta,
        ),
      );
    }
    if (data.containsKey('topic_name_bn')) {
      context.handle(
        _topicNameBnMeta,
        topicNameBn.isAcceptableOrUnknown(
          data['topic_name_bn']!,
          _topicNameBnMeta,
        ),
      );
    }
    if (data.containsKey('text_en')) {
      context.handle(
        _textEnMeta,
        textEn.isAcceptableOrUnknown(data['text_en']!, _textEnMeta),
      );
    }
    if (data.containsKey('text_bn')) {
      context.handle(
        _textBnMeta,
        textBn.isAcceptableOrUnknown(data['text_bn']!, _textBnMeta),
      );
    }
    if (data.containsKey('cat_id')) {
      context.handle(
        _catIdMeta,
        catId.isAcceptableOrUnknown(data['cat_id']!, _catIdMeta),
      );
    }
    if (data.containsKey('subcat_id')) {
      context.handle(
        _subcatIdMeta,
        subcatId.isAcceptableOrUnknown(data['subcat_id']!, _subcatIdMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  RuqyahDetailData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return RuqyahDetailData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      topicId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}topic_id'],
      ),
      topicNameEn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}topic_name_en'],
      ),
      topicNameBn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}topic_name_bn'],
      ),
      textEn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}text_en'],
      ),
      textBn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}text_bn'],
      ),
      catId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}cat_id'],
      ),
      subcatId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}subcat_id'],
      ),
    );
  }

  @override
  $RuqyahDetailsTable createAlias(String alias) {
    return $RuqyahDetailsTable(attachedDatabase, alias);
  }
}

class RuqyahDetailData extends DataClass
    implements Insertable<RuqyahDetailData> {
  final int id;
  final int? topicId;
  final String? topicNameEn;
  final String? topicNameBn;
  final String? textEn;
  final String? textBn;
  final int? catId;
  final int? subcatId;
  const RuqyahDetailData({
    required this.id,
    this.topicId,
    this.topicNameEn,
    this.topicNameBn,
    this.textEn,
    this.textBn,
    this.catId,
    this.subcatId,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    if (!nullToAbsent || topicId != null) {
      map['topic_id'] = Variable<int>(topicId);
    }
    if (!nullToAbsent || topicNameEn != null) {
      map['topic_name_en'] = Variable<String>(topicNameEn);
    }
    if (!nullToAbsent || topicNameBn != null) {
      map['topic_name_bn'] = Variable<String>(topicNameBn);
    }
    if (!nullToAbsent || textEn != null) {
      map['text_en'] = Variable<String>(textEn);
    }
    if (!nullToAbsent || textBn != null) {
      map['text_bn'] = Variable<String>(textBn);
    }
    if (!nullToAbsent || catId != null) {
      map['cat_id'] = Variable<int>(catId);
    }
    if (!nullToAbsent || subcatId != null) {
      map['subcat_id'] = Variable<int>(subcatId);
    }
    return map;
  }

  RuqyahDetailsCompanion toCompanion(bool nullToAbsent) {
    return RuqyahDetailsCompanion(
      id: Value(id),
      topicId: topicId == null && nullToAbsent
          ? const Value.absent()
          : Value(topicId),
      topicNameEn: topicNameEn == null && nullToAbsent
          ? const Value.absent()
          : Value(topicNameEn),
      topicNameBn: topicNameBn == null && nullToAbsent
          ? const Value.absent()
          : Value(topicNameBn),
      textEn: textEn == null && nullToAbsent
          ? const Value.absent()
          : Value(textEn),
      textBn: textBn == null && nullToAbsent
          ? const Value.absent()
          : Value(textBn),
      catId: catId == null && nullToAbsent
          ? const Value.absent()
          : Value(catId),
      subcatId: subcatId == null && nullToAbsent
          ? const Value.absent()
          : Value(subcatId),
    );
  }

  factory RuqyahDetailData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return RuqyahDetailData(
      id: serializer.fromJson<int>(json['id']),
      topicId: serializer.fromJson<int?>(json['topicId']),
      topicNameEn: serializer.fromJson<String?>(json['topicNameEn']),
      topicNameBn: serializer.fromJson<String?>(json['topicNameBn']),
      textEn: serializer.fromJson<String?>(json['textEn']),
      textBn: serializer.fromJson<String?>(json['textBn']),
      catId: serializer.fromJson<int?>(json['catId']),
      subcatId: serializer.fromJson<int?>(json['subcatId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'topicId': serializer.toJson<int?>(topicId),
      'topicNameEn': serializer.toJson<String?>(topicNameEn),
      'topicNameBn': serializer.toJson<String?>(topicNameBn),
      'textEn': serializer.toJson<String?>(textEn),
      'textBn': serializer.toJson<String?>(textBn),
      'catId': serializer.toJson<int?>(catId),
      'subcatId': serializer.toJson<int?>(subcatId),
    };
  }

  RuqyahDetailData copyWith({
    int? id,
    Value<int?> topicId = const Value.absent(),
    Value<String?> topicNameEn = const Value.absent(),
    Value<String?> topicNameBn = const Value.absent(),
    Value<String?> textEn = const Value.absent(),
    Value<String?> textBn = const Value.absent(),
    Value<int?> catId = const Value.absent(),
    Value<int?> subcatId = const Value.absent(),
  }) => RuqyahDetailData(
    id: id ?? this.id,
    topicId: topicId.present ? topicId.value : this.topicId,
    topicNameEn: topicNameEn.present ? topicNameEn.value : this.topicNameEn,
    topicNameBn: topicNameBn.present ? topicNameBn.value : this.topicNameBn,
    textEn: textEn.present ? textEn.value : this.textEn,
    textBn: textBn.present ? textBn.value : this.textBn,
    catId: catId.present ? catId.value : this.catId,
    subcatId: subcatId.present ? subcatId.value : this.subcatId,
  );
  RuqyahDetailData copyWithCompanion(RuqyahDetailsCompanion data) {
    return RuqyahDetailData(
      id: data.id.present ? data.id.value : this.id,
      topicId: data.topicId.present ? data.topicId.value : this.topicId,
      topicNameEn: data.topicNameEn.present
          ? data.topicNameEn.value
          : this.topicNameEn,
      topicNameBn: data.topicNameBn.present
          ? data.topicNameBn.value
          : this.topicNameBn,
      textEn: data.textEn.present ? data.textEn.value : this.textEn,
      textBn: data.textBn.present ? data.textBn.value : this.textBn,
      catId: data.catId.present ? data.catId.value : this.catId,
      subcatId: data.subcatId.present ? data.subcatId.value : this.subcatId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('RuqyahDetailData(')
          ..write('id: $id, ')
          ..write('topicId: $topicId, ')
          ..write('topicNameEn: $topicNameEn, ')
          ..write('topicNameBn: $topicNameBn, ')
          ..write('textEn: $textEn, ')
          ..write('textBn: $textBn, ')
          ..write('catId: $catId, ')
          ..write('subcatId: $subcatId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    topicId,
    topicNameEn,
    topicNameBn,
    textEn,
    textBn,
    catId,
    subcatId,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RuqyahDetailData &&
          other.id == this.id &&
          other.topicId == this.topicId &&
          other.topicNameEn == this.topicNameEn &&
          other.topicNameBn == this.topicNameBn &&
          other.textEn == this.textEn &&
          other.textBn == this.textBn &&
          other.catId == this.catId &&
          other.subcatId == this.subcatId);
}

class RuqyahDetailsCompanion extends UpdateCompanion<RuqyahDetailData> {
  final Value<int> id;
  final Value<int?> topicId;
  final Value<String?> topicNameEn;
  final Value<String?> topicNameBn;
  final Value<String?> textEn;
  final Value<String?> textBn;
  final Value<int?> catId;
  final Value<int?> subcatId;
  const RuqyahDetailsCompanion({
    this.id = const Value.absent(),
    this.topicId = const Value.absent(),
    this.topicNameEn = const Value.absent(),
    this.topicNameBn = const Value.absent(),
    this.textEn = const Value.absent(),
    this.textBn = const Value.absent(),
    this.catId = const Value.absent(),
    this.subcatId = const Value.absent(),
  });
  RuqyahDetailsCompanion.insert({
    this.id = const Value.absent(),
    this.topicId = const Value.absent(),
    this.topicNameEn = const Value.absent(),
    this.topicNameBn = const Value.absent(),
    this.textEn = const Value.absent(),
    this.textBn = const Value.absent(),
    this.catId = const Value.absent(),
    this.subcatId = const Value.absent(),
  });
  static Insertable<RuqyahDetailData> custom({
    Expression<int>? id,
    Expression<int>? topicId,
    Expression<String>? topicNameEn,
    Expression<String>? topicNameBn,
    Expression<String>? textEn,
    Expression<String>? textBn,
    Expression<int>? catId,
    Expression<int>? subcatId,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (topicId != null) 'topic_id': topicId,
      if (topicNameEn != null) 'topic_name_en': topicNameEn,
      if (topicNameBn != null) 'topic_name_bn': topicNameBn,
      if (textEn != null) 'text_en': textEn,
      if (textBn != null) 'text_bn': textBn,
      if (catId != null) 'cat_id': catId,
      if (subcatId != null) 'subcat_id': subcatId,
    });
  }

  RuqyahDetailsCompanion copyWith({
    Value<int>? id,
    Value<int?>? topicId,
    Value<String?>? topicNameEn,
    Value<String?>? topicNameBn,
    Value<String?>? textEn,
    Value<String?>? textBn,
    Value<int?>? catId,
    Value<int?>? subcatId,
  }) {
    return RuqyahDetailsCompanion(
      id: id ?? this.id,
      topicId: topicId ?? this.topicId,
      topicNameEn: topicNameEn ?? this.topicNameEn,
      topicNameBn: topicNameBn ?? this.topicNameBn,
      textEn: textEn ?? this.textEn,
      textBn: textBn ?? this.textBn,
      catId: catId ?? this.catId,
      subcatId: subcatId ?? this.subcatId,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (topicId.present) {
      map['topic_id'] = Variable<int>(topicId.value);
    }
    if (topicNameEn.present) {
      map['topic_name_en'] = Variable<String>(topicNameEn.value);
    }
    if (topicNameBn.present) {
      map['topic_name_bn'] = Variable<String>(topicNameBn.value);
    }
    if (textEn.present) {
      map['text_en'] = Variable<String>(textEn.value);
    }
    if (textBn.present) {
      map['text_bn'] = Variable<String>(textBn.value);
    }
    if (catId.present) {
      map['cat_id'] = Variable<int>(catId.value);
    }
    if (subcatId.present) {
      map['subcat_id'] = Variable<int>(subcatId.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RuqyahDetailsCompanion(')
          ..write('id: $id, ')
          ..write('topicId: $topicId, ')
          ..write('topicNameEn: $topicNameEn, ')
          ..write('topicNameBn: $topicNameBn, ')
          ..write('textEn: $textEn, ')
          ..write('textBn: $textBn, ')
          ..write('catId: $catId, ')
          ..write('subcatId: $subcatId')
          ..write(')'))
        .toString();
  }
}

class $RuqyahInstantsTable extends RuqyahInstants
    with TableInfo<$RuqyahInstantsTable, RuqyahInstantData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RuqyahInstantsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _topicIdMeta = const VerificationMeta(
    'topicId',
  );
  @override
  late final GeneratedColumn<int> topicId = GeneratedColumn<int>(
    'topic_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _topicNameEnMeta = const VerificationMeta(
    'topicNameEn',
  );
  @override
  late final GeneratedColumn<String> topicNameEn = GeneratedColumn<String>(
    'topic_name_en',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _topicNameBnMeta = const VerificationMeta(
    'topicNameBn',
  );
  @override
  late final GeneratedColumn<String> topicNameBn = GeneratedColumn<String>(
    'topic_name_bn',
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
  static const VerificationMeta _contentMeta = const VerificationMeta(
    'content',
  );
  @override
  late final GeneratedColumn<String> content = GeneratedColumn<String>(
    'content',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _uthmaniMeta = const VerificationMeta(
    'uthmani',
  );
  @override
  late final GeneratedColumn<String> uthmani = GeneratedColumn<String>(
    'uthmani',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _transliterationMeta = const VerificationMeta(
    'transliteration',
  );
  @override
  late final GeneratedColumn<String> transliteration = GeneratedColumn<String>(
    'transliteration',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _transliterationBnMeta = const VerificationMeta(
    'transliterationBn',
  );
  @override
  late final GeneratedColumn<String> transliterationBn =
      GeneratedColumn<String>(
        'transliteration_bn',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _translationEnMeta = const VerificationMeta(
    'translationEn',
  );
  @override
  late final GeneratedColumn<String> translationEn = GeneratedColumn<String>(
    'translation_en',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _translationBnMeta = const VerificationMeta(
    'translationBn',
  );
  @override
  late final GeneratedColumn<String> translationBn = GeneratedColumn<String>(
    'translation_bn',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _referenceEnMeta = const VerificationMeta(
    'referenceEn',
  );
  @override
  late final GeneratedColumn<String> referenceEn = GeneratedColumn<String>(
    'reference_en',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _referenceBnMeta = const VerificationMeta(
    'referenceBn',
  );
  @override
  late final GeneratedColumn<String> referenceBn = GeneratedColumn<String>(
    'reference_bn',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _catIdMeta = const VerificationMeta('catId');
  @override
  late final GeneratedColumn<int> catId = GeneratedColumn<int>(
    'cat_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _subcatIdMeta = const VerificationMeta(
    'subcatId',
  );
  @override
  late final GeneratedColumn<int> subcatId = GeneratedColumn<int>(
    'subcat_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _audioMeta = const VerificationMeta('audio');
  @override
  late final GeneratedColumn<String> audio = GeneratedColumn<String>(
    'audio',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    topicId,
    topicNameEn,
    topicNameBn,
    nameEn,
    nameBn,
    content,
    uthmani,
    transliteration,
    transliterationBn,
    translationEn,
    translationBn,
    referenceEn,
    referenceBn,
    catId,
    subcatId,
    audio,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'ruqyah_instants';
  @override
  VerificationContext validateIntegrity(
    Insertable<RuqyahInstantData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('topic_id')) {
      context.handle(
        _topicIdMeta,
        topicId.isAcceptableOrUnknown(data['topic_id']!, _topicIdMeta),
      );
    }
    if (data.containsKey('topic_name_en')) {
      context.handle(
        _topicNameEnMeta,
        topicNameEn.isAcceptableOrUnknown(
          data['topic_name_en']!,
          _topicNameEnMeta,
        ),
      );
    }
    if (data.containsKey('topic_name_bn')) {
      context.handle(
        _topicNameBnMeta,
        topicNameBn.isAcceptableOrUnknown(
          data['topic_name_bn']!,
          _topicNameBnMeta,
        ),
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
    if (data.containsKey('content')) {
      context.handle(
        _contentMeta,
        content.isAcceptableOrUnknown(data['content']!, _contentMeta),
      );
    }
    if (data.containsKey('uthmani')) {
      context.handle(
        _uthmaniMeta,
        uthmani.isAcceptableOrUnknown(data['uthmani']!, _uthmaniMeta),
      );
    }
    if (data.containsKey('transliteration')) {
      context.handle(
        _transliterationMeta,
        transliteration.isAcceptableOrUnknown(
          data['transliteration']!,
          _transliterationMeta,
        ),
      );
    }
    if (data.containsKey('transliteration_bn')) {
      context.handle(
        _transliterationBnMeta,
        transliterationBn.isAcceptableOrUnknown(
          data['transliteration_bn']!,
          _transliterationBnMeta,
        ),
      );
    }
    if (data.containsKey('translation_en')) {
      context.handle(
        _translationEnMeta,
        translationEn.isAcceptableOrUnknown(
          data['translation_en']!,
          _translationEnMeta,
        ),
      );
    }
    if (data.containsKey('translation_bn')) {
      context.handle(
        _translationBnMeta,
        translationBn.isAcceptableOrUnknown(
          data['translation_bn']!,
          _translationBnMeta,
        ),
      );
    }
    if (data.containsKey('reference_en')) {
      context.handle(
        _referenceEnMeta,
        referenceEn.isAcceptableOrUnknown(
          data['reference_en']!,
          _referenceEnMeta,
        ),
      );
    }
    if (data.containsKey('reference_bn')) {
      context.handle(
        _referenceBnMeta,
        referenceBn.isAcceptableOrUnknown(
          data['reference_bn']!,
          _referenceBnMeta,
        ),
      );
    }
    if (data.containsKey('cat_id')) {
      context.handle(
        _catIdMeta,
        catId.isAcceptableOrUnknown(data['cat_id']!, _catIdMeta),
      );
    }
    if (data.containsKey('subcat_id')) {
      context.handle(
        _subcatIdMeta,
        subcatId.isAcceptableOrUnknown(data['subcat_id']!, _subcatIdMeta),
      );
    }
    if (data.containsKey('audio')) {
      context.handle(
        _audioMeta,
        audio.isAcceptableOrUnknown(data['audio']!, _audioMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  RuqyahInstantData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return RuqyahInstantData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      topicId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}topic_id'],
      ),
      topicNameEn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}topic_name_en'],
      ),
      topicNameBn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}topic_name_bn'],
      ),
      nameEn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name_en'],
      ),
      nameBn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name_bn'],
      ),
      content: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}content'],
      ),
      uthmani: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}uthmani'],
      ),
      transliteration: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}transliteration'],
      ),
      transliterationBn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}transliteration_bn'],
      ),
      translationEn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}translation_en'],
      ),
      translationBn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}translation_bn'],
      ),
      referenceEn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}reference_en'],
      ),
      referenceBn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}reference_bn'],
      ),
      catId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}cat_id'],
      ),
      subcatId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}subcat_id'],
      ),
      audio: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}audio'],
      ),
    );
  }

  @override
  $RuqyahInstantsTable createAlias(String alias) {
    return $RuqyahInstantsTable(attachedDatabase, alias);
  }
}

class RuqyahInstantData extends DataClass
    implements Insertable<RuqyahInstantData> {
  final int id;
  final int? topicId;
  final String? topicNameEn;
  final String? topicNameBn;
  final String? nameEn;
  final String? nameBn;
  final String? content;
  final String? uthmani;
  final String? transliteration;
  final String? transliterationBn;
  final String? translationEn;
  final String? translationBn;
  final String? referenceEn;
  final String? referenceBn;
  final int? catId;
  final int? subcatId;
  final String? audio;
  const RuqyahInstantData({
    required this.id,
    this.topicId,
    this.topicNameEn,
    this.topicNameBn,
    this.nameEn,
    this.nameBn,
    this.content,
    this.uthmani,
    this.transliteration,
    this.transliterationBn,
    this.translationEn,
    this.translationBn,
    this.referenceEn,
    this.referenceBn,
    this.catId,
    this.subcatId,
    this.audio,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    if (!nullToAbsent || topicId != null) {
      map['topic_id'] = Variable<int>(topicId);
    }
    if (!nullToAbsent || topicNameEn != null) {
      map['topic_name_en'] = Variable<String>(topicNameEn);
    }
    if (!nullToAbsent || topicNameBn != null) {
      map['topic_name_bn'] = Variable<String>(topicNameBn);
    }
    if (!nullToAbsent || nameEn != null) {
      map['name_en'] = Variable<String>(nameEn);
    }
    if (!nullToAbsent || nameBn != null) {
      map['name_bn'] = Variable<String>(nameBn);
    }
    if (!nullToAbsent || content != null) {
      map['content'] = Variable<String>(content);
    }
    if (!nullToAbsent || uthmani != null) {
      map['uthmani'] = Variable<String>(uthmani);
    }
    if (!nullToAbsent || transliteration != null) {
      map['transliteration'] = Variable<String>(transliteration);
    }
    if (!nullToAbsent || transliterationBn != null) {
      map['transliteration_bn'] = Variable<String>(transliterationBn);
    }
    if (!nullToAbsent || translationEn != null) {
      map['translation_en'] = Variable<String>(translationEn);
    }
    if (!nullToAbsent || translationBn != null) {
      map['translation_bn'] = Variable<String>(translationBn);
    }
    if (!nullToAbsent || referenceEn != null) {
      map['reference_en'] = Variable<String>(referenceEn);
    }
    if (!nullToAbsent || referenceBn != null) {
      map['reference_bn'] = Variable<String>(referenceBn);
    }
    if (!nullToAbsent || catId != null) {
      map['cat_id'] = Variable<int>(catId);
    }
    if (!nullToAbsent || subcatId != null) {
      map['subcat_id'] = Variable<int>(subcatId);
    }
    if (!nullToAbsent || audio != null) {
      map['audio'] = Variable<String>(audio);
    }
    return map;
  }

  RuqyahInstantsCompanion toCompanion(bool nullToAbsent) {
    return RuqyahInstantsCompanion(
      id: Value(id),
      topicId: topicId == null && nullToAbsent
          ? const Value.absent()
          : Value(topicId),
      topicNameEn: topicNameEn == null && nullToAbsent
          ? const Value.absent()
          : Value(topicNameEn),
      topicNameBn: topicNameBn == null && nullToAbsent
          ? const Value.absent()
          : Value(topicNameBn),
      nameEn: nameEn == null && nullToAbsent
          ? const Value.absent()
          : Value(nameEn),
      nameBn: nameBn == null && nullToAbsent
          ? const Value.absent()
          : Value(nameBn),
      content: content == null && nullToAbsent
          ? const Value.absent()
          : Value(content),
      uthmani: uthmani == null && nullToAbsent
          ? const Value.absent()
          : Value(uthmani),
      transliteration: transliteration == null && nullToAbsent
          ? const Value.absent()
          : Value(transliteration),
      transliterationBn: transliterationBn == null && nullToAbsent
          ? const Value.absent()
          : Value(transliterationBn),
      translationEn: translationEn == null && nullToAbsent
          ? const Value.absent()
          : Value(translationEn),
      translationBn: translationBn == null && nullToAbsent
          ? const Value.absent()
          : Value(translationBn),
      referenceEn: referenceEn == null && nullToAbsent
          ? const Value.absent()
          : Value(referenceEn),
      referenceBn: referenceBn == null && nullToAbsent
          ? const Value.absent()
          : Value(referenceBn),
      catId: catId == null && nullToAbsent
          ? const Value.absent()
          : Value(catId),
      subcatId: subcatId == null && nullToAbsent
          ? const Value.absent()
          : Value(subcatId),
      audio: audio == null && nullToAbsent
          ? const Value.absent()
          : Value(audio),
    );
  }

  factory RuqyahInstantData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return RuqyahInstantData(
      id: serializer.fromJson<int>(json['id']),
      topicId: serializer.fromJson<int?>(json['topicId']),
      topicNameEn: serializer.fromJson<String?>(json['topicNameEn']),
      topicNameBn: serializer.fromJson<String?>(json['topicNameBn']),
      nameEn: serializer.fromJson<String?>(json['nameEn']),
      nameBn: serializer.fromJson<String?>(json['nameBn']),
      content: serializer.fromJson<String?>(json['content']),
      uthmani: serializer.fromJson<String?>(json['uthmani']),
      transliteration: serializer.fromJson<String?>(json['transliteration']),
      transliterationBn: serializer.fromJson<String?>(
        json['transliterationBn'],
      ),
      translationEn: serializer.fromJson<String?>(json['translationEn']),
      translationBn: serializer.fromJson<String?>(json['translationBn']),
      referenceEn: serializer.fromJson<String?>(json['referenceEn']),
      referenceBn: serializer.fromJson<String?>(json['referenceBn']),
      catId: serializer.fromJson<int?>(json['catId']),
      subcatId: serializer.fromJson<int?>(json['subcatId']),
      audio: serializer.fromJson<String?>(json['audio']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'topicId': serializer.toJson<int?>(topicId),
      'topicNameEn': serializer.toJson<String?>(topicNameEn),
      'topicNameBn': serializer.toJson<String?>(topicNameBn),
      'nameEn': serializer.toJson<String?>(nameEn),
      'nameBn': serializer.toJson<String?>(nameBn),
      'content': serializer.toJson<String?>(content),
      'uthmani': serializer.toJson<String?>(uthmani),
      'transliteration': serializer.toJson<String?>(transliteration),
      'transliterationBn': serializer.toJson<String?>(transliterationBn),
      'translationEn': serializer.toJson<String?>(translationEn),
      'translationBn': serializer.toJson<String?>(translationBn),
      'referenceEn': serializer.toJson<String?>(referenceEn),
      'referenceBn': serializer.toJson<String?>(referenceBn),
      'catId': serializer.toJson<int?>(catId),
      'subcatId': serializer.toJson<int?>(subcatId),
      'audio': serializer.toJson<String?>(audio),
    };
  }

  RuqyahInstantData copyWith({
    int? id,
    Value<int?> topicId = const Value.absent(),
    Value<String?> topicNameEn = const Value.absent(),
    Value<String?> topicNameBn = const Value.absent(),
    Value<String?> nameEn = const Value.absent(),
    Value<String?> nameBn = const Value.absent(),
    Value<String?> content = const Value.absent(),
    Value<String?> uthmani = const Value.absent(),
    Value<String?> transliteration = const Value.absent(),
    Value<String?> transliterationBn = const Value.absent(),
    Value<String?> translationEn = const Value.absent(),
    Value<String?> translationBn = const Value.absent(),
    Value<String?> referenceEn = const Value.absent(),
    Value<String?> referenceBn = const Value.absent(),
    Value<int?> catId = const Value.absent(),
    Value<int?> subcatId = const Value.absent(),
    Value<String?> audio = const Value.absent(),
  }) => RuqyahInstantData(
    id: id ?? this.id,
    topicId: topicId.present ? topicId.value : this.topicId,
    topicNameEn: topicNameEn.present ? topicNameEn.value : this.topicNameEn,
    topicNameBn: topicNameBn.present ? topicNameBn.value : this.topicNameBn,
    nameEn: nameEn.present ? nameEn.value : this.nameEn,
    nameBn: nameBn.present ? nameBn.value : this.nameBn,
    content: content.present ? content.value : this.content,
    uthmani: uthmani.present ? uthmani.value : this.uthmani,
    transliteration: transliteration.present
        ? transliteration.value
        : this.transliteration,
    transliterationBn: transliterationBn.present
        ? transliterationBn.value
        : this.transliterationBn,
    translationEn: translationEn.present
        ? translationEn.value
        : this.translationEn,
    translationBn: translationBn.present
        ? translationBn.value
        : this.translationBn,
    referenceEn: referenceEn.present ? referenceEn.value : this.referenceEn,
    referenceBn: referenceBn.present ? referenceBn.value : this.referenceBn,
    catId: catId.present ? catId.value : this.catId,
    subcatId: subcatId.present ? subcatId.value : this.subcatId,
    audio: audio.present ? audio.value : this.audio,
  );
  RuqyahInstantData copyWithCompanion(RuqyahInstantsCompanion data) {
    return RuqyahInstantData(
      id: data.id.present ? data.id.value : this.id,
      topicId: data.topicId.present ? data.topicId.value : this.topicId,
      topicNameEn: data.topicNameEn.present
          ? data.topicNameEn.value
          : this.topicNameEn,
      topicNameBn: data.topicNameBn.present
          ? data.topicNameBn.value
          : this.topicNameBn,
      nameEn: data.nameEn.present ? data.nameEn.value : this.nameEn,
      nameBn: data.nameBn.present ? data.nameBn.value : this.nameBn,
      content: data.content.present ? data.content.value : this.content,
      uthmani: data.uthmani.present ? data.uthmani.value : this.uthmani,
      transliteration: data.transliteration.present
          ? data.transliteration.value
          : this.transliteration,
      transliterationBn: data.transliterationBn.present
          ? data.transliterationBn.value
          : this.transliterationBn,
      translationEn: data.translationEn.present
          ? data.translationEn.value
          : this.translationEn,
      translationBn: data.translationBn.present
          ? data.translationBn.value
          : this.translationBn,
      referenceEn: data.referenceEn.present
          ? data.referenceEn.value
          : this.referenceEn,
      referenceBn: data.referenceBn.present
          ? data.referenceBn.value
          : this.referenceBn,
      catId: data.catId.present ? data.catId.value : this.catId,
      subcatId: data.subcatId.present ? data.subcatId.value : this.subcatId,
      audio: data.audio.present ? data.audio.value : this.audio,
    );
  }

  @override
  String toString() {
    return (StringBuffer('RuqyahInstantData(')
          ..write('id: $id, ')
          ..write('topicId: $topicId, ')
          ..write('topicNameEn: $topicNameEn, ')
          ..write('topicNameBn: $topicNameBn, ')
          ..write('nameEn: $nameEn, ')
          ..write('nameBn: $nameBn, ')
          ..write('content: $content, ')
          ..write('uthmani: $uthmani, ')
          ..write('transliteration: $transliteration, ')
          ..write('transliterationBn: $transliterationBn, ')
          ..write('translationEn: $translationEn, ')
          ..write('translationBn: $translationBn, ')
          ..write('referenceEn: $referenceEn, ')
          ..write('referenceBn: $referenceBn, ')
          ..write('catId: $catId, ')
          ..write('subcatId: $subcatId, ')
          ..write('audio: $audio')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    topicId,
    topicNameEn,
    topicNameBn,
    nameEn,
    nameBn,
    content,
    uthmani,
    transliteration,
    transliterationBn,
    translationEn,
    translationBn,
    referenceEn,
    referenceBn,
    catId,
    subcatId,
    audio,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RuqyahInstantData &&
          other.id == this.id &&
          other.topicId == this.topicId &&
          other.topicNameEn == this.topicNameEn &&
          other.topicNameBn == this.topicNameBn &&
          other.nameEn == this.nameEn &&
          other.nameBn == this.nameBn &&
          other.content == this.content &&
          other.uthmani == this.uthmani &&
          other.transliteration == this.transliteration &&
          other.transliterationBn == this.transliterationBn &&
          other.translationEn == this.translationEn &&
          other.translationBn == this.translationBn &&
          other.referenceEn == this.referenceEn &&
          other.referenceBn == this.referenceBn &&
          other.catId == this.catId &&
          other.subcatId == this.subcatId &&
          other.audio == this.audio);
}

class RuqyahInstantsCompanion extends UpdateCompanion<RuqyahInstantData> {
  final Value<int> id;
  final Value<int?> topicId;
  final Value<String?> topicNameEn;
  final Value<String?> topicNameBn;
  final Value<String?> nameEn;
  final Value<String?> nameBn;
  final Value<String?> content;
  final Value<String?> uthmani;
  final Value<String?> transliteration;
  final Value<String?> transliterationBn;
  final Value<String?> translationEn;
  final Value<String?> translationBn;
  final Value<String?> referenceEn;
  final Value<String?> referenceBn;
  final Value<int?> catId;
  final Value<int?> subcatId;
  final Value<String?> audio;
  const RuqyahInstantsCompanion({
    this.id = const Value.absent(),
    this.topicId = const Value.absent(),
    this.topicNameEn = const Value.absent(),
    this.topicNameBn = const Value.absent(),
    this.nameEn = const Value.absent(),
    this.nameBn = const Value.absent(),
    this.content = const Value.absent(),
    this.uthmani = const Value.absent(),
    this.transliteration = const Value.absent(),
    this.transliterationBn = const Value.absent(),
    this.translationEn = const Value.absent(),
    this.translationBn = const Value.absent(),
    this.referenceEn = const Value.absent(),
    this.referenceBn = const Value.absent(),
    this.catId = const Value.absent(),
    this.subcatId = const Value.absent(),
    this.audio = const Value.absent(),
  });
  RuqyahInstantsCompanion.insert({
    this.id = const Value.absent(),
    this.topicId = const Value.absent(),
    this.topicNameEn = const Value.absent(),
    this.topicNameBn = const Value.absent(),
    this.nameEn = const Value.absent(),
    this.nameBn = const Value.absent(),
    this.content = const Value.absent(),
    this.uthmani = const Value.absent(),
    this.transliteration = const Value.absent(),
    this.transliterationBn = const Value.absent(),
    this.translationEn = const Value.absent(),
    this.translationBn = const Value.absent(),
    this.referenceEn = const Value.absent(),
    this.referenceBn = const Value.absent(),
    this.catId = const Value.absent(),
    this.subcatId = const Value.absent(),
    this.audio = const Value.absent(),
  });
  static Insertable<RuqyahInstantData> custom({
    Expression<int>? id,
    Expression<int>? topicId,
    Expression<String>? topicNameEn,
    Expression<String>? topicNameBn,
    Expression<String>? nameEn,
    Expression<String>? nameBn,
    Expression<String>? content,
    Expression<String>? uthmani,
    Expression<String>? transliteration,
    Expression<String>? transliterationBn,
    Expression<String>? translationEn,
    Expression<String>? translationBn,
    Expression<String>? referenceEn,
    Expression<String>? referenceBn,
    Expression<int>? catId,
    Expression<int>? subcatId,
    Expression<String>? audio,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (topicId != null) 'topic_id': topicId,
      if (topicNameEn != null) 'topic_name_en': topicNameEn,
      if (topicNameBn != null) 'topic_name_bn': topicNameBn,
      if (nameEn != null) 'name_en': nameEn,
      if (nameBn != null) 'name_bn': nameBn,
      if (content != null) 'content': content,
      if (uthmani != null) 'uthmani': uthmani,
      if (transliteration != null) 'transliteration': transliteration,
      if (transliterationBn != null) 'transliteration_bn': transliterationBn,
      if (translationEn != null) 'translation_en': translationEn,
      if (translationBn != null) 'translation_bn': translationBn,
      if (referenceEn != null) 'reference_en': referenceEn,
      if (referenceBn != null) 'reference_bn': referenceBn,
      if (catId != null) 'cat_id': catId,
      if (subcatId != null) 'subcat_id': subcatId,
      if (audio != null) 'audio': audio,
    });
  }

  RuqyahInstantsCompanion copyWith({
    Value<int>? id,
    Value<int?>? topicId,
    Value<String?>? topicNameEn,
    Value<String?>? topicNameBn,
    Value<String?>? nameEn,
    Value<String?>? nameBn,
    Value<String?>? content,
    Value<String?>? uthmani,
    Value<String?>? transliteration,
    Value<String?>? transliterationBn,
    Value<String?>? translationEn,
    Value<String?>? translationBn,
    Value<String?>? referenceEn,
    Value<String?>? referenceBn,
    Value<int?>? catId,
    Value<int?>? subcatId,
    Value<String?>? audio,
  }) {
    return RuqyahInstantsCompanion(
      id: id ?? this.id,
      topicId: topicId ?? this.topicId,
      topicNameEn: topicNameEn ?? this.topicNameEn,
      topicNameBn: topicNameBn ?? this.topicNameBn,
      nameEn: nameEn ?? this.nameEn,
      nameBn: nameBn ?? this.nameBn,
      content: content ?? this.content,
      uthmani: uthmani ?? this.uthmani,
      transliteration: transliteration ?? this.transliteration,
      transliterationBn: transliterationBn ?? this.transliterationBn,
      translationEn: translationEn ?? this.translationEn,
      translationBn: translationBn ?? this.translationBn,
      referenceEn: referenceEn ?? this.referenceEn,
      referenceBn: referenceBn ?? this.referenceBn,
      catId: catId ?? this.catId,
      subcatId: subcatId ?? this.subcatId,
      audio: audio ?? this.audio,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (topicId.present) {
      map['topic_id'] = Variable<int>(topicId.value);
    }
    if (topicNameEn.present) {
      map['topic_name_en'] = Variable<String>(topicNameEn.value);
    }
    if (topicNameBn.present) {
      map['topic_name_bn'] = Variable<String>(topicNameBn.value);
    }
    if (nameEn.present) {
      map['name_en'] = Variable<String>(nameEn.value);
    }
    if (nameBn.present) {
      map['name_bn'] = Variable<String>(nameBn.value);
    }
    if (content.present) {
      map['content'] = Variable<String>(content.value);
    }
    if (uthmani.present) {
      map['uthmani'] = Variable<String>(uthmani.value);
    }
    if (transliteration.present) {
      map['transliteration'] = Variable<String>(transliteration.value);
    }
    if (transliterationBn.present) {
      map['transliteration_bn'] = Variable<String>(transliterationBn.value);
    }
    if (translationEn.present) {
      map['translation_en'] = Variable<String>(translationEn.value);
    }
    if (translationBn.present) {
      map['translation_bn'] = Variable<String>(translationBn.value);
    }
    if (referenceEn.present) {
      map['reference_en'] = Variable<String>(referenceEn.value);
    }
    if (referenceBn.present) {
      map['reference_bn'] = Variable<String>(referenceBn.value);
    }
    if (catId.present) {
      map['cat_id'] = Variable<int>(catId.value);
    }
    if (subcatId.present) {
      map['subcat_id'] = Variable<int>(subcatId.value);
    }
    if (audio.present) {
      map['audio'] = Variable<String>(audio.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RuqyahInstantsCompanion(')
          ..write('id: $id, ')
          ..write('topicId: $topicId, ')
          ..write('topicNameEn: $topicNameEn, ')
          ..write('topicNameBn: $topicNameBn, ')
          ..write('nameEn: $nameEn, ')
          ..write('nameBn: $nameBn, ')
          ..write('content: $content, ')
          ..write('uthmani: $uthmani, ')
          ..write('transliteration: $transliteration, ')
          ..write('transliterationBn: $transliterationBn, ')
          ..write('translationEn: $translationEn, ')
          ..write('translationBn: $translationBn, ')
          ..write('referenceEn: $referenceEn, ')
          ..write('referenceBn: $referenceBn, ')
          ..write('catId: $catId, ')
          ..write('subcatId: $subcatId, ')
          ..write('audio: $audio')
          ..write(')'))
        .toString();
  }
}

class $RuqyahVideosTable extends RuqyahVideos
    with TableInfo<$RuqyahVideosTable, RuqyahVideoData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RuqyahVideosTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _authorMeta = const VerificationMeta('author');
  @override
  late final GeneratedColumn<String> author = GeneratedColumn<String>(
    'author',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _linkIdMeta = const VerificationMeta('linkId');
  @override
  late final GeneratedColumn<int> linkId = GeneratedColumn<int>(
    'link_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _linkMeta = const VerificationMeta('link');
  @override
  late final GeneratedColumn<String> link = GeneratedColumn<String>(
    'link',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _catIdMeta = const VerificationMeta('catId');
  @override
  late final GeneratedColumn<int> catId = GeneratedColumn<int>(
    'cat_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _subcatIdMeta = const VerificationMeta(
    'subcatId',
  );
  @override
  late final GeneratedColumn<int> subcatId = GeneratedColumn<int>(
    'subcat_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    nameEn,
    nameBn,
    author,
    linkId,
    link,
    catId,
    subcatId,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'ruqyah_videos';
  @override
  VerificationContext validateIntegrity(
    Insertable<RuqyahVideoData> instance, {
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
    }
    if (data.containsKey('name_bn')) {
      context.handle(
        _nameBnMeta,
        nameBn.isAcceptableOrUnknown(data['name_bn']!, _nameBnMeta),
      );
    }
    if (data.containsKey('author')) {
      context.handle(
        _authorMeta,
        author.isAcceptableOrUnknown(data['author']!, _authorMeta),
      );
    }
    if (data.containsKey('link_id')) {
      context.handle(
        _linkIdMeta,
        linkId.isAcceptableOrUnknown(data['link_id']!, _linkIdMeta),
      );
    }
    if (data.containsKey('link')) {
      context.handle(
        _linkMeta,
        link.isAcceptableOrUnknown(data['link']!, _linkMeta),
      );
    }
    if (data.containsKey('cat_id')) {
      context.handle(
        _catIdMeta,
        catId.isAcceptableOrUnknown(data['cat_id']!, _catIdMeta),
      );
    }
    if (data.containsKey('subcat_id')) {
      context.handle(
        _subcatIdMeta,
        subcatId.isAcceptableOrUnknown(data['subcat_id']!, _subcatIdMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  RuqyahVideoData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return RuqyahVideoData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      nameEn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name_en'],
      ),
      nameBn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name_bn'],
      ),
      author: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}author'],
      ),
      linkId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}link_id'],
      ),
      link: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}link'],
      ),
      catId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}cat_id'],
      ),
      subcatId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}subcat_id'],
      ),
    );
  }

  @override
  $RuqyahVideosTable createAlias(String alias) {
    return $RuqyahVideosTable(attachedDatabase, alias);
  }
}

class RuqyahVideoData extends DataClass implements Insertable<RuqyahVideoData> {
  final int id;
  final String? nameEn;
  final String? nameBn;
  final String? author;
  final int? linkId;
  final String? link;
  final int? catId;
  final int? subcatId;
  const RuqyahVideoData({
    required this.id,
    this.nameEn,
    this.nameBn,
    this.author,
    this.linkId,
    this.link,
    this.catId,
    this.subcatId,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    if (!nullToAbsent || nameEn != null) {
      map['name_en'] = Variable<String>(nameEn);
    }
    if (!nullToAbsent || nameBn != null) {
      map['name_bn'] = Variable<String>(nameBn);
    }
    if (!nullToAbsent || author != null) {
      map['author'] = Variable<String>(author);
    }
    if (!nullToAbsent || linkId != null) {
      map['link_id'] = Variable<int>(linkId);
    }
    if (!nullToAbsent || link != null) {
      map['link'] = Variable<String>(link);
    }
    if (!nullToAbsent || catId != null) {
      map['cat_id'] = Variable<int>(catId);
    }
    if (!nullToAbsent || subcatId != null) {
      map['subcat_id'] = Variable<int>(subcatId);
    }
    return map;
  }

  RuqyahVideosCompanion toCompanion(bool nullToAbsent) {
    return RuqyahVideosCompanion(
      id: Value(id),
      nameEn: nameEn == null && nullToAbsent
          ? const Value.absent()
          : Value(nameEn),
      nameBn: nameBn == null && nullToAbsent
          ? const Value.absent()
          : Value(nameBn),
      author: author == null && nullToAbsent
          ? const Value.absent()
          : Value(author),
      linkId: linkId == null && nullToAbsent
          ? const Value.absent()
          : Value(linkId),
      link: link == null && nullToAbsent ? const Value.absent() : Value(link),
      catId: catId == null && nullToAbsent
          ? const Value.absent()
          : Value(catId),
      subcatId: subcatId == null && nullToAbsent
          ? const Value.absent()
          : Value(subcatId),
    );
  }

  factory RuqyahVideoData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return RuqyahVideoData(
      id: serializer.fromJson<int>(json['id']),
      nameEn: serializer.fromJson<String?>(json['nameEn']),
      nameBn: serializer.fromJson<String?>(json['nameBn']),
      author: serializer.fromJson<String?>(json['author']),
      linkId: serializer.fromJson<int?>(json['linkId']),
      link: serializer.fromJson<String?>(json['link']),
      catId: serializer.fromJson<int?>(json['catId']),
      subcatId: serializer.fromJson<int?>(json['subcatId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'nameEn': serializer.toJson<String?>(nameEn),
      'nameBn': serializer.toJson<String?>(nameBn),
      'author': serializer.toJson<String?>(author),
      'linkId': serializer.toJson<int?>(linkId),
      'link': serializer.toJson<String?>(link),
      'catId': serializer.toJson<int?>(catId),
      'subcatId': serializer.toJson<int?>(subcatId),
    };
  }

  RuqyahVideoData copyWith({
    int? id,
    Value<String?> nameEn = const Value.absent(),
    Value<String?> nameBn = const Value.absent(),
    Value<String?> author = const Value.absent(),
    Value<int?> linkId = const Value.absent(),
    Value<String?> link = const Value.absent(),
    Value<int?> catId = const Value.absent(),
    Value<int?> subcatId = const Value.absent(),
  }) => RuqyahVideoData(
    id: id ?? this.id,
    nameEn: nameEn.present ? nameEn.value : this.nameEn,
    nameBn: nameBn.present ? nameBn.value : this.nameBn,
    author: author.present ? author.value : this.author,
    linkId: linkId.present ? linkId.value : this.linkId,
    link: link.present ? link.value : this.link,
    catId: catId.present ? catId.value : this.catId,
    subcatId: subcatId.present ? subcatId.value : this.subcatId,
  );
  RuqyahVideoData copyWithCompanion(RuqyahVideosCompanion data) {
    return RuqyahVideoData(
      id: data.id.present ? data.id.value : this.id,
      nameEn: data.nameEn.present ? data.nameEn.value : this.nameEn,
      nameBn: data.nameBn.present ? data.nameBn.value : this.nameBn,
      author: data.author.present ? data.author.value : this.author,
      linkId: data.linkId.present ? data.linkId.value : this.linkId,
      link: data.link.present ? data.link.value : this.link,
      catId: data.catId.present ? data.catId.value : this.catId,
      subcatId: data.subcatId.present ? data.subcatId.value : this.subcatId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('RuqyahVideoData(')
          ..write('id: $id, ')
          ..write('nameEn: $nameEn, ')
          ..write('nameBn: $nameBn, ')
          ..write('author: $author, ')
          ..write('linkId: $linkId, ')
          ..write('link: $link, ')
          ..write('catId: $catId, ')
          ..write('subcatId: $subcatId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, nameEn, nameBn, author, linkId, link, catId, subcatId);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RuqyahVideoData &&
          other.id == this.id &&
          other.nameEn == this.nameEn &&
          other.nameBn == this.nameBn &&
          other.author == this.author &&
          other.linkId == this.linkId &&
          other.link == this.link &&
          other.catId == this.catId &&
          other.subcatId == this.subcatId);
}

class RuqyahVideosCompanion extends UpdateCompanion<RuqyahVideoData> {
  final Value<int> id;
  final Value<String?> nameEn;
  final Value<String?> nameBn;
  final Value<String?> author;
  final Value<int?> linkId;
  final Value<String?> link;
  final Value<int?> catId;
  final Value<int?> subcatId;
  const RuqyahVideosCompanion({
    this.id = const Value.absent(),
    this.nameEn = const Value.absent(),
    this.nameBn = const Value.absent(),
    this.author = const Value.absent(),
    this.linkId = const Value.absent(),
    this.link = const Value.absent(),
    this.catId = const Value.absent(),
    this.subcatId = const Value.absent(),
  });
  RuqyahVideosCompanion.insert({
    this.id = const Value.absent(),
    this.nameEn = const Value.absent(),
    this.nameBn = const Value.absent(),
    this.author = const Value.absent(),
    this.linkId = const Value.absent(),
    this.link = const Value.absent(),
    this.catId = const Value.absent(),
    this.subcatId = const Value.absent(),
  });
  static Insertable<RuqyahVideoData> custom({
    Expression<int>? id,
    Expression<String>? nameEn,
    Expression<String>? nameBn,
    Expression<String>? author,
    Expression<int>? linkId,
    Expression<String>? link,
    Expression<int>? catId,
    Expression<int>? subcatId,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (nameEn != null) 'name_en': nameEn,
      if (nameBn != null) 'name_bn': nameBn,
      if (author != null) 'author': author,
      if (linkId != null) 'link_id': linkId,
      if (link != null) 'link': link,
      if (catId != null) 'cat_id': catId,
      if (subcatId != null) 'subcat_id': subcatId,
    });
  }

  RuqyahVideosCompanion copyWith({
    Value<int>? id,
    Value<String?>? nameEn,
    Value<String?>? nameBn,
    Value<String?>? author,
    Value<int?>? linkId,
    Value<String?>? link,
    Value<int?>? catId,
    Value<int?>? subcatId,
  }) {
    return RuqyahVideosCompanion(
      id: id ?? this.id,
      nameEn: nameEn ?? this.nameEn,
      nameBn: nameBn ?? this.nameBn,
      author: author ?? this.author,
      linkId: linkId ?? this.linkId,
      link: link ?? this.link,
      catId: catId ?? this.catId,
      subcatId: subcatId ?? this.subcatId,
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
    if (author.present) {
      map['author'] = Variable<String>(author.value);
    }
    if (linkId.present) {
      map['link_id'] = Variable<int>(linkId.value);
    }
    if (link.present) {
      map['link'] = Variable<String>(link.value);
    }
    if (catId.present) {
      map['cat_id'] = Variable<int>(catId.value);
    }
    if (subcatId.present) {
      map['subcat_id'] = Variable<int>(subcatId.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RuqyahVideosCompanion(')
          ..write('id: $id, ')
          ..write('nameEn: $nameEn, ')
          ..write('nameBn: $nameBn, ')
          ..write('author: $author, ')
          ..write('linkId: $linkId, ')
          ..write('link: $link, ')
          ..write('catId: $catId, ')
          ..write('subcatId: $subcatId')
          ..write(')'))
        .toString();
  }
}

abstract class _$DuaDatabase extends GeneratedDatabase {
  _$DuaDatabase(QueryExecutor e) : super(e);
  $DuaDatabaseManager get managers => $DuaDatabaseManager(this);
  late final $CategoriesTable categories = $CategoriesTable(this);
  late final $SubcategoriesTable subcategories = $SubcategoriesTable(this);
  late final $DuasTable duas = $DuasTable(this);
  late final $RuqyahCategoriesTable ruqyahCategories = $RuqyahCategoriesTable(
    this,
  );
  late final $RuqyahSubcategoriesTable ruqyahSubcategories =
      $RuqyahSubcategoriesTable(this);
  late final $RuqyahDetailsTable ruqyahDetails = $RuqyahDetailsTable(this);
  late final $RuqyahInstantsTable ruqyahInstants = $RuqyahInstantsTable(this);
  late final $RuqyahVideosTable ruqyahVideos = $RuqyahVideosTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    categories,
    subcategories,
    duas,
    ruqyahCategories,
    ruqyahSubcategories,
    ruqyahDetails,
    ruqyahInstants,
    ruqyahVideos,
  ];
}

typedef $$CategoriesTableCreateCompanionBuilder =
    CategoriesCompanion Function({
      Value<int> id,
      Value<String?> nameEn,
      Value<String?> nameBn,
      Value<String?> icon,
      Value<int> duaCount,
      Value<int> subcatCount,
    });
typedef $$CategoriesTableUpdateCompanionBuilder =
    CategoriesCompanion Function({
      Value<int> id,
      Value<String?> nameEn,
      Value<String?> nameBn,
      Value<String?> icon,
      Value<int> duaCount,
      Value<int> subcatCount,
    });

class $$CategoriesTableFilterComposer
    extends Composer<_$DuaDatabase, $CategoriesTable> {
  $$CategoriesTableFilterComposer({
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

  ColumnFilters<int> get duaCount => $composableBuilder(
    column: $table.duaCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get subcatCount => $composableBuilder(
    column: $table.subcatCount,
    builder: (column) => ColumnFilters(column),
  );
}

class $$CategoriesTableOrderingComposer
    extends Composer<_$DuaDatabase, $CategoriesTable> {
  $$CategoriesTableOrderingComposer({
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

  ColumnOrderings<int> get duaCount => $composableBuilder(
    column: $table.duaCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get subcatCount => $composableBuilder(
    column: $table.subcatCount,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CategoriesTableAnnotationComposer
    extends Composer<_$DuaDatabase, $CategoriesTable> {
  $$CategoriesTableAnnotationComposer({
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

  GeneratedColumn<int> get duaCount =>
      $composableBuilder(column: $table.duaCount, builder: (column) => column);

  GeneratedColumn<int> get subcatCount => $composableBuilder(
    column: $table.subcatCount,
    builder: (column) => column,
  );
}

class $$CategoriesTableTableManager
    extends
        RootTableManager<
          _$DuaDatabase,
          $CategoriesTable,
          CategoryData,
          $$CategoriesTableFilterComposer,
          $$CategoriesTableOrderingComposer,
          $$CategoriesTableAnnotationComposer,
          $$CategoriesTableCreateCompanionBuilder,
          $$CategoriesTableUpdateCompanionBuilder,
          (
            CategoryData,
            BaseReferences<_$DuaDatabase, $CategoriesTable, CategoryData>,
          ),
          CategoryData,
          PrefetchHooks Function()
        > {
  $$CategoriesTableTableManager(_$DuaDatabase db, $CategoriesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CategoriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CategoriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CategoriesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String?> nameEn = const Value.absent(),
                Value<String?> nameBn = const Value.absent(),
                Value<String?> icon = const Value.absent(),
                Value<int> duaCount = const Value.absent(),
                Value<int> subcatCount = const Value.absent(),
              }) => CategoriesCompanion(
                id: id,
                nameEn: nameEn,
                nameBn: nameBn,
                icon: icon,
                duaCount: duaCount,
                subcatCount: subcatCount,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String?> nameEn = const Value.absent(),
                Value<String?> nameBn = const Value.absent(),
                Value<String?> icon = const Value.absent(),
                Value<int> duaCount = const Value.absent(),
                Value<int> subcatCount = const Value.absent(),
              }) => CategoriesCompanion.insert(
                id: id,
                nameEn: nameEn,
                nameBn: nameBn,
                icon: icon,
                duaCount: duaCount,
                subcatCount: subcatCount,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$CategoriesTableProcessedTableManager =
    ProcessedTableManager<
      _$DuaDatabase,
      $CategoriesTable,
      CategoryData,
      $$CategoriesTableFilterComposer,
      $$CategoriesTableOrderingComposer,
      $$CategoriesTableAnnotationComposer,
      $$CategoriesTableCreateCompanionBuilder,
      $$CategoriesTableUpdateCompanionBuilder,
      (
        CategoryData,
        BaseReferences<_$DuaDatabase, $CategoriesTable, CategoryData>,
      ),
      CategoryData,
      PrefetchHooks Function()
    >;
typedef $$SubcategoriesTableCreateCompanionBuilder =
    SubcategoriesCompanion Function({
      Value<int> id,
      Value<String?> nameEn,
      Value<String?> nameBn,
      Value<int?> catId,
    });
typedef $$SubcategoriesTableUpdateCompanionBuilder =
    SubcategoriesCompanion Function({
      Value<int> id,
      Value<String?> nameEn,
      Value<String?> nameBn,
      Value<int?> catId,
    });

class $$SubcategoriesTableFilterComposer
    extends Composer<_$DuaDatabase, $SubcategoriesTable> {
  $$SubcategoriesTableFilterComposer({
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

  ColumnFilters<int> get catId => $composableBuilder(
    column: $table.catId,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SubcategoriesTableOrderingComposer
    extends Composer<_$DuaDatabase, $SubcategoriesTable> {
  $$SubcategoriesTableOrderingComposer({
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

  ColumnOrderings<int> get catId => $composableBuilder(
    column: $table.catId,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SubcategoriesTableAnnotationComposer
    extends Composer<_$DuaDatabase, $SubcategoriesTable> {
  $$SubcategoriesTableAnnotationComposer({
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

  GeneratedColumn<int> get catId =>
      $composableBuilder(column: $table.catId, builder: (column) => column);
}

class $$SubcategoriesTableTableManager
    extends
        RootTableManager<
          _$DuaDatabase,
          $SubcategoriesTable,
          SubcategoryData,
          $$SubcategoriesTableFilterComposer,
          $$SubcategoriesTableOrderingComposer,
          $$SubcategoriesTableAnnotationComposer,
          $$SubcategoriesTableCreateCompanionBuilder,
          $$SubcategoriesTableUpdateCompanionBuilder,
          (
            SubcategoryData,
            BaseReferences<_$DuaDatabase, $SubcategoriesTable, SubcategoryData>,
          ),
          SubcategoryData,
          PrefetchHooks Function()
        > {
  $$SubcategoriesTableTableManager(_$DuaDatabase db, $SubcategoriesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SubcategoriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SubcategoriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SubcategoriesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String?> nameEn = const Value.absent(),
                Value<String?> nameBn = const Value.absent(),
                Value<int?> catId = const Value.absent(),
              }) => SubcategoriesCompanion(
                id: id,
                nameEn: nameEn,
                nameBn: nameBn,
                catId: catId,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String?> nameEn = const Value.absent(),
                Value<String?> nameBn = const Value.absent(),
                Value<int?> catId = const Value.absent(),
              }) => SubcategoriesCompanion.insert(
                id: id,
                nameEn: nameEn,
                nameBn: nameBn,
                catId: catId,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SubcategoriesTableProcessedTableManager =
    ProcessedTableManager<
      _$DuaDatabase,
      $SubcategoriesTable,
      SubcategoryData,
      $$SubcategoriesTableFilterComposer,
      $$SubcategoriesTableOrderingComposer,
      $$SubcategoriesTableAnnotationComposer,
      $$SubcategoriesTableCreateCompanionBuilder,
      $$SubcategoriesTableUpdateCompanionBuilder,
      (
        SubcategoryData,
        BaseReferences<_$DuaDatabase, $SubcategoriesTable, SubcategoryData>,
      ),
      SubcategoryData,
      PrefetchHooks Function()
    >;
typedef $$DuasTableCreateCompanionBuilder =
    DuasCompanion Function({
      Value<int> id,
      Value<String?> groups,
      Value<String?> nameEn,
      Value<String?> nameBn,
      Value<String?> contentEn,
      Value<String?> contentBn,
      Value<String?> uthmani,
      Value<String?> indopak,
      Value<String?> clean,
      Value<String?> transliteration,
      Value<String?> transliterationBn,
      Value<String?> translationEn,
      Value<String?> translationBn,
      Value<String?> noteEn,
      Value<String?> noteBn,
      Value<String?> referenceEn,
      Value<String?> referenceBn,
      Value<int?> audio,
      Value<int?> catId,
      Value<int?> subcatId,
    });
typedef $$DuasTableUpdateCompanionBuilder =
    DuasCompanion Function({
      Value<int> id,
      Value<String?> groups,
      Value<String?> nameEn,
      Value<String?> nameBn,
      Value<String?> contentEn,
      Value<String?> contentBn,
      Value<String?> uthmani,
      Value<String?> indopak,
      Value<String?> clean,
      Value<String?> transliteration,
      Value<String?> transliterationBn,
      Value<String?> translationEn,
      Value<String?> translationBn,
      Value<String?> noteEn,
      Value<String?> noteBn,
      Value<String?> referenceEn,
      Value<String?> referenceBn,
      Value<int?> audio,
      Value<int?> catId,
      Value<int?> subcatId,
    });

class $$DuasTableFilterComposer extends Composer<_$DuaDatabase, $DuasTable> {
  $$DuasTableFilterComposer({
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

  ColumnFilters<String> get groups => $composableBuilder(
    column: $table.groups,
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

  ColumnFilters<String> get contentEn => $composableBuilder(
    column: $table.contentEn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get contentBn => $composableBuilder(
    column: $table.contentBn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get uthmani => $composableBuilder(
    column: $table.uthmani,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get indopak => $composableBuilder(
    column: $table.indopak,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get clean => $composableBuilder(
    column: $table.clean,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get transliteration => $composableBuilder(
    column: $table.transliteration,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get transliterationBn => $composableBuilder(
    column: $table.transliterationBn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get translationEn => $composableBuilder(
    column: $table.translationEn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get translationBn => $composableBuilder(
    column: $table.translationBn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get noteEn => $composableBuilder(
    column: $table.noteEn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get noteBn => $composableBuilder(
    column: $table.noteBn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get referenceEn => $composableBuilder(
    column: $table.referenceEn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get referenceBn => $composableBuilder(
    column: $table.referenceBn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get audio => $composableBuilder(
    column: $table.audio,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get catId => $composableBuilder(
    column: $table.catId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get subcatId => $composableBuilder(
    column: $table.subcatId,
    builder: (column) => ColumnFilters(column),
  );
}

class $$DuasTableOrderingComposer extends Composer<_$DuaDatabase, $DuasTable> {
  $$DuasTableOrderingComposer({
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

  ColumnOrderings<String> get groups => $composableBuilder(
    column: $table.groups,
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

  ColumnOrderings<String> get contentEn => $composableBuilder(
    column: $table.contentEn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get contentBn => $composableBuilder(
    column: $table.contentBn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get uthmani => $composableBuilder(
    column: $table.uthmani,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get indopak => $composableBuilder(
    column: $table.indopak,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get clean => $composableBuilder(
    column: $table.clean,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get transliteration => $composableBuilder(
    column: $table.transliteration,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get transliterationBn => $composableBuilder(
    column: $table.transliterationBn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get translationEn => $composableBuilder(
    column: $table.translationEn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get translationBn => $composableBuilder(
    column: $table.translationBn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get noteEn => $composableBuilder(
    column: $table.noteEn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get noteBn => $composableBuilder(
    column: $table.noteBn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get referenceEn => $composableBuilder(
    column: $table.referenceEn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get referenceBn => $composableBuilder(
    column: $table.referenceBn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get audio => $composableBuilder(
    column: $table.audio,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get catId => $composableBuilder(
    column: $table.catId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get subcatId => $composableBuilder(
    column: $table.subcatId,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$DuasTableAnnotationComposer
    extends Composer<_$DuaDatabase, $DuasTable> {
  $$DuasTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get groups =>
      $composableBuilder(column: $table.groups, builder: (column) => column);

  GeneratedColumn<String> get nameEn =>
      $composableBuilder(column: $table.nameEn, builder: (column) => column);

  GeneratedColumn<String> get nameBn =>
      $composableBuilder(column: $table.nameBn, builder: (column) => column);

  GeneratedColumn<String> get contentEn =>
      $composableBuilder(column: $table.contentEn, builder: (column) => column);

  GeneratedColumn<String> get contentBn =>
      $composableBuilder(column: $table.contentBn, builder: (column) => column);

  GeneratedColumn<String> get uthmani =>
      $composableBuilder(column: $table.uthmani, builder: (column) => column);

  GeneratedColumn<String> get indopak =>
      $composableBuilder(column: $table.indopak, builder: (column) => column);

  GeneratedColumn<String> get clean =>
      $composableBuilder(column: $table.clean, builder: (column) => column);

  GeneratedColumn<String> get transliteration => $composableBuilder(
    column: $table.transliteration,
    builder: (column) => column,
  );

  GeneratedColumn<String> get transliterationBn => $composableBuilder(
    column: $table.transliterationBn,
    builder: (column) => column,
  );

  GeneratedColumn<String> get translationEn => $composableBuilder(
    column: $table.translationEn,
    builder: (column) => column,
  );

  GeneratedColumn<String> get translationBn => $composableBuilder(
    column: $table.translationBn,
    builder: (column) => column,
  );

  GeneratedColumn<String> get noteEn =>
      $composableBuilder(column: $table.noteEn, builder: (column) => column);

  GeneratedColumn<String> get noteBn =>
      $composableBuilder(column: $table.noteBn, builder: (column) => column);

  GeneratedColumn<String> get referenceEn => $composableBuilder(
    column: $table.referenceEn,
    builder: (column) => column,
  );

  GeneratedColumn<String> get referenceBn => $composableBuilder(
    column: $table.referenceBn,
    builder: (column) => column,
  );

  GeneratedColumn<int> get audio =>
      $composableBuilder(column: $table.audio, builder: (column) => column);

  GeneratedColumn<int> get catId =>
      $composableBuilder(column: $table.catId, builder: (column) => column);

  GeneratedColumn<int> get subcatId =>
      $composableBuilder(column: $table.subcatId, builder: (column) => column);
}

class $$DuasTableTableManager
    extends
        RootTableManager<
          _$DuaDatabase,
          $DuasTable,
          DuaData,
          $$DuasTableFilterComposer,
          $$DuasTableOrderingComposer,
          $$DuasTableAnnotationComposer,
          $$DuasTableCreateCompanionBuilder,
          $$DuasTableUpdateCompanionBuilder,
          (DuaData, BaseReferences<_$DuaDatabase, $DuasTable, DuaData>),
          DuaData,
          PrefetchHooks Function()
        > {
  $$DuasTableTableManager(_$DuaDatabase db, $DuasTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DuasTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DuasTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DuasTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String?> groups = const Value.absent(),
                Value<String?> nameEn = const Value.absent(),
                Value<String?> nameBn = const Value.absent(),
                Value<String?> contentEn = const Value.absent(),
                Value<String?> contentBn = const Value.absent(),
                Value<String?> uthmani = const Value.absent(),
                Value<String?> indopak = const Value.absent(),
                Value<String?> clean = const Value.absent(),
                Value<String?> transliteration = const Value.absent(),
                Value<String?> transliterationBn = const Value.absent(),
                Value<String?> translationEn = const Value.absent(),
                Value<String?> translationBn = const Value.absent(),
                Value<String?> noteEn = const Value.absent(),
                Value<String?> noteBn = const Value.absent(),
                Value<String?> referenceEn = const Value.absent(),
                Value<String?> referenceBn = const Value.absent(),
                Value<int?> audio = const Value.absent(),
                Value<int?> catId = const Value.absent(),
                Value<int?> subcatId = const Value.absent(),
              }) => DuasCompanion(
                id: id,
                groups: groups,
                nameEn: nameEn,
                nameBn: nameBn,
                contentEn: contentEn,
                contentBn: contentBn,
                uthmani: uthmani,
                indopak: indopak,
                clean: clean,
                transliteration: transliteration,
                transliterationBn: transliterationBn,
                translationEn: translationEn,
                translationBn: translationBn,
                noteEn: noteEn,
                noteBn: noteBn,
                referenceEn: referenceEn,
                referenceBn: referenceBn,
                audio: audio,
                catId: catId,
                subcatId: subcatId,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String?> groups = const Value.absent(),
                Value<String?> nameEn = const Value.absent(),
                Value<String?> nameBn = const Value.absent(),
                Value<String?> contentEn = const Value.absent(),
                Value<String?> contentBn = const Value.absent(),
                Value<String?> uthmani = const Value.absent(),
                Value<String?> indopak = const Value.absent(),
                Value<String?> clean = const Value.absent(),
                Value<String?> transliteration = const Value.absent(),
                Value<String?> transliterationBn = const Value.absent(),
                Value<String?> translationEn = const Value.absent(),
                Value<String?> translationBn = const Value.absent(),
                Value<String?> noteEn = const Value.absent(),
                Value<String?> noteBn = const Value.absent(),
                Value<String?> referenceEn = const Value.absent(),
                Value<String?> referenceBn = const Value.absent(),
                Value<int?> audio = const Value.absent(),
                Value<int?> catId = const Value.absent(),
                Value<int?> subcatId = const Value.absent(),
              }) => DuasCompanion.insert(
                id: id,
                groups: groups,
                nameEn: nameEn,
                nameBn: nameBn,
                contentEn: contentEn,
                contentBn: contentBn,
                uthmani: uthmani,
                indopak: indopak,
                clean: clean,
                transliteration: transliteration,
                transliterationBn: transliterationBn,
                translationEn: translationEn,
                translationBn: translationBn,
                noteEn: noteEn,
                noteBn: noteBn,
                referenceEn: referenceEn,
                referenceBn: referenceBn,
                audio: audio,
                catId: catId,
                subcatId: subcatId,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$DuasTableProcessedTableManager =
    ProcessedTableManager<
      _$DuaDatabase,
      $DuasTable,
      DuaData,
      $$DuasTableFilterComposer,
      $$DuasTableOrderingComposer,
      $$DuasTableAnnotationComposer,
      $$DuasTableCreateCompanionBuilder,
      $$DuasTableUpdateCompanionBuilder,
      (DuaData, BaseReferences<_$DuaDatabase, $DuasTable, DuaData>),
      DuaData,
      PrefetchHooks Function()
    >;
typedef $$RuqyahCategoriesTableCreateCompanionBuilder =
    RuqyahCategoriesCompanion Function({
      Value<int> id,
      required String type,
      Value<String?> nameEn,
      Value<String?> nameBn,
      Value<String?> icon,
    });
typedef $$RuqyahCategoriesTableUpdateCompanionBuilder =
    RuqyahCategoriesCompanion Function({
      Value<int> id,
      Value<String> type,
      Value<String?> nameEn,
      Value<String?> nameBn,
      Value<String?> icon,
    });

class $$RuqyahCategoriesTableFilterComposer
    extends Composer<_$DuaDatabase, $RuqyahCategoriesTable> {
  $$RuqyahCategoriesTableFilterComposer({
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

  ColumnFilters<String> get type => $composableBuilder(
    column: $table.type,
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
}

class $$RuqyahCategoriesTableOrderingComposer
    extends Composer<_$DuaDatabase, $RuqyahCategoriesTable> {
  $$RuqyahCategoriesTableOrderingComposer({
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

  ColumnOrderings<String> get type => $composableBuilder(
    column: $table.type,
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
}

class $$RuqyahCategoriesTableAnnotationComposer
    extends Composer<_$DuaDatabase, $RuqyahCategoriesTable> {
  $$RuqyahCategoriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get type =>
      $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumn<String> get nameEn =>
      $composableBuilder(column: $table.nameEn, builder: (column) => column);

  GeneratedColumn<String> get nameBn =>
      $composableBuilder(column: $table.nameBn, builder: (column) => column);

  GeneratedColumn<String> get icon =>
      $composableBuilder(column: $table.icon, builder: (column) => column);
}

class $$RuqyahCategoriesTableTableManager
    extends
        RootTableManager<
          _$DuaDatabase,
          $RuqyahCategoriesTable,
          RuqyahCategoryData,
          $$RuqyahCategoriesTableFilterComposer,
          $$RuqyahCategoriesTableOrderingComposer,
          $$RuqyahCategoriesTableAnnotationComposer,
          $$RuqyahCategoriesTableCreateCompanionBuilder,
          $$RuqyahCategoriesTableUpdateCompanionBuilder,
          (
            RuqyahCategoryData,
            BaseReferences<
              _$DuaDatabase,
              $RuqyahCategoriesTable,
              RuqyahCategoryData
            >,
          ),
          RuqyahCategoryData,
          PrefetchHooks Function()
        > {
  $$RuqyahCategoriesTableTableManager(
    _$DuaDatabase db,
    $RuqyahCategoriesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$RuqyahCategoriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$RuqyahCategoriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$RuqyahCategoriesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> type = const Value.absent(),
                Value<String?> nameEn = const Value.absent(),
                Value<String?> nameBn = const Value.absent(),
                Value<String?> icon = const Value.absent(),
              }) => RuqyahCategoriesCompanion(
                id: id,
                type: type,
                nameEn: nameEn,
                nameBn: nameBn,
                icon: icon,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String type,
                Value<String?> nameEn = const Value.absent(),
                Value<String?> nameBn = const Value.absent(),
                Value<String?> icon = const Value.absent(),
              }) => RuqyahCategoriesCompanion.insert(
                id: id,
                type: type,
                nameEn: nameEn,
                nameBn: nameBn,
                icon: icon,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$RuqyahCategoriesTableProcessedTableManager =
    ProcessedTableManager<
      _$DuaDatabase,
      $RuqyahCategoriesTable,
      RuqyahCategoryData,
      $$RuqyahCategoriesTableFilterComposer,
      $$RuqyahCategoriesTableOrderingComposer,
      $$RuqyahCategoriesTableAnnotationComposer,
      $$RuqyahCategoriesTableCreateCompanionBuilder,
      $$RuqyahCategoriesTableUpdateCompanionBuilder,
      (
        RuqyahCategoryData,
        BaseReferences<
          _$DuaDatabase,
          $RuqyahCategoriesTable,
          RuqyahCategoryData
        >,
      ),
      RuqyahCategoryData,
      PrefetchHooks Function()
    >;
typedef $$RuqyahSubcategoriesTableCreateCompanionBuilder =
    RuqyahSubcategoriesCompanion Function({
      Value<int> id,
      required String type,
      Value<String?> nameEn,
      Value<String?> nameBn,
      Value<int?> catId,
    });
typedef $$RuqyahSubcategoriesTableUpdateCompanionBuilder =
    RuqyahSubcategoriesCompanion Function({
      Value<int> id,
      Value<String> type,
      Value<String?> nameEn,
      Value<String?> nameBn,
      Value<int?> catId,
    });

class $$RuqyahSubcategoriesTableFilterComposer
    extends Composer<_$DuaDatabase, $RuqyahSubcategoriesTable> {
  $$RuqyahSubcategoriesTableFilterComposer({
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

  ColumnFilters<String> get type => $composableBuilder(
    column: $table.type,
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

  ColumnFilters<int> get catId => $composableBuilder(
    column: $table.catId,
    builder: (column) => ColumnFilters(column),
  );
}

class $$RuqyahSubcategoriesTableOrderingComposer
    extends Composer<_$DuaDatabase, $RuqyahSubcategoriesTable> {
  $$RuqyahSubcategoriesTableOrderingComposer({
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

  ColumnOrderings<String> get type => $composableBuilder(
    column: $table.type,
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

  ColumnOrderings<int> get catId => $composableBuilder(
    column: $table.catId,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$RuqyahSubcategoriesTableAnnotationComposer
    extends Composer<_$DuaDatabase, $RuqyahSubcategoriesTable> {
  $$RuqyahSubcategoriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get type =>
      $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumn<String> get nameEn =>
      $composableBuilder(column: $table.nameEn, builder: (column) => column);

  GeneratedColumn<String> get nameBn =>
      $composableBuilder(column: $table.nameBn, builder: (column) => column);

  GeneratedColumn<int> get catId =>
      $composableBuilder(column: $table.catId, builder: (column) => column);
}

class $$RuqyahSubcategoriesTableTableManager
    extends
        RootTableManager<
          _$DuaDatabase,
          $RuqyahSubcategoriesTable,
          RuqyahSubcategoryData,
          $$RuqyahSubcategoriesTableFilterComposer,
          $$RuqyahSubcategoriesTableOrderingComposer,
          $$RuqyahSubcategoriesTableAnnotationComposer,
          $$RuqyahSubcategoriesTableCreateCompanionBuilder,
          $$RuqyahSubcategoriesTableUpdateCompanionBuilder,
          (
            RuqyahSubcategoryData,
            BaseReferences<
              _$DuaDatabase,
              $RuqyahSubcategoriesTable,
              RuqyahSubcategoryData
            >,
          ),
          RuqyahSubcategoryData,
          PrefetchHooks Function()
        > {
  $$RuqyahSubcategoriesTableTableManager(
    _$DuaDatabase db,
    $RuqyahSubcategoriesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$RuqyahSubcategoriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$RuqyahSubcategoriesTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$RuqyahSubcategoriesTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> type = const Value.absent(),
                Value<String?> nameEn = const Value.absent(),
                Value<String?> nameBn = const Value.absent(),
                Value<int?> catId = const Value.absent(),
              }) => RuqyahSubcategoriesCompanion(
                id: id,
                type: type,
                nameEn: nameEn,
                nameBn: nameBn,
                catId: catId,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String type,
                Value<String?> nameEn = const Value.absent(),
                Value<String?> nameBn = const Value.absent(),
                Value<int?> catId = const Value.absent(),
              }) => RuqyahSubcategoriesCompanion.insert(
                id: id,
                type: type,
                nameEn: nameEn,
                nameBn: nameBn,
                catId: catId,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$RuqyahSubcategoriesTableProcessedTableManager =
    ProcessedTableManager<
      _$DuaDatabase,
      $RuqyahSubcategoriesTable,
      RuqyahSubcategoryData,
      $$RuqyahSubcategoriesTableFilterComposer,
      $$RuqyahSubcategoriesTableOrderingComposer,
      $$RuqyahSubcategoriesTableAnnotationComposer,
      $$RuqyahSubcategoriesTableCreateCompanionBuilder,
      $$RuqyahSubcategoriesTableUpdateCompanionBuilder,
      (
        RuqyahSubcategoryData,
        BaseReferences<
          _$DuaDatabase,
          $RuqyahSubcategoriesTable,
          RuqyahSubcategoryData
        >,
      ),
      RuqyahSubcategoryData,
      PrefetchHooks Function()
    >;
typedef $$RuqyahDetailsTableCreateCompanionBuilder =
    RuqyahDetailsCompanion Function({
      Value<int> id,
      Value<int?> topicId,
      Value<String?> topicNameEn,
      Value<String?> topicNameBn,
      Value<String?> textEn,
      Value<String?> textBn,
      Value<int?> catId,
      Value<int?> subcatId,
    });
typedef $$RuqyahDetailsTableUpdateCompanionBuilder =
    RuqyahDetailsCompanion Function({
      Value<int> id,
      Value<int?> topicId,
      Value<String?> topicNameEn,
      Value<String?> topicNameBn,
      Value<String?> textEn,
      Value<String?> textBn,
      Value<int?> catId,
      Value<int?> subcatId,
    });

class $$RuqyahDetailsTableFilterComposer
    extends Composer<_$DuaDatabase, $RuqyahDetailsTable> {
  $$RuqyahDetailsTableFilterComposer({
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

  ColumnFilters<int> get topicId => $composableBuilder(
    column: $table.topicId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get topicNameEn => $composableBuilder(
    column: $table.topicNameEn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get topicNameBn => $composableBuilder(
    column: $table.topicNameBn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get textEn => $composableBuilder(
    column: $table.textEn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get textBn => $composableBuilder(
    column: $table.textBn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get catId => $composableBuilder(
    column: $table.catId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get subcatId => $composableBuilder(
    column: $table.subcatId,
    builder: (column) => ColumnFilters(column),
  );
}

class $$RuqyahDetailsTableOrderingComposer
    extends Composer<_$DuaDatabase, $RuqyahDetailsTable> {
  $$RuqyahDetailsTableOrderingComposer({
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

  ColumnOrderings<int> get topicId => $composableBuilder(
    column: $table.topicId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get topicNameEn => $composableBuilder(
    column: $table.topicNameEn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get topicNameBn => $composableBuilder(
    column: $table.topicNameBn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get textEn => $composableBuilder(
    column: $table.textEn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get textBn => $composableBuilder(
    column: $table.textBn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get catId => $composableBuilder(
    column: $table.catId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get subcatId => $composableBuilder(
    column: $table.subcatId,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$RuqyahDetailsTableAnnotationComposer
    extends Composer<_$DuaDatabase, $RuqyahDetailsTable> {
  $$RuqyahDetailsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get topicId =>
      $composableBuilder(column: $table.topicId, builder: (column) => column);

  GeneratedColumn<String> get topicNameEn => $composableBuilder(
    column: $table.topicNameEn,
    builder: (column) => column,
  );

  GeneratedColumn<String> get topicNameBn => $composableBuilder(
    column: $table.topicNameBn,
    builder: (column) => column,
  );

  GeneratedColumn<String> get textEn =>
      $composableBuilder(column: $table.textEn, builder: (column) => column);

  GeneratedColumn<String> get textBn =>
      $composableBuilder(column: $table.textBn, builder: (column) => column);

  GeneratedColumn<int> get catId =>
      $composableBuilder(column: $table.catId, builder: (column) => column);

  GeneratedColumn<int> get subcatId =>
      $composableBuilder(column: $table.subcatId, builder: (column) => column);
}

class $$RuqyahDetailsTableTableManager
    extends
        RootTableManager<
          _$DuaDatabase,
          $RuqyahDetailsTable,
          RuqyahDetailData,
          $$RuqyahDetailsTableFilterComposer,
          $$RuqyahDetailsTableOrderingComposer,
          $$RuqyahDetailsTableAnnotationComposer,
          $$RuqyahDetailsTableCreateCompanionBuilder,
          $$RuqyahDetailsTableUpdateCompanionBuilder,
          (
            RuqyahDetailData,
            BaseReferences<
              _$DuaDatabase,
              $RuqyahDetailsTable,
              RuqyahDetailData
            >,
          ),
          RuqyahDetailData,
          PrefetchHooks Function()
        > {
  $$RuqyahDetailsTableTableManager(_$DuaDatabase db, $RuqyahDetailsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$RuqyahDetailsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$RuqyahDetailsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$RuqyahDetailsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int?> topicId = const Value.absent(),
                Value<String?> topicNameEn = const Value.absent(),
                Value<String?> topicNameBn = const Value.absent(),
                Value<String?> textEn = const Value.absent(),
                Value<String?> textBn = const Value.absent(),
                Value<int?> catId = const Value.absent(),
                Value<int?> subcatId = const Value.absent(),
              }) => RuqyahDetailsCompanion(
                id: id,
                topicId: topicId,
                topicNameEn: topicNameEn,
                topicNameBn: topicNameBn,
                textEn: textEn,
                textBn: textBn,
                catId: catId,
                subcatId: subcatId,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int?> topicId = const Value.absent(),
                Value<String?> topicNameEn = const Value.absent(),
                Value<String?> topicNameBn = const Value.absent(),
                Value<String?> textEn = const Value.absent(),
                Value<String?> textBn = const Value.absent(),
                Value<int?> catId = const Value.absent(),
                Value<int?> subcatId = const Value.absent(),
              }) => RuqyahDetailsCompanion.insert(
                id: id,
                topicId: topicId,
                topicNameEn: topicNameEn,
                topicNameBn: topicNameBn,
                textEn: textEn,
                textBn: textBn,
                catId: catId,
                subcatId: subcatId,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$RuqyahDetailsTableProcessedTableManager =
    ProcessedTableManager<
      _$DuaDatabase,
      $RuqyahDetailsTable,
      RuqyahDetailData,
      $$RuqyahDetailsTableFilterComposer,
      $$RuqyahDetailsTableOrderingComposer,
      $$RuqyahDetailsTableAnnotationComposer,
      $$RuqyahDetailsTableCreateCompanionBuilder,
      $$RuqyahDetailsTableUpdateCompanionBuilder,
      (
        RuqyahDetailData,
        BaseReferences<_$DuaDatabase, $RuqyahDetailsTable, RuqyahDetailData>,
      ),
      RuqyahDetailData,
      PrefetchHooks Function()
    >;
typedef $$RuqyahInstantsTableCreateCompanionBuilder =
    RuqyahInstantsCompanion Function({
      Value<int> id,
      Value<int?> topicId,
      Value<String?> topicNameEn,
      Value<String?> topicNameBn,
      Value<String?> nameEn,
      Value<String?> nameBn,
      Value<String?> content,
      Value<String?> uthmani,
      Value<String?> transliteration,
      Value<String?> transliterationBn,
      Value<String?> translationEn,
      Value<String?> translationBn,
      Value<String?> referenceEn,
      Value<String?> referenceBn,
      Value<int?> catId,
      Value<int?> subcatId,
      Value<String?> audio,
    });
typedef $$RuqyahInstantsTableUpdateCompanionBuilder =
    RuqyahInstantsCompanion Function({
      Value<int> id,
      Value<int?> topicId,
      Value<String?> topicNameEn,
      Value<String?> topicNameBn,
      Value<String?> nameEn,
      Value<String?> nameBn,
      Value<String?> content,
      Value<String?> uthmani,
      Value<String?> transliteration,
      Value<String?> transliterationBn,
      Value<String?> translationEn,
      Value<String?> translationBn,
      Value<String?> referenceEn,
      Value<String?> referenceBn,
      Value<int?> catId,
      Value<int?> subcatId,
      Value<String?> audio,
    });

class $$RuqyahInstantsTableFilterComposer
    extends Composer<_$DuaDatabase, $RuqyahInstantsTable> {
  $$RuqyahInstantsTableFilterComposer({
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

  ColumnFilters<int> get topicId => $composableBuilder(
    column: $table.topicId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get topicNameEn => $composableBuilder(
    column: $table.topicNameEn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get topicNameBn => $composableBuilder(
    column: $table.topicNameBn,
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

  ColumnFilters<String> get content => $composableBuilder(
    column: $table.content,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get uthmani => $composableBuilder(
    column: $table.uthmani,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get transliteration => $composableBuilder(
    column: $table.transliteration,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get transliterationBn => $composableBuilder(
    column: $table.transliterationBn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get translationEn => $composableBuilder(
    column: $table.translationEn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get translationBn => $composableBuilder(
    column: $table.translationBn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get referenceEn => $composableBuilder(
    column: $table.referenceEn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get referenceBn => $composableBuilder(
    column: $table.referenceBn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get catId => $composableBuilder(
    column: $table.catId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get subcatId => $composableBuilder(
    column: $table.subcatId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get audio => $composableBuilder(
    column: $table.audio,
    builder: (column) => ColumnFilters(column),
  );
}

class $$RuqyahInstantsTableOrderingComposer
    extends Composer<_$DuaDatabase, $RuqyahInstantsTable> {
  $$RuqyahInstantsTableOrderingComposer({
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

  ColumnOrderings<int> get topicId => $composableBuilder(
    column: $table.topicId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get topicNameEn => $composableBuilder(
    column: $table.topicNameEn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get topicNameBn => $composableBuilder(
    column: $table.topicNameBn,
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

  ColumnOrderings<String> get content => $composableBuilder(
    column: $table.content,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get uthmani => $composableBuilder(
    column: $table.uthmani,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get transliteration => $composableBuilder(
    column: $table.transliteration,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get transliterationBn => $composableBuilder(
    column: $table.transliterationBn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get translationEn => $composableBuilder(
    column: $table.translationEn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get translationBn => $composableBuilder(
    column: $table.translationBn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get referenceEn => $composableBuilder(
    column: $table.referenceEn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get referenceBn => $composableBuilder(
    column: $table.referenceBn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get catId => $composableBuilder(
    column: $table.catId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get subcatId => $composableBuilder(
    column: $table.subcatId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get audio => $composableBuilder(
    column: $table.audio,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$RuqyahInstantsTableAnnotationComposer
    extends Composer<_$DuaDatabase, $RuqyahInstantsTable> {
  $$RuqyahInstantsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get topicId =>
      $composableBuilder(column: $table.topicId, builder: (column) => column);

  GeneratedColumn<String> get topicNameEn => $composableBuilder(
    column: $table.topicNameEn,
    builder: (column) => column,
  );

  GeneratedColumn<String> get topicNameBn => $composableBuilder(
    column: $table.topicNameBn,
    builder: (column) => column,
  );

  GeneratedColumn<String> get nameEn =>
      $composableBuilder(column: $table.nameEn, builder: (column) => column);

  GeneratedColumn<String> get nameBn =>
      $composableBuilder(column: $table.nameBn, builder: (column) => column);

  GeneratedColumn<String> get content =>
      $composableBuilder(column: $table.content, builder: (column) => column);

  GeneratedColumn<String> get uthmani =>
      $composableBuilder(column: $table.uthmani, builder: (column) => column);

  GeneratedColumn<String> get transliteration => $composableBuilder(
    column: $table.transliteration,
    builder: (column) => column,
  );

  GeneratedColumn<String> get transliterationBn => $composableBuilder(
    column: $table.transliterationBn,
    builder: (column) => column,
  );

  GeneratedColumn<String> get translationEn => $composableBuilder(
    column: $table.translationEn,
    builder: (column) => column,
  );

  GeneratedColumn<String> get translationBn => $composableBuilder(
    column: $table.translationBn,
    builder: (column) => column,
  );

  GeneratedColumn<String> get referenceEn => $composableBuilder(
    column: $table.referenceEn,
    builder: (column) => column,
  );

  GeneratedColumn<String> get referenceBn => $composableBuilder(
    column: $table.referenceBn,
    builder: (column) => column,
  );

  GeneratedColumn<int> get catId =>
      $composableBuilder(column: $table.catId, builder: (column) => column);

  GeneratedColumn<int> get subcatId =>
      $composableBuilder(column: $table.subcatId, builder: (column) => column);

  GeneratedColumn<String> get audio =>
      $composableBuilder(column: $table.audio, builder: (column) => column);
}

class $$RuqyahInstantsTableTableManager
    extends
        RootTableManager<
          _$DuaDatabase,
          $RuqyahInstantsTable,
          RuqyahInstantData,
          $$RuqyahInstantsTableFilterComposer,
          $$RuqyahInstantsTableOrderingComposer,
          $$RuqyahInstantsTableAnnotationComposer,
          $$RuqyahInstantsTableCreateCompanionBuilder,
          $$RuqyahInstantsTableUpdateCompanionBuilder,
          (
            RuqyahInstantData,
            BaseReferences<
              _$DuaDatabase,
              $RuqyahInstantsTable,
              RuqyahInstantData
            >,
          ),
          RuqyahInstantData,
          PrefetchHooks Function()
        > {
  $$RuqyahInstantsTableTableManager(
    _$DuaDatabase db,
    $RuqyahInstantsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$RuqyahInstantsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$RuqyahInstantsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$RuqyahInstantsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int?> topicId = const Value.absent(),
                Value<String?> topicNameEn = const Value.absent(),
                Value<String?> topicNameBn = const Value.absent(),
                Value<String?> nameEn = const Value.absent(),
                Value<String?> nameBn = const Value.absent(),
                Value<String?> content = const Value.absent(),
                Value<String?> uthmani = const Value.absent(),
                Value<String?> transliteration = const Value.absent(),
                Value<String?> transliterationBn = const Value.absent(),
                Value<String?> translationEn = const Value.absent(),
                Value<String?> translationBn = const Value.absent(),
                Value<String?> referenceEn = const Value.absent(),
                Value<String?> referenceBn = const Value.absent(),
                Value<int?> catId = const Value.absent(),
                Value<int?> subcatId = const Value.absent(),
                Value<String?> audio = const Value.absent(),
              }) => RuqyahInstantsCompanion(
                id: id,
                topicId: topicId,
                topicNameEn: topicNameEn,
                topicNameBn: topicNameBn,
                nameEn: nameEn,
                nameBn: nameBn,
                content: content,
                uthmani: uthmani,
                transliteration: transliteration,
                transliterationBn: transliterationBn,
                translationEn: translationEn,
                translationBn: translationBn,
                referenceEn: referenceEn,
                referenceBn: referenceBn,
                catId: catId,
                subcatId: subcatId,
                audio: audio,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int?> topicId = const Value.absent(),
                Value<String?> topicNameEn = const Value.absent(),
                Value<String?> topicNameBn = const Value.absent(),
                Value<String?> nameEn = const Value.absent(),
                Value<String?> nameBn = const Value.absent(),
                Value<String?> content = const Value.absent(),
                Value<String?> uthmani = const Value.absent(),
                Value<String?> transliteration = const Value.absent(),
                Value<String?> transliterationBn = const Value.absent(),
                Value<String?> translationEn = const Value.absent(),
                Value<String?> translationBn = const Value.absent(),
                Value<String?> referenceEn = const Value.absent(),
                Value<String?> referenceBn = const Value.absent(),
                Value<int?> catId = const Value.absent(),
                Value<int?> subcatId = const Value.absent(),
                Value<String?> audio = const Value.absent(),
              }) => RuqyahInstantsCompanion.insert(
                id: id,
                topicId: topicId,
                topicNameEn: topicNameEn,
                topicNameBn: topicNameBn,
                nameEn: nameEn,
                nameBn: nameBn,
                content: content,
                uthmani: uthmani,
                transliteration: transliteration,
                transliterationBn: transliterationBn,
                translationEn: translationEn,
                translationBn: translationBn,
                referenceEn: referenceEn,
                referenceBn: referenceBn,
                catId: catId,
                subcatId: subcatId,
                audio: audio,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$RuqyahInstantsTableProcessedTableManager =
    ProcessedTableManager<
      _$DuaDatabase,
      $RuqyahInstantsTable,
      RuqyahInstantData,
      $$RuqyahInstantsTableFilterComposer,
      $$RuqyahInstantsTableOrderingComposer,
      $$RuqyahInstantsTableAnnotationComposer,
      $$RuqyahInstantsTableCreateCompanionBuilder,
      $$RuqyahInstantsTableUpdateCompanionBuilder,
      (
        RuqyahInstantData,
        BaseReferences<_$DuaDatabase, $RuqyahInstantsTable, RuqyahInstantData>,
      ),
      RuqyahInstantData,
      PrefetchHooks Function()
    >;
typedef $$RuqyahVideosTableCreateCompanionBuilder =
    RuqyahVideosCompanion Function({
      Value<int> id,
      Value<String?> nameEn,
      Value<String?> nameBn,
      Value<String?> author,
      Value<int?> linkId,
      Value<String?> link,
      Value<int?> catId,
      Value<int?> subcatId,
    });
typedef $$RuqyahVideosTableUpdateCompanionBuilder =
    RuqyahVideosCompanion Function({
      Value<int> id,
      Value<String?> nameEn,
      Value<String?> nameBn,
      Value<String?> author,
      Value<int?> linkId,
      Value<String?> link,
      Value<int?> catId,
      Value<int?> subcatId,
    });

class $$RuqyahVideosTableFilterComposer
    extends Composer<_$DuaDatabase, $RuqyahVideosTable> {
  $$RuqyahVideosTableFilterComposer({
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

  ColumnFilters<String> get author => $composableBuilder(
    column: $table.author,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get linkId => $composableBuilder(
    column: $table.linkId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get link => $composableBuilder(
    column: $table.link,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get catId => $composableBuilder(
    column: $table.catId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get subcatId => $composableBuilder(
    column: $table.subcatId,
    builder: (column) => ColumnFilters(column),
  );
}

class $$RuqyahVideosTableOrderingComposer
    extends Composer<_$DuaDatabase, $RuqyahVideosTable> {
  $$RuqyahVideosTableOrderingComposer({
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

  ColumnOrderings<String> get author => $composableBuilder(
    column: $table.author,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get linkId => $composableBuilder(
    column: $table.linkId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get link => $composableBuilder(
    column: $table.link,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get catId => $composableBuilder(
    column: $table.catId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get subcatId => $composableBuilder(
    column: $table.subcatId,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$RuqyahVideosTableAnnotationComposer
    extends Composer<_$DuaDatabase, $RuqyahVideosTable> {
  $$RuqyahVideosTableAnnotationComposer({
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

  GeneratedColumn<String> get author =>
      $composableBuilder(column: $table.author, builder: (column) => column);

  GeneratedColumn<int> get linkId =>
      $composableBuilder(column: $table.linkId, builder: (column) => column);

  GeneratedColumn<String> get link =>
      $composableBuilder(column: $table.link, builder: (column) => column);

  GeneratedColumn<int> get catId =>
      $composableBuilder(column: $table.catId, builder: (column) => column);

  GeneratedColumn<int> get subcatId =>
      $composableBuilder(column: $table.subcatId, builder: (column) => column);
}

class $$RuqyahVideosTableTableManager
    extends
        RootTableManager<
          _$DuaDatabase,
          $RuqyahVideosTable,
          RuqyahVideoData,
          $$RuqyahVideosTableFilterComposer,
          $$RuqyahVideosTableOrderingComposer,
          $$RuqyahVideosTableAnnotationComposer,
          $$RuqyahVideosTableCreateCompanionBuilder,
          $$RuqyahVideosTableUpdateCompanionBuilder,
          (
            RuqyahVideoData,
            BaseReferences<_$DuaDatabase, $RuqyahVideosTable, RuqyahVideoData>,
          ),
          RuqyahVideoData,
          PrefetchHooks Function()
        > {
  $$RuqyahVideosTableTableManager(_$DuaDatabase db, $RuqyahVideosTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$RuqyahVideosTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$RuqyahVideosTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$RuqyahVideosTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String?> nameEn = const Value.absent(),
                Value<String?> nameBn = const Value.absent(),
                Value<String?> author = const Value.absent(),
                Value<int?> linkId = const Value.absent(),
                Value<String?> link = const Value.absent(),
                Value<int?> catId = const Value.absent(),
                Value<int?> subcatId = const Value.absent(),
              }) => RuqyahVideosCompanion(
                id: id,
                nameEn: nameEn,
                nameBn: nameBn,
                author: author,
                linkId: linkId,
                link: link,
                catId: catId,
                subcatId: subcatId,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String?> nameEn = const Value.absent(),
                Value<String?> nameBn = const Value.absent(),
                Value<String?> author = const Value.absent(),
                Value<int?> linkId = const Value.absent(),
                Value<String?> link = const Value.absent(),
                Value<int?> catId = const Value.absent(),
                Value<int?> subcatId = const Value.absent(),
              }) => RuqyahVideosCompanion.insert(
                id: id,
                nameEn: nameEn,
                nameBn: nameBn,
                author: author,
                linkId: linkId,
                link: link,
                catId: catId,
                subcatId: subcatId,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$RuqyahVideosTableProcessedTableManager =
    ProcessedTableManager<
      _$DuaDatabase,
      $RuqyahVideosTable,
      RuqyahVideoData,
      $$RuqyahVideosTableFilterComposer,
      $$RuqyahVideosTableOrderingComposer,
      $$RuqyahVideosTableAnnotationComposer,
      $$RuqyahVideosTableCreateCompanionBuilder,
      $$RuqyahVideosTableUpdateCompanionBuilder,
      (
        RuqyahVideoData,
        BaseReferences<_$DuaDatabase, $RuqyahVideosTable, RuqyahVideoData>,
      ),
      RuqyahVideoData,
      PrefetchHooks Function()
    >;

class $DuaDatabaseManager {
  final _$DuaDatabase _db;
  $DuaDatabaseManager(this._db);
  $$CategoriesTableTableManager get categories =>
      $$CategoriesTableTableManager(_db, _db.categories);
  $$SubcategoriesTableTableManager get subcategories =>
      $$SubcategoriesTableTableManager(_db, _db.subcategories);
  $$DuasTableTableManager get duas => $$DuasTableTableManager(_db, _db.duas);
  $$RuqyahCategoriesTableTableManager get ruqyahCategories =>
      $$RuqyahCategoriesTableTableManager(_db, _db.ruqyahCategories);
  $$RuqyahSubcategoriesTableTableManager get ruqyahSubcategories =>
      $$RuqyahSubcategoriesTableTableManager(_db, _db.ruqyahSubcategories);
  $$RuqyahDetailsTableTableManager get ruqyahDetails =>
      $$RuqyahDetailsTableTableManager(_db, _db.ruqyahDetails);
  $$RuqyahInstantsTableTableManager get ruqyahInstants =>
      $$RuqyahInstantsTableTableManager(_db, _db.ruqyahInstants);
  $$RuqyahVideosTableTableManager get ruqyahVideos =>
      $$RuqyahVideosTableTableManager(_db, _db.ruqyahVideos);
}
