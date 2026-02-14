// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'hadith_database.dart';

// ignore_for_file: type=lint
class $BooksTable extends Books with TableInfo<$BooksTable, BookData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $BooksTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _titleBnMeta = const VerificationMeta(
    'titleBn',
  );
  @override
  late final GeneratedColumn<String> titleBn = GeneratedColumn<String>(
    'title_bn',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _titleEnMeta = const VerificationMeta(
    'titleEn',
  );
  @override
  late final GeneratedColumn<String> titleEn = GeneratedColumn<String>(
    'title_en',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _titleUrMeta = const VerificationMeta(
    'titleUr',
  );
  @override
  late final GeneratedColumn<String> titleUr = GeneratedColumn<String>(
    'title_ur',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _titleIndoMeta = const VerificationMeta(
    'titleIndo',
  );
  @override
  late final GeneratedColumn<String> titleIndo = GeneratedColumn<String>(
    'title_indo',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _titleArMeta = const VerificationMeta(
    'titleAr',
  );
  @override
  late final GeneratedColumn<String> titleAr = GeneratedColumn<String>(
    'title_ar',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _numberOfHadisBnMeta = const VerificationMeta(
    'numberOfHadisBn',
  );
  @override
  late final GeneratedColumn<int> numberOfHadisBn = GeneratedColumn<int>(
    'number_of_hadis_bn',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _numberOfHadisEnMeta = const VerificationMeta(
    'numberOfHadisEn',
  );
  @override
  late final GeneratedColumn<int> numberOfHadisEn = GeneratedColumn<int>(
    'number_of_hadis_en',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _numberOfHadisUrMeta = const VerificationMeta(
    'numberOfHadisUr',
  );
  @override
  late final GeneratedColumn<int> numberOfHadisUr = GeneratedColumn<int>(
    'number_of_hadis_ur',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _numberOfHadisIndoMeta = const VerificationMeta(
    'numberOfHadisIndo',
  );
  @override
  late final GeneratedColumn<int> numberOfHadisIndo = GeneratedColumn<int>(
    'number_of_hadis_indo',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _numberOfChaptersMeta = const VerificationMeta(
    'numberOfChapters',
  );
  @override
  late final GeneratedColumn<int> numberOfChapters = GeneratedColumn<int>(
    'number_of_chapters',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _abvrCodeMeta = const VerificationMeta(
    'abvrCode',
  );
  @override
  late final GeneratedColumn<String> abvrCode = GeneratedColumn<String>(
    'abvr_code',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _bookNameMeta = const VerificationMeta(
    'bookName',
  );
  @override
  late final GeneratedColumn<String> bookName = GeneratedColumn<String>(
    'book_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _bookDescrBnMeta = const VerificationMeta(
    'bookDescrBn',
  );
  @override
  late final GeneratedColumn<String> bookDescrBn = GeneratedColumn<String>(
    'book_descr_bn',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _bookDescrEnMeta = const VerificationMeta(
    'bookDescrEn',
  );
  @override
  late final GeneratedColumn<String> bookDescrEn = GeneratedColumn<String>(
    'book_descr_en',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _bookDescrUrMeta = const VerificationMeta(
    'bookDescrUr',
  );
  @override
  late final GeneratedColumn<String> bookDescrUr = GeneratedColumn<String>(
    'book_descr_ur',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _bookDescrIndoMeta = const VerificationMeta(
    'bookDescrIndo',
  );
  @override
  late final GeneratedColumn<String> bookDescrIndo = GeneratedColumn<String>(
    'book_descr_indo',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _colorCodeMeta = const VerificationMeta(
    'colorCode',
  );
  @override
  late final GeneratedColumn<String> colorCode = GeneratedColumn<String>(
    'color_code',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _writerIdMeta = const VerificationMeta(
    'writerId',
  );
  @override
  late final GeneratedColumn<int> writerId = GeneratedColumn<int>(
    'writer_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    titleBn,
    titleEn,
    titleUr,
    titleIndo,
    titleAr,
    numberOfHadisBn,
    numberOfHadisEn,
    numberOfHadisUr,
    numberOfHadisIndo,
    numberOfChapters,
    abvrCode,
    bookName,
    bookDescrBn,
    bookDescrEn,
    bookDescrUr,
    bookDescrIndo,
    colorCode,
    writerId,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'books';
  @override
  VerificationContext validateIntegrity(
    Insertable<BookData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('title_bn')) {
      context.handle(
        _titleBnMeta,
        titleBn.isAcceptableOrUnknown(data['title_bn']!, _titleBnMeta),
      );
    }
    if (data.containsKey('title_en')) {
      context.handle(
        _titleEnMeta,
        titleEn.isAcceptableOrUnknown(data['title_en']!, _titleEnMeta),
      );
    }
    if (data.containsKey('title_ur')) {
      context.handle(
        _titleUrMeta,
        titleUr.isAcceptableOrUnknown(data['title_ur']!, _titleUrMeta),
      );
    }
    if (data.containsKey('title_indo')) {
      context.handle(
        _titleIndoMeta,
        titleIndo.isAcceptableOrUnknown(data['title_indo']!, _titleIndoMeta),
      );
    }
    if (data.containsKey('title_ar')) {
      context.handle(
        _titleArMeta,
        titleAr.isAcceptableOrUnknown(data['title_ar']!, _titleArMeta),
      );
    }
    if (data.containsKey('number_of_hadis_bn')) {
      context.handle(
        _numberOfHadisBnMeta,
        numberOfHadisBn.isAcceptableOrUnknown(
          data['number_of_hadis_bn']!,
          _numberOfHadisBnMeta,
        ),
      );
    }
    if (data.containsKey('number_of_hadis_en')) {
      context.handle(
        _numberOfHadisEnMeta,
        numberOfHadisEn.isAcceptableOrUnknown(
          data['number_of_hadis_en']!,
          _numberOfHadisEnMeta,
        ),
      );
    }
    if (data.containsKey('number_of_hadis_ur')) {
      context.handle(
        _numberOfHadisUrMeta,
        numberOfHadisUr.isAcceptableOrUnknown(
          data['number_of_hadis_ur']!,
          _numberOfHadisUrMeta,
        ),
      );
    }
    if (data.containsKey('number_of_hadis_indo')) {
      context.handle(
        _numberOfHadisIndoMeta,
        numberOfHadisIndo.isAcceptableOrUnknown(
          data['number_of_hadis_indo']!,
          _numberOfHadisIndoMeta,
        ),
      );
    }
    if (data.containsKey('number_of_chapters')) {
      context.handle(
        _numberOfChaptersMeta,
        numberOfChapters.isAcceptableOrUnknown(
          data['number_of_chapters']!,
          _numberOfChaptersMeta,
        ),
      );
    }
    if (data.containsKey('abvr_code')) {
      context.handle(
        _abvrCodeMeta,
        abvrCode.isAcceptableOrUnknown(data['abvr_code']!, _abvrCodeMeta),
      );
    }
    if (data.containsKey('book_name')) {
      context.handle(
        _bookNameMeta,
        bookName.isAcceptableOrUnknown(data['book_name']!, _bookNameMeta),
      );
    }
    if (data.containsKey('book_descr_bn')) {
      context.handle(
        _bookDescrBnMeta,
        bookDescrBn.isAcceptableOrUnknown(
          data['book_descr_bn']!,
          _bookDescrBnMeta,
        ),
      );
    }
    if (data.containsKey('book_descr_en')) {
      context.handle(
        _bookDescrEnMeta,
        bookDescrEn.isAcceptableOrUnknown(
          data['book_descr_en']!,
          _bookDescrEnMeta,
        ),
      );
    }
    if (data.containsKey('book_descr_ur')) {
      context.handle(
        _bookDescrUrMeta,
        bookDescrUr.isAcceptableOrUnknown(
          data['book_descr_ur']!,
          _bookDescrUrMeta,
        ),
      );
    }
    if (data.containsKey('book_descr_indo')) {
      context.handle(
        _bookDescrIndoMeta,
        bookDescrIndo.isAcceptableOrUnknown(
          data['book_descr_indo']!,
          _bookDescrIndoMeta,
        ),
      );
    }
    if (data.containsKey('color_code')) {
      context.handle(
        _colorCodeMeta,
        colorCode.isAcceptableOrUnknown(data['color_code']!, _colorCodeMeta),
      );
    }
    if (data.containsKey('writer_id')) {
      context.handle(
        _writerIdMeta,
        writerId.isAcceptableOrUnknown(data['writer_id']!, _writerIdMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  BookData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return BookData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      titleBn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title_bn'],
      ),
      titleEn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title_en'],
      ),
      titleUr: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title_ur'],
      ),
      titleIndo: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title_indo'],
      ),
      titleAr: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title_ar'],
      ),
      numberOfHadisBn: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}number_of_hadis_bn'],
      )!,
      numberOfHadisEn: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}number_of_hadis_en'],
      )!,
      numberOfHadisUr: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}number_of_hadis_ur'],
      )!,
      numberOfHadisIndo: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}number_of_hadis_indo'],
      )!,
      numberOfChapters: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}number_of_chapters'],
      )!,
      abvrCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}abvr_code'],
      ),
      bookName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}book_name'],
      ),
      bookDescrBn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}book_descr_bn'],
      ),
      bookDescrEn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}book_descr_en'],
      ),
      bookDescrUr: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}book_descr_ur'],
      ),
      bookDescrIndo: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}book_descr_indo'],
      ),
      colorCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}color_code'],
      ),
      writerId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}writer_id'],
      ),
    );
  }

  @override
  $BooksTable createAlias(String alias) {
    return $BooksTable(attachedDatabase, alias);
  }
}

