// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'allah_names_database.dart';

// ignore_for_file: type=lint
class $AllahNamesTable extends AllahNames
    with TableInfo<$AllahNamesTable, AllahNameData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AllahNamesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _arabicMeta = const VerificationMeta('arabic');
  @override
  late final GeneratedColumn<String> arabic = GeneratedColumn<String>(
    'arabic',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _transliterationMeta = const VerificationMeta(
    'transliteration',
  );
  @override
  late final GeneratedColumn<String> transliteration = GeneratedColumn<String>(
    'transliteration',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _meaningEnMeta = const VerificationMeta(
    'meaningEn',
  );
  @override
  late final GeneratedColumn<String> meaningEn = GeneratedColumn<String>(
    'meaning_en',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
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
  static const VerificationMeta _explanationEnMeta = const VerificationMeta(
    'explanationEn',
  );
  @override
  late final GeneratedColumn<String> explanationEn = GeneratedColumn<String>(
    'explanation_en',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _explanationBnMeta = const VerificationMeta(
    'explanationBn',
  );
  @override
  late final GeneratedColumn<String> explanationBn = GeneratedColumn<String>(
    'explanation_bn',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    arabic,
    transliteration,
    meaningEn,
    meaningBn,
    explanationEn,
    explanationBn,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'allah_names';
  @override
  VerificationContext validateIntegrity(
    Insertable<AllahNameData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('arabic')) {
      context.handle(
        _arabicMeta,
        arabic.isAcceptableOrUnknown(data['arabic']!, _arabicMeta),
      );
    } else if (isInserting) {
      context.missing(_arabicMeta);
    }
    if (data.containsKey('transliteration')) {
      context.handle(
        _transliterationMeta,
        transliteration.isAcceptableOrUnknown(
          data['transliteration']!,
          _transliterationMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_transliterationMeta);
    }
    if (data.containsKey('meaning_en')) {
      context.handle(
        _meaningEnMeta,
        meaningEn.isAcceptableOrUnknown(data['meaning_en']!, _meaningEnMeta),
      );
    } else if (isInserting) {
      context.missing(_meaningEnMeta);
    }
    if (data.containsKey('meaning_bn')) {
      context.handle(
        _meaningBnMeta,
        meaningBn.isAcceptableOrUnknown(data['meaning_bn']!, _meaningBnMeta),
      );
    }
    if (data.containsKey('explanation_en')) {
      context.handle(
        _explanationEnMeta,
        explanationEn.isAcceptableOrUnknown(
          data['explanation_en']!,
          _explanationEnMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_explanationEnMeta);
    }
    if (data.containsKey('explanation_bn')) {
      context.handle(
        _explanationBnMeta,
        explanationBn.isAcceptableOrUnknown(
          data['explanation_bn']!,
          _explanationBnMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AllahNameData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AllahNameData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      arabic: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}arabic'],
      )!,
      transliteration: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}transliteration'],
      )!,
      meaningEn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}meaning_en'],
      )!,
      meaningBn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}meaning_bn'],
      ),
      explanationEn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}explanation_en'],
      )!,
      explanationBn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}explanation_bn'],
      ),
    );
  }

  @override
  $AllahNamesTable createAlias(String alias) {
    return $AllahNamesTable(attachedDatabase, alias);
  }
}

