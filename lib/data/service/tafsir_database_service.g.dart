// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'tafsir_database_service.dart';

// ignore_for_file: type=lint
class $TafsirEntriesTable extends TafsirEntries
    with TableInfo<$TafsirEntriesTable, TafsirEntry> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TafsirEntriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _suraIdMeta = const VerificationMeta('suraId');
  @override
  late final GeneratedColumn<int> suraId = GeneratedColumn<int>(
    'sura_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _ayahIdMeta = const VerificationMeta('ayahId');
  @override
  late final GeneratedColumn<int> ayahId = GeneratedColumn<int>(
    'ayah_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _tafsirTextMeta = const VerificationMeta(
    'tafsirText',
  );
  @override
  late final GeneratedColumn<String> tafsirText = GeneratedColumn<String>(
    'tafsir_text',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [id, suraId, ayahId, tafsirText];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'verses';
  @override
  VerificationContext validateIntegrity(
    Insertable<TafsirEntry> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('sura_id')) {
      context.handle(
        _suraIdMeta,
        suraId.isAcceptableOrUnknown(data['sura_id']!, _suraIdMeta),
      );
    }
    if (data.containsKey('ayah_id')) {
      context.handle(
        _ayahIdMeta,
        ayahId.isAcceptableOrUnknown(data['ayah_id']!, _ayahIdMeta),
      );
    }
    if (data.containsKey('tafsir_text')) {
      context.handle(
        _tafsirTextMeta,
        tafsirText.isAcceptableOrUnknown(data['tafsir_text']!, _tafsirTextMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => const {};
  @override
  TafsirEntry map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TafsirEntry(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      ),
      suraId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sura_id'],
      ),
      ayahId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}ayah_id'],
      ),
      tafsirText: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tafsir_text'],
      ),
    );
  }

  @override
  $TafsirEntriesTable createAlias(String alias) {
    return $TafsirEntriesTable(attachedDatabase, alias);
  }
}

class TafsirEntry extends DataClass implements Insertable<TafsirEntry> {
  final int? id;
  final int? suraId;
  final int? ayahId;
  final String? tafsirText;
  const TafsirEntry({this.id, this.suraId, this.ayahId, this.tafsirText});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (!nullToAbsent || id != null) {
      map['id'] = Variable<int>(id);
    }
    if (!nullToAbsent || suraId != null) {
      map['sura_id'] = Variable<int>(suraId);
    }
    if (!nullToAbsent || ayahId != null) {
      map['ayah_id'] = Variable<int>(ayahId);
    }
    if (!nullToAbsent || tafsirText != null) {
      map['tafsir_text'] = Variable<String>(tafsirText);
    }
    return map;
  }

  TafsirEntriesCompanion toCompanion(bool nullToAbsent) {
    return TafsirEntriesCompanion(
      id: id == null && nullToAbsent ? const Value.absent() : Value(id),
      suraId: suraId == null && nullToAbsent
          ? const Value.absent()
          : Value(suraId),
      ayahId: ayahId == null && nullToAbsent
          ? const Value.absent()
          : Value(ayahId),
      tafsirText: tafsirText == null && nullToAbsent
          ? const Value.absent()
          : Value(tafsirText),
    );
  }

  factory TafsirEntry.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TafsirEntry(
      id: serializer.fromJson<int?>(json['id']),
      suraId: serializer.fromJson<int?>(json['suraId']),
      ayahId: serializer.fromJson<int?>(json['ayahId']),
      tafsirText: serializer.fromJson<String?>(json['tafsirText']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int?>(id),
      'suraId': serializer.toJson<int?>(suraId),
      'ayahId': serializer.toJson<int?>(ayahId),
      'tafsirText': serializer.toJson<String?>(tafsirText),
    };
  }

  TafsirEntry copyWith({
    Value<int?> id = const Value.absent(),
    Value<int?> suraId = const Value.absent(),
    Value<int?> ayahId = const Value.absent(),
    Value<String?> tafsirText = const Value.absent(),
  }) => TafsirEntry(
    id: id.present ? id.value : this.id,
    suraId: suraId.present ? suraId.value : this.suraId,
    ayahId: ayahId.present ? ayahId.value : this.ayahId,
    tafsirText: tafsirText.present ? tafsirText.value : this.tafsirText,
  );
  TafsirEntry copyWithCompanion(TafsirEntriesCompanion data) {
    return TafsirEntry(
      id: data.id.present ? data.id.value : this.id,
      suraId: data.suraId.present ? data.suraId.value : this.suraId,
      ayahId: data.ayahId.present ? data.ayahId.value : this.ayahId,
      tafsirText: data.tafsirText.present
          ? data.tafsirText.value
          : this.tafsirText,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TafsirEntry(')
          ..write('id: $id, ')
          ..write('suraId: $suraId, ')
          ..write('ayahId: $ayahId, ')
          ..write('tafsirText: $tafsirText')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, suraId, ayahId, tafsirText);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TafsirEntry &&
          other.id == this.id &&
          other.suraId == this.suraId &&
          other.ayahId == this.ayahId &&
          other.tafsirText == this.tafsirText);
}