class BookData extends DataClass implements Insertable<BookData> {
  final int id;
  final String? titleBn;
  final String? titleEn;
  final String? titleUr;
  final String? titleIndo;
  final String? titleAr;
  final int numberOfHadisBn;
  final int numberOfHadisEn;
  final int numberOfHadisUr;
  final int numberOfHadisIndo;
  final int numberOfChapters;
  final String? abvrCode;
  final String? bookName;
  final String? bookDescrBn;
  final String? bookDescrEn;
  final String? bookDescrUr;
  final String? bookDescrIndo;
  final String? colorCode;
  final int? writerId;
  const BookData({
    required this.id,
    this.titleBn,
    this.titleEn,
    this.titleUr,
    this.titleIndo,
    this.titleAr,
    required this.numberOfHadisBn,
    required this.numberOfHadisEn,
    required this.numberOfHadisUr,
    required this.numberOfHadisIndo,
    required this.numberOfChapters,
    this.abvrCode,
    this.bookName,
    this.bookDescrBn,
    this.bookDescrEn,
    this.bookDescrUr,
    this.bookDescrIndo,
    this.colorCode,
    this.writerId,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    if (!nullToAbsent || titleBn != null) {
      map['title_bn'] = Variable<String>(titleBn);
    }
    if (!nullToAbsent || titleEn != null) {
      map['title_en'] = Variable<String>(titleEn);
    }
    if (!nullToAbsent || titleUr != null) {
      map['title_ur'] = Variable<String>(titleUr);
    }
    if (!nullToAbsent || titleIndo != null) {
      map['title_indo'] = Variable<String>(titleIndo);
    }
    if (!nullToAbsent || titleAr != null) {
      map['title_ar'] = Variable<String>(titleAr);
    }
    map['number_of_hadis_bn'] = Variable<int>(numberOfHadisBn);
    map['number_of_hadis_en'] = Variable<int>(numberOfHadisEn);
    map['number_of_hadis_ur'] = Variable<int>(numberOfHadisUr);
    map['number_of_hadis_indo'] = Variable<int>(numberOfHadisIndo);
    map['number_of_chapters'] = Variable<int>(numberOfChapters);
    if (!nullToAbsent || abvrCode != null) {
      map['abvr_code'] = Variable<String>(abvrCode);
    }
    if (!nullToAbsent || bookName != null) {
      map['book_name'] = Variable<String>(bookName);
    }
    if (!nullToAbsent || bookDescrBn != null) {
      map['book_descr_bn'] = Variable<String>(bookDescrBn);
    }
    if (!nullToAbsent || bookDescrEn != null) {
      map['book_descr_en'] = Variable<String>(bookDescrEn);
    }
    if (!nullToAbsent || bookDescrUr != null) {
      map['book_descr_ur'] = Variable<String>(bookDescrUr);
    }
    if (!nullToAbsent || bookDescrIndo != null) {
      map['book_descr_indo'] = Variable<String>(bookDescrIndo);
    }
    if (!nullToAbsent || colorCode != null) {
      map['color_code'] = Variable<String>(colorCode);
    }
    if (!nullToAbsent || writerId != null) {
      map['writer_id'] = Variable<int>(writerId);
    }
    return map;
  }

  BooksCompanion toCompanion(bool nullToAbsent) {
    return BooksCompanion(
      id: Value(id),
      titleBn: titleBn == null && nullToAbsent
          ? const Value.absent()
          : Value(titleBn),
      titleEn: titleEn == null && nullToAbsent
          ? const Value.absent()
          : Value(titleEn),
      titleUr: titleUr == null && nullToAbsent
          ? const Value.absent()
          : Value(titleUr),
      titleIndo: titleIndo == null && nullToAbsent
          ? const Value.absent()
          : Value(titleIndo),
      titleAr: titleAr == null && nullToAbsent
          ? const Value.absent()
          : Value(titleAr),
      numberOfHadisBn: Value(numberOfHadisBn),
      numberOfHadisEn: Value(numberOfHadisEn),
      numberOfHadisUr: Value(numberOfHadisUr),
      numberOfHadisIndo: Value(numberOfHadisIndo),
      numberOfChapters: Value(numberOfChapters),
      abvrCode: abvrCode == null && nullToAbsent
          ? const Value.absent()
          : Value(abvrCode),
      bookName: bookName == null && nullToAbsent
          ? const Value.absent()
          : Value(bookName),
      bookDescrBn: bookDescrBn == null && nullToAbsent
          ? const Value.absent()
          : Value(bookDescrBn),
      bookDescrEn: bookDescrEn == null && nullToAbsent
          ? const Value.absent()
          : Value(bookDescrEn),
      bookDescrUr: bookDescrUr == null && nullToAbsent
          ? const Value.absent()
          : Value(bookDescrUr),
      bookDescrIndo: bookDescrIndo == null && nullToAbsent
          ? const Value.absent()
          : Value(bookDescrIndo),
      colorCode: colorCode == null && nullToAbsent
          ? const Value.absent()
          : Value(colorCode),
      writerId: writerId == null && nullToAbsent
          ? const Value.absent()
          : Value(writerId),
    );
  }

  factory BookData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return BookData(
      id: serializer.fromJson<int>(json['id']),
      titleBn: serializer.fromJson<String?>(json['titleBn']),
      titleEn: serializer.fromJson<String?>(json['titleEn']),
      titleUr: serializer.fromJson<String?>(json['titleUr']),
      titleIndo: serializer.fromJson<String?>(json['titleIndo']),
      titleAr: serializer.fromJson<String?>(json['titleAr']),
      numberOfHadisBn: serializer.fromJson<int>(json['numberOfHadisBn']),
      numberOfHadisEn: serializer.fromJson<int>(json['numberOfHadisEn']),
      numberOfHadisUr: serializer.fromJson<int>(json['numberOfHadisUr']),
      numberOfHadisIndo: serializer.fromJson<int>(json['numberOfHadisIndo']),
      numberOfChapters: serializer.fromJson<int>(json['numberOfChapters']),
      abvrCode: serializer.fromJson<String?>(json['abvrCode']),
      bookName: serializer.fromJson<String?>(json['bookName']),
      bookDescrBn: serializer.fromJson<String?>(json['bookDescrBn']),
      bookDescrEn: serializer.fromJson<String?>(json['bookDescrEn']),
      bookDescrUr: serializer.fromJson<String?>(json['bookDescrUr']),
      bookDescrIndo: serializer.fromJson<String?>(json['bookDescrIndo']),
      colorCode: serializer.fromJson<String?>(json['colorCode']),
      writerId: serializer.fromJson<int?>(json['writerId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'titleBn': serializer.toJson<String?>(titleBn),
      'titleEn': serializer.toJson<String?>(titleEn),
      'titleUr': serializer.toJson<String?>(titleUr),
      'titleIndo': serializer.toJson<String?>(titleIndo),
      'titleAr': serializer.toJson<String?>(titleAr),
      'numberOfHadisBn': serializer.toJson<int>(numberOfHadisBn),
      'numberOfHadisEn': serializer.toJson<int>(numberOfHadisEn),
      'numberOfHadisUr': serializer.toJson<int>(numberOfHadisUr),
      'numberOfHadisIndo': serializer.toJson<int>(numberOfHadisIndo),
      'numberOfChapters': serializer.toJson<int>(numberOfChapters),
      'abvrCode': serializer.toJson<String?>(abvrCode),
      'bookName': serializer.toJson<String?>(bookName),
      'bookDescrBn': serializer.toJson<String?>(bookDescrBn),
      'bookDescrEn': serializer.toJson<String?>(bookDescrEn),
      'bookDescrUr': serializer.toJson<String?>(bookDescrUr),
      'bookDescrIndo': serializer.toJson<String?>(bookDescrIndo),
      'colorCode': serializer.toJson<String?>(colorCode),
      'writerId': serializer.toJson<int?>(writerId),
    };
  }

  BookData copyWith({
    int? id,
    Value<String?> titleBn = const Value.absent(),
    Value<String?> titleEn = const Value.absent(),
    Value<String?> titleUr = const Value.absent(),
    Value<String?> titleIndo = const Value.absent(),
    Value<String?> titleAr = const Value.absent(),
    int? numberOfHadisBn,
    int? numberOfHadisEn,
    int? numberOfHadisUr,
    int? numberOfHadisIndo,
    int? numberOfChapters,
    Value<String?> abvrCode = const Value.absent(),
    Value<String?> bookName = const Value.absent(),
    Value<String?> bookDescrBn = const Value.absent(),
    Value<String?> bookDescrEn = const Value.absent(),
    Value<String?> bookDescrUr = const Value.absent(),
    Value<String?> bookDescrIndo = const Value.absent(),
    Value<String?> colorCode = const Value.absent(),
    Value<int?> writerId = const Value.absent(),
  }) => BookData(
    id: id ?? this.id,
    titleBn: titleBn.present ? titleBn.value : this.titleBn,
    titleEn: titleEn.present ? titleEn.value : this.titleEn,
    titleUr: titleUr.present ? titleUr.value : this.titleUr,
    titleIndo: titleIndo.present ? titleIndo.value : this.titleIndo,
    titleAr: titleAr.present ? titleAr.value : this.titleAr,
    numberOfHadisBn: numberOfHadisBn ?? this.numberOfHadisBn,
    numberOfHadisEn: numberOfHadisEn ?? this.numberOfHadisEn,
    numberOfHadisUr: numberOfHadisUr ?? this.numberOfHadisUr,
    numberOfHadisIndo: numberOfHadisIndo ?? this.numberOfHadisIndo,
    numberOfChapters: numberOfChapters ?? this.numberOfChapters,
    abvrCode: abvrCode.present ? abvrCode.value : this.abvrCode,
    bookName: bookName.present ? bookName.value : this.bookName,
    bookDescrBn: bookDescrBn.present ? bookDescrBn.value : this.bookDescrBn,
    bookDescrEn: bookDescrEn.present ? bookDescrEn.value : this.bookDescrEn,
    bookDescrUr: bookDescrUr.present ? bookDescrUr.value : this.bookDescrUr,
    bookDescrIndo: bookDescrIndo.present
        ? bookDescrIndo.value
        : this.bookDescrIndo,
    colorCode: colorCode.present ? colorCode.value : this.colorCode,
    writerId: writerId.present ? writerId.value : this.writerId,
  );
  BookData copyWithCompanion(BooksCompanion data) {
    return BookData(
      id: data.id.present ? data.id.value : this.id,
      titleBn: data.titleBn.present ? data.titleBn.value : this.titleBn,
      titleEn: data.titleEn.present ? data.titleEn.value : this.titleEn,
      titleUr: data.titleUr.present ? data.titleUr.value : this.titleUr,
      titleIndo: data.titleIndo.present ? data.titleIndo.value : this.titleIndo,
      titleAr: data.titleAr.present ? data.titleAr.value : this.titleAr,
      numberOfHadisBn: data.numberOfHadisBn.present
          ? data.numberOfHadisBn.value
          : this.numberOfHadisBn,
      numberOfHadisEn: data.numberOfHadisEn.present
          ? data.numberOfHadisEn.value
          : this.numberOfHadisEn,
      numberOfHadisUr: data.numberOfHadisUr.present
          ? data.numberOfHadisUr.value
          : this.numberOfHadisUr,
      numberOfHadisIndo: data.numberOfHadisIndo.present
          ? data.numberOfHadisIndo.value
          : this.numberOfHadisIndo,
      numberOfChapters: data.numberOfChapters.present
          ? data.numberOfChapters.value
          : this.numberOfChapters,
      abvrCode: data.abvrCode.present ? data.abvrCode.value : this.abvrCode,
      bookName: data.bookName.present ? data.bookName.value : this.bookName,
      bookDescrBn: data.bookDescrBn.present
          ? data.bookDescrBn.value
          : this.bookDescrBn,
      bookDescrEn: data.bookDescrEn.present
          ? data.bookDescrEn.value
          : this.bookDescrEn,
      bookDescrUr: data.bookDescrUr.present
          ? data.bookDescrUr.value
          : this.bookDescrUr,
      bookDescrIndo: data.bookDescrIndo.present
          ? data.bookDescrIndo.value
          : this.bookDescrIndo,
      colorCode: data.colorCode.present ? data.colorCode.value : this.colorCode,
      writerId: data.writerId.present ? data.writerId.value : this.writerId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('BookData(')
          ..write('id: $id, ')
          ..write('titleBn: $titleBn, ')
          ..write('titleEn: $titleEn, ')
          ..write('titleUr: $titleUr, ')
          ..write('titleIndo: $titleIndo, ')
          ..write('titleAr: $titleAr, ')
          ..write('numberOfHadisBn: $numberOfHadisBn, ')
          ..write('numberOfHadisEn: $numberOfHadisEn, ')
          ..write('numberOfHadisUr: $numberOfHadisUr, ')
          ..write('numberOfHadisIndo: $numberOfHadisIndo, ')
          ..write('numberOfChapters: $numberOfChapters, ')
          ..write('abvrCode: $abvrCode, ')
          ..write('bookName: $bookName, ')
          ..write('bookDescrBn: $bookDescrBn, ')
          ..write('bookDescrEn: $bookDescrEn, ')
          ..write('bookDescrUr: $bookDescrUr, ')
          ..write('bookDescrIndo: $bookDescrIndo, ')
          ..write('colorCode: $colorCode, ')
          ..write('writerId: $writerId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    titleBn,
    titleEn,
    titleUr,
    titleIndo,
    titleAr,
    numberOfHadisBn,
    numberOfHadisEn,
    numberOfHadisUr,
    numberOfHadisIndo,
    numberOfChapters,
    abvrCode,
    bookName,
    bookDescrBn,
    bookDescrEn,
    bookDescrUr,
    bookDescrIndo,
    colorCode,
    writerId,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is BookData &&
          other.id == this.id &&
          other.titleBn == this.titleBn &&
          other.titleEn == this.titleEn &&
          other.titleUr == this.titleUr &&
          other.titleIndo == this.titleIndo &&
          other.titleAr == this.titleAr &&
          other.numberOfHadisBn == this.numberOfHadisBn &&
          other.numberOfHadisEn == this.numberOfHadisEn &&
          other.numberOfHadisUr == this.numberOfHadisUr &&
          other.numberOfHadisIndo == this.numberOfHadisIndo &&
          other.numberOfChapters == this.numberOfChapters &&
          other.abvrCode == this.abvrCode &&
          other.bookName == this.bookName &&
          other.bookDescrBn == this.bookDescrBn &&
          other.bookDescrEn == this.bookDescrEn &&
          other.bookDescrUr == this.bookDescrUr &&
          other.bookDescrIndo == this.bookDescrIndo &&
          other.colorCode == this.colorCode &&
          other.writerId == this.writerId);
}

class BooksCompanion extends UpdateCompanion<BookData> {
  final Value<int> id;
  final Value<String?> titleBn;
  final Value<String?> titleEn;
  final Value<String?> titleUr;
  final Value<String?> titleIndo;
  final Value<String?> titleAr;
  final Value<int> numberOfHadisBn;
  final Value<int> numberOfHadisEn;
  final Value<int> numberOfHadisUr;
  final Value<int> numberOfHadisIndo;
  final Value<int> numberOfChapters;
  final Value<String?> abvrCode;
  final Value<String?> bookName;
  final Value<String?> bookDescrBn;
  final Value<String?> bookDescrEn;
  final Value<String?> bookDescrUr;
  final Value<String?> bookDescrIndo;
  final Value<String?> colorCode;
  final Value<int?> writerId;
  const BooksCompanion({
    this.id = const Value.absent(),
    this.titleBn = const Value.absent(),
    this.titleEn = const Value.absent(),
    this.titleUr = const Value.absent(),
    this.titleIndo = const Value.absent(),
    this.titleAr = const Value.absent(),
    this.numberOfHadisBn = const Value.absent(),
    this.numberOfHadisEn = const Value.absent(),
    this.numberOfHadisUr = const Value.absent(),
    this.numberOfHadisIndo = const Value.absent(),
    this.numberOfChapters = const Value.absent(),
    this.abvrCode = const Value.absent(),
    this.bookName = const Value.absent(),
    this.bookDescrBn = const Value.absent(),
    this.bookDescrEn = const Value.absent(),
    this.bookDescrUr = const Value.absent(),
    this.bookDescrIndo = const Value.absent(),
    this.colorCode = const Value.absent(),
    this.writerId = const Value.absent(),
  });
  BooksCompanion.insert({
    this.id = const Value.absent(),
    this.titleBn = const Value.absent(),
    this.titleEn = const Value.absent(),
    this.titleUr = const Value.absent(),
    this.titleIndo = const Value.absent(),
    this.titleAr = const Value.absent(),
    this.numberOfHadisBn = const Value.absent(),
    this.numberOfHadisEn = const Value.absent(),
    this.numberOfHadisUr = const Value.absent(),
    this.numberOfHadisIndo = const Value.absent(),
    this.numberOfChapters = const Value.absent(),
    this.abvrCode = const Value.absent(),
    this.bookName = const Value.absent(),
    this.bookDescrBn = const Value.absent(),
    this.bookDescrEn = const Value.absent(),
    this.bookDescrUr = const Value.absent(),
    this.bookDescrIndo = const Value.absent(),
    this.colorCode = const Value.absent(),
    this.writerId = const Value.absent(),
  });
  static Insertable<BookData> custom({
    Expression<int>? id,
    Expression<String>? titleBn,
    Expression<String>? titleEn,
    Expression<String>? titleUr,
    Expression<String>? titleIndo,
    Expression<String>? titleAr,
    Expression<int>? numberOfHadisBn,
    Expression<int>? numberOfHadisEn,
    Expression<int>? numberOfHadisUr,
    Expression<int>? numberOfHadisIndo,
    Expression<int>? numberOfChapters,
    Expression<String>? abvrCode,
    Expression<String>? bookName,
    Expression<String>? bookDescrBn,
    Expression<String>? bookDescrEn,
    Expression<String>? bookDescrUr,
    Expression<String>? bookDescrIndo,
    Expression<String>? colorCode,
    Expression<int>? writerId,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (titleBn != null) 'title_bn': titleBn,
      if (titleEn != null) 'title_en': titleEn,
      if (titleUr != null) 'title_ur': titleUr,
      if (titleIndo != null) 'title_indo': titleIndo,
      if (titleAr != null) 'title_ar': titleAr,
      if (numberOfHadisBn != null) 'number_of_hadis_bn': numberOfHadisBn,
      if (numberOfHadisEn != null) 'number_of_hadis_en': numberOfHadisEn,
      if (numberOfHadisUr != null) 'number_of_hadis_ur': numberOfHadisUr,
      if (numberOfHadisIndo != null) 'number_of_hadis_indo': numberOfHadisIndo,
      if (numberOfChapters != null) 'number_of_chapters': numberOfChapters,
      if (abvrCode != null) 'abvr_code': abvrCode,
      if (bookName != null) 'book_name': bookName,
      if (bookDescrBn != null) 'book_descr_bn': bookDescrBn,
      if (bookDescrEn != null) 'book_descr_en': bookDescrEn,
      if (bookDescrUr != null) 'book_descr_ur': bookDescrUr,
      if (bookDescrIndo != null) 'book_descr_indo': bookDescrIndo,
      if (colorCode != null) 'color_code': colorCode,
      if (writerId != null) 'writer_id': writerId,
    });
  }

  BooksCompanion copyWith({
    Value<int>? id,
    Value<String?>? titleBn,
    Value<String?>? titleEn,
    Value<String?>? titleUr,
    Value<String?>? titleIndo,
    Value<String?>? titleAr,
    Value<int>? numberOfHadisBn,
    Value<int>? numberOfHadisEn,
    Value<int>? numberOfHadisUr,
    Value<int>? numberOfHadisIndo,
    Value<int>? numberOfChapters,
    Value<String?>? abvrCode,
    Value<String?>? bookName,
    Value<String?>? bookDescrBn,
    Value<String?>? bookDescrEn,
    Value<String?>? bookDescrUr,
    Value<String?>? bookDescrIndo,
    Value<String?>? colorCode,
    Value<int?>? writerId,
  }) {
    return BooksCompanion(
      id: id ?? this.id,
      titleBn: titleBn ?? this.titleBn,
      titleEn: titleEn ?? this.titleEn,
      titleUr: titleUr ?? this.titleUr,
      titleIndo: titleIndo ?? this.titleIndo,
      titleAr: titleAr ?? this.titleAr,
      numberOfHadisBn: numberOfHadisBn ?? this.numberOfHadisBn,
      numberOfHadisEn: numberOfHadisEn ?? this.numberOfHadisEn,
      numberOfHadisUr: numberOfHadisUr ?? this.numberOfHadisUr,
      numberOfHadisIndo: numberOfHadisIndo ?? this.numberOfHadisIndo,
      numberOfChapters: numberOfChapters ?? this.numberOfChapters,
      abvrCode: abvrCode ?? this.abvrCode,
      bookName: bookName ?? this.bookName,
      bookDescrBn: bookDescrBn ?? this.bookDescrBn,
      bookDescrEn: bookDescrEn ?? this.bookDescrEn,
      bookDescrUr: bookDescrUr ?? this.bookDescrUr,
      bookDescrIndo: bookDescrIndo ?? this.bookDescrIndo,
      colorCode: colorCode ?? this.colorCode,
      writerId: writerId ?? this.writerId,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (titleBn.present) {
      map['title_bn'] = Variable<String>(titleBn.value);
    }
    if (titleEn.present) {
      map['title_en'] = Variable<String>(titleEn.value);
    }
    if (titleUr.present) {
      map['title_ur'] = Variable<String>(titleUr.value);
    }
    if (titleIndo.present) {
      map['title_indo'] = Variable<String>(titleIndo.value);
    }
    if (titleAr.present) {
      map['title_ar'] = Variable<String>(titleAr.value);
    }
    if (numberOfHadisBn.present) {
      map['number_of_hadis_bn'] = Variable<int>(numberOfHadisBn.value);
    }
    if (numberOfHadisEn.present) {
      map['number_of_hadis_en'] = Variable<int>(numberOfHadisEn.value);
    }
    if (numberOfHadisUr.present) {
      map['number_of_hadis_ur'] = Variable<int>(numberOfHadisUr.value);
    }
    if (numberOfHadisIndo.present) {
      map['number_of_hadis_indo'] = Variable<int>(numberOfHadisIndo.value);
    }
    if (numberOfChapters.present) {
      map['number_of_chapters'] = Variable<int>(numberOfChapters.value);
    }
    if (abvrCode.present) {
      map['abvr_code'] = Variable<String>(abvrCode.value);
    }
    if (bookName.present) {
      map['book_name'] = Variable<String>(bookName.value);
    }
    if (bookDescrBn.present) {
      map['book_descr_bn'] = Variable<String>(bookDescrBn.value);
    }
    if (bookDescrEn.present) {
      map['book_descr_en'] = Variable<String>(bookDescrEn.value);
    }
    if (bookDescrUr.present) {
      map['book_descr_ur'] = Variable<String>(bookDescrUr.value);
    }
    if (bookDescrIndo.present) {
      map['book_descr_indo'] = Variable<String>(bookDescrIndo.value);
    }
    if (colorCode.present) {
      map['color_code'] = Variable<String>(colorCode.value);
    }
    if (writerId.present) {
      map['writer_id'] = Variable<int>(writerId.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('BooksCompanion(')
          ..write('id: $id, ')
          ..write('titleBn: $titleBn, ')
          ..write('titleEn: $titleEn, ')
          ..write('titleUr: $titleUr, ')
          ..write('titleIndo: $titleIndo, ')
          ..write('titleAr: $titleAr, ')
          ..write('numberOfHadisBn: $numberOfHadisBn, ')
          ..write('numberOfHadisEn: $numberOfHadisEn, ')
          ..write('numberOfHadisUr: $numberOfHadisUr, ')
          ..write('numberOfHadisIndo: $numberOfHadisIndo, ')
          ..write('numberOfChapters: $numberOfChapters, ')
          ..write('abvrCode: $abvrCode, ')
          ..write('bookName: $bookName, ')
          ..write('bookDescrBn: $bookDescrBn, ')
          ..write('bookDescrEn: $bookDescrEn, ')
          ..write('bookDescrUr: $bookDescrUr, ')
          ..write('bookDescrIndo: $bookDescrIndo, ')
          ..write('colorCode: $colorCode, ')
          ..write('writerId: $writerId')
          ..write(')'))
        .toString();
  }
}

class $GradesTable extends Grades with TableInfo<$GradesTable, GradeData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $GradesTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _nameBnMeta = const VerificationMeta('nameBn');
  @override
  late final GeneratedColumn<String> nameBn = GeneratedColumn<String>(
    'name_bn',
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
  static const VerificationMeta _nameEnMeta = const VerificationMeta('nameEn');
  @override
  late final GeneratedColumn<String> nameEn = GeneratedColumn<String>(
    'name_en',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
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
  static const VerificationMeta _nameUrMeta = const VerificationMeta('nameUr');
  @override
  late final GeneratedColumn<String> nameUr = GeneratedColumn<String>(
    'name_ur',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _descriptionUrMeta = const VerificationMeta(
    'descriptionUr',
  );
  @override
  late final GeneratedColumn<String> descriptionUr = GeneratedColumn<String>(
    'description_ur',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _nameIndoMeta = const VerificationMeta(
    'nameIndo',
  );
  @override
  late final GeneratedColumn<String> nameIndo = GeneratedColumn<String>(
    'name_indo',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _descriptionIndoMeta = const VerificationMeta(
    'descriptionIndo',
  );
  @override
  late final GeneratedColumn<String> descriptionIndo = GeneratedColumn<String>(
    'description_indo',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _colorMeta = const VerificationMeta('color');
  @override
  late final GeneratedColumn<String> color = GeneratedColumn<String>(
    'color',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    nameBn,
    descriptionBn,
    nameEn,
    descriptionEn,
    nameUr,
    descriptionUr,
    nameIndo,
    descriptionIndo,
    color,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'grades';
  @override
  VerificationContext validateIntegrity(
    Insertable<GradeData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name_bn')) {
      context.handle(
        _nameBnMeta,
        nameBn.isAcceptableOrUnknown(data['name_bn']!, _nameBnMeta),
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
    if (data.containsKey('name_en')) {
      context.handle(
        _nameEnMeta,
        nameEn.isAcceptableOrUnknown(data['name_en']!, _nameEnMeta),
      );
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
    if (data.containsKey('name_ur')) {
      context.handle(
        _nameUrMeta,
        nameUr.isAcceptableOrUnknown(data['name_ur']!, _nameUrMeta),
      );
    }
    if (data.containsKey('description_ur')) {
      context.handle(
        _descriptionUrMeta,
        descriptionUr.isAcceptableOrUnknown(
          data['description_ur']!,
          _descriptionUrMeta,
        ),
      );
    }
    if (data.containsKey('name_indo')) {
      context.handle(
        _nameIndoMeta,
        nameIndo.isAcceptableOrUnknown(data['name_indo']!, _nameIndoMeta),
      );
    }
    if (data.containsKey('description_indo')) {
      context.handle(
        _descriptionIndoMeta,
        descriptionIndo.isAcceptableOrUnknown(
          data['description_indo']!,
          _descriptionIndoMeta,
        ),
      );
    }
    if (data.containsKey('color')) {
      context.handle(
        _colorMeta,
        color.isAcceptableOrUnknown(data['color']!, _colorMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  GradeData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return GradeData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      nameBn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name_bn'],
      ),
      descriptionBn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description_bn'],
      ),
      nameEn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name_en'],
      ),
      descriptionEn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description_en'],
      ),
      nameUr: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name_ur'],
      ),
      descriptionUr: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description_ur'],
      ),
      nameIndo: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name_indo'],
      ),
      descriptionIndo: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description_indo'],
      ),
      color: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}color'],
      ),
    );
  }

  @override
  $GradesTable createAlias(String alias) {
    return $GradesTable(attachedDatabase, alias);
  }
}

class GradeData extends DataClass implements Insertable<GradeData> {
  final int id;
  final String? nameBn;
  final String? descriptionBn;
  final String? nameEn;
  final String? descriptionEn;
  final String? nameUr;
  final String? descriptionUr;
  final String? nameIndo;
  final String? descriptionIndo;
  final String? color;
  const GradeData({
    required this.id,
    this.nameBn,
    this.descriptionBn,
    this.nameEn,
    this.descriptionEn,
    this.nameUr,
    this.descriptionUr,
    this.nameIndo,
    this.descriptionIndo,
    this.color,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    if (!nullToAbsent || nameBn != null) {
      map['name_bn'] = Variable<String>(nameBn);
    }
    if (!nullToAbsent || descriptionBn != null) {
      map['description_bn'] = Variable<String>(descriptionBn);
    }
    if (!nullToAbsent || nameEn != null) {
      map['name_en'] = Variable<String>(nameEn);
    }
    if (!nullToAbsent || descriptionEn != null) {
      map['description_en'] = Variable<String>(descriptionEn);
    }
    if (!nullToAbsent || nameUr != null) {
      map['name_ur'] = Variable<String>(nameUr);
    }
    if (!nullToAbsent || descriptionUr != null) {
      map['description_ur'] = Variable<String>(descriptionUr);
    }
    if (!nullToAbsent || nameIndo != null) {
      map['name_indo'] = Variable<String>(nameIndo);
    }
    if (!nullToAbsent || descriptionIndo != null) {
      map['description_indo'] = Variable<String>(descriptionIndo);
    }
    if (!nullToAbsent || color != null) {
      map['color'] = Variable<String>(color);
    }
    return map;
  }

  GradesCompanion toCompanion(bool nullToAbsent) {
    return GradesCompanion(
      id: Value(id),
      nameBn: nameBn == null && nullToAbsent
          ? const Value.absent()
          : Value(nameBn),
      descriptionBn: descriptionBn == null && nullToAbsent
          ? const Value.absent()
          : Value(descriptionBn),
      nameEn: nameEn == null && nullToAbsent
          ? const Value.absent()
          : Value(nameEn),
      descriptionEn: descriptionEn == null && nullToAbsent
          ? const Value.absent()
          : Value(descriptionEn),
      nameUr: nameUr == null && nullToAbsent
          ? const Value.absent()
          : Value(nameUr),
      descriptionUr: descriptionUr == null && nullToAbsent
          ? const Value.absent()
          : Value(descriptionUr),
      nameIndo: nameIndo == null && nullToAbsent
          ? const Value.absent()
          : Value(nameIndo),
      descriptionIndo: descriptionIndo == null && nullToAbsent
          ? const Value.absent()
          : Value(descriptionIndo),
      color: color == null && nullToAbsent
          ? const Value.absent()
          : Value(color),
    );
  }

  factory GradeData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return GradeData(
      id: serializer.fromJson<int>(json['id']),
      nameBn: serializer.fromJson<String?>(json['nameBn']),
      descriptionBn: serializer.fromJson<String?>(json['descriptionBn']),
      nameEn: serializer.fromJson<String?>(json['nameEn']),
      descriptionEn: serializer.fromJson<String?>(json['descriptionEn']),
      nameUr: serializer.fromJson<String?>(json['nameUr']),
      descriptionUr: serializer.fromJson<String?>(json['descriptionUr']),
      nameIndo: serializer.fromJson<String?>(json['nameIndo']),
      descriptionIndo: serializer.fromJson<String?>(json['descriptionIndo']),
      color: serializer.fromJson<String?>(json['color']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'nameBn': serializer.toJson<String?>(nameBn),
      'descriptionBn': serializer.toJson<String?>(descriptionBn),
      'nameEn': serializer.toJson<String?>(nameEn),
      'descriptionEn': serializer.toJson<String?>(descriptionEn),
      'nameUr': serializer.toJson<String?>(nameUr),
      'descriptionUr': serializer.toJson<String?>(descriptionUr),
      'nameIndo': serializer.toJson<String?>(nameIndo),
      'descriptionIndo': serializer.toJson<String?>(descriptionIndo),
      'color': serializer.toJson<String?>(color),
    };
  }

  GradeData copyWith({
    int? id,
    Value<String?> nameBn = const Value.absent(),
    Value<String?> descriptionBn = const Value.absent(),
    Value<String?> nameEn = const Value.absent(),
    Value<String?> descriptionEn = const Value.absent(),
    Value<String?> nameUr = const Value.absent(),
    Value<String?> descriptionUr = const Value.absent(),
    Value<String?> nameIndo = const Value.absent(),
    Value<String?> descriptionIndo = const Value.absent(),
    Value<String?> color = const Value.absent(),
  }) => GradeData(
    id: id ?? this.id,
    nameBn: nameBn.present ? nameBn.value : this.nameBn,
    descriptionBn: descriptionBn.present
        ? descriptionBn.value
        : this.descriptionBn,
    nameEn: nameEn.present ? nameEn.value : this.nameEn,
    descriptionEn: descriptionEn.present
        ? descriptionEn.value
        : this.descriptionEn,
    nameUr: nameUr.present ? nameUr.value : this.nameUr,
    descriptionUr: descriptionUr.present
        ? descriptionUr.value
        : this.descriptionUr,
    nameIndo: nameIndo.present ? nameIndo.value : this.nameIndo,
    descriptionIndo: descriptionIndo.present
        ? descriptionIndo.value
        : this.descriptionIndo,
    color: color.present ? color.value : this.color,
  );
  GradeData copyWithCompanion(GradesCompanion data) {
    return GradeData(
      id: data.id.present ? data.id.value : this.id,
      nameBn: data.nameBn.present ? data.nameBn.value : this.nameBn,
      descriptionBn: data.descriptionBn.present
          ? data.descriptionBn.value
          : this.descriptionBn,
      nameEn: data.nameEn.present ? data.nameEn.value : this.nameEn,
      descriptionEn: data.descriptionEn.present
          ? data.descriptionEn.value
          : this.descriptionEn,
      nameUr: data.nameUr.present ? data.nameUr.value : this.nameUr,
      descriptionUr: data.descriptionUr.present
          ? data.descriptionUr.value
          : this.descriptionUr,
      nameIndo: data.nameIndo.present ? data.nameIndo.value : this.nameIndo,
      descriptionIndo: data.descriptionIndo.present
          ? data.descriptionIndo.value
          : this.descriptionIndo,
      color: data.color.present ? data.color.value : this.color,
    );
  }

  @override
  String toString() {
    return (StringBuffer('GradeData(')
          ..write('id: $id, ')
          ..write('nameBn: $nameBn, ')
          ..write('descriptionBn: $descriptionBn, ')
          ..write('nameEn: $nameEn, ')
          ..write('descriptionEn: $descriptionEn, ')
          ..write('nameUr: $nameUr, ')
          ..write('descriptionUr: $descriptionUr, ')
          ..write('nameIndo: $nameIndo, ')
          ..write('descriptionIndo: $descriptionIndo, ')
          ..write('color: $color')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    nameBn,
    descriptionBn,
    nameEn,
    descriptionEn,
    nameUr,
    descriptionUr,
    nameIndo,
    descriptionIndo,
    color,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is GradeData &&
          other.id == this.id &&
          other.nameBn == this.nameBn &&
          other.descriptionBn == this.descriptionBn &&
          other.nameEn == this.nameEn &&
          other.descriptionEn == this.descriptionEn &&
          other.nameUr == this.nameUr &&
          other.descriptionUr == this.descriptionUr &&
          other.nameIndo == this.nameIndo &&
          other.descriptionIndo == this.descriptionIndo &&
          other.color == this.color);
}

class GradesCompanion extends UpdateCompanion<GradeData> {
  final Value<int> id;
  final Value<String?> nameBn;
  final Value<String?> descriptionBn;
  final Value<String?> nameEn;
  final Value<String?> descriptionEn;
  final Value<String?> nameUr;
  final Value<String?> descriptionUr;
  final Value<String?> nameIndo;
  final Value<String?> descriptionIndo;
  final Value<String?> color;
  const GradesCompanion({
    this.id = const Value.absent(),
    this.nameBn = const Value.absent(),
    this.descriptionBn = const Value.absent(),
    this.nameEn = const Value.absent(),
    this.descriptionEn = const Value.absent(),
    this.nameUr = const Value.absent(),
    this.descriptionUr = const Value.absent(),
    this.nameIndo = const Value.absent(),
    this.descriptionIndo = const Value.absent(),
    this.color = const Value.absent(),
  });
  GradesCompanion.insert({
    this.id = const Value.absent(),
    this.nameBn = const Value.absent(),
    this.descriptionBn = const Value.absent(),
    this.nameEn = const Value.absent(),
    this.descriptionEn = const Value.absent(),
    this.nameUr = const Value.absent(),
    this.descriptionUr = const Value.absent(),
    this.nameIndo = const Value.absent(),
    this.descriptionIndo = const Value.absent(),
    this.color = const Value.absent(),
  });
  static Insertable<GradeData> custom({
    Expression<int>? id,
    Expression<String>? nameBn,
    Expression<String>? descriptionBn,
    Expression<String>? nameEn,
    Expression<String>? descriptionEn,
    Expression<String>? nameUr,
    Expression<String>? descriptionUr,
    Expression<String>? nameIndo,
    Expression<String>? descriptionIndo,
    Expression<String>? color,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (nameBn != null) 'name_bn': nameBn,
      if (descriptionBn != null) 'description_bn': descriptionBn,
      if (nameEn != null) 'name_en': nameEn,
      if (descriptionEn != null) 'description_en': descriptionEn,
      if (nameUr != null) 'name_ur': nameUr,
      if (descriptionUr != null) 'description_ur': descriptionUr,
      if (nameIndo != null) 'name_indo': nameIndo,
      if (descriptionIndo != null) 'description_indo': descriptionIndo,
      if (color != null) 'color': color,
    });
  }

  GradesCompanion copyWith({
    Value<int>? id,
    Value<String?>? nameBn,
    Value<String?>? descriptionBn,
    Value<String?>? nameEn,
    Value<String?>? descriptionEn,
    Value<String?>? nameUr,
    Value<String?>? descriptionUr,
    Value<String?>? nameIndo,
    Value<String?>? descriptionIndo,
    Value<String?>? color,
  }) {
    return GradesCompanion(
      id: id ?? this.id,
      nameBn: nameBn ?? this.nameBn,
      descriptionBn: descriptionBn ?? this.descriptionBn,
      nameEn: nameEn ?? this.nameEn,
      descriptionEn: descriptionEn ?? this.descriptionEn,
      nameUr: nameUr ?? this.nameUr,
      descriptionUr: descriptionUr ?? this.descriptionUr,
      nameIndo: nameIndo ?? this.nameIndo,
      descriptionIndo: descriptionIndo ?? this.descriptionIndo,
      color: color ?? this.color,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (nameBn.present) {
      map['name_bn'] = Variable<String>(nameBn.value);
    }
    if (descriptionBn.present) {
      map['description_bn'] = Variable<String>(descriptionBn.value);
    }
    if (nameEn.present) {
      map['name_en'] = Variable<String>(nameEn.value);
    }
    if (descriptionEn.present) {
      map['description_en'] = Variable<String>(descriptionEn.value);
    }
    if (nameUr.present) {
      map['name_ur'] = Variable<String>(nameUr.value);
    }
    if (descriptionUr.present) {
      map['description_ur'] = Variable<String>(descriptionUr.value);
    }
    if (nameIndo.present) {
      map['name_indo'] = Variable<String>(nameIndo.value);
    }
    if (descriptionIndo.present) {
      map['description_indo'] = Variable<String>(descriptionIndo.value);
    }
    if (color.present) {
      map['color'] = Variable<String>(color.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('GradesCompanion(')
          ..write('id: $id, ')
          ..write('nameBn: $nameBn, ')
          ..write('descriptionBn: $descriptionBn, ')
          ..write('nameEn: $nameEn, ')
          ..write('descriptionEn: $descriptionEn, ')
          ..write('nameUr: $nameUr, ')
          ..write('descriptionUr: $descriptionUr, ')
          ..write('nameIndo: $nameIndo, ')
          ..write('descriptionIndo: $descriptionIndo, ')
          ..write('color: $color')
          ..write(')'))
        .toString();
  }
}

class $SubjectwiseCategoriesTable extends SubjectwiseCategories
    with TableInfo<$SubjectwiseCategoriesTable, SubjectwiseCategoryData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SubjectwiseCategoriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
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
  @override
  List<GeneratedColumn> get $columns => [id, title];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'subjectwise_categories';
  @override
  VerificationContext validateIntegrity(
    Insertable<SubjectwiseCategoryData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SubjectwiseCategoryData map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SubjectwiseCategoryData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      ),
    );
  }

  @override
  $SubjectwiseCategoriesTable createAlias(String alias) {
    return $SubjectwiseCategoriesTable(attachedDatabase, alias);
  }
}

class SubjectwiseCategoryData extends DataClass
    implements Insertable<SubjectwiseCategoryData> {
  final int id;
  final String? title;
  const SubjectwiseCategoryData({required this.id, this.title});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    if (!nullToAbsent || title != null) {
      map['title'] = Variable<String>(title);
    }
    return map;
  }

  SubjectwiseCategoriesCompanion toCompanion(bool nullToAbsent) {
    return SubjectwiseCategoriesCompanion(
      id: Value(id),
      title: title == null && nullToAbsent
          ? const Value.absent()
          : Value(title),
    );
  }

  factory SubjectwiseCategoryData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SubjectwiseCategoryData(
      id: serializer.fromJson<int>(json['id']),
      title: serializer.fromJson<String?>(json['title']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'title': serializer.toJson<String?>(title),
    };
  }

  SubjectwiseCategoryData copyWith({
    int? id,
    Value<String?> title = const Value.absent(),
  }) => SubjectwiseCategoryData(
    id: id ?? this.id,
    title: title.present ? title.value : this.title,
  );
  SubjectwiseCategoryData copyWithCompanion(
    SubjectwiseCategoriesCompanion data,
  ) {
    return SubjectwiseCategoryData(
      id: data.id.present ? data.id.value : this.id,
      title: data.title.present ? data.title.value : this.title,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SubjectwiseCategoryData(')
          ..write('id: $id, ')
          ..write('title: $title')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, title);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SubjectwiseCategoryData &&
          other.id == this.id &&
          other.title == this.title);
}

class SubjectwiseCategoriesCompanion
    extends UpdateCompanion<SubjectwiseCategoryData> {
  final Value<int> id;
  final Value<String?> title;
  const SubjectwiseCategoriesCompanion({
    this.id = const Value.absent(),
    this.title = const Value.absent(),
  });
  SubjectwiseCategoriesCompanion.insert({
    this.id = const Value.absent(),
    this.title = const Value.absent(),
  });
  static Insertable<SubjectwiseCategoryData> custom({
    Expression<int>? id,
    Expression<String>? title,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (title != null) 'title': title,
    });
  }

  SubjectwiseCategoriesCompanion copyWith({
    Value<int>? id,
    Value<String?>? title,
  }) {
    return SubjectwiseCategoriesCompanion(
      id: id ?? this.id,
      title: title ?? this.title,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SubjectwiseCategoriesCompanion(')
          ..write('id: $id, ')
          ..write('title: $title')
          ..write(')'))
        .toString();
  }
}

class $SubjectwiseSubcategoriesTable extends SubjectwiseSubcategories
    with TableInfo<$SubjectwiseSubcategoriesTable, SubjectwiseSubcategoryData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SubjectwiseSubcategoriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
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
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [id, catId, title];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'subjectwise_subcategories';
  @override
  VerificationContext validateIntegrity(
    Insertable<SubjectwiseSubcategoryData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('cat_id')) {
      context.handle(
        _catIdMeta,
        catId.isAcceptableOrUnknown(data['cat_id']!, _catIdMeta),
      );
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SubjectwiseSubcategoryData map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SubjectwiseSubcategoryData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      catId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}cat_id'],
      ),
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      ),
    );
  }

