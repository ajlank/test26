// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'translation_database_service.dart';

// ignore_for_file: type=lint
class $VersesTable extends Verses with TableInfo<$VersesTable, Verse> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $VersesTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _verseTextMeta = const VerificationMeta(
    'verseText',
  );
  @override
  late final GeneratedColumn<String> verseText = GeneratedColumn<String>(
    'text',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [id, suraId, ayahId, verseText];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'verses';
  @override
  VerificationContext validateIntegrity(
    Insertable<Verse> instance, {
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
    if (data.containsKey('text')) {
      context.handle(
        _verseTextMeta,
        verseText.isAcceptableOrUnknown(data['text']!, _verseTextMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => const {};
  @override
  Verse map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Verse(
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
      verseText: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}text'],
      ),
    );
  }

  @override
  $VersesTable createAlias(String alias) {
    return $VersesTable(attachedDatabase, alias);
  }
}

class Verse extends DataClass implements Insertable<Verse> {
  final int? id;
  final int? suraId;
  final int? ayahId;
  final String? verseText;
  const Verse({this.id, this.suraId, this.ayahId, this.verseText});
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
    if (!nullToAbsent || verseText != null) {
      map['text'] = Variable<String>(verseText);
    }
    return map;
  }

  VersesCompanion toCompanion(bool nullToAbsent) {
    return VersesCompanion(
      id: id == null && nullToAbsent ? const Value.absent() : Value(id),
      suraId: suraId == null && nullToAbsent
          ? const Value.absent()
          : Value(suraId),
      ayahId: ayahId == null && nullToAbsent
          ? const Value.absent()
          : Value(ayahId),
      verseText: verseText == null && nullToAbsent
          ? const Value.absent()
          : Value(verseText),
    );
  }

  factory Verse.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Verse(
      id: serializer.fromJson<int?>(json['id']),
      suraId: serializer.fromJson<int?>(json['suraId']),
      ayahId: serializer.fromJson<int?>(json['ayahId']),
      verseText: serializer.fromJson<String?>(json['verseText']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int?>(id),
      'suraId': serializer.toJson<int?>(suraId),
      'ayahId': serializer.toJson<int?>(ayahId),
      'verseText': serializer.toJson<String?>(verseText),
    };
  }

  Verse copyWith({
    Value<int?> id = const Value.absent(),
    Value<int?> suraId = const Value.absent(),
    Value<int?> ayahId = const Value.absent(),
    Value<String?> verseText = const Value.absent(),
  }) => Verse(
    id: id.present ? id.value : this.id,
    suraId: suraId.present ? suraId.value : this.suraId,
    ayahId: ayahId.present ? ayahId.value : this.ayahId,
    verseText: verseText.present ? verseText.value : this.verseText,
  );
  Verse copyWithCompanion(VersesCompanion data) {
    return Verse(
      id: data.id.present ? data.id.value : this.id,
      suraId: data.suraId.present ? data.suraId.value : this.suraId,
      ayahId: data.ayahId.present ? data.ayahId.value : this.ayahId,
      verseText: data.verseText.present ? data.verseText.value : this.verseText,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Verse(')
          ..write('id: $id, ')
          ..write('suraId: $suraId, ')
          ..write('ayahId: $ayahId, ')
          ..write('verseText: $verseText')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, suraId, ayahId, verseText);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Verse &&
          other.id == this.id &&
          other.suraId == this.suraId &&
          other.ayahId == this.ayahId &&
          other.verseText == this.verseText);
}

class VersesCompanion extends UpdateCompanion<Verse> {
  final Value<int?> id;
  final Value<int?> suraId;
  final Value<int?> ayahId;
  final Value<String?> verseText;
  final Value<int> rowid;
  const VersesCompanion({
    this.id = const Value.absent(),
    this.suraId = const Value.absent(),
    this.ayahId = const Value.absent(),
    this.verseText = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  VersesCompanion.insert({
    this.id = const Value.absent(),
    this.suraId = const Value.absent(),
    this.ayahId = const Value.absent(),
    this.verseText = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  static Insertable<Verse> custom({
    Expression<int>? id,
    Expression<int>? suraId,
    Expression<int>? ayahId,
    Expression<String>? verseText,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (suraId != null) 'sura_id': suraId,
      if (ayahId != null) 'ayah_id': ayahId,
      if (verseText != null) 'text': verseText,
      if (rowid != null) 'rowid': rowid,
    });
  }

  VersesCompanion copyWith({
    Value<int?>? id,
    Value<int?>? suraId,
    Value<int?>? ayahId,
    Value<String?>? verseText,
    Value<int>? rowid,
  }) {
    return VersesCompanion(
      id: id ?? this.id,
      suraId: suraId ?? this.suraId,
      ayahId: ayahId ?? this.ayahId,
      verseText: verseText ?? this.verseText,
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
    if (verseText.present) {
      map['text'] = Variable<String>(verseText.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('VersesCompanion(')
          ..write('id: $id, ')
          ..write('suraId: $suraId, ')
          ..write('ayahId: $ayahId, ')
          ..write('verseText: $verseText, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$TranslationDatabase extends GeneratedDatabase {
  _$TranslationDatabase(QueryExecutor e) : super(e);
  $TranslationDatabaseManager get managers => $TranslationDatabaseManager(this);
  late final $VersesTable verses = $VersesTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [verses];
}

typedef $$VersesTableCreateCompanionBuilder =
    VersesCompanion Function({
      Value<int?> id,
      Value<int?> suraId,
      Value<int?> ayahId,
      Value<String?> verseText,
      Value<int> rowid,
    });
typedef $$VersesTableUpdateCompanionBuilder =
    VersesCompanion Function({
      Value<int?> id,
      Value<int?> suraId,
      Value<int?> ayahId,
      Value<String?> verseText,
      Value<int> rowid,
    });

class $$VersesTableFilterComposer
    extends Composer<_$TranslationDatabase, $VersesTable> {
  $$VersesTableFilterComposer({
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

  ColumnFilters<String> get verseText => $composableBuilder(
    column: $table.verseText,
    builder: (column) => ColumnFilters(column),
  );
}

class $$VersesTableOrderingComposer
    extends Composer<_$TranslationDatabase, $VersesTable> {
  $$VersesTableOrderingComposer({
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

  ColumnOrderings<String> get verseText => $composableBuilder(
    column: $table.verseText,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$VersesTableAnnotationComposer
    extends Composer<_$TranslationDatabase, $VersesTable> {
  $$VersesTableAnnotationComposer({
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

  GeneratedColumn<String> get verseText =>
      $composableBuilder(column: $table.verseText, builder: (column) => column);
}

class $$VersesTableTableManager
    extends
        RootTableManager<
          _$TranslationDatabase,
          $VersesTable,
          Verse,
          $$VersesTableFilterComposer,
          $$VersesTableOrderingComposer,
          $$VersesTableAnnotationComposer,
          $$VersesTableCreateCompanionBuilder,
          $$VersesTableUpdateCompanionBuilder,
          (Verse, BaseReferences<_$TranslationDatabase, $VersesTable, Verse>),
          Verse,
          PrefetchHooks Function()
        > {
  $$VersesTableTableManager(_$TranslationDatabase db, $VersesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$VersesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$VersesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$VersesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int?> id = const Value.absent(),
                Value<int?> suraId = const Value.absent(),
                Value<int?> ayahId = const Value.absent(),
                Value<String?> verseText = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => VersesCompanion(
                id: id,
                suraId: suraId,
                ayahId: ayahId,
                verseText: verseText,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                Value<int?> id = const Value.absent(),
                Value<int?> suraId = const Value.absent(),
                Value<int?> ayahId = const Value.absent(),
                Value<String?> verseText = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => VersesCompanion.insert(
                id: id,
                suraId: suraId,
                ayahId: ayahId,
                verseText: verseText,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$VersesTableProcessedTableManager =
    ProcessedTableManager<
      _$TranslationDatabase,
      $VersesTable,
      Verse,
      $$VersesTableFilterComposer,
      $$VersesTableOrderingComposer,
      $$VersesTableAnnotationComposer,
      $$VersesTableCreateCompanionBuilder,
      $$VersesTableUpdateCompanionBuilder,
      (Verse, BaseReferences<_$TranslationDatabase, $VersesTable, Verse>),
      Verse,
      PrefetchHooks Function()
    >;

class $TranslationDatabaseManager {
  final _$TranslationDatabase _db;
  $TranslationDatabaseManager(this._db);
  $$VersesTableTableManager get verses =>
      $$VersesTableTableManager(_db, _db.verses);
}