class AllahNameData extends DataClass implements Insertable<AllahNameData> {
  final int id;
  final String arabic;
  final String transliteration;
  final String meaningEn;
  final String? meaningBn;
  final String explanationEn;
  final String? explanationBn;
  const AllahNameData({
    required this.id,
    required this.arabic,
    required this.transliteration,
    required this.meaningEn,
    this.meaningBn,
    required this.explanationEn,
    this.explanationBn,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['arabic'] = Variable<String>(arabic);
    map['transliteration'] = Variable<String>(transliteration);
    map['meaning_en'] = Variable<String>(meaningEn);
    if (!nullToAbsent || meaningBn != null) {
      map['meaning_bn'] = Variable<String>(meaningBn);
    }
    map['explanation_en'] = Variable<String>(explanationEn);
    if (!nullToAbsent || explanationBn != null) {
      map['explanation_bn'] = Variable<String>(explanationBn);
    }
    return map;
  }

  AllahNamesCompanion toCompanion(bool nullToAbsent) {
    return AllahNamesCompanion(
      id: Value(id),
      arabic: Value(arabic),
      transliteration: Value(transliteration),
      meaningEn: Value(meaningEn),
      meaningBn: meaningBn == null && nullToAbsent
          ? const Value.absent()
          : Value(meaningBn),
      explanationEn: Value(explanationEn),
      explanationBn: explanationBn == null && nullToAbsent
          ? const Value.absent()
          : Value(explanationBn),
    );
  }

  factory AllahNameData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AllahNameData(
      id: serializer.fromJson<int>(json['id']),
      arabic: serializer.fromJson<String>(json['arabic']),
      transliteration: serializer.fromJson<String>(json['transliteration']),
      meaningEn: serializer.fromJson<String>(json['meaningEn']),
      meaningBn: serializer.fromJson<String?>(json['meaningBn']),
      explanationEn: serializer.fromJson<String>(json['explanationEn']),
      explanationBn: serializer.fromJson<String?>(json['explanationBn']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'arabic': serializer.toJson<String>(arabic),
      'transliteration': serializer.toJson<String>(transliteration),
      'meaningEn': serializer.toJson<String>(meaningEn),
      'meaningBn': serializer.toJson<String?>(meaningBn),
      'explanationEn': serializer.toJson<String>(explanationEn),
      'explanationBn': serializer.toJson<String?>(explanationBn),
    };
  }

  AllahNameData copyWith({
    int? id,
    String? arabic,
    String? transliteration,
    String? meaningEn,
    Value<String?> meaningBn = const Value.absent(),
    String? explanationEn,
    Value<String?> explanationBn = const Value.absent(),
  }) => AllahNameData(
    id: id ?? this.id,
    arabic: arabic ?? this.arabic,
    transliteration: transliteration ?? this.transliteration,
    meaningEn: meaningEn ?? this.meaningEn,
    meaningBn: meaningBn.present ? meaningBn.value : this.meaningBn,
    explanationEn: explanationEn ?? this.explanationEn,
    explanationBn: explanationBn.present
        ? explanationBn.value
        : this.explanationBn,
  );
  AllahNameData copyWithCompanion(AllahNamesCompanion data) {
    return AllahNameData(
      id: data.id.present ? data.id.value : this.id,
      arabic: data.arabic.present ? data.arabic.value : this.arabic,
      transliteration: data.transliteration.present
          ? data.transliteration.value
          : this.transliteration,
      meaningEn: data.meaningEn.present ? data.meaningEn.value : this.meaningEn,
      meaningBn: data.meaningBn.present ? data.meaningBn.value : this.meaningBn,
      explanationEn: data.explanationEn.present
          ? data.explanationEn.value
          : this.explanationEn,
      explanationBn: data.explanationBn.present
          ? data.explanationBn.value
          : this.explanationBn,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AllahNameData(')
          ..write('id: $id, ')
          ..write('arabic: $arabic, ')
          ..write('transliteration: $transliteration, ')
          ..write('meaningEn: $meaningEn, ')
          ..write('meaningBn: $meaningBn, ')
          ..write('explanationEn: $explanationEn, ')
          ..write('explanationBn: $explanationBn')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    arabic,
    transliteration,
    meaningEn,
    meaningBn,
    explanationEn,
    explanationBn,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AllahNameData &&
          other.id == this.id &&
          other.arabic == this.arabic &&
          other.transliteration == this.transliteration &&
          other.meaningEn == this.meaningEn &&
          other.meaningBn == this.meaningBn &&
          other.explanationEn == this.explanationEn &&
          other.explanationBn == this.explanationBn);
}

class AllahNamesCompanion extends UpdateCompanion<AllahNameData> {
  final Value<int> id;
  final Value<String> arabic;
  final Value<String> transliteration;
  final Value<String> meaningEn;
  final Value<String?> meaningBn;
  final Value<String> explanationEn;
  final Value<String?> explanationBn;
  const AllahNamesCompanion({
    this.id = const Value.absent(),
    this.arabic = const Value.absent(),
    this.transliteration = const Value.absent(),
    this.meaningEn = const Value.absent(),
    this.meaningBn = const Value.absent(),
    this.explanationEn = const Value.absent(),
    this.explanationBn = const Value.absent(),
  });
  AllahNamesCompanion.insert({
    this.id = const Value.absent(),
    required String arabic,
    required String transliteration,
    required String meaningEn,
    this.meaningBn = const Value.absent(),
    required String explanationEn,
    this.explanationBn = const Value.absent(),
  }) : arabic = Value(arabic),
       transliteration = Value(transliteration),
       meaningEn = Value(meaningEn),
       explanationEn = Value(explanationEn);
  static Insertable<AllahNameData> custom({
    Expression<int>? id,
    Expression<String>? arabic,
    Expression<String>? transliteration,
    Expression<String>? meaningEn,
    Expression<String>? meaningBn,
    Expression<String>? explanationEn,
    Expression<String>? explanationBn,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (arabic != null) 'arabic': arabic,
      if (transliteration != null) 'transliteration': transliteration,
      if (meaningEn != null) 'meaning_en': meaningEn,
      if (meaningBn != null) 'meaning_bn': meaningBn,
      if (explanationEn != null) 'explanation_en': explanationEn,
      if (explanationBn != null) 'explanation_bn': explanationBn,
    });
  }

  AllahNamesCompanion copyWith({
    Value<int>? id,
    Value<String>? arabic,
    Value<String>? transliteration,
    Value<String>? meaningEn,
    Value<String?>? meaningBn,
    Value<String>? explanationEn,
    Value<String?>? explanationBn,
  }) {
    return AllahNamesCompanion(
      id: id ?? this.id,
      arabic: arabic ?? this.arabic,
      transliteration: transliteration ?? this.transliteration,
      meaningEn: meaningEn ?? this.meaningEn,
      meaningBn: meaningBn ?? this.meaningBn,
      explanationEn: explanationEn ?? this.explanationEn,
      explanationBn: explanationBn ?? this.explanationBn,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (arabic.present) {
      map['arabic'] = Variable<String>(arabic.value);
    }
    if (transliteration.present) {
      map['transliteration'] = Variable<String>(transliteration.value);
    }
    if (meaningEn.present) {
      map['meaning_en'] = Variable<String>(meaningEn.value);
    }
    if (meaningBn.present) {
      map['meaning_bn'] = Variable<String>(meaningBn.value);
    }
    if (explanationEn.present) {
      map['explanation_en'] = Variable<String>(explanationEn.value);
    }
    if (explanationBn.present) {
      map['explanation_bn'] = Variable<String>(explanationBn.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AllahNamesCompanion(')
          ..write('id: $id, ')
          ..write('arabic: $arabic, ')
          ..write('transliteration: $transliteration, ')
          ..write('meaningEn: $meaningEn, ')
          ..write('meaningBn: $meaningBn, ')
          ..write('explanationEn: $explanationEn, ')
          ..write('explanationBn: $explanationBn')
          ..write(')'))
        .toString();
  }
}

abstract class _$AllahNamesDatabase extends GeneratedDatabase {
  _$AllahNamesDatabase(QueryExecutor e) : super(e);
  $AllahNamesDatabaseManager get managers => $AllahNamesDatabaseManager(this);
  late final $AllahNamesTable allahNames = $AllahNamesTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [allahNames];
}

typedef $$AllahNamesTableCreateCompanionBuilder =
    AllahNamesCompanion Function({
      Value<int> id,
      required String arabic,
      required String transliteration,
      required String meaningEn,
      Value<String?> meaningBn,
      required String explanationEn,
      Value<String?> explanationBn,
    });
typedef $$AllahNamesTableUpdateCompanionBuilder =
    AllahNamesCompanion Function({
      Value<int> id,
      Value<String> arabic,
      Value<String> transliteration,
      Value<String> meaningEn,
      Value<String?> meaningBn,
      Value<String> explanationEn,
      Value<String?> explanationBn,
    });

class $$AllahNamesTableFilterComposer
    extends Composer<_$AllahNamesDatabase, $AllahNamesTable> {
  $$AllahNamesTableFilterComposer({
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

  ColumnFilters<String> get arabic => $composableBuilder(
    column: $table.arabic,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get transliteration => $composableBuilder(
    column: $table.transliteration,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get meaningEn => $composableBuilder(
    column: $table.meaningEn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get meaningBn => $composableBuilder(
    column: $table.meaningBn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get explanationEn => $composableBuilder(
    column: $table.explanationEn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get explanationBn => $composableBuilder(
    column: $table.explanationBn,
    builder: (column) => ColumnFilters(column),
  );
}

class $$AllahNamesTableOrderingComposer
    extends Composer<_$AllahNamesDatabase, $AllahNamesTable> {
  $$AllahNamesTableOrderingComposer({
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

  ColumnOrderings<String> get arabic => $composableBuilder(
    column: $table.arabic,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get transliteration => $composableBuilder(
    column: $table.transliteration,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get meaningEn => $composableBuilder(
    column: $table.meaningEn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get meaningBn => $composableBuilder(
    column: $table.meaningBn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get explanationEn => $composableBuilder(
    column: $table.explanationEn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get explanationBn => $composableBuilder(
    column: $table.explanationBn,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AllahNamesTableAnnotationComposer
    extends Composer<_$AllahNamesDatabase, $AllahNamesTable> {
  $$AllahNamesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get arabic =>
      $composableBuilder(column: $table.arabic, builder: (column) => column);

  GeneratedColumn<String> get transliteration => $composableBuilder(
    column: $table.transliteration,
    builder: (column) => column,
  );

  GeneratedColumn<String> get meaningEn =>
      $composableBuilder(column: $table.meaningEn, builder: (column) => column);

  GeneratedColumn<String> get meaningBn =>
      $composableBuilder(column: $table.meaningBn, builder: (column) => column);

  GeneratedColumn<String> get explanationEn => $composableBuilder(
    column: $table.explanationEn,
    builder: (column) => column,
  );

  GeneratedColumn<String> get explanationBn => $composableBuilder(
    column: $table.explanationBn,
    builder: (column) => column,
  );
}

class $$AllahNamesTableTableManager
    extends
        RootTableManager<
          _$AllahNamesDatabase,
          $AllahNamesTable,
          AllahNameData,
          $$AllahNamesTableFilterComposer,
          $$AllahNamesTableOrderingComposer,
          $$AllahNamesTableAnnotationComposer,
          $$AllahNamesTableCreateCompanionBuilder,
          $$AllahNamesTableUpdateCompanionBuilder,
          (
            AllahNameData,
            BaseReferences<
              _$AllahNamesDatabase,
              $AllahNamesTable,
              AllahNameData
            >,
          ),
          AllahNameData,
          PrefetchHooks Function()
        > {
  $$AllahNamesTableTableManager(_$AllahNamesDatabase db, $AllahNamesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AllahNamesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AllahNamesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AllahNamesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> arabic = const Value.absent(),
                Value<String> transliteration = const Value.absent(),
                Value<String> meaningEn = const Value.absent(),
                Value<String?> meaningBn = const Value.absent(),
                Value<String> explanationEn = const Value.absent(),
                Value<String?> explanationBn = const Value.absent(),
              }) => AllahNamesCompanion(
                id: id,
                arabic: arabic,
                transliteration: transliteration,
                meaningEn: meaningEn,
                meaningBn: meaningBn,
                explanationEn: explanationEn,
                explanationBn: explanationBn,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String arabic,
                required String transliteration,
                required String meaningEn,
                Value<String?> meaningBn = const Value.absent(),
                required String explanationEn,
                Value<String?> explanationBn = const Value.absent(),
              }) => AllahNamesCompanion.insert(
                id: id,
                arabic: arabic,
                transliteration: transliteration,
                meaningEn: meaningEn,
                meaningBn: meaningBn,
                explanationEn: explanationEn,
                explanationBn: explanationBn,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AllahNamesTableProcessedTableManager =
    ProcessedTableManager<
      _$AllahNamesDatabase,
      $AllahNamesTable,
      AllahNameData,
      $$AllahNamesTableFilterComposer,
      $$AllahNamesTableOrderingComposer,
      $$AllahNamesTableAnnotationComposer,
      $$AllahNamesTableCreateCompanionBuilder,
      $$AllahNamesTableUpdateCompanionBuilder,
      (
        AllahNameData,
        BaseReferences<_$AllahNamesDatabase, $AllahNamesTable, AllahNameData>,
      ),
      AllahNameData,
      PrefetchHooks Function()
    >;

class $AllahNamesDatabaseManager {
  final _$AllahNamesDatabase _db;
  $AllahNamesDatabaseManager(this._db);
  $$AllahNamesTableTableManager get allahNames =>
      $$AllahNamesTableTableManager(_db, _db.allahNames);
}