  @override
  $SubjectwiseSubcategoriesTable createAlias(String alias) {
    return $SubjectwiseSubcategoriesTable(attachedDatabase, alias);
  }
}

class SubjectwiseSubcategoryData extends DataClass
    implements Insertable<SubjectwiseSubcategoryData> {
  final int id;
  final int? catId;
  final String? title;
  const SubjectwiseSubcategoryData({required this.id, this.catId, this.title});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    if (!nullToAbsent || catId != null) {
      map['cat_id'] = Variable<int>(catId);
    }
    if (!nullToAbsent || title != null) {
      map['title'] = Variable<String>(title);
    }
    return map;
  }

  SubjectwiseSubcategoriesCompanion toCompanion(bool nullToAbsent) {
    return SubjectwiseSubcategoriesCompanion(
      id: Value(id),
      catId: catId == null && nullToAbsent
          ? const Value.absent()
          : Value(catId),
      title: title == null && nullToAbsent
          ? const Value.absent()
          : Value(title),
    );
  }

  factory SubjectwiseSubcategoryData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SubjectwiseSubcategoryData(
      id: serializer.fromJson<int>(json['id']),
      catId: serializer.fromJson<int?>(json['catId']),
      title: serializer.fromJson<String?>(json['title']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'catId': serializer.toJson<int?>(catId),
      'title': serializer.toJson<String?>(title),
    };
  }

  SubjectwiseSubcategoryData copyWith({
    int? id,
    Value<int?> catId = const Value.absent(),
    Value<String?> title = const Value.absent(),
  }) => SubjectwiseSubcategoryData(
    id: id ?? this.id,
    catId: catId.present ? catId.value : this.catId,
    title: title.present ? title.value : this.title,
  );
  SubjectwiseSubcategoryData copyWithCompanion(
    SubjectwiseSubcategoriesCompanion data,
  ) {
    return SubjectwiseSubcategoryData(
      id: data.id.present ? data.id.value : this.id,
      catId: data.catId.present ? data.catId.value : this.catId,
      title: data.title.present ? data.title.value : this.title,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SubjectwiseSubcategoryData(')
          ..write('id: $id, ')
          ..write('catId: $catId, ')
          ..write('title: $title')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, catId, title);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SubjectwiseSubcategoryData &&
          other.id == this.id &&
          other.catId == this.catId &&
          other.title == this.title);
}

