// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'hadith_book_database.dart';

// ignore_for_file: type=lint
class $ChapterTable extends Chapter with TableInfo<$ChapterTable, ChapterData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ChapterTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _chapterIdMeta = const VerificationMeta(
    'chapterId',
  );
  @override
  late final GeneratedColumn<int> chapterId = GeneratedColumn<int>(
    'chapter_id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _hadisRangeMeta = const VerificationMeta(
    'hadisRange',
  );
  @override
  late final GeneratedColumn<String> hadisRange = GeneratedColumn<String>(
    'hadis_range',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [chapterId, title, hadisRange];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'chapter';
  @override
  VerificationContext validateIntegrity(
    Insertable<ChapterData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('chapter_id')) {
      context.handle(
        _chapterIdMeta,
        chapterId.isAcceptableOrUnknown(data['chapter_id']!, _chapterIdMeta),
      );
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    }
    if (data.containsKey('hadis_range')) {
      context.handle(
        _hadisRangeMeta,
        hadisRange.isAcceptableOrUnknown(data['hadis_range']!, _hadisRangeMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {chapterId};
  @override
  ChapterData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ChapterData(
      chapterId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}chapter_id'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      ),
      hadisRange: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}hadis_range'],
      ),
    );
  }

  @override
  $ChapterTable createAlias(String alias) {
    return $ChapterTable(attachedDatabase, alias);
  }
}