class TafsirEntriesCompanion extends UpdateCompanion<TafsirEntry> {
  final Value<int?> id;
  final Value<int?> suraId;
  final Value<int?> ayahId;
  final Value<String?> tafsirText;
  final Value<int> rowid;
  const TafsirEntriesCompanion({
    this.id = const Value.absent(),
    this.suraId = const Value.absent(),
    this.ayahId = const Value.absent(),
    this.tafsirText = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  TafsirEntriesCompanion.insert({
    this.id = const Value.absent(),
    this.suraId = const Value.absent(),
    this.ayahId = const Value.absent(),
    this.tafsirText = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  static Insertable<TafsirEntry> custom({
    Expression<int>? id,
    Expression<int>? suraId,
    Expression<int>? ayahId,
    Expression<String>? tafsirText,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (suraId != null) 'sura_id': suraId,
      if (ayahId != null) 'ayah_id': ayahId,
      if (tafsirText != null) 'tafsir_text': tafsirText,
      if (rowid != null) 'rowid': rowid,
    });
  }

  TafsirEntriesCompanion copyWith({
    Value<int?>? id,
    Value<int?>? suraId,
    Value<int?>? ayahId,
    Value<String?>? tafsirText,
    Value<int>? rowid,
  }) {
    return TafsirEntriesCompanion(
      id: id ?? this.id,
      suraId: suraId ?? this.suraId,
      ayahId: ayahId ?? this.ayahId,
      tafsirText: tafsirText ?? this.tafsirText,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (suraId.present) {
      map['sura_id'] = Variable<int>(suraId.value);
    }
    if (ayahId.present) {
      map['ayah_id'] = Variable<int>(ayahId.value);
    }
    if (tafsirText.present) {
      map['tafsir_text'] = Variable<String>(tafsirText.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TafsirEntriesCompanion(')
          ..write('id: $id, ')
          ..write('suraId: $suraId, ')
          ..write('ayahId: $ayahId, ')
          ..write('tafsirText: $tafsirText, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$TafsirDatabase extends GeneratedDatabase {
  _$TafsirDatabase(QueryExecutor e) : super(e);
  $TafsirDatabaseManager get managers => $TafsirDatabaseManager(this);
  late final $TafsirEntriesTable tafsirEntries = $TafsirEntriesTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [tafsirEntries];
}

typedef $$TafsirEntriesTableCreateCompanionBuilder =
    TafsirEntriesCompanion Function({
      Value<int?> id,
      Value<int?> suraId,
      Value<int?> ayahId,
      Value<String?> tafsirText,
      Value<int> rowid,
    });
typedef $$TafsirEntriesTableUpdateCompanionBuilder =
    TafsirEntriesCompanion Function({
      Value<int?> id,
      Value<int?> suraId,
      Value<int?> ayahId,
      Value<String?> tafsirText,
      Value<int> rowid,
    });

class $$TafsirEntriesTableFilterComposer
    extends Composer<_$TafsirDatabase, $TafsirEntriesTable> {
  $$TafsirEntriesTableFilterComposer({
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

  ColumnFilters<int> get suraId => $composableBuilder(
    column: $table.suraId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get ayahId => $composableBuilder(
    column: $table.ayahId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tafsirText => $composableBuilder(
    column: $table.tafsirText,
    builder: (column) => ColumnFilters(column),
  );
}

class $$TafsirEntriesTableOrderingComposer
    extends Composer<_$TafsirDatabase, $TafsirEntriesTable> {
  $$TafsirEntriesTableOrderingComposer({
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

  ColumnOrderings<int> get suraId => $composableBuilder(
    column: $table.suraId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get ayahId => $composableBuilder(
    column: $table.ayahId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tafsirText => $composableBuilder(
    column: $table.tafsirText,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$TafsirEntriesTableAnnotationComposer
    extends Composer<_$TafsirDatabase, $TafsirEntriesTable> {
  $$TafsirEntriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get suraId =>
      $composableBuilder(column: $table.suraId, builder: (column) => column);

  GeneratedColumn<int> get ayahId =>
      $composableBuilder(column: $table.ayahId, builder: (column) => column);

  GeneratedColumn<String> get tafsirText => $composableBuilder(
    column: $table.tafsirText,
    builder: (column) => column,
  );
}

class $$TafsirEntriesTableTableManager
    extends
        RootTableManager<
          _$TafsirDatabase,
          $TafsirEntriesTable,
          TafsirEntry,
          $$TafsirEntriesTableFilterComposer,
          $$TafsirEntriesTableOrderingComposer,
          $$TafsirEntriesTableAnnotationComposer,
          $$TafsirEntriesTableCreateCompanionBuilder,
          $$TafsirEntriesTableUpdateCompanionBuilder,
          (
            TafsirEntry,
            BaseReferences<_$TafsirDatabase, $TafsirEntriesTable, TafsirEntry>,
          ),
          TafsirEntry,
          PrefetchHooks Function()
        > {
  $$TafsirEntriesTableTableManager(
    _$TafsirDatabase db,
    $TafsirEntriesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TafsirEntriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TafsirEntriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TafsirEntriesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int?> id = const Value.absent(),
                Value<int?> suraId = const Value.absent(),
                Value<int?> ayahId = const Value.absent(),
                Value<String?> tafsirText = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TafsirEntriesCompanion(
                id: id,
                suraId: suraId,
                ayahId: ayahId,
                tafsirText: tafsirText,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                Value<int?> id = const Value.absent(),
                Value<int?> suraId = const Value.absent(),
                Value<int?> ayahId = const Value.absent(),
                Value<String?> tafsirText = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TafsirEntriesCompanion.insert(
                id: id,
                suraId: suraId,
                ayahId: ayahId,
                tafsirText: tafsirText,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$TafsirEntriesTableProcessedTableManager =
    ProcessedTableManager<
      _$TafsirDatabase,
      $TafsirEntriesTable,
      TafsirEntry,
      $$TafsirEntriesTableFilterComposer,
      $$TafsirEntriesTableOrderingComposer,
      $$TafsirEntriesTableAnnotationComposer,
      $$TafsirEntriesTableCreateCompanionBuilder,
      $$TafsirEntriesTableUpdateCompanionBuilder,
      (
        TafsirEntry,
        BaseReferences<_$TafsirDatabase, $TafsirEntriesTable, TafsirEntry>,
      ),
      TafsirEntry,
      PrefetchHooks Function()
    >;

class $TafsirDatabaseManager {
  final _$TafsirDatabase _db;
  $TafsirDatabaseManager(this._db);
  $$TafsirEntriesTableTableManager get tafsirEntries =>
      $$TafsirEntriesTableTableManager(_db, _db.tafsirEntries);
}