class SubjectwiseSubcategoriesCompanion
    extends UpdateCompanion<SubjectwiseSubcategoryData> {
  final Value<int> id;
  final Value<int?> catId;
  final Value<String?> title;
  const SubjectwiseSubcategoriesCompanion({
    this.id = const Value.absent(),
    this.catId = const Value.absent(),
    this.title = const Value.absent(),
  });
  SubjectwiseSubcategoriesCompanion.insert({
    this.id = const Value.absent(),
    this.catId = const Value.absent(),
    this.title = const Value.absent(),
  });
  static Insertable<SubjectwiseSubcategoryData> custom({
    Expression<int>? id,
    Expression<int>? catId,
    Expression<String>? title,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (catId != null) 'cat_id': catId,
      if (title != null) 'title': title,
    });
  }

  SubjectwiseSubcategoriesCompanion copyWith({
    Value<int>? id,
    Value<int?>? catId,
    Value<String?>? title,
  }) {
    return SubjectwiseSubcategoriesCompanion(
      id: id ?? this.id,
      catId: catId ?? this.catId,
      title: title ?? this.title,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (catId.present) {
      map['cat_id'] = Variable<int>(catId.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SubjectwiseSubcategoriesCompanion(')
          ..write('id: $id, ')
          ..write('catId: $catId, ')
          ..write('title: $title')
          ..write(')'))
        .toString();
  }
}

class $SubjectwiseHadithsTable extends SubjectwiseHadiths
    with TableInfo<$SubjectwiseHadithsTable, SubjectwiseHadithData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SubjectwiseHadithsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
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
  static const VerificationMeta _bookIdMeta = const VerificationMeta('bookId');
  @override
  late final GeneratedColumn<int> bookId = GeneratedColumn<int>(
    'book_id',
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
    id,
    catId,
    subcatId,
    bookId,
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
  static const String $name = 'subjectwise_hadiths';
  @override
  VerificationContext validateIntegrity(
    Insertable<SubjectwiseHadithData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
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
    if (data.containsKey('book_id')) {
      context.handle(
        _bookIdMeta,
        bookId.isAcceptableOrUnknown(data['book_id']!, _bookIdMeta),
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
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SubjectwiseHadithData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SubjectwiseHadithData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      catId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}cat_id'],
      ),
      subcatId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}subcat_id'],
      ),
      bookId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}book_id'],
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
  $SubjectwiseHadithsTable createAlias(String alias) {
    return $SubjectwiseHadithsTable(attachedDatabase, alias);
  }
}