class ChapterData extends DataClass implements Insertable<ChapterData> {
  final int chapterId;
  final String? title;
  final String? hadisRange;
  const ChapterData({required this.chapterId, this.title, this.hadisRange});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['chapter_id'] = Variable<int>(chapterId);
    if (!nullToAbsent || title != null) {
      map['title'] = Variable<String>(title);
    }
    if (!nullToAbsent || hadisRange != null) {
      map['hadis_range'] = Variable<String>(hadisRange);
    }
    return map;
  }

  ChapterCompanion toCompanion(bool nullToAbsent) {
    return ChapterCompanion(
      chapterId: Value(chapterId),
      title: title == null && nullToAbsent
          ? const Value.absent()
          : Value(title),
      hadisRange: hadisRange == null && nullToAbsent
          ? const Value.absent()
          : Value(hadisRange),
    );
  }

  factory ChapterData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ChapterData(
      chapterId: serializer.fromJson<int>(json['chapterId']),
      title: serializer.fromJson<String?>(json['title']),
      hadisRange: serializer.fromJson<String?>(json['hadisRange']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'chapterId': serializer.toJson<int>(chapterId),
      'title': serializer.toJson<String?>(title),
      'hadisRange': serializer.toJson<String?>(hadisRange),
    };
  }

  ChapterData copyWith({
    int? chapterId,
    Value<String?> title = const Value.absent(),
    Value<String?> hadisRange = const Value.absent(),
  }) => ChapterData(
    chapterId: chapterId ?? this.chapterId,
    title: title.present ? title.value : this.title,
    hadisRange: hadisRange.present ? hadisRange.value : this.hadisRange,
  );
  ChapterData copyWithCompanion(ChapterCompanion data) {
    return ChapterData(
      chapterId: data.chapterId.present ? data.chapterId.value : this.chapterId,
      title: data.title.present ? data.title.value : this.title,
      hadisRange: data.hadisRange.present
          ? data.hadisRange.value
          : this.hadisRange,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ChapterData(')
          ..write('chapterId: $chapterId, ')
          ..write('title: $title, ')
          ..write('hadisRange: $hadisRange')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(chapterId, title, hadisRange);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ChapterData &&
          other.chapterId == this.chapterId &&
          other.title == this.title &&
          other.hadisRange == this.hadisRange);
}

class ChapterCompanion extends UpdateCompanion<ChapterData> {
  final Value<int> chapterId;
  final Value<String?> title;
  final Value<String?> hadisRange;
  const ChapterCompanion({
    this.chapterId = const Value.absent(),
    this.title = const Value.absent(),
    this.hadisRange = const Value.absent(),
  });
  ChapterCompanion.insert({
    this.chapterId = const Value.absent(),
    this.title = const Value.absent(),
    this.hadisRange = const Value.absent(),
  });
  static Insertable<ChapterData> custom({
    Expression<int>? chapterId,
    Expression<String>? title,
    Expression<String>? hadisRange,
  }) {
    return RawValuesInsertable({
      if (chapterId != null) 'chapter_id': chapterId,
      if (title != null) 'title': title,
      if (hadisRange != null) 'hadis_range': hadisRange,
    });
  }

  ChapterCompanion copyWith({
    Value<int>? chapterId,
    Value<String?>? title,
    Value<String?>? hadisRange,
  }) {
    return ChapterCompanion(
      chapterId: chapterId ?? this.chapterId,
      title: title ?? this.title,
      hadisRange: hadisRange ?? this.hadisRange,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (chapterId.present) {
      map['chapter_id'] = Variable<int>(chapterId.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (hadisRange.present) {
      map['hadis_range'] = Variable<String>(hadisRange.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ChapterCompanion(')
          ..write('chapterId: $chapterId, ')
          ..write('title: $title, ')
          ..write('hadisRange: $hadisRange')
          ..write(')'))
        .toString();
  }
}

class $SectionTable extends Section with TableInfo<$SectionTable, SectionData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SectionTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _sectionIdMeta = const VerificationMeta(
    'sectionId',
  );
  @override
  late final GeneratedColumn<int> sectionId = GeneratedColumn<int>(
    'section_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _prefaceMeta = const VerificationMeta(
    'preface',
  );
  @override
  late final GeneratedColumn<String> preface = GeneratedColumn<String>(
    'preface',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _numberMeta = const VerificationMeta('number');
  @override
  late final GeneratedColumn<String> number = GeneratedColumn<String>(
    'number',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    chapterId,
    sectionId,
    title,
    preface,
    number,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'section';
  @override
  VerificationContext validateIntegrity(
    Insertable<SectionData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('chapter_id')) {
      context.handle(
        _chapterIdMeta,
        chapterId.isAcceptableOrUnknown(data['chapter_id']!, _chapterIdMeta),
      );
    } else if (isInserting) {
      context.missing(_chapterIdMeta);
    }
    if (data.containsKey('section_id')) {
      context.handle(
        _sectionIdMeta,
        sectionId.isAcceptableOrUnknown(data['section_id']!, _sectionIdMeta),
      );
    } else if (isInserting) {
      context.missing(_sectionIdMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    }
    if (data.containsKey('preface')) {
      context.handle(
        _prefaceMeta,
        preface.isAcceptableOrUnknown(data['preface']!, _prefaceMeta),
      );
    }
    if (data.containsKey('number')) {
      context.handle(
        _numberMeta,
        number.isAcceptableOrUnknown(data['number']!, _numberMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {chapterId, sectionId};
  @override
  SectionData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SectionData(
      chapterId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}chapter_id'],
      )!,
      sectionId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}section_id'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      ),
      preface: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}preface'],
      ),
      number: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}number'],
      ),
    );
  }

  @override
  $SectionTable createAlias(String alias) {
    return $SectionTable(attachedDatabase, alias);
  }
}

class SectionData extends DataClass implements Insertable<SectionData> {
  final int chapterId;
  final int sectionId;
  final String? title;
  final String? preface;
  final String? number;
  const SectionData({
    required this.chapterId,
    required this.sectionId,
    this.title,
    this.preface,
    this.number,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['chapter_id'] = Variable<int>(chapterId);
    map['section_id'] = Variable<int>(sectionId);
    if (!nullToAbsent || title != null) {
      map['title'] = Variable<String>(title);
    }
    if (!nullToAbsent || preface != null) {
      map['preface'] = Variable<String>(preface);
    }
    if (!nullToAbsent || number != null) {
      map['number'] = Variable<String>(number);
    }
    return map;
  }

  SectionCompanion toCompanion(bool nullToAbsent) {
    return SectionCompanion(
      chapterId: Value(chapterId),
      sectionId: Value(sectionId),
      title: title == null && nullToAbsent
          ? const Value.absent()
          : Value(title),
      preface: preface == null && nullToAbsent
          ? const Value.absent()
          : Value(preface),
      number: number == null && nullToAbsent
          ? const Value.absent()
          : Value(number),
    );
  }

  factory SectionData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SectionData(
      chapterId: serializer.fromJson<int>(json['chapterId']),
      sectionId: serializer.fromJson<int>(json['sectionId']),
      title: serializer.fromJson<String?>(json['title']),
      preface: serializer.fromJson<String?>(json['preface']),
      number: serializer.fromJson<String?>(json['number']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'chapterId': serializer.toJson<int>(chapterId),
      'sectionId': serializer.toJson<int>(sectionId),
      'title': serializer.toJson<String?>(title),
      'preface': serializer.toJson<String?>(preface),
      'number': serializer.toJson<String?>(number),
    };
  }

  SectionData copyWith({
    int? chapterId,
    int? sectionId,
    Value<String?> title = const Value.absent(),
    Value<String?> preface = const Value.absent(),
    Value<String?> number = const Value.absent(),
  }) => SectionData(
    chapterId: chapterId ?? this.chapterId,
    sectionId: sectionId ?? this.sectionId,
    title: title.present ? title.value : this.title,
    preface: preface.present ? preface.value : this.preface,
    number: number.present ? number.value : this.number,
  );
  SectionData copyWithCompanion(SectionCompanion data) {
    return SectionData(
      chapterId: data.chapterId.present ? data.chapterId.value : this.chapterId,
      sectionId: data.sectionId.present ? data.sectionId.value : this.sectionId,
      title: data.title.present ? data.title.value : this.title,
      preface: data.preface.present ? data.preface.value : this.preface,
      number: data.number.present ? data.number.value : this.number,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SectionData(')
          ..write('chapterId: $chapterId, ')
          ..write('sectionId: $sectionId, ')
          ..write('title: $title, ')
          ..write('preface: $preface, ')
          ..write('number: $number')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(chapterId, sectionId, title, preface, number);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SectionData &&
          other.chapterId == this.chapterId &&
          other.sectionId == this.sectionId &&
          other.title == this.title &&
          other.preface == this.preface &&
          other.number == this.number);
}

class SectionCompanion extends UpdateCompanion<SectionData> {
  final Value<int> chapterId;
  final Value<int> sectionId;
  final Value<String?> title;
  final Value<String?> preface;
  final Value<String?> number;
  final Value<int> rowid;
  const SectionCompanion({
    this.chapterId = const Value.absent(),
    this.sectionId = const Value.absent(),
    this.title = const Value.absent(),
    this.preface = const Value.absent(),
    this.number = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SectionCompanion.insert({
    required int chapterId,
    required int sectionId,
    this.title = const Value.absent(),
    this.preface = const Value.absent(),
    this.number = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : chapterId = Value(chapterId),
       sectionId = Value(sectionId);
  static Insertable<SectionData> custom({
    Expression<int>? chapterId,
    Expression<int>? sectionId,
    Expression<String>? title,
    Expression<String>? preface,
    Expression<String>? number,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (chapterId != null) 'chapter_id': chapterId,
      if (sectionId != null) 'section_id': sectionId,
      if (title != null) 'title': title,
      if (preface != null) 'preface': preface,
      if (number != null) 'number': number,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SectionCompanion copyWith({
    Value<int>? chapterId,
    Value<int>? sectionId,
    Value<String?>? title,
    Value<String?>? preface,
    Value<String?>? number,
    Value<int>? rowid,
  }) {
    return SectionCompanion(
      chapterId: chapterId ?? this.chapterId,
      sectionId: sectionId ?? this.sectionId,
      title: title ?? this.title,
      preface: preface ?? this.preface,
      number: number ?? this.number,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (chapterId.present) {
      map['chapter_id'] = Variable<int>(chapterId.value);
    }
    if (sectionId.present) {
      map['section_id'] = Variable<int>(sectionId.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (preface.present) {
      map['preface'] = Variable<String>(preface.value);
    }
    if (number.present) {
      map['number'] = Variable<String>(number.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SectionCompanion(')
          ..write('chapterId: $chapterId, ')
          ..write('sectionId: $sectionId, ')
          ..write('title: $title, ')
          ..write('preface: $preface, ')
          ..write('number: $number, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $HadithTable extends Hadith with TableInfo<$HadithTable, HadithData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $HadithTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _sectionIdMeta = const VerificationMeta(
    'sectionId',
  );
  @override
  late final GeneratedColumn<int> sectionId = GeneratedColumn<int>(
    'section_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _hadithIdMeta = const VerificationMeta(
    'hadithId',
  );
  @override
  late final GeneratedColumn<int> hadithId = GeneratedColumn<int>(
    'hadith_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _narratorMeta = const VerificationMeta(
    'narrator',
  );
  @override
  late final GeneratedColumn<String> narrator = GeneratedColumn<String>(
    'narrator',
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
  static const VerificationMeta _arMeta = const VerificationMeta('ar');
  @override
  late final GeneratedColumn<String> ar = GeneratedColumn<String>(
    'ar',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _arDiaclessMeta = const VerificationMeta(
    'arDiacless',
  );
  @override
  late final GeneratedColumn<String> arDiacless = GeneratedColumn<String>(
    'ar_diacless',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
    'note',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _gradeIdMeta = const VerificationMeta(
    'gradeId',
  );
  @override
  late final GeneratedColumn<int> gradeId = GeneratedColumn<int>(
    'grade_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    chapterId,
    sectionId,
    hadithId,
    narrator,
    content,
    ar,
    arDiacless,
    note,
    gradeId,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'hadith';
  @override
  VerificationContext validateIntegrity(
    Insertable<HadithData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('chapter_id')) {
      context.handle(
        _chapterIdMeta,
        chapterId.isAcceptableOrUnknown(data['chapter_id']!, _chapterIdMeta),
      );
    } else if (isInserting) {
      context.missing(_chapterIdMeta);
    }
    if (data.containsKey('section_id')) {
      context.handle(
        _sectionIdMeta,
        sectionId.isAcceptableOrUnknown(data['section_id']!, _sectionIdMeta),
      );
    }
    if (data.containsKey('hadith_id')) {
      context.handle(
        _hadithIdMeta,
        hadithId.isAcceptableOrUnknown(data['hadith_id']!, _hadithIdMeta),
      );
    }
    if (data.containsKey('narrator')) {
      context.handle(
        _narratorMeta,
        narrator.isAcceptableOrUnknown(data['narrator']!, _narratorMeta),
      );
    }
    if (data.containsKey('content')) {
      context.handle(
        _contentMeta,
        content.isAcceptableOrUnknown(data['content']!, _contentMeta),
      );
    }
    if (data.containsKey('ar')) {
      context.handle(_arMeta, ar.isAcceptableOrUnknown(data['ar']!, _arMeta));
    }
    if (data.containsKey('ar_diacless')) {
      context.handle(
        _arDiaclessMeta,
        arDiacless.isAcceptableOrUnknown(data['ar_diacless']!, _arDiaclessMeta),
      );
    }
    if (data.containsKey('note')) {
      context.handle(
        _noteMeta,
        note.isAcceptableOrUnknown(data['note']!, _noteMeta),
      );
    }
    if (data.containsKey('grade_id')) {
      context.handle(
        _gradeIdMeta,
        gradeId.isAcceptableOrUnknown(data['grade_id']!, _gradeIdMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => const {};
  @override
  HadithData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return HadithData(
      chapterId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}chapter_id'],
      )!,
      sectionId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}section_id'],
      ),
      hadithId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}hadith_id'],
      ),
      narrator: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}narrator'],
      ),
      content: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}content'],
      ),
      ar: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}ar'],
      ),
      arDiacless: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}ar_diacless'],
      ),
      note: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note'],
      ),
      gradeId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}grade_id'],
      ),
    );
  }

  @override
  $HadithTable createAlias(String alias) {
    return $HadithTable(attachedDatabase, alias);
  }
}

class HadithData extends DataClass implements Insertable<HadithData> {
  final int chapterId;
  final int? sectionId;
  final int? hadithId;
  final String? narrator;
  final String? content;
  final String? ar;
  final String? arDiacless;
  final String? note;
  final int? gradeId;
  const HadithData({
    required this.chapterId,
    this.sectionId,
    this.hadithId,
    this.narrator,
    this.content,
    this.ar,
    this.arDiacless,
    this.note,
    this.gradeId,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['chapter_id'] = Variable<int>(chapterId);
    if (!nullToAbsent || sectionId != null) {
      map['section_id'] = Variable<int>(sectionId);
    }
    if (!nullToAbsent || hadithId != null) {
      map['hadith_id'] = Variable<int>(hadithId);
    }
    if (!nullToAbsent || narrator != null) {
      map['narrator'] = Variable<String>(narrator);
    }
    if (!nullToAbsent || content != null) {
      map['content'] = Variable<String>(content);
    }
    if (!nullToAbsent || ar != null) {
      map['ar'] = Variable<String>(ar);
    }
    if (!nullToAbsent || arDiacless != null) {
      map['ar_diacless'] = Variable<String>(arDiacless);
    }
    if (!nullToAbsent || note != null) {
      map['note'] = Variable<String>(note);
    }
    if (!nullToAbsent || gradeId != null) {
      map['grade_id'] = Variable<int>(gradeId);
    }
    return map;
  }

  HadithCompanion toCompanion(bool nullToAbsent) {
    return HadithCompanion(
      chapterId: Value(chapterId),
      sectionId: sectionId == null && nullToAbsent
          ? const Value.absent()
          : Value(sectionId),
      hadithId: hadithId == null && nullToAbsent
          ? const Value.absent()
          : Value(hadithId),
      narrator: narrator == null && nullToAbsent
          ? const Value.absent()
          : Value(narrator),
      content: content == null && nullToAbsent
          ? const Value.absent()
          : Value(content),
      ar: ar == null && nullToAbsent ? const Value.absent() : Value(ar),
      arDiacless: arDiacless == null && nullToAbsent
          ? const Value.absent()
          : Value(arDiacless),
      note: note == null && nullToAbsent ? const Value.absent() : Value(note),
      gradeId: gradeId == null && nullToAbsent
          ? const Value.absent()
          : Value(gradeId),
    );
  }

  factory HadithData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return HadithData(
      chapterId: serializer.fromJson<int>(json['chapterId']),
      sectionId: serializer.fromJson<int?>(json['sectionId']),
      hadithId: serializer.fromJson<int?>(json['hadithId']),
      narrator: serializer.fromJson<String?>(json['narrator']),
      content: serializer.fromJson<String?>(json['content']),
      ar: serializer.fromJson<String?>(json['ar']),
      arDiacless: serializer.fromJson<String?>(json['arDiacless']),
      note: serializer.fromJson<String?>(json['note']),
      gradeId: serializer.fromJson<int?>(json['gradeId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'chapterId': serializer.toJson<int>(chapterId),
      'sectionId': serializer.toJson<int?>(sectionId),
      'hadithId': serializer.toJson<int?>(hadithId),
      'narrator': serializer.toJson<String?>(narrator),
      'content': serializer.toJson<String?>(content),
      'ar': serializer.toJson<String?>(ar),
      'arDiacless': serializer.toJson<String?>(arDiacless),
      'note': serializer.toJson<String?>(note),
      'gradeId': serializer.toJson<int?>(gradeId),
    };
  }

  HadithData copyWith({
    int? chapterId,
    Value<int?> sectionId = const Value.absent(),
    Value<int?> hadithId = const Value.absent(),
    Value<String?> narrator = const Value.absent(),
    Value<String?> content = const Value.absent(),
    Value<String?> ar = const Value.absent(),
    Value<String?> arDiacless = const Value.absent(),
    Value<String?> note = const Value.absent(),
    Value<int?> gradeId = const Value.absent(),
  }) => HadithData(
    chapterId: chapterId ?? this.chapterId,
    sectionId: sectionId.present ? sectionId.value : this.sectionId,
    hadithId: hadithId.present ? hadithId.value : this.hadithId,
    narrator: narrator.present ? narrator.value : this.narrator,
    content: content.present ? content.value : this.content,
    ar: ar.present ? ar.value : this.ar,
    arDiacless: arDiacless.present ? arDiacless.value : this.arDiacless,
    note: note.present ? note.value : this.note,
    gradeId: gradeId.present ? gradeId.value : this.gradeId,
  );
  HadithData copyWithCompanion(HadithCompanion data) {
    return HadithData(
      chapterId: data.chapterId.present ? data.chapterId.value : this.chapterId,
      sectionId: data.sectionId.present ? data.sectionId.value : this.sectionId,
      hadithId: data.hadithId.present ? data.hadithId.value : this.hadithId,
      narrator: data.narrator.present ? data.narrator.value : this.narrator,
      content: data.content.present ? data.content.value : this.content,
      ar: data.ar.present ? data.ar.value : this.ar,
      arDiacless: data.arDiacless.present
          ? data.arDiacless.value
          : this.arDiacless,
      note: data.note.present ? data.note.value : this.note,
      gradeId: data.gradeId.present ? data.gradeId.value : this.gradeId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('HadithData(')
          ..write('chapterId: $chapterId, ')
          ..write('sectionId: $sectionId, ')
          ..write('hadithId: $hadithId, ')
          ..write('narrator: $narrator, ')
          ..write('content: $content, ')
          ..write('ar: $ar, ')
          ..write('arDiacless: $arDiacless, ')
          ..write('note: $note, ')
          ..write('gradeId: $gradeId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    chapterId,
    sectionId,
    hadithId,
    narrator,
    content,
    ar,
    arDiacless,
    note,
    gradeId,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is HadithData &&
          other.chapterId == this.chapterId &&
          other.sectionId == this.sectionId &&
          other.hadithId == this.hadithId &&
          other.narrator == this.narrator &&
          other.content == this.content &&
          other.ar == this.ar &&
          other.arDiacless == this.arDiacless &&
          other.note == this.note &&
          other.gradeId == this.gradeId);
}

class HadithCompanion extends UpdateCompanion<HadithData> {
  final Value<int> chapterId;
  final Value<int?> sectionId;
  final Value<int?> hadithId;
  final Value<String?> narrator;
  final Value<String?> content;
  final Value<String?> ar;
  final Value<String?> arDiacless;
  final Value<String?> note;
  final Value<int?> gradeId;
  final Value<int> rowid;
  const HadithCompanion({
    this.chapterId = const Value.absent(),
    this.sectionId = const Value.absent(),
    this.hadithId = const Value.absent(),
    this.narrator = const Value.absent(),
    this.content = const Value.absent(),
    this.ar = const Value.absent(),
    this.arDiacless = const Value.absent(),
    this.note = const Value.absent(),
    this.gradeId = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  HadithCompanion.insert({
    required int chapterId,
    this.sectionId = const Value.absent(),
    this.hadithId = const Value.absent(),
    this.narrator = const Value.absent(),
    this.content = const Value.absent(),
    this.ar = const Value.absent(),
    this.arDiacless = const Value.absent(),
    this.note = const Value.absent(),
    this.gradeId = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : chapterId = Value(chapterId);
  static Insertable<HadithData> custom({
    Expression<int>? chapterId,
    Expression<int>? sectionId,
    Expression<int>? hadithId,
    Expression<String>? narrator,
    Expression<String>? content,
    Expression<String>? ar,
    Expression<String>? arDiacless,
    Expression<String>? note,
    Expression<int>? gradeId,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (chapterId != null) 'chapter_id': chapterId,
      if (sectionId != null) 'section_id': sectionId,
      if (hadithId != null) 'hadith_id': hadithId,
      if (narrator != null) 'narrator': narrator,
      if (content != null) 'content': content,
      if (ar != null) 'ar': ar,
      if (arDiacless != null) 'ar_diacless': arDiacless,
      if (note != null) 'note': note,
      if (gradeId != null) 'grade_id': gradeId,
      if (rowid != null) 'rowid': rowid,
    });
  }

  HadithCompanion copyWith({
    Value<int>? chapterId,
    Value<int?>? sectionId,
    Value<int?>? hadithId,
    Value<String?>? narrator,
    Value<String?>? content,
    Value<String?>? ar,
    Value<String?>? arDiacless,
    Value<String?>? note,
    Value<int?>? gradeId,
    Value<int>? rowid,
  }) {
    return HadithCompanion(
      chapterId: chapterId ?? this.chapterId,
      sectionId: sectionId ?? this.sectionId,
      hadithId: hadithId ?? this.hadithId,
      narrator: narrator ?? this.narrator,
      content: content ?? this.content,
      ar: ar ?? this.ar,
      arDiacless: arDiacless ?? this.arDiacless,
      note: note ?? this.note,
      gradeId: gradeId ?? this.gradeId,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (chapterId.present) {
      map['chapter_id'] = Variable<int>(chapterId.value);
    }
    if (sectionId.present) {
      map['section_id'] = Variable<int>(sectionId.value);
    }
    if (hadithId.present) {
      map['hadith_id'] = Variable<int>(hadithId.value);
    }
    if (narrator.present) {
      map['narrator'] = Variable<String>(narrator.value);
    }
    if (content.present) {
      map['content'] = Variable<String>(content.value);
    }
    if (ar.present) {
      map['ar'] = Variable<String>(ar.value);
    }
    if (arDiacless.present) {
      map['ar_diacless'] = Variable<String>(arDiacless.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (gradeId.present) {
      map['grade_id'] = Variable<int>(gradeId.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('HadithCompanion(')
          ..write('chapterId: $chapterId, ')
          ..write('sectionId: $sectionId, ')
          ..write('hadithId: $hadithId, ')
          ..write('narrator: $narrator, ')
          ..write('content: $content, ')
          ..write('ar: $ar, ')
          ..write('arDiacless: $arDiacless, ')
          ..write('note: $note, ')
          ..write('gradeId: $gradeId, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$HadithBookDatabase extends GeneratedDatabase {
  _$HadithBookDatabase(QueryExecutor e) : super(e);
  $HadithBookDatabaseManager get managers => $HadithBookDatabaseManager(this);
  late final $ChapterTable chapter = $ChapterTable(this);
  late final $SectionTable section = $SectionTable(this);
  late final $HadithTable hadith = $HadithTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    chapter,
    section,
    hadith,
  ];
}

typedef $$ChapterTableCreateCompanionBuilder =
    ChapterCompanion Function({
      Value<int> chapterId,
      Value<String?> title,
      Value<String?> hadisRange,
    });
typedef $$ChapterTableUpdateCompanionBuilder =
    ChapterCompanion Function({
      Value<int> chapterId,
      Value<String?> title,
      Value<String?> hadisRange,
    });

class $$ChapterTableFilterComposer
    extends Composer<_$HadithBookDatabase, $ChapterTable> {
  $$ChapterTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get chapterId => $composableBuilder(
    column: $table.chapterId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get hadisRange => $composableBuilder(
    column: $table.hadisRange,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ChapterTableOrderingComposer
    extends Composer<_$HadithBookDatabase, $ChapterTable> {
  $$ChapterTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get chapterId => $composableBuilder(
    column: $table.chapterId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get hadisRange => $composableBuilder(
    column: $table.hadisRange,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ChapterTableAnnotationComposer
    extends Composer<_$HadithBookDatabase, $ChapterTable> {
  $$ChapterTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get chapterId =>
      $composableBuilder(column: $table.chapterId, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get hadisRange => $composableBuilder(
    column: $table.hadisRange,
    builder: (column) => column,
  );
}

class $$ChapterTableTableManager
    extends
        RootTableManager<
          _$HadithBookDatabase,
          $ChapterTable,
          ChapterData,
          $$ChapterTableFilterComposer,
          $$ChapterTableOrderingComposer,
          $$ChapterTableAnnotationComposer,
          $$ChapterTableCreateCompanionBuilder,
          $$ChapterTableUpdateCompanionBuilder,
          (
            ChapterData,
            BaseReferences<_$HadithBookDatabase, $ChapterTable, ChapterData>,
          ),
          ChapterData,
          PrefetchHooks Function()
        > {
  $$ChapterTableTableManager(_$HadithBookDatabase db, $ChapterTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ChapterTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ChapterTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ChapterTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> chapterId = const Value.absent(),
                Value<String?> title = const Value.absent(),
                Value<String?> hadisRange = const Value.absent(),
              }) => ChapterCompanion(
                chapterId: chapterId,
                title: title,
                hadisRange: hadisRange,
              ),
          createCompanionCallback:
              ({
                Value<int> chapterId = const Value.absent(),
                Value<String?> title = const Value.absent(),
                Value<String?> hadisRange = const Value.absent(),
              }) => ChapterCompanion.insert(
                chapterId: chapterId,
                title: title,
                hadisRange: hadisRange,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ChapterTableProcessedTableManager =
    ProcessedTableManager<
      _$HadithBookDatabase,
      $ChapterTable,
      ChapterData,
      $$ChapterTableFilterComposer,
      $$ChapterTableOrderingComposer,
      $$ChapterTableAnnotationComposer,
      $$ChapterTableCreateCompanionBuilder,
      $$ChapterTableUpdateCompanionBuilder,
      (
        ChapterData,
        BaseReferences<_$HadithBookDatabase, $ChapterTable, ChapterData>,
      ),
      ChapterData,
      PrefetchHooks Function()
    >;
typedef $$SectionTableCreateCompanionBuilder =
    SectionCompanion Function({
      required int chapterId,
      required int sectionId,
      Value<String?> title,
      Value<String?> preface,
      Value<String?> number,
      Value<int> rowid,
    });
typedef $$SectionTableUpdateCompanionBuilder =
    SectionCompanion Function({
      Value<int> chapterId,
      Value<int> sectionId,
      Value<String?> title,
      Value<String?> preface,
      Value<String?> number,
      Value<int> rowid,
    });

class $$SectionTableFilterComposer
    extends Composer<_$HadithBookDatabase, $SectionTable> {
  $$SectionTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get chapterId => $composableBuilder(
    column: $table.chapterId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sectionId => $composableBuilder(
    column: $table.sectionId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get preface => $composableBuilder(
    column: $table.preface,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get number => $composableBuilder(
    column: $table.number,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SectionTableOrderingComposer
    extends Composer<_$HadithBookDatabase, $SectionTable> {
  $$SectionTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get chapterId => $composableBuilder(
    column: $table.chapterId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sectionId => $composableBuilder(
    column: $table.sectionId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get preface => $composableBuilder(
    column: $table.preface,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get number => $composableBuilder(
    column: $table.number,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SectionTableAnnotationComposer
    extends Composer<_$HadithBookDatabase, $SectionTable> {
  $$SectionTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get chapterId =>
      $composableBuilder(column: $table.chapterId, builder: (column) => column);

  GeneratedColumn<int> get sectionId =>
      $composableBuilder(column: $table.sectionId, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get preface =>
      $composableBuilder(column: $table.preface, builder: (column) => column);

  GeneratedColumn<String> get number =>
      $composableBuilder(column: $table.number, builder: (column) => column);
}

class $$SectionTableTableManager
    extends
        RootTableManager<
          _$HadithBookDatabase,
          $SectionTable,
          SectionData,
          $$SectionTableFilterComposer,
          $$SectionTableOrderingComposer,
          $$SectionTableAnnotationComposer,
          $$SectionTableCreateCompanionBuilder,
          $$SectionTableUpdateCompanionBuilder,
          (
            SectionData,
            BaseReferences<_$HadithBookDatabase, $SectionTable, SectionData>,
          ),
          SectionData,
          PrefetchHooks Function()
        > {
  $$SectionTableTableManager(_$HadithBookDatabase db, $SectionTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SectionTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SectionTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SectionTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> chapterId = const Value.absent(),
                Value<int> sectionId = const Value.absent(),
                Value<String?> title = const Value.absent(),
                Value<String?> preface = const Value.absent(),
                Value<String?> number = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SectionCompanion(
                chapterId: chapterId,
                sectionId: sectionId,
                title: title,
                preface: preface,
                number: number,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required int chapterId,
                required int sectionId,
                Value<String?> title = const Value.absent(),
                Value<String?> preface = const Value.absent(),
                Value<String?> number = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SectionCompanion.insert(
                chapterId: chapterId,
                sectionId: sectionId,
                title: title,
                preface: preface,
                number: number,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SectionTableProcessedTableManager =
    ProcessedTableManager<
      _$HadithBookDatabase,
      $SectionTable,
      SectionData,
      $$SectionTableFilterComposer,
      $$SectionTableOrderingComposer,
      $$SectionTableAnnotationComposer,
      $$SectionTableCreateCompanionBuilder,
      $$SectionTableUpdateCompanionBuilder,
      (
        SectionData,
        BaseReferences<_$HadithBookDatabase, $SectionTable, SectionData>,
      ),
      SectionData,
      PrefetchHooks Function()
    >;
typedef $$HadithTableCreateCompanionBuilder =
    HadithCompanion Function({
      required int chapterId,
      Value<int?> sectionId,
      Value<int?> hadithId,
      Value<String?> narrator,
      Value<String?> content,
      Value<String?> ar,
      Value<String?> arDiacless,
      Value<String?> note,
      Value<int?> gradeId,
      Value<int> rowid,
    });
typedef $$HadithTableUpdateCompanionBuilder =
    HadithCompanion Function({
      Value<int> chapterId,
      Value<int?> sectionId,
      Value<int?> hadithId,
      Value<String?> narrator,
      Value<String?> content,
      Value<String?> ar,
      Value<String?> arDiacless,
      Value<String?> note,
      Value<int?> gradeId,
      Value<int> rowid,
    });

class $$HadithTableFilterComposer
    extends Composer<_$HadithBookDatabase, $HadithTable> {
  $$HadithTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get chapterId => $composableBuilder(
    column: $table.chapterId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sectionId => $composableBuilder(
    column: $table.sectionId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get hadithId => $composableBuilder(
    column: $table.hadithId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get narrator => $composableBuilder(
    column: $table.narrator,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get content => $composableBuilder(
    column: $table.content,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get ar => $composableBuilder(
    column: $table.ar,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get arDiacless => $composableBuilder(
    column: $table.arDiacless,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get gradeId => $composableBuilder(
    column: $table.gradeId,
    builder: (column) => ColumnFilters(column),
  );
}

class $$HadithTableOrderingComposer
    extends Composer<_$HadithBookDatabase, $HadithTable> {
  $$HadithTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get chapterId => $composableBuilder(
    column: $table.chapterId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sectionId => $composableBuilder(
    column: $table.sectionId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get hadithId => $composableBuilder(
    column: $table.hadithId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get narrator => $composableBuilder(
    column: $table.narrator,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get content => $composableBuilder(
    column: $table.content,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get ar => $composableBuilder(
    column: $table.ar,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get arDiacless => $composableBuilder(
    column: $table.arDiacless,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get gradeId => $composableBuilder(
    column: $table.gradeId,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$HadithTableAnnotationComposer
    extends Composer<_$HadithBookDatabase, $HadithTable> {
  $$HadithTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get chapterId =>
      $composableBuilder(column: $table.chapterId, builder: (column) => column);

  GeneratedColumn<int> get sectionId =>
      $composableBuilder(column: $table.sectionId, builder: (column) => column);

  GeneratedColumn<int> get hadithId =>
      $composableBuilder(column: $table.hadithId, builder: (column) => column);

  GeneratedColumn<String> get narrator =>
      $composableBuilder(column: $table.narrator, builder: (column) => column);

  GeneratedColumn<String> get content =>
      $composableBuilder(column: $table.content, builder: (column) => column);

  GeneratedColumn<String> get ar =>
      $composableBuilder(column: $table.ar, builder: (column) => column);

  GeneratedColumn<String> get arDiacless => $composableBuilder(
    column: $table.arDiacless,
    builder: (column) => column,
  );

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  GeneratedColumn<int> get gradeId =>
      $composableBuilder(column: $table.gradeId, builder: (column) => column);
}

class $$HadithTableTableManager
    extends
        RootTableManager<
          _$HadithBookDatabase,
          $HadithTable,
          HadithData,
          $$HadithTableFilterComposer,
          $$HadithTableOrderingComposer,
          $$HadithTableAnnotationComposer,
          $$HadithTableCreateCompanionBuilder,
          $$HadithTableUpdateCompanionBuilder,
          (
            HadithData,
            BaseReferences<_$HadithBookDatabase, $HadithTable, HadithData>,
          ),
          HadithData,
          PrefetchHooks Function()
        > {
  $$HadithTableTableManager(_$HadithBookDatabase db, $HadithTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$HadithTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$HadithTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$HadithTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> chapterId = const Value.absent(),
                Value<int?> sectionId = const Value.absent(),
                Value<int?> hadithId = const Value.absent(),
                Value<String?> narrator = const Value.absent(),
                Value<String?> content = const Value.absent(),
                Value<String?> ar = const Value.absent(),
                Value<String?> arDiacless = const Value.absent(),
                Value<String?> note = const Value.absent(),
                Value<int?> gradeId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => HadithCompanion(
                chapterId: chapterId,
                sectionId: sectionId,
                hadithId: hadithId,
                narrator: narrator,
                content: content,
                ar: ar,
                arDiacless: arDiacless,
                note: note,
                gradeId: gradeId,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required int chapterId,
                Value<int?> sectionId = const Value.absent(),
                Value<int?> hadithId = const Value.absent(),
                Value<String?> narrator = const Value.absent(),
                Value<String?> content = const Value.absent(),
                Value<String?> ar = const Value.absent(),
                Value<String?> arDiacless = const Value.absent(),
                Value<String?> note = const Value.absent(),
                Value<int?> gradeId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => HadithCompanion.insert(
                chapterId: chapterId,
                sectionId: sectionId,
                hadithId: hadithId,
                narrator: narrator,
                content: content,
                ar: ar,
                arDiacless: arDiacless,
                note: note,
                gradeId: gradeId,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$HadithTableProcessedTableManager =
    ProcessedTableManager<
      _$HadithBookDatabase,
      $HadithTable,
      HadithData,
      $$HadithTableFilterComposer,
      $$HadithTableOrderingComposer,
      $$HadithTableAnnotationComposer,
      $$HadithTableCreateCompanionBuilder,
      $$HadithTableUpdateCompanionBuilder,
      (
        HadithData,
        BaseReferences<_$HadithBookDatabase, $HadithTable, HadithData>,
      ),
      HadithData,
      PrefetchHooks Function()
    >;

class $HadithBookDatabaseManager {
  final _$HadithBookDatabase _db;
  $HadithBookDatabaseManager(this._db);
  $$ChapterTableTableManager get chapter =>
      $$ChapterTableTableManager(_db, _db.chapter);
  $$SectionTableTableManager get section =>
      $$SectionTableTableManager(_db, _db.section);
  $$HadithTableTableManager get hadith =>
      $$HadithTableTableManager(_db, _db.hadith);
}