class SubjectwiseHadithData extends DataClass
    implements Insertable<SubjectwiseHadithData> {
  final int id;
  final int? catId;
  final int? subcatId;
  final int? bookId;
  final int? hadithId;
  final String? narrator;
  final String? content;
  final String? ar;
  final String? arDiacless;
  final String? note;
  final int? gradeId;
  const SubjectwiseHadithData({
    required this.id,
    this.catId,
    this.subcatId,
    this.bookId,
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
    map['id'] = Variable<int>(id);
    if (!nullToAbsent || catId != null) {
      map['cat_id'] = Variable<int>(catId);
    }
    if (!nullToAbsent || subcatId != null) {
      map['subcat_id'] = Variable<int>(subcatId);
    }
    if (!nullToAbsent || bookId != null) {
      map['book_id'] = Variable<int>(bookId);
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

  SubjectwiseHadithsCompanion toCompanion(bool nullToAbsent) {
    return SubjectwiseHadithsCompanion(
      id: Value(id),
      catId: catId == null && nullToAbsent
          ? const Value.absent()
          : Value(catId),
      subcatId: subcatId == null && nullToAbsent
          ? const Value.absent()
          : Value(subcatId),
      bookId: bookId == null && nullToAbsent
          ? const Value.absent()
          : Value(bookId),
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

  factory SubjectwiseHadithData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SubjectwiseHadithData(
      id: serializer.fromJson<int>(json['id']),
      catId: serializer.fromJson<int?>(json['catId']),
      subcatId: serializer.fromJson<int?>(json['subcatId']),
      bookId: serializer.fromJson<int?>(json['bookId']),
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
      'id': serializer.toJson<int>(id),
      'catId': serializer.toJson<int?>(catId),
      'subcatId': serializer.toJson<int?>(subcatId),
      'bookId': serializer.toJson<int?>(bookId),
      'hadithId': serializer.toJson<int?>(hadithId),
      'narrator': serializer.toJson<String?>(narrator),
      'content': serializer.toJson<String?>(content),
      'ar': serializer.toJson<String?>(ar),
      'arDiacless': serializer.toJson<String?>(arDiacless),
      'note': serializer.toJson<String?>(note),
      'gradeId': serializer.toJson<int?>(gradeId),
    };
  }

  SubjectwiseHadithData copyWith({
    int? id,
    Value<int?> catId = const Value.absent(),
    Value<int?> subcatId = const Value.absent(),
    Value<int?> bookId = const Value.absent(),
    Value<int?> hadithId = const Value.absent(),
    Value<String?> narrator = const Value.absent(),
    Value<String?> content = const Value.absent(),
    Value<String?> ar = const Value.absent(),
    Value<String?> arDiacless = const Value.absent(),
    Value<String?> note = const Value.absent(),
    Value<int?> gradeId = const Value.absent(),
  }) => SubjectwiseHadithData(
    id: id ?? this.id,
    catId: catId.present ? catId.value : this.catId,
    subcatId: subcatId.present ? subcatId.value : this.subcatId,
    bookId: bookId.present ? bookId.value : this.bookId,
    hadithId: hadithId.present ? hadithId.value : this.hadithId,
    narrator: narrator.present ? narrator.value : this.narrator,
    content: content.present ? content.value : this.content,
    ar: ar.present ? ar.value : this.ar,
    arDiacless: arDiacless.present ? arDiacless.value : this.arDiacless,
    note: note.present ? note.value : this.note,
    gradeId: gradeId.present ? gradeId.value : this.gradeId,
  );
  SubjectwiseHadithData copyWithCompanion(SubjectwiseHadithsCompanion data) {
    return SubjectwiseHadithData(
      id: data.id.present ? data.id.value : this.id,
      catId: data.catId.present ? data.catId.value : this.catId,
      subcatId: data.subcatId.present ? data.subcatId.value : this.subcatId,
      bookId: data.bookId.present ? data.bookId.value : this.bookId,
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
    return (StringBuffer('SubjectwiseHadithData(')
          ..write('id: $id, ')
          ..write('catId: $catId, ')
          ..write('subcatId: $subcatId, ')
          ..write('bookId: $bookId, ')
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
    id,
    catId,
    subcatId,
    bookId,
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
      (other is SubjectwiseHadithData &&
          other.id == this.id &&
          other.catId == this.catId &&
          other.subcatId == this.subcatId &&
          other.bookId == this.bookId &&
          other.hadithId == this.hadithId &&
          other.narrator == this.narrator &&
          other.content == this.content &&
          other.ar == this.ar &&
          other.arDiacless == this.arDiacless &&
          other.note == this.note &&
          other.gradeId == this.gradeId);
}

class SubjectwiseHadithsCompanion
    extends UpdateCompanion<SubjectwiseHadithData> {
  final Value<int> id;
  final Value<int?> catId;
  final Value<int?> subcatId;
  final Value<int?> bookId;
  final Value<int?> hadithId;
  final Value<String?> narrator;
  final Value<String?> content;
  final Value<String?> ar;
  final Value<String?> arDiacless;
  final Value<String?> note;
  final Value<int?> gradeId;
  const SubjectwiseHadithsCompanion({
    this.id = const Value.absent(),
    this.catId = const Value.absent(),
    this.subcatId = const Value.absent(),
    this.bookId = const Value.absent(),
    this.hadithId = const Value.absent(),
    this.narrator = const Value.absent(),
    this.content = const Value.absent(),
    this.ar = const Value.absent(),
    this.arDiacless = const Value.absent(),
    this.note = const Value.absent(),
    this.gradeId = const Value.absent(),
  });
  SubjectwiseHadithsCompanion.insert({
    this.id = const Value.absent(),
    this.catId = const Value.absent(),
    this.subcatId = const Value.absent(),
    this.bookId = const Value.absent(),
    this.hadithId = const Value.absent(),
    this.narrator = const Value.absent(),
    this.content = const Value.absent(),
    this.ar = const Value.absent(),
    this.arDiacless = const Value.absent(),
    this.note = const Value.absent(),
    this.gradeId = const Value.absent(),
  });
  static Insertable<SubjectwiseHadithData> custom({
    Expression<int>? id,
    Expression<int>? catId,
    Expression<int>? subcatId,
    Expression<int>? bookId,
    Expression<int>? hadithId,
    Expression<String>? narrator,
    Expression<String>? content,
    Expression<String>? ar,
    Expression<String>? arDiacless,
    Expression<String>? note,
    Expression<int>? gradeId,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (catId != null) 'cat_id': catId,
      if (subcatId != null) 'subcat_id': subcatId,
      if (bookId != null) 'book_id': bookId,
      if (hadithId != null) 'hadith_id': hadithId,
      if (narrator != null) 'narrator': narrator,
      if (content != null) 'content': content,
      if (ar != null) 'ar': ar,
      if (arDiacless != null) 'ar_diacless': arDiacless,
      if (note != null) 'note': note,
      if (gradeId != null) 'grade_id': gradeId,
    });
  }

  SubjectwiseHadithsCompanion copyWith({
    Value<int>? id,
    Value<int?>? catId,
    Value<int?>? subcatId,
    Value<int?>? bookId,
    Value<int?>? hadithId,
    Value<String?>? narrator,
    Value<String?>? content,
    Value<String?>? ar,
    Value<String?>? arDiacless,
    Value<String?>? note,
    Value<int?>? gradeId,
  }) {
    return SubjectwiseHadithsCompanion(
      id: id ?? this.id,
      catId: catId ?? this.catId,
      subcatId: subcatId ?? this.subcatId,
      bookId: bookId ?? this.bookId,
      hadithId: hadithId ?? this.hadithId,
      narrator: narrator ?? this.narrator,
      content: content ?? this.content,
      ar: ar ?? this.ar,
      arDiacless: arDiacless ?? this.arDiacless,
      note: note ?? this.note,
      gradeId: gradeId ?? this.gradeId,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (catId.present) {
      map['cat_id'] = Variable<int>(catId.value);
    }
    if (subcatId.present) {
      map['subcat_id'] = Variable<int>(subcatId.value);
    }
    if (bookId.present) {
      map['book_id'] = Variable<int>(bookId.value);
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
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SubjectwiseHadithsCompanion(')
          ..write('id: $id, ')
          ..write('catId: $catId, ')
          ..write('subcatId: $subcatId, ')
          ..write('bookId: $bookId, ')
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
}

class $WritersTable extends Writers with TableInfo<$WritersTable, WriterData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $WritersTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _nameBnMeta = const VerificationMeta('nameBn');
  @override
  late final GeneratedColumn<String> nameBn = GeneratedColumn<String>(
    'name_bn',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _desBnMeta = const VerificationMeta('desBn');
  @override
  late final GeneratedColumn<String> desBn = GeneratedColumn<String>(
    'des_bn',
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
  static const VerificationMeta _desEnMeta = const VerificationMeta('desEn');
  @override
  late final GeneratedColumn<String> desEn = GeneratedColumn<String>(
    'des_en',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _nameUrMeta = const VerificationMeta('nameUr');
  @override
  late final GeneratedColumn<String> nameUr = GeneratedColumn<String>(
    'name_ur',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _desUrMeta = const VerificationMeta('desUr');
  @override
  late final GeneratedColumn<String> desUr = GeneratedColumn<String>(
    'des_ur',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _nameIndoMeta = const VerificationMeta(
    'nameIndo',
  );
  @override
  late final GeneratedColumn<String> nameIndo = GeneratedColumn<String>(
    'name_indo',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _desIndoMeta = const VerificationMeta(
    'desIndo',
  );
  @override
  late final GeneratedColumn<String> desIndo = GeneratedColumn<String>(
    'des_indo',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    nameBn,
    desBn,
    nameEn,
    desEn,
    nameUr,
    desUr,
    nameIndo,
    desIndo,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'writers';
  @override
  VerificationContext validateIntegrity(
    Insertable<WriterData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name_bn')) {
      context.handle(
        _nameBnMeta,
        nameBn.isAcceptableOrUnknown(data['name_bn']!, _nameBnMeta),
      );
    }
    if (data.containsKey('des_bn')) {
      context.handle(
        _desBnMeta,
        desBn.isAcceptableOrUnknown(data['des_bn']!, _desBnMeta),
      );
    }
    if (data.containsKey('name_en')) {
      context.handle(
        _nameEnMeta,
        nameEn.isAcceptableOrUnknown(data['name_en']!, _nameEnMeta),
      );
    }
    if (data.containsKey('des_en')) {
      context.handle(
        _desEnMeta,
        desEn.isAcceptableOrUnknown(data['des_en']!, _desEnMeta),
      );
    }
    if (data.containsKey('name_ur')) {
      context.handle(
        _nameUrMeta,
        nameUr.isAcceptableOrUnknown(data['name_ur']!, _nameUrMeta),
      );
    }
    if (data.containsKey('des_ur')) {
      context.handle(
        _desUrMeta,
        desUr.isAcceptableOrUnknown(data['des_ur']!, _desUrMeta),
      );
    }
    if (data.containsKey('name_indo')) {
      context.handle(
        _nameIndoMeta,
        nameIndo.isAcceptableOrUnknown(data['name_indo']!, _nameIndoMeta),
      );
    }
    if (data.containsKey('des_indo')) {
      context.handle(
        _desIndoMeta,
        desIndo.isAcceptableOrUnknown(data['des_indo']!, _desIndoMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  WriterData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return WriterData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      nameBn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name_bn'],
      ),
      desBn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}des_bn'],
      ),
      nameEn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name_en'],
      ),
      desEn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}des_en'],
      ),
      nameUr: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name_ur'],
      ),
      desUr: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}des_ur'],
      ),
      nameIndo: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name_indo'],
      ),
      desIndo: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}des_indo'],
      ),
    );
  }

  @override
  $WritersTable createAlias(String alias) {
    return $WritersTable(attachedDatabase, alias);
  }
}

class WriterData extends DataClass implements Insertable<WriterData> {
  final int id;
  final String? nameBn;
  final String? desBn;
  final String? nameEn;
  final String? desEn;
  final String? nameUr;
  final String? desUr;
  final String? nameIndo;
  final String? desIndo;
  const WriterData({
    required this.id,
    this.nameBn,
    this.desBn,
    this.nameEn,
    this.desEn,
    this.nameUr,
    this.desUr,
    this.nameIndo,
    this.desIndo,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    if (!nullToAbsent || nameBn != null) {
      map['name_bn'] = Variable<String>(nameBn);
    }
    if (!nullToAbsent || desBn != null) {
      map['des_bn'] = Variable<String>(desBn);
    }
    if (!nullToAbsent || nameEn != null) {
      map['name_en'] = Variable<String>(nameEn);
    }
    if (!nullToAbsent || desEn != null) {
      map['des_en'] = Variable<String>(desEn);
    }
    if (!nullToAbsent || nameUr != null) {
      map['name_ur'] = Variable<String>(nameUr);
    }
    if (!nullToAbsent || desUr != null) {
      map['des_ur'] = Variable<String>(desUr);
    }
    if (!nullToAbsent || nameIndo != null) {
      map['name_indo'] = Variable<String>(nameIndo);
    }
    if (!nullToAbsent || desIndo != null) {
      map['des_indo'] = Variable<String>(desIndo);
    }
    return map;
  }

  WritersCompanion toCompanion(bool nullToAbsent) {
    return WritersCompanion(
      id: Value(id),
      nameBn: nameBn == null && nullToAbsent
          ? const Value.absent()
          : Value(nameBn),
      desBn: desBn == null && nullToAbsent
          ? const Value.absent()
          : Value(desBn),
      nameEn: nameEn == null && nullToAbsent
          ? const Value.absent()
          : Value(nameEn),
      desEn: desEn == null && nullToAbsent
          ? const Value.absent()
          : Value(desEn),
      nameUr: nameUr == null && nullToAbsent
          ? const Value.absent()
          : Value(nameUr),
      desUr: desUr == null && nullToAbsent
          ? const Value.absent()
          : Value(desUr),
      nameIndo: nameIndo == null && nullToAbsent
          ? const Value.absent()
          : Value(nameIndo),
      desIndo: desIndo == null && nullToAbsent
          ? const Value.absent()
          : Value(desIndo),
    );
  }

  factory WriterData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return WriterData(
      id: serializer.fromJson<int>(json['id']),
      nameBn: serializer.fromJson<String?>(json['nameBn']),
      desBn: serializer.fromJson<String?>(json['desBn']),
      nameEn: serializer.fromJson<String?>(json['nameEn']),
      desEn: serializer.fromJson<String?>(json['desEn']),
      nameUr: serializer.fromJson<String?>(json['nameUr']),
      desUr: serializer.fromJson<String?>(json['desUr']),
      nameIndo: serializer.fromJson<String?>(json['nameIndo']),
      desIndo: serializer.fromJson<String?>(json['desIndo']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'nameBn': serializer.toJson<String?>(nameBn),
      'desBn': serializer.toJson<String?>(desBn),
      'nameEn': serializer.toJson<String?>(nameEn),
      'desEn': serializer.toJson<String?>(desEn),
      'nameUr': serializer.toJson<String?>(nameUr),
      'desUr': serializer.toJson<String?>(desUr),
      'nameIndo': serializer.toJson<String?>(nameIndo),
      'desIndo': serializer.toJson<String?>(desIndo),
    };
  }

  WriterData copyWith({
    int? id,
    Value<String?> nameBn = const Value.absent(),
    Value<String?> desBn = const Value.absent(),
    Value<String?> nameEn = const Value.absent(),
    Value<String?> desEn = const Value.absent(),
    Value<String?> nameUr = const Value.absent(),
    Value<String?> desUr = const Value.absent(),
    Value<String?> nameIndo = const Value.absent(),
    Value<String?> desIndo = const Value.absent(),
  }) => WriterData(
    id: id ?? this.id,
    nameBn: nameBn.present ? nameBn.value : this.nameBn,
    desBn: desBn.present ? desBn.value : this.desBn,
    nameEn: nameEn.present ? nameEn.value : this.nameEn,
    desEn: desEn.present ? desEn.value : this.desEn,
    nameUr: nameUr.present ? nameUr.value : this.nameUr,
    desUr: desUr.present ? desUr.value : this.desUr,
    nameIndo: nameIndo.present ? nameIndo.value : this.nameIndo,
    desIndo: desIndo.present ? desIndo.value : this.desIndo,
  );
  WriterData copyWithCompanion(WritersCompanion data) {
    return WriterData(
      id: data.id.present ? data.id.value : this.id,
      nameBn: data.nameBn.present ? data.nameBn.value : this.nameBn,
      desBn: data.desBn.present ? data.desBn.value : this.desBn,
      nameEn: data.nameEn.present ? data.nameEn.value : this.nameEn,
      desEn: data.desEn.present ? data.desEn.value : this.desEn,
      nameUr: data.nameUr.present ? data.nameUr.value : this.nameUr,
      desUr: data.desUr.present ? data.desUr.value : this.desUr,
      nameIndo: data.nameIndo.present ? data.nameIndo.value : this.nameIndo,
      desIndo: data.desIndo.present ? data.desIndo.value : this.desIndo,
    );
  }

  @override
  String toString() {
    return (StringBuffer('WriterData(')
          ..write('id: $id, ')
          ..write('nameBn: $nameBn, ')
          ..write('desBn: $desBn, ')
          ..write('nameEn: $nameEn, ')
          ..write('desEn: $desEn, ')
          ..write('nameUr: $nameUr, ')
          ..write('desUr: $desUr, ')
          ..write('nameIndo: $nameIndo, ')
          ..write('desIndo: $desIndo')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    nameBn,
    desBn,
    nameEn,
    desEn,
    nameUr,
    desUr,
    nameIndo,
    desIndo,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is WriterData &&
          other.id == this.id &&
          other.nameBn == this.nameBn &&
          other.desBn == this.desBn &&
          other.nameEn == this.nameEn &&
          other.desEn == this.desEn &&
          other.nameUr == this.nameUr &&
          other.desUr == this.desUr &&
          other.nameIndo == this.nameIndo &&
          other.desIndo == this.desIndo);
}

class WritersCompanion extends UpdateCompanion<WriterData> {
  final Value<int> id;
  final Value<String?> nameBn;
  final Value<String?> desBn;
  final Value<String?> nameEn;
  final Value<String?> desEn;
  final Value<String?> nameUr;
  final Value<String?> desUr;
  final Value<String?> nameIndo;
  final Value<String?> desIndo;
  const WritersCompanion({
    this.id = const Value.absent(),
    this.nameBn = const Value.absent(),
    this.desBn = const Value.absent(),
    this.nameEn = const Value.absent(),
    this.desEn = const Value.absent(),
    this.nameUr = const Value.absent(),
    this.desUr = const Value.absent(),
    this.nameIndo = const Value.absent(),
    this.desIndo = const Value.absent(),
  });
  WritersCompanion.insert({
    this.id = const Value.absent(),
    this.nameBn = const Value.absent(),
    this.desBn = const Value.absent(),
    this.nameEn = const Value.absent(),
    this.desEn = const Value.absent(),
    this.nameUr = const Value.absent(),
    this.desUr = const Value.absent(),
    this.nameIndo = const Value.absent(),
    this.desIndo = const Value.absent(),
  });
  static Insertable<WriterData> custom({
    Expression<int>? id,
    Expression<String>? nameBn,
    Expression<String>? desBn,
    Expression<String>? nameEn,
    Expression<String>? desEn,
    Expression<String>? nameUr,
    Expression<String>? desUr,
    Expression<String>? nameIndo,
    Expression<String>? desIndo,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (nameBn != null) 'name_bn': nameBn,
      if (desBn != null) 'des_bn': desBn,
      if (nameEn != null) 'name_en': nameEn,
      if (desEn != null) 'des_en': desEn,
      if (nameUr != null) 'name_ur': nameUr,
      if (desUr != null) 'des_ur': desUr,
      if (nameIndo != null) 'name_indo': nameIndo,
      if (desIndo != null) 'des_indo': desIndo,
    });
  }

  WritersCompanion copyWith({
    Value<int>? id,
    Value<String?>? nameBn,
    Value<String?>? desBn,
    Value<String?>? nameEn,
    Value<String?>? desEn,
    Value<String?>? nameUr,
    Value<String?>? desUr,
    Value<String?>? nameIndo,
    Value<String?>? desIndo,
  }) {
    return WritersCompanion(
      id: id ?? this.id,
      nameBn: nameBn ?? this.nameBn,
      desBn: desBn ?? this.desBn,
      nameEn: nameEn ?? this.nameEn,
      desEn: desEn ?? this.desEn,
      nameUr: nameUr ?? this.nameUr,
      desUr: desUr ?? this.desUr,
      nameIndo: nameIndo ?? this.nameIndo,
      desIndo: desIndo ?? this.desIndo,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (nameBn.present) {
      map['name_bn'] = Variable<String>(nameBn.value);
    }
    if (desBn.present) {
      map['des_bn'] = Variable<String>(desBn.value);
    }
    if (nameEn.present) {
      map['name_en'] = Variable<String>(nameEn.value);
    }
    if (desEn.present) {
      map['des_en'] = Variable<String>(desEn.value);
    }
    if (nameUr.present) {
      map['name_ur'] = Variable<String>(nameUr.value);
    }
    if (desUr.present) {
      map['des_ur'] = Variable<String>(desUr.value);
    }
    if (nameIndo.present) {
      map['name_indo'] = Variable<String>(nameIndo.value);
    }
    if (desIndo.present) {
      map['des_indo'] = Variable<String>(desIndo.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('WritersCompanion(')
          ..write('id: $id, ')
          ..write('nameBn: $nameBn, ')
          ..write('desBn: $desBn, ')
          ..write('nameEn: $nameEn, ')
          ..write('desEn: $desEn, ')
          ..write('nameUr: $nameUr, ')
          ..write('desUr: $desUr, ')
          ..write('nameIndo: $nameIndo, ')
          ..write('desIndo: $desIndo')
          ..write(')'))
        .toString();
  }
}

abstract class _$HadithDatabase extends GeneratedDatabase {
  _$HadithDatabase(QueryExecutor e) : super(e);
  $HadithDatabaseManager get managers => $HadithDatabaseManager(this);
  late final $BooksTable books = $BooksTable(this);
  late final $GradesTable grades = $GradesTable(this);
  late final $SubjectwiseCategoriesTable subjectwiseCategories =
      $SubjectwiseCategoriesTable(this);
  late final $SubjectwiseSubcategoriesTable subjectwiseSubcategories =
      $SubjectwiseSubcategoriesTable(this);
  late final $SubjectwiseHadithsTable subjectwiseHadiths =
      $SubjectwiseHadithsTable(this);
  late final $WritersTable writers = $WritersTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    books,
    grades,
    subjectwiseCategories,
    subjectwiseSubcategories,
    subjectwiseHadiths,
    writers,
  ];
}

typedef $$BooksTableCreateCompanionBuilder =
    BooksCompanion Function({
      Value<int> id,
      Value<String?> titleBn,
      Value<String?> titleEn,
      Value<String?> titleUr,
      Value<String?> titleIndo,
      Value<String?> titleAr,
      Value<int> numberOfHadisBn,
      Value<int> numberOfHadisEn,
      Value<int> numberOfHadisUr,
      Value<int> numberOfHadisIndo,
      Value<int> numberOfChapters,
      Value<String?> abvrCode,
      Value<String?> bookName,
      Value<String?> bookDescrBn,
      Value<String?> bookDescrEn,
      Value<String?> bookDescrUr,
      Value<String?> bookDescrIndo,
      Value<String?> colorCode,
      Value<int?> writerId,
    });
typedef $$BooksTableUpdateCompanionBuilder =
    BooksCompanion Function({
      Value<int> id,
      Value<String?> titleBn,
      Value<String?> titleEn,
      Value<String?> titleUr,
      Value<String?> titleIndo,
      Value<String?> titleAr,
      Value<int> numberOfHadisBn,
      Value<int> numberOfHadisEn,
      Value<int> numberOfHadisUr,
      Value<int> numberOfHadisIndo,
      Value<int> numberOfChapters,
      Value<String?> abvrCode,
      Value<String?> bookName,
      Value<String?> bookDescrBn,
      Value<String?> bookDescrEn,
      Value<String?> bookDescrUr,
      Value<String?> bookDescrIndo,
      Value<String?> colorCode,
      Value<int?> writerId,
    });

class $$BooksTableFilterComposer
    extends Composer<_$HadithDatabase, $BooksTable> {
  $$BooksTableFilterComposer({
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

  ColumnFilters<String> get titleBn => $composableBuilder(
    column: $table.titleBn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get titleEn => $composableBuilder(
    column: $table.titleEn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get titleUr => $composableBuilder(
    column: $table.titleUr,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get titleIndo => $composableBuilder(
    column: $table.titleIndo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get titleAr => $composableBuilder(
    column: $table.titleAr,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get numberOfHadisBn => $composableBuilder(
    column: $table.numberOfHadisBn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get numberOfHadisEn => $composableBuilder(
    column: $table.numberOfHadisEn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get numberOfHadisUr => $composableBuilder(
    column: $table.numberOfHadisUr,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get numberOfHadisIndo => $composableBuilder(
    column: $table.numberOfHadisIndo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get numberOfChapters => $composableBuilder(
    column: $table.numberOfChapters,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get abvrCode => $composableBuilder(
    column: $table.abvrCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get bookName => $composableBuilder(
    column: $table.bookName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get bookDescrBn => $composableBuilder(
    column: $table.bookDescrBn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get bookDescrEn => $composableBuilder(
    column: $table.bookDescrEn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get bookDescrUr => $composableBuilder(
    column: $table.bookDescrUr,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get bookDescrIndo => $composableBuilder(
    column: $table.bookDescrIndo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get colorCode => $composableBuilder(
    column: $table.colorCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get writerId => $composableBuilder(
    column: $table.writerId,
    builder: (column) => ColumnFilters(column),
  );
}

class $$BooksTableOrderingComposer
    extends Composer<_$HadithDatabase, $BooksTable> {
  $$BooksTableOrderingComposer({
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

  ColumnOrderings<String> get titleBn => $composableBuilder(
    column: $table.titleBn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get titleEn => $composableBuilder(
    column: $table.titleEn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get titleUr => $composableBuilder(
    column: $table.titleUr,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get titleIndo => $composableBuilder(
    column: $table.titleIndo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get titleAr => $composableBuilder(
    column: $table.titleAr,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get numberOfHadisBn => $composableBuilder(
    column: $table.numberOfHadisBn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get numberOfHadisEn => $composableBuilder(
    column: $table.numberOfHadisEn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get numberOfHadisUr => $composableBuilder(
    column: $table.numberOfHadisUr,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get numberOfHadisIndo => $composableBuilder(
    column: $table.numberOfHadisIndo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get numberOfChapters => $composableBuilder(
    column: $table.numberOfChapters,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get abvrCode => $composableBuilder(
    column: $table.abvrCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get bookName => $composableBuilder(
    column: $table.bookName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get bookDescrBn => $composableBuilder(
    column: $table.bookDescrBn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get bookDescrEn => $composableBuilder(
    column: $table.bookDescrEn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get bookDescrUr => $composableBuilder(
    column: $table.bookDescrUr,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get bookDescrIndo => $composableBuilder(
    column: $table.bookDescrIndo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get colorCode => $composableBuilder(
    column: $table.colorCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get writerId => $composableBuilder(
    column: $table.writerId,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$BooksTableAnnotationComposer
    extends Composer<_$HadithDatabase, $BooksTable> {
  $$BooksTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get titleBn =>
      $composableBuilder(column: $table.titleBn, builder: (column) => column);

  GeneratedColumn<String> get titleEn =>
      $composableBuilder(column: $table.titleEn, builder: (column) => column);

  GeneratedColumn<String> get titleUr =>
      $composableBuilder(column: $table.titleUr, builder: (column) => column);

  GeneratedColumn<String> get titleIndo =>
      $composableBuilder(column: $table.titleIndo, builder: (column) => column);

  GeneratedColumn<String> get titleAr =>
      $composableBuilder(column: $table.titleAr, builder: (column) => column);

  GeneratedColumn<int> get numberOfHadisBn => $composableBuilder(
    column: $table.numberOfHadisBn,
    builder: (column) => column,
  );

  GeneratedColumn<int> get numberOfHadisEn => $composableBuilder(
    column: $table.numberOfHadisEn,
    builder: (column) => column,
  );

  GeneratedColumn<int> get numberOfHadisUr => $composableBuilder(
    column: $table.numberOfHadisUr,
    builder: (column) => column,
  );

  GeneratedColumn<int> get numberOfHadisIndo => $composableBuilder(
    column: $table.numberOfHadisIndo,
    builder: (column) => column,
  );

  GeneratedColumn<int> get numberOfChapters => $composableBuilder(
    column: $table.numberOfChapters,
    builder: (column) => column,
  );

  GeneratedColumn<String> get abvrCode =>
      $composableBuilder(column: $table.abvrCode, builder: (column) => column);

  GeneratedColumn<String> get bookName =>
      $composableBuilder(column: $table.bookName, builder: (column) => column);

  GeneratedColumn<String> get bookDescrBn => $composableBuilder(
    column: $table.bookDescrBn,
    builder: (column) => column,
  );

  GeneratedColumn<String> get bookDescrEn => $composableBuilder(
    column: $table.bookDescrEn,
    builder: (column) => column,
  );

  GeneratedColumn<String> get bookDescrUr => $composableBuilder(
    column: $table.bookDescrUr,
    builder: (column) => column,
  );

  GeneratedColumn<String> get bookDescrIndo => $composableBuilder(
    column: $table.bookDescrIndo,
    builder: (column) => column,
  );

  GeneratedColumn<String> get colorCode =>
      $composableBuilder(column: $table.colorCode, builder: (column) => column);

  GeneratedColumn<int> get writerId =>
      $composableBuilder(column: $table.writerId, builder: (column) => column);
}

class $$BooksTableTableManager
    extends
        RootTableManager<
          _$HadithDatabase,
          $BooksTable,
          BookData,
          $$BooksTableFilterComposer,
          $$BooksTableOrderingComposer,
          $$BooksTableAnnotationComposer,
          $$BooksTableCreateCompanionBuilder,
          $$BooksTableUpdateCompanionBuilder,
          (BookData, BaseReferences<_$HadithDatabase, $BooksTable, BookData>),
          BookData,
          PrefetchHooks Function()
        > {
  $$BooksTableTableManager(_$HadithDatabase db, $BooksTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$BooksTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$BooksTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$BooksTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String?> titleBn = const Value.absent(),
                Value<String?> titleEn = const Value.absent(),
                Value<String?> titleUr = const Value.absent(),
                Value<String?> titleIndo = const Value.absent(),
                Value<String?> titleAr = const Value.absent(),
                Value<int> numberOfHadisBn = const Value.absent(),
                Value<int> numberOfHadisEn = const Value.absent(),
                Value<int> numberOfHadisUr = const Value.absent(),
                Value<int> numberOfHadisIndo = const Value.absent(),
                Value<int> numberOfChapters = const Value.absent(),
                Value<String?> abvrCode = const Value.absent(),
                Value<String?> bookName = const Value.absent(),
                Value<String?> bookDescrBn = const Value.absent(),
                Value<String?> bookDescrEn = const Value.absent(),
                Value<String?> bookDescrUr = const Value.absent(),
                Value<String?> bookDescrIndo = const Value.absent(),
                Value<String?> colorCode = const Value.absent(),
                Value<int?> writerId = const Value.absent(),
              }) => BooksCompanion(
                id: id,
                titleBn: titleBn,
                titleEn: titleEn,
                titleUr: titleUr,
                titleIndo: titleIndo,
                titleAr: titleAr,
                numberOfHadisBn: numberOfHadisBn,
                numberOfHadisEn: numberOfHadisEn,
                numberOfHadisUr: numberOfHadisUr,
                numberOfHadisIndo: numberOfHadisIndo,
                numberOfChapters: numberOfChapters,
                abvrCode: abvrCode,
                bookName: bookName,
                bookDescrBn: bookDescrBn,
                bookDescrEn: bookDescrEn,
                bookDescrUr: bookDescrUr,
                bookDescrIndo: bookDescrIndo,
                colorCode: colorCode,
                writerId: writerId,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String?> titleBn = const Value.absent(),
                Value<String?> titleEn = const Value.absent(),
                Value<String?> titleUr = const Value.absent(),
                Value<String?> titleIndo = const Value.absent(),
                Value<String?> titleAr = const Value.absent(),
                Value<int> numberOfHadisBn = const Value.absent(),
                Value<int> numberOfHadisEn = const Value.absent(),
                Value<int> numberOfHadisUr = const Value.absent(),
                Value<int> numberOfHadisIndo = const Value.absent(),
                Value<int> numberOfChapters = const Value.absent(),
                Value<String?> abvrCode = const Value.absent(),
                Value<String?> bookName = const Value.absent(),
                Value<String?> bookDescrBn = const Value.absent(),
                Value<String?> bookDescrEn = const Value.absent(),
                Value<String?> bookDescrUr = const Value.absent(),
                Value<String?> bookDescrIndo = const Value.absent(),
                Value<String?> colorCode = const Value.absent(),
                Value<int?> writerId = const Value.absent(),
              }) => BooksCompanion.insert(
                id: id,
                titleBn: titleBn,
                titleEn: titleEn,
                titleUr: titleUr,
                titleIndo: titleIndo,
                titleAr: titleAr,
                numberOfHadisBn: numberOfHadisBn,
                numberOfHadisEn: numberOfHadisEn,
                numberOfHadisUr: numberOfHadisUr,
                numberOfHadisIndo: numberOfHadisIndo,
                numberOfChapters: numberOfChapters,
                abvrCode: abvrCode,
                bookName: bookName,
                bookDescrBn: bookDescrBn,
                bookDescrEn: bookDescrEn,
                bookDescrUr: bookDescrUr,
                bookDescrIndo: bookDescrIndo,
                colorCode: colorCode,
                writerId: writerId,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$BooksTableProcessedTableManager =
    ProcessedTableManager<
      _$HadithDatabase,
      $BooksTable,
      BookData,
      $$BooksTableFilterComposer,
      $$BooksTableOrderingComposer,
      $$BooksTableAnnotationComposer,
      $$BooksTableCreateCompanionBuilder,
      $$BooksTableUpdateCompanionBuilder,
      (BookData, BaseReferences<_$HadithDatabase, $BooksTable, BookData>),
      BookData,
      PrefetchHooks Function()
    >;
typedef $$GradesTableCreateCompanionBuilder =
    GradesCompanion Function({
      Value<int> id,
      Value<String?> nameBn,
      Value<String?> descriptionBn,
      Value<String?> nameEn,
      Value<String?> descriptionEn,
      Value<String?> nameUr,
      Value<String?> descriptionUr,
      Value<String?> nameIndo,
      Value<String?> descriptionIndo,
      Value<String?> color,
    });
typedef $$GradesTableUpdateCompanionBuilder =
    GradesCompanion Function({
      Value<int> id,
      Value<String?> nameBn,
      Value<String?> descriptionBn,
      Value<String?> nameEn,
      Value<String?> descriptionEn,
      Value<String?> nameUr,
      Value<String?> descriptionUr,
      Value<String?> nameIndo,
      Value<String?> descriptionIndo,
      Value<String?> color,
    });

class $$GradesTableFilterComposer
    extends Composer<_$HadithDatabase, $GradesTable> {
  $$GradesTableFilterComposer({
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

  ColumnFilters<String> get nameBn => $composableBuilder(
    column: $table.nameBn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get descriptionBn => $composableBuilder(
    column: $table.descriptionBn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nameEn => $composableBuilder(
    column: $table.nameEn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get descriptionEn => $composableBuilder(
    column: $table.descriptionEn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nameUr => $composableBuilder(
    column: $table.nameUr,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get descriptionUr => $composableBuilder(
    column: $table.descriptionUr,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nameIndo => $composableBuilder(
    column: $table.nameIndo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get descriptionIndo => $composableBuilder(
    column: $table.descriptionIndo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get color => $composableBuilder(
    column: $table.color,
    builder: (column) => ColumnFilters(column),
  );
}

class $$GradesTableOrderingComposer
    extends Composer<_$HadithDatabase, $GradesTable> {
  $$GradesTableOrderingComposer({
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

  ColumnOrderings<String> get nameBn => $composableBuilder(
    column: $table.nameBn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get descriptionBn => $composableBuilder(
    column: $table.descriptionBn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nameEn => $composableBuilder(
    column: $table.nameEn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get descriptionEn => $composableBuilder(
    column: $table.descriptionEn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nameUr => $composableBuilder(
    column: $table.nameUr,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get descriptionUr => $composableBuilder(
    column: $table.descriptionUr,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nameIndo => $composableBuilder(
    column: $table.nameIndo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get descriptionIndo => $composableBuilder(
    column: $table.descriptionIndo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get color => $composableBuilder(
    column: $table.color,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$GradesTableAnnotationComposer
    extends Composer<_$HadithDatabase, $GradesTable> {
  $$GradesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get nameBn =>
      $composableBuilder(column: $table.nameBn, builder: (column) => column);

  GeneratedColumn<String> get descriptionBn => $composableBuilder(
    column: $table.descriptionBn,
    builder: (column) => column,
  );

  GeneratedColumn<String> get nameEn =>
      $composableBuilder(column: $table.nameEn, builder: (column) => column);

  GeneratedColumn<String> get descriptionEn => $composableBuilder(
    column: $table.descriptionEn,
    builder: (column) => column,
  );

  GeneratedColumn<String> get nameUr =>
      $composableBuilder(column: $table.nameUr, builder: (column) => column);

  GeneratedColumn<String> get descriptionUr => $composableBuilder(
    column: $table.descriptionUr,
    builder: (column) => column,
  );

  GeneratedColumn<String> get nameIndo =>
      $composableBuilder(column: $table.nameIndo, builder: (column) => column);

  GeneratedColumn<String> get descriptionIndo => $composableBuilder(
    column: $table.descriptionIndo,
    builder: (column) => column,
  );

  GeneratedColumn<String> get color =>
      $composableBuilder(column: $table.color, builder: (column) => column);
}

class $$GradesTableTableManager
    extends
        RootTableManager<
          _$HadithDatabase,
          $GradesTable,
          GradeData,
          $$GradesTableFilterComposer,
          $$GradesTableOrderingComposer,
          $$GradesTableAnnotationComposer,
          $$GradesTableCreateCompanionBuilder,
          $$GradesTableUpdateCompanionBuilder,
          (
            GradeData,
            BaseReferences<_$HadithDatabase, $GradesTable, GradeData>,
          ),
          GradeData,
          PrefetchHooks Function()
        > {
  $$GradesTableTableManager(_$HadithDatabase db, $GradesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$GradesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$GradesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$GradesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String?> nameBn = const Value.absent(),
                Value<String?> descriptionBn = const Value.absent(),
                Value<String?> nameEn = const Value.absent(),
                Value<String?> descriptionEn = const Value.absent(),
                Value<String?> nameUr = const Value.absent(),
                Value<String?> descriptionUr = const Value.absent(),
                Value<String?> nameIndo = const Value.absent(),
                Value<String?> descriptionIndo = const Value.absent(),
                Value<String?> color = const Value.absent(),
              }) => GradesCompanion(
                id: id,
                nameBn: nameBn,
                descriptionBn: descriptionBn,
                nameEn: nameEn,
                descriptionEn: descriptionEn,
                nameUr: nameUr,
                descriptionUr: descriptionUr,
                nameIndo: nameIndo,
                descriptionIndo: descriptionIndo,
                color: color,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String?> nameBn = const Value.absent(),
                Value<String?> descriptionBn = const Value.absent(),
                Value<String?> nameEn = const Value.absent(),
                Value<String?> descriptionEn = const Value.absent(),
                Value<String?> nameUr = const Value.absent(),
                Value<String?> descriptionUr = const Value.absent(),
                Value<String?> nameIndo = const Value.absent(),
                Value<String?> descriptionIndo = const Value.absent(),
                Value<String?> color = const Value.absent(),
              }) => GradesCompanion.insert(
                id: id,
                nameBn: nameBn,
                descriptionBn: descriptionBn,
                nameEn: nameEn,
                descriptionEn: descriptionEn,
                nameUr: nameUr,
                descriptionUr: descriptionUr,
                nameIndo: nameIndo,
                descriptionIndo: descriptionIndo,
                color: color,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$GradesTableProcessedTableManager =
    ProcessedTableManager<
      _$HadithDatabase,
      $GradesTable,
      GradeData,
      $$GradesTableFilterComposer,
      $$GradesTableOrderingComposer,
      $$GradesTableAnnotationComposer,
      $$GradesTableCreateCompanionBuilder,
      $$GradesTableUpdateCompanionBuilder,
      (GradeData, BaseReferences<_$HadithDatabase, $GradesTable, GradeData>),
      GradeData,
      PrefetchHooks Function()
    >;
typedef $$SubjectwiseCategoriesTableCreateCompanionBuilder =
    SubjectwiseCategoriesCompanion Function({
      Value<int> id,
      Value<String?> title,
    });
typedef $$SubjectwiseCategoriesTableUpdateCompanionBuilder =
    SubjectwiseCategoriesCompanion Function({
      Value<int> id,
      Value<String?> title,
    });

class $$SubjectwiseCategoriesTableFilterComposer
    extends Composer<_$HadithDatabase, $SubjectwiseCategoriesTable> {
  $$SubjectwiseCategoriesTableFilterComposer({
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

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SubjectwiseCategoriesTableOrderingComposer
    extends Composer<_$HadithDatabase, $SubjectwiseCategoriesTable> {
  $$SubjectwiseCategoriesTableOrderingComposer({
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

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SubjectwiseCategoriesTableAnnotationComposer
    extends Composer<_$HadithDatabase, $SubjectwiseCategoriesTable> {
  $$SubjectwiseCategoriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);
}

class $$SubjectwiseCategoriesTableTableManager
    extends
        RootTableManager<
          _$HadithDatabase,
          $SubjectwiseCategoriesTable,
          SubjectwiseCategoryData,
          $$SubjectwiseCategoriesTableFilterComposer,
          $$SubjectwiseCategoriesTableOrderingComposer,
          $$SubjectwiseCategoriesTableAnnotationComposer,
          $$SubjectwiseCategoriesTableCreateCompanionBuilder,
          $$SubjectwiseCategoriesTableUpdateCompanionBuilder,
          (
            SubjectwiseCategoryData,
            BaseReferences<
              _$HadithDatabase,
              $SubjectwiseCategoriesTable,
              SubjectwiseCategoryData
            >,
          ),
          SubjectwiseCategoryData,
          PrefetchHooks Function()
        > {
  $$SubjectwiseCategoriesTableTableManager(
    _$HadithDatabase db,
    $SubjectwiseCategoriesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SubjectwiseCategoriesTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$SubjectwiseCategoriesTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$SubjectwiseCategoriesTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String?> title = const Value.absent(),
              }) => SubjectwiseCategoriesCompanion(id: id, title: title),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String?> title = const Value.absent(),
              }) => SubjectwiseCategoriesCompanion.insert(id: id, title: title),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SubjectwiseCategoriesTableProcessedTableManager =
    ProcessedTableManager<
      _$HadithDatabase,
      $SubjectwiseCategoriesTable,
      SubjectwiseCategoryData,
      $$SubjectwiseCategoriesTableFilterComposer,
      $$SubjectwiseCategoriesTableOrderingComposer,
      $$SubjectwiseCategoriesTableAnnotationComposer,
      $$SubjectwiseCategoriesTableCreateCompanionBuilder,
      $$SubjectwiseCategoriesTableUpdateCompanionBuilder,
      (
        SubjectwiseCategoryData,
        BaseReferences<
          _$HadithDatabase,
          $SubjectwiseCategoriesTable,
          SubjectwiseCategoryData
        >,
      ),
      SubjectwiseCategoryData,
      PrefetchHooks Function()
    >;
typedef $$SubjectwiseSubcategoriesTableCreateCompanionBuilder =
    SubjectwiseSubcategoriesCompanion Function({
      Value<int> id,
      Value<int?> catId,
      Value<String?> title,
    });
typedef $$SubjectwiseSubcategoriesTableUpdateCompanionBuilder =
    SubjectwiseSubcategoriesCompanion Function({
      Value<int> id,
      Value<int?> catId,
      Value<String?> title,
    });

class $$SubjectwiseSubcategoriesTableFilterComposer
    extends Composer<_$HadithDatabase, $SubjectwiseSubcategoriesTable> {
  $$SubjectwiseSubcategoriesTableFilterComposer({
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

  ColumnFilters<int> get catId => $composableBuilder(
    column: $table.catId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SubjectwiseSubcategoriesTableOrderingComposer
    extends Composer<_$HadithDatabase, $SubjectwiseSubcategoriesTable> {
  $$SubjectwiseSubcategoriesTableOrderingComposer({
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

  ColumnOrderings<int> get catId => $composableBuilder(
    column: $table.catId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SubjectwiseSubcategoriesTableAnnotationComposer
    extends Composer<_$HadithDatabase, $SubjectwiseSubcategoriesTable> {
  $$SubjectwiseSubcategoriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get catId =>
      $composableBuilder(column: $table.catId, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);
}

class $$SubjectwiseSubcategoriesTableTableManager
    extends
        RootTableManager<
          _$HadithDatabase,
          $SubjectwiseSubcategoriesTable,
          SubjectwiseSubcategoryData,
          $$SubjectwiseSubcategoriesTableFilterComposer,
          $$SubjectwiseSubcategoriesTableOrderingComposer,
          $$SubjectwiseSubcategoriesTableAnnotationComposer,
          $$SubjectwiseSubcategoriesTableCreateCompanionBuilder,
          $$SubjectwiseSubcategoriesTableUpdateCompanionBuilder,
          (
            SubjectwiseSubcategoryData,
            BaseReferences<
              _$HadithDatabase,
              $SubjectwiseSubcategoriesTable,
              SubjectwiseSubcategoryData
            >,
          ),
          SubjectwiseSubcategoryData,
          PrefetchHooks Function()
        > {
  $$SubjectwiseSubcategoriesTableTableManager(
    _$HadithDatabase db,
    $SubjectwiseSubcategoriesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SubjectwiseSubcategoriesTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$SubjectwiseSubcategoriesTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$SubjectwiseSubcategoriesTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int?> catId = const Value.absent(),
                Value<String?> title = const Value.absent(),
              }) => SubjectwiseSubcategoriesCompanion(
                id: id,
                catId: catId,
                title: title,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int?> catId = const Value.absent(),
                Value<String?> title = const Value.absent(),
              }) => SubjectwiseSubcategoriesCompanion.insert(
                id: id,
                catId: catId,
                title: title,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SubjectwiseSubcategoriesTableProcessedTableManager =
    ProcessedTableManager<
      _$HadithDatabase,
      $SubjectwiseSubcategoriesTable,
      SubjectwiseSubcategoryData,
      $$SubjectwiseSubcategoriesTableFilterComposer,
      $$SubjectwiseSubcategoriesTableOrderingComposer,
      $$SubjectwiseSubcategoriesTableAnnotationComposer,
      $$SubjectwiseSubcategoriesTableCreateCompanionBuilder,
      $$SubjectwiseSubcategoriesTableUpdateCompanionBuilder,
      (
        SubjectwiseSubcategoryData,
        BaseReferences<
          _$HadithDatabase,
          $SubjectwiseSubcategoriesTable,
          SubjectwiseSubcategoryData
        >,
      ),
      SubjectwiseSubcategoryData,
      PrefetchHooks Function()
    >;
typedef $$SubjectwiseHadithsTableCreateCompanionBuilder =
    SubjectwiseHadithsCompanion Function({
      Value<int> id,
      Value<int?> catId,
      Value<int?> subcatId,
      Value<int?> bookId,
      Value<int?> hadithId,
      Value<String?> narrator,
      Value<String?> content,
      Value<String?> ar,
      Value<String?> arDiacless,
      Value<String?> note,
      Value<int?> gradeId,
    });
typedef $$SubjectwiseHadithsTableUpdateCompanionBuilder =
    SubjectwiseHadithsCompanion Function({
      Value<int> id,
      Value<int?> catId,
      Value<int?> subcatId,
      Value<int?> bookId,
      Value<int?> hadithId,
      Value<String?> narrator,
      Value<String?> content,
      Value<String?> ar,
      Value<String?> arDiacless,
      Value<String?> note,
      Value<int?> gradeId,
    });

class $$SubjectwiseHadithsTableFilterComposer
    extends Composer<_$HadithDatabase, $SubjectwiseHadithsTable> {
  $$SubjectwiseHadithsTableFilterComposer({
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

  ColumnFilters<int> get catId => $composableBuilder(
    column: $table.catId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get subcatId => $composableBuilder(
    column: $table.subcatId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get bookId => $composableBuilder(
    column: $table.bookId,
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

class $$SubjectwiseHadithsTableOrderingComposer
    extends Composer<_$HadithDatabase, $SubjectwiseHadithsTable> {
  $$SubjectwiseHadithsTableOrderingComposer({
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

  ColumnOrderings<int> get catId => $composableBuilder(
    column: $table.catId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get subcatId => $composableBuilder(
    column: $table.subcatId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get bookId => $composableBuilder(
    column: $table.bookId,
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

class $$SubjectwiseHadithsTableAnnotationComposer
    extends Composer<_$HadithDatabase, $SubjectwiseHadithsTable> {
  $$SubjectwiseHadithsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get catId =>
      $composableBuilder(column: $table.catId, builder: (column) => column);

  GeneratedColumn<int> get subcatId =>
      $composableBuilder(column: $table.subcatId, builder: (column) => column);

  GeneratedColumn<int> get bookId =>
      $composableBuilder(column: $table.bookId, builder: (column) => column);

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

class $$SubjectwiseHadithsTableTableManager
    extends
        RootTableManager<
          _$HadithDatabase,
          $SubjectwiseHadithsTable,
          SubjectwiseHadithData,
          $$SubjectwiseHadithsTableFilterComposer,
          $$SubjectwiseHadithsTableOrderingComposer,
          $$SubjectwiseHadithsTableAnnotationComposer,
          $$SubjectwiseHadithsTableCreateCompanionBuilder,
          $$SubjectwiseHadithsTableUpdateCompanionBuilder,
          (
            SubjectwiseHadithData,
            BaseReferences<
              _$HadithDatabase,
              $SubjectwiseHadithsTable,
              SubjectwiseHadithData
            >,
          ),
          SubjectwiseHadithData,
          PrefetchHooks Function()
        > {
  $$SubjectwiseHadithsTableTableManager(
    _$HadithDatabase db,
    $SubjectwiseHadithsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SubjectwiseHadithsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SubjectwiseHadithsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SubjectwiseHadithsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int?> catId = const Value.absent(),
                Value<int?> subcatId = const Value.absent(),
                Value<int?> bookId = const Value.absent(),
                Value<int?> hadithId = const Value.absent(),
                Value<String?> narrator = const Value.absent(),
                Value<String?> content = const Value.absent(),
                Value<String?> ar = const Value.absent(),
                Value<String?> arDiacless = const Value.absent(),
                Value<String?> note = const Value.absent(),
                Value<int?> gradeId = const Value.absent(),
              }) => SubjectwiseHadithsCompanion(
                id: id,
                catId: catId,
                subcatId: subcatId,
                bookId: bookId,
                hadithId: hadithId,
                narrator: narrator,
                content: content,
                ar: ar,
                arDiacless: arDiacless,
                note: note,
                gradeId: gradeId,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int?> catId = const Value.absent(),
                Value<int?> subcatId = const Value.absent(),
                Value<int?> bookId = const Value.absent(),
                Value<int?> hadithId = const Value.absent(),
                Value<String?> narrator = const Value.absent(),
                Value<String?> content = const Value.absent(),
                Value<String?> ar = const Value.absent(),
                Value<String?> arDiacless = const Value.absent(),
                Value<String?> note = const Value.absent(),
                Value<int?> gradeId = const Value.absent(),
              }) => SubjectwiseHadithsCompanion.insert(
                id: id,
                catId: catId,
                subcatId: subcatId,
                bookId: bookId,
                hadithId: hadithId,
                narrator: narrator,
                content: content,
                ar: ar,
                arDiacless: arDiacless,
                note: note,
                gradeId: gradeId,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SubjectwiseHadithsTableProcessedTableManager =
    ProcessedTableManager<
      _$HadithDatabase,
      $SubjectwiseHadithsTable,
      SubjectwiseHadithData,
      $$SubjectwiseHadithsTableFilterComposer,
      $$SubjectwiseHadithsTableOrderingComposer,
      $$SubjectwiseHadithsTableAnnotationComposer,
      $$SubjectwiseHadithsTableCreateCompanionBuilder,
      $$SubjectwiseHadithsTableUpdateCompanionBuilder,
      (
        SubjectwiseHadithData,
        BaseReferences<
          _$HadithDatabase,
          $SubjectwiseHadithsTable,
          SubjectwiseHadithData
        >,
      ),
      SubjectwiseHadithData,
      PrefetchHooks Function()
    >;
typedef $$WritersTableCreateCompanionBuilder =
    WritersCompanion Function({
      Value<int> id,
      Value<String?> nameBn,
      Value<String?> desBn,
      Value<String?> nameEn,
      Value<String?> desEn,
      Value<String?> nameUr,
      Value<String?> desUr,
      Value<String?> nameIndo,
      Value<String?> desIndo,
    });
typedef $$WritersTableUpdateCompanionBuilder =
    WritersCompanion Function({
      Value<int> id,
      Value<String?> nameBn,
      Value<String?> desBn,
      Value<String?> nameEn,
      Value<String?> desEn,
      Value<String?> nameUr,
      Value<String?> desUr,
      Value<String?> nameIndo,
      Value<String?> desIndo,
    });

class $$WritersTableFilterComposer
    extends Composer<_$HadithDatabase, $WritersTable> {
  $$WritersTableFilterComposer({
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

  ColumnFilters<String> get nameBn => $composableBuilder(
    column: $table.nameBn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get desBn => $composableBuilder(
    column: $table.desBn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nameEn => $composableBuilder(
    column: $table.nameEn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get desEn => $composableBuilder(
    column: $table.desEn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nameUr => $composableBuilder(
    column: $table.nameUr,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get desUr => $composableBuilder(
    column: $table.desUr,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nameIndo => $composableBuilder(
    column: $table.nameIndo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get desIndo => $composableBuilder(
    column: $table.desIndo,
    builder: (column) => ColumnFilters(column),
  );
}

class $$WritersTableOrderingComposer
    extends Composer<_$HadithDatabase, $WritersTable> {
  $$WritersTableOrderingComposer({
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

  ColumnOrderings<String> get nameBn => $composableBuilder(
    column: $table.nameBn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get desBn => $composableBuilder(
    column: $table.desBn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nameEn => $composableBuilder(
    column: $table.nameEn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get desEn => $composableBuilder(
    column: $table.desEn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nameUr => $composableBuilder(
    column: $table.nameUr,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get desUr => $composableBuilder(
    column: $table.desUr,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nameIndo => $composableBuilder(
    column: $table.nameIndo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get desIndo => $composableBuilder(
    column: $table.desIndo,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$WritersTableAnnotationComposer
    extends Composer<_$HadithDatabase, $WritersTable> {
  $$WritersTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get nameBn =>
      $composableBuilder(column: $table.nameBn, builder: (column) => column);

  GeneratedColumn<String> get desBn =>
      $composableBuilder(column: $table.desBn, builder: (column) => column);

  GeneratedColumn<String> get nameEn =>
      $composableBuilder(column: $table.nameEn, builder: (column) => column);

  GeneratedColumn<String> get desEn =>
      $composableBuilder(column: $table.desEn, builder: (column) => column);

  GeneratedColumn<String> get nameUr =>
      $composableBuilder(column: $table.nameUr, builder: (column) => column);

  GeneratedColumn<String> get desUr =>
      $composableBuilder(column: $table.desUr, builder: (column) => column);

  GeneratedColumn<String> get nameIndo =>
      $composableBuilder(column: $table.nameIndo, builder: (column) => column);

  GeneratedColumn<String> get desIndo =>
      $composableBuilder(column: $table.desIndo, builder: (column) => column);
}

class $$WritersTableTableManager
    extends
        RootTableManager<
          _$HadithDatabase,
          $WritersTable,
          WriterData,
          $$WritersTableFilterComposer,
          $$WritersTableOrderingComposer,
          $$WritersTableAnnotationComposer,
          $$WritersTableCreateCompanionBuilder,
          $$WritersTableUpdateCompanionBuilder,
          (
            WriterData,
            BaseReferences<_$HadithDatabase, $WritersTable, WriterData>,
          ),
          WriterData,
          PrefetchHooks Function()
        > {
  $$WritersTableTableManager(_$HadithDatabase db, $WritersTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$WritersTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$WritersTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$WritersTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String?> nameBn = const Value.absent(),
                Value<String?> desBn = const Value.absent(),
                Value<String?> nameEn = const Value.absent(),
                Value<String?> desEn = const Value.absent(),
                Value<String?> nameUr = const Value.absent(),
                Value<String?> desUr = const Value.absent(),
                Value<String?> nameIndo = const Value.absent(),
                Value<String?> desIndo = const Value.absent(),
              }) => WritersCompanion(
                id: id,
                nameBn: nameBn,
                desBn: desBn,
                nameEn: nameEn,
                desEn: desEn,
                nameUr: nameUr,
                desUr: desUr,
                nameIndo: nameIndo,
                desIndo: desIndo,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String?> nameBn = const Value.absent(),
                Value<String?> desBn = const Value.absent(),
                Value<String?> nameEn = const Value.absent(),
                Value<String?> desEn = const Value.absent(),
                Value<String?> nameUr = const Value.absent(),
                Value<String?> desUr = const Value.absent(),
                Value<String?> nameIndo = const Value.absent(),
                Value<String?> desIndo = const Value.absent(),
              }) => WritersCompanion.insert(
                id: id,
                nameBn: nameBn,
                desBn: desBn,
                nameEn: nameEn,
                desEn: desEn,
                nameUr: nameUr,
                desUr: desUr,
                nameIndo: nameIndo,
                desIndo: desIndo,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$WritersTableProcessedTableManager =
    ProcessedTableManager<
      _$HadithDatabase,
      $WritersTable,
      WriterData,
      $$WritersTableFilterComposer,
      $$WritersTableOrderingComposer,
      $$WritersTableAnnotationComposer,
      $$WritersTableCreateCompanionBuilder,
      $$WritersTableUpdateCompanionBuilder,
      (WriterData, BaseReferences<_$HadithDatabase, $WritersTable, WriterData>),
      WriterData,
      PrefetchHooks Function()
    >;

class $HadithDatabaseManager {
  final _$HadithDatabase _db;
  $HadithDatabaseManager(this._db);
  $$BooksTableTableManager get books =>
      $$BooksTableTableManager(_db, _db.books);
  $$GradesTableTableManager get grades =>
      $$GradesTableTableManager(_db, _db.grades);
  $$SubjectwiseCategoriesTableTableManager get subjectwiseCategories =>
      $$SubjectwiseCategoriesTableTableManager(_db, _db.subjectwiseCategories);
  $$SubjectwiseSubcategoriesTableTableManager get subjectwiseSubcategories =>
      $$SubjectwiseSubcategoriesTableTableManager(
        _db,
        _db.subjectwiseSubcategories,
      );
  $$SubjectwiseHadithsTableTableManager get subjectwiseHadiths =>
      $$SubjectwiseHadithsTableTableManager(_db, _db.subjectwiseHadiths);
  $$WritersTableTableManager get writers =>
      $$WritersTableTableManager(_db, _db.writers);
}
