// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'brewlog_database.dart';

// ignore_for_file: type=lint
class $CoffeeBeansTable extends CoffeeBeans
    with TableInfo<$CoffeeBeansTable, CoffeeBean> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CoffeeBeansTable(this.attachedDatabase, [this._alias]);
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
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 80,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _roasterMeta = const VerificationMeta(
    'roaster',
  );
  @override
  late final GeneratedColumn<String> roaster = GeneratedColumn<String>(
    'roaster',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _originMeta = const VerificationMeta('origin');
  @override
  late final GeneratedColumn<String> origin = GeneratedColumn<String>(
    'origin',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _roastDateMeta = const VerificationMeta(
    'roastDate',
  );
  @override
  late final GeneratedColumn<DateTime> roastDate = GeneratedColumn<DateTime>(
    'roast_date',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _roastLevelMeta = const VerificationMeta(
    'roastLevel',
  );
  @override
  late final GeneratedColumn<String> roastLevel = GeneratedColumn<String>(
    'roast_level',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('medium'),
  );
  static const VerificationMeta _bagSizeGramsMeta = const VerificationMeta(
    'bagSizeGrams',
  );
  @override
  late final GeneratedColumn<double> bagSizeGrams = GeneratedColumn<double>(
    'bag_size_grams',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _remainingGramsMeta = const VerificationMeta(
    'remainingGrams',
  );
  @override
  late final GeneratedColumn<double> remainingGrams = GeneratedColumn<double>(
    'remaining_grams',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _priceMeta = const VerificationMeta('price');
  @override
  late final GeneratedColumn<double> price = GeneratedColumn<double>(
    'price',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _photoPathMeta = const VerificationMeta(
    'photoPath',
  );
  @override
  late final GeneratedColumn<String> photoPath = GeneratedColumn<String>(
    'photo_path',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isFinishedMeta = const VerificationMeta(
    'isFinished',
  );
  @override
  late final GeneratedColumn<bool> isFinished = GeneratedColumn<bool>(
    'is_finished',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_finished" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _isArchivedMeta = const VerificationMeta(
    'isArchived',
  );
  @override
  late final GeneratedColumn<bool> isArchived = GeneratedColumn<bool>(
    'is_archived',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_archived" IN (0, 1))',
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
    roaster,
    origin,
    roastDate,
    roastLevel,
    bagSizeGrams,
    remainingGrams,
    price,
    notes,
    photoPath,
    isFinished,
    isArchived,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'coffee_beans';
  @override
  VerificationContext validateIntegrity(
    Insertable<CoffeeBean> instance, {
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
    if (data.containsKey('roaster')) {
      context.handle(
        _roasterMeta,
        roaster.isAcceptableOrUnknown(data['roaster']!, _roasterMeta),
      );
    }
    if (data.containsKey('origin')) {
      context.handle(
        _originMeta,
        origin.isAcceptableOrUnknown(data['origin']!, _originMeta),
      );
    }
    if (data.containsKey('roast_date')) {
      context.handle(
        _roastDateMeta,
        roastDate.isAcceptableOrUnknown(data['roast_date']!, _roastDateMeta),
      );
    }
    if (data.containsKey('roast_level')) {
      context.handle(
        _roastLevelMeta,
        roastLevel.isAcceptableOrUnknown(data['roast_level']!, _roastLevelMeta),
      );
    }
    if (data.containsKey('bag_size_grams')) {
      context.handle(
        _bagSizeGramsMeta,
        bagSizeGrams.isAcceptableOrUnknown(
          data['bag_size_grams']!,
          _bagSizeGramsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_bagSizeGramsMeta);
    }
    if (data.containsKey('remaining_grams')) {
      context.handle(
        _remainingGramsMeta,
        remainingGrams.isAcceptableOrUnknown(
          data['remaining_grams']!,
          _remainingGramsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_remainingGramsMeta);
    }
    if (data.containsKey('price')) {
      context.handle(
        _priceMeta,
        price.isAcceptableOrUnknown(data['price']!, _priceMeta),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('photo_path')) {
      context.handle(
        _photoPathMeta,
        photoPath.isAcceptableOrUnknown(data['photo_path']!, _photoPathMeta),
      );
    }
    if (data.containsKey('is_finished')) {
      context.handle(
        _isFinishedMeta,
        isFinished.isAcceptableOrUnknown(data['is_finished']!, _isFinishedMeta),
      );
    }
    if (data.containsKey('is_archived')) {
      context.handle(
        _isArchivedMeta,
        isArchived.isAcceptableOrUnknown(data['is_archived']!, _isArchivedMeta),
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
  CoffeeBean map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CoffeeBean(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      roaster: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}roaster'],
      ),
      origin: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}origin'],
      ),
      roastDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}roast_date'],
      ),
      roastLevel: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}roast_level'],
      )!,
      bagSizeGrams: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}bag_size_grams'],
      )!,
      remainingGrams: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}remaining_grams'],
      )!,
      price: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}price'],
      ),
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
      photoPath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}photo_path'],
      ),
      isFinished: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_finished'],
      )!,
      isArchived: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_archived'],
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
  $CoffeeBeansTable createAlias(String alias) {
    return $CoffeeBeansTable(attachedDatabase, alias);
  }
}

class CoffeeBean extends DataClass implements Insertable<CoffeeBean> {
  final int id;
  final String name;
  final String? roaster;
  final String? origin;
  final DateTime? roastDate;
  final String roastLevel;
  final double bagSizeGrams;
  final double remainingGrams;
  final double? price;
  final String? notes;
  final String? photoPath;
  final bool isFinished;
  final bool isArchived;
  final DateTime createdAt;
  final DateTime updatedAt;
  const CoffeeBean({
    required this.id,
    required this.name,
    this.roaster,
    this.origin,
    this.roastDate,
    required this.roastLevel,
    required this.bagSizeGrams,
    required this.remainingGrams,
    this.price,
    this.notes,
    this.photoPath,
    required this.isFinished,
    required this.isArchived,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || roaster != null) {
      map['roaster'] = Variable<String>(roaster);
    }
    if (!nullToAbsent || origin != null) {
      map['origin'] = Variable<String>(origin);
    }
    if (!nullToAbsent || roastDate != null) {
      map['roast_date'] = Variable<DateTime>(roastDate);
    }
    map['roast_level'] = Variable<String>(roastLevel);
    map['bag_size_grams'] = Variable<double>(bagSizeGrams);
    map['remaining_grams'] = Variable<double>(remainingGrams);
    if (!nullToAbsent || price != null) {
      map['price'] = Variable<double>(price);
    }
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    if (!nullToAbsent || photoPath != null) {
      map['photo_path'] = Variable<String>(photoPath);
    }
    map['is_finished'] = Variable<bool>(isFinished);
    map['is_archived'] = Variable<bool>(isArchived);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  CoffeeBeansCompanion toCompanion(bool nullToAbsent) {
    return CoffeeBeansCompanion(
      id: Value(id),
      name: Value(name),
      roaster: roaster == null && nullToAbsent
          ? const Value.absent()
          : Value(roaster),
      origin: origin == null && nullToAbsent
          ? const Value.absent()
          : Value(origin),
      roastDate: roastDate == null && nullToAbsent
          ? const Value.absent()
          : Value(roastDate),
      roastLevel: Value(roastLevel),
      bagSizeGrams: Value(bagSizeGrams),
      remainingGrams: Value(remainingGrams),
      price: price == null && nullToAbsent
          ? const Value.absent()
          : Value(price),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      photoPath: photoPath == null && nullToAbsent
          ? const Value.absent()
          : Value(photoPath),
      isFinished: Value(isFinished),
      isArchived: Value(isArchived),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory CoffeeBean.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CoffeeBean(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      roaster: serializer.fromJson<String?>(json['roaster']),
      origin: serializer.fromJson<String?>(json['origin']),
      roastDate: serializer.fromJson<DateTime?>(json['roastDate']),
      roastLevel: serializer.fromJson<String>(json['roastLevel']),
      bagSizeGrams: serializer.fromJson<double>(json['bagSizeGrams']),
      remainingGrams: serializer.fromJson<double>(json['remainingGrams']),
      price: serializer.fromJson<double?>(json['price']),
      notes: serializer.fromJson<String?>(json['notes']),
      photoPath: serializer.fromJson<String?>(json['photoPath']),
      isFinished: serializer.fromJson<bool>(json['isFinished']),
      isArchived: serializer.fromJson<bool>(json['isArchived']),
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
      'roaster': serializer.toJson<String?>(roaster),
      'origin': serializer.toJson<String?>(origin),
      'roastDate': serializer.toJson<DateTime?>(roastDate),
      'roastLevel': serializer.toJson<String>(roastLevel),
      'bagSizeGrams': serializer.toJson<double>(bagSizeGrams),
      'remainingGrams': serializer.toJson<double>(remainingGrams),
      'price': serializer.toJson<double?>(price),
      'notes': serializer.toJson<String?>(notes),
      'photoPath': serializer.toJson<String?>(photoPath),
      'isFinished': serializer.toJson<bool>(isFinished),
      'isArchived': serializer.toJson<bool>(isArchived),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  CoffeeBean copyWith({
    int? id,
    String? name,
    Value<String?> roaster = const Value.absent(),
    Value<String?> origin = const Value.absent(),
    Value<DateTime?> roastDate = const Value.absent(),
    String? roastLevel,
    double? bagSizeGrams,
    double? remainingGrams,
    Value<double?> price = const Value.absent(),
    Value<String?> notes = const Value.absent(),
    Value<String?> photoPath = const Value.absent(),
    bool? isFinished,
    bool? isArchived,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => CoffeeBean(
    id: id ?? this.id,
    name: name ?? this.name,
    roaster: roaster.present ? roaster.value : this.roaster,
    origin: origin.present ? origin.value : this.origin,
    roastDate: roastDate.present ? roastDate.value : this.roastDate,
    roastLevel: roastLevel ?? this.roastLevel,
    bagSizeGrams: bagSizeGrams ?? this.bagSizeGrams,
    remainingGrams: remainingGrams ?? this.remainingGrams,
    price: price.present ? price.value : this.price,
    notes: notes.present ? notes.value : this.notes,
    photoPath: photoPath.present ? photoPath.value : this.photoPath,
    isFinished: isFinished ?? this.isFinished,
    isArchived: isArchived ?? this.isArchived,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  CoffeeBean copyWithCompanion(CoffeeBeansCompanion data) {
    return CoffeeBean(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      roaster: data.roaster.present ? data.roaster.value : this.roaster,
      origin: data.origin.present ? data.origin.value : this.origin,
      roastDate: data.roastDate.present ? data.roastDate.value : this.roastDate,
      roastLevel: data.roastLevel.present
          ? data.roastLevel.value
          : this.roastLevel,
      bagSizeGrams: data.bagSizeGrams.present
          ? data.bagSizeGrams.value
          : this.bagSizeGrams,
      remainingGrams: data.remainingGrams.present
          ? data.remainingGrams.value
          : this.remainingGrams,
      price: data.price.present ? data.price.value : this.price,
      notes: data.notes.present ? data.notes.value : this.notes,
      photoPath: data.photoPath.present ? data.photoPath.value : this.photoPath,
      isFinished: data.isFinished.present
          ? data.isFinished.value
          : this.isFinished,
      isArchived: data.isArchived.present
          ? data.isArchived.value
          : this.isArchived,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CoffeeBean(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('roaster: $roaster, ')
          ..write('origin: $origin, ')
          ..write('roastDate: $roastDate, ')
          ..write('roastLevel: $roastLevel, ')
          ..write('bagSizeGrams: $bagSizeGrams, ')
          ..write('remainingGrams: $remainingGrams, ')
          ..write('price: $price, ')
          ..write('notes: $notes, ')
          ..write('photoPath: $photoPath, ')
          ..write('isFinished: $isFinished, ')
          ..write('isArchived: $isArchived, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    roaster,
    origin,
    roastDate,
    roastLevel,
    bagSizeGrams,
    remainingGrams,
    price,
    notes,
    photoPath,
    isFinished,
    isArchived,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CoffeeBean &&
          other.id == this.id &&
          other.name == this.name &&
          other.roaster == this.roaster &&
          other.origin == this.origin &&
          other.roastDate == this.roastDate &&
          other.roastLevel == this.roastLevel &&
          other.bagSizeGrams == this.bagSizeGrams &&
          other.remainingGrams == this.remainingGrams &&
          other.price == this.price &&
          other.notes == this.notes &&
          other.photoPath == this.photoPath &&
          other.isFinished == this.isFinished &&
          other.isArchived == this.isArchived &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class CoffeeBeansCompanion extends UpdateCompanion<CoffeeBean> {
  final Value<int> id;
  final Value<String> name;
  final Value<String?> roaster;
  final Value<String?> origin;
  final Value<DateTime?> roastDate;
  final Value<String> roastLevel;
  final Value<double> bagSizeGrams;
  final Value<double> remainingGrams;
  final Value<double?> price;
  final Value<String?> notes;
  final Value<String?> photoPath;
  final Value<bool> isFinished;
  final Value<bool> isArchived;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  const CoffeeBeansCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.roaster = const Value.absent(),
    this.origin = const Value.absent(),
    this.roastDate = const Value.absent(),
    this.roastLevel = const Value.absent(),
    this.bagSizeGrams = const Value.absent(),
    this.remainingGrams = const Value.absent(),
    this.price = const Value.absent(),
    this.notes = const Value.absent(),
    this.photoPath = const Value.absent(),
    this.isFinished = const Value.absent(),
    this.isArchived = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  CoffeeBeansCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    this.roaster = const Value.absent(),
    this.origin = const Value.absent(),
    this.roastDate = const Value.absent(),
    this.roastLevel = const Value.absent(),
    required double bagSizeGrams,
    required double remainingGrams,
    this.price = const Value.absent(),
    this.notes = const Value.absent(),
    this.photoPath = const Value.absent(),
    this.isFinished = const Value.absent(),
    this.isArchived = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : name = Value(name),
       bagSizeGrams = Value(bagSizeGrams),
       remainingGrams = Value(remainingGrams),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<CoffeeBean> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? roaster,
    Expression<String>? origin,
    Expression<DateTime>? roastDate,
    Expression<String>? roastLevel,
    Expression<double>? bagSizeGrams,
    Expression<double>? remainingGrams,
    Expression<double>? price,
    Expression<String>? notes,
    Expression<String>? photoPath,
    Expression<bool>? isFinished,
    Expression<bool>? isArchived,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (roaster != null) 'roaster': roaster,
      if (origin != null) 'origin': origin,
      if (roastDate != null) 'roast_date': roastDate,
      if (roastLevel != null) 'roast_level': roastLevel,
      if (bagSizeGrams != null) 'bag_size_grams': bagSizeGrams,
      if (remainingGrams != null) 'remaining_grams': remainingGrams,
      if (price != null) 'price': price,
      if (notes != null) 'notes': notes,
      if (photoPath != null) 'photo_path': photoPath,
      if (isFinished != null) 'is_finished': isFinished,
      if (isArchived != null) 'is_archived': isArchived,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  CoffeeBeansCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<String?>? roaster,
    Value<String?>? origin,
    Value<DateTime?>? roastDate,
    Value<String>? roastLevel,
    Value<double>? bagSizeGrams,
    Value<double>? remainingGrams,
    Value<double?>? price,
    Value<String?>? notes,
    Value<String?>? photoPath,
    Value<bool>? isFinished,
    Value<bool>? isArchived,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
  }) {
    return CoffeeBeansCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      roaster: roaster ?? this.roaster,
      origin: origin ?? this.origin,
      roastDate: roastDate ?? this.roastDate,
      roastLevel: roastLevel ?? this.roastLevel,
      bagSizeGrams: bagSizeGrams ?? this.bagSizeGrams,
      remainingGrams: remainingGrams ?? this.remainingGrams,
      price: price ?? this.price,
      notes: notes ?? this.notes,
      photoPath: photoPath ?? this.photoPath,
      isFinished: isFinished ?? this.isFinished,
      isArchived: isArchived ?? this.isArchived,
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
    if (roaster.present) {
      map['roaster'] = Variable<String>(roaster.value);
    }
    if (origin.present) {
      map['origin'] = Variable<String>(origin.value);
    }
    if (roastDate.present) {
      map['roast_date'] = Variable<DateTime>(roastDate.value);
    }
    if (roastLevel.present) {
      map['roast_level'] = Variable<String>(roastLevel.value);
    }
    if (bagSizeGrams.present) {
      map['bag_size_grams'] = Variable<double>(bagSizeGrams.value);
    }
    if (remainingGrams.present) {
      map['remaining_grams'] = Variable<double>(remainingGrams.value);
    }
    if (price.present) {
      map['price'] = Variable<double>(price.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (photoPath.present) {
      map['photo_path'] = Variable<String>(photoPath.value);
    }
    if (isFinished.present) {
      map['is_finished'] = Variable<bool>(isFinished.value);
    }
    if (isArchived.present) {
      map['is_archived'] = Variable<bool>(isArchived.value);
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
    return (StringBuffer('CoffeeBeansCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('roaster: $roaster, ')
          ..write('origin: $origin, ')
          ..write('roastDate: $roastDate, ')
          ..write('roastLevel: $roastLevel, ')
          ..write('bagSizeGrams: $bagSizeGrams, ')
          ..write('remainingGrams: $remainingGrams, ')
          ..write('price: $price, ')
          ..write('notes: $notes, ')
          ..write('photoPath: $photoPath, ')
          ..write('isFinished: $isFinished, ')
          ..write('isArchived: $isArchived, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $BrewMethodsTable extends BrewMethods
    with TableInfo<$BrewMethodsTable, BrewMethod> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $BrewMethodsTable(this.attachedDatabase, [this._alias]);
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
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 60,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _defaultRatioMeta = const VerificationMeta(
    'defaultRatio',
  );
  @override
  late final GeneratedColumn<double> defaultRatio = GeneratedColumn<double>(
    'default_ratio',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _defaultTempCMeta = const VerificationMeta(
    'defaultTempC',
  );
  @override
  late final GeneratedColumn<double> defaultTempC = GeneratedColumn<double>(
    'default_temp_c',
    aliasedName,
    true,
    type: DriftSqlType.double,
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
    name,
    notes,
    defaultRatio,
    defaultTempC,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'brew_methods';
  @override
  VerificationContext validateIntegrity(
    Insertable<BrewMethod> instance, {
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
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('default_ratio')) {
      context.handle(
        _defaultRatioMeta,
        defaultRatio.isAcceptableOrUnknown(
          data['default_ratio']!,
          _defaultRatioMeta,
        ),
      );
    }
    if (data.containsKey('default_temp_c')) {
      context.handle(
        _defaultTempCMeta,
        defaultTempC.isAcceptableOrUnknown(
          data['default_temp_c']!,
          _defaultTempCMeta,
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
  BrewMethod map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return BrewMethod(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
      defaultRatio: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}default_ratio'],
      ),
      defaultTempC: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}default_temp_c'],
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
  $BrewMethodsTable createAlias(String alias) {
    return $BrewMethodsTable(attachedDatabase, alias);
  }
}

class BrewMethod extends DataClass implements Insertable<BrewMethod> {
  final int id;
  final String name;
  final String? notes;
  final double? defaultRatio;
  final double? defaultTempC;
  final DateTime createdAt;
  final DateTime updatedAt;
  const BrewMethod({
    required this.id,
    required this.name,
    this.notes,
    this.defaultRatio,
    this.defaultTempC,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    if (!nullToAbsent || defaultRatio != null) {
      map['default_ratio'] = Variable<double>(defaultRatio);
    }
    if (!nullToAbsent || defaultTempC != null) {
      map['default_temp_c'] = Variable<double>(defaultTempC);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  BrewMethodsCompanion toCompanion(bool nullToAbsent) {
    return BrewMethodsCompanion(
      id: Value(id),
      name: Value(name),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      defaultRatio: defaultRatio == null && nullToAbsent
          ? const Value.absent()
          : Value(defaultRatio),
      defaultTempC: defaultTempC == null && nullToAbsent
          ? const Value.absent()
          : Value(defaultTempC),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory BrewMethod.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return BrewMethod(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      notes: serializer.fromJson<String?>(json['notes']),
      defaultRatio: serializer.fromJson<double?>(json['defaultRatio']),
      defaultTempC: serializer.fromJson<double?>(json['defaultTempC']),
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
      'notes': serializer.toJson<String?>(notes),
      'defaultRatio': serializer.toJson<double?>(defaultRatio),
      'defaultTempC': serializer.toJson<double?>(defaultTempC),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  BrewMethod copyWith({
    int? id,
    String? name,
    Value<String?> notes = const Value.absent(),
    Value<double?> defaultRatio = const Value.absent(),
    Value<double?> defaultTempC = const Value.absent(),
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => BrewMethod(
    id: id ?? this.id,
    name: name ?? this.name,
    notes: notes.present ? notes.value : this.notes,
    defaultRatio: defaultRatio.present ? defaultRatio.value : this.defaultRatio,
    defaultTempC: defaultTempC.present ? defaultTempC.value : this.defaultTempC,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  BrewMethod copyWithCompanion(BrewMethodsCompanion data) {
    return BrewMethod(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      notes: data.notes.present ? data.notes.value : this.notes,
      defaultRatio: data.defaultRatio.present
          ? data.defaultRatio.value
          : this.defaultRatio,
      defaultTempC: data.defaultTempC.present
          ? data.defaultTempC.value
          : this.defaultTempC,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('BrewMethod(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('notes: $notes, ')
          ..write('defaultRatio: $defaultRatio, ')
          ..write('defaultTempC: $defaultTempC, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    notes,
    defaultRatio,
    defaultTempC,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is BrewMethod &&
          other.id == this.id &&
          other.name == this.name &&
          other.notes == this.notes &&
          other.defaultRatio == this.defaultRatio &&
          other.defaultTempC == this.defaultTempC &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class BrewMethodsCompanion extends UpdateCompanion<BrewMethod> {
  final Value<int> id;
  final Value<String> name;
  final Value<String?> notes;
  final Value<double?> defaultRatio;
  final Value<double?> defaultTempC;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  const BrewMethodsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.notes = const Value.absent(),
    this.defaultRatio = const Value.absent(),
    this.defaultTempC = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  BrewMethodsCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    this.notes = const Value.absent(),
    this.defaultRatio = const Value.absent(),
    this.defaultTempC = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : name = Value(name),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<BrewMethod> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? notes,
    Expression<double>? defaultRatio,
    Expression<double>? defaultTempC,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (notes != null) 'notes': notes,
      if (defaultRatio != null) 'default_ratio': defaultRatio,
      if (defaultTempC != null) 'default_temp_c': defaultTempC,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  BrewMethodsCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<String?>? notes,
    Value<double?>? defaultRatio,
    Value<double?>? defaultTempC,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
  }) {
    return BrewMethodsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      notes: notes ?? this.notes,
      defaultRatio: defaultRatio ?? this.defaultRatio,
      defaultTempC: defaultTempC ?? this.defaultTempC,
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
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (defaultRatio.present) {
      map['default_ratio'] = Variable<double>(defaultRatio.value);
    }
    if (defaultTempC.present) {
      map['default_temp_c'] = Variable<double>(defaultTempC.value);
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
    return (StringBuffer('BrewMethodsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('notes: $notes, ')
          ..write('defaultRatio: $defaultRatio, ')
          ..write('defaultTempC: $defaultTempC, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $BrewSessionsTable extends BrewSessions
    with TableInfo<$BrewSessionsTable, BrewSession> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $BrewSessionsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _beanIdMeta = const VerificationMeta('beanId');
  @override
  late final GeneratedColumn<int> beanId = GeneratedColumn<int>(
    'bean_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES coffee_beans (id) ON DELETE SET NULL',
    ),
  );
  static const VerificationMeta _methodIdMeta = const VerificationMeta(
    'methodId',
  );
  @override
  late final GeneratedColumn<int> methodId = GeneratedColumn<int>(
    'method_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES brew_methods (id) ON DELETE SET NULL',
    ),
  );
  static const VerificationMeta _brewedAtMeta = const VerificationMeta(
    'brewedAt',
  );
  @override
  late final GeneratedColumn<DateTime> brewedAt = GeneratedColumn<DateTime>(
    'brewed_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _doseGramsMeta = const VerificationMeta(
    'doseGrams',
  );
  @override
  late final GeneratedColumn<double> doseGrams = GeneratedColumn<double>(
    'dose_grams',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _yieldGramsMeta = const VerificationMeta(
    'yieldGrams',
  );
  @override
  late final GeneratedColumn<double> yieldGrams = GeneratedColumn<double>(
    'yield_grams',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _waterTempCMeta = const VerificationMeta(
    'waterTempC',
  );
  @override
  late final GeneratedColumn<double> waterTempC = GeneratedColumn<double>(
    'water_temp_c',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _grindSettingMeta = const VerificationMeta(
    'grindSetting',
  );
  @override
  late final GeneratedColumn<String> grindSetting = GeneratedColumn<String>(
    'grind_setting',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _brewTimeSecondsMeta = const VerificationMeta(
    'brewTimeSeconds',
  );
  @override
  late final GeneratedColumn<int> brewTimeSeconds = GeneratedColumn<int>(
    'brew_time_seconds',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _ratingMeta = const VerificationMeta('rating');
  @override
  late final GeneratedColumn<double> rating = GeneratedColumn<double>(
    'rating',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _tastingNotesMeta = const VerificationMeta(
    'tastingNotes',
  );
  @override
  late final GeneratedColumn<String> tastingNotes = GeneratedColumn<String>(
    'tasting_notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _flavourTagsJsonMeta = const VerificationMeta(
    'flavourTagsJson',
  );
  @override
  late final GeneratedColumn<String> flavourTagsJson = GeneratedColumn<String>(
    'flavour_tags_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('[]'),
  );
  static const VerificationMeta _isFavouriteMeta = const VerificationMeta(
    'isFavourite',
  );
  @override
  late final GeneratedColumn<bool> isFavourite = GeneratedColumn<bool>(
    'is_favourite',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_favourite" IN (0, 1))',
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
    beanId,
    methodId,
    brewedAt,
    doseGrams,
    yieldGrams,
    waterTempC,
    grindSetting,
    brewTimeSeconds,
    rating,
    tastingNotes,
    flavourTagsJson,
    isFavourite,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'brew_sessions';
  @override
  VerificationContext validateIntegrity(
    Insertable<BrewSession> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('bean_id')) {
      context.handle(
        _beanIdMeta,
        beanId.isAcceptableOrUnknown(data['bean_id']!, _beanIdMeta),
      );
    }
    if (data.containsKey('method_id')) {
      context.handle(
        _methodIdMeta,
        methodId.isAcceptableOrUnknown(data['method_id']!, _methodIdMeta),
      );
    }
    if (data.containsKey('brewed_at')) {
      context.handle(
        _brewedAtMeta,
        brewedAt.isAcceptableOrUnknown(data['brewed_at']!, _brewedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_brewedAtMeta);
    }
    if (data.containsKey('dose_grams')) {
      context.handle(
        _doseGramsMeta,
        doseGrams.isAcceptableOrUnknown(data['dose_grams']!, _doseGramsMeta),
      );
    } else if (isInserting) {
      context.missing(_doseGramsMeta);
    }
    if (data.containsKey('yield_grams')) {
      context.handle(
        _yieldGramsMeta,
        yieldGrams.isAcceptableOrUnknown(data['yield_grams']!, _yieldGramsMeta),
      );
    } else if (isInserting) {
      context.missing(_yieldGramsMeta);
    }
    if (data.containsKey('water_temp_c')) {
      context.handle(
        _waterTempCMeta,
        waterTempC.isAcceptableOrUnknown(
          data['water_temp_c']!,
          _waterTempCMeta,
        ),
      );
    }
    if (data.containsKey('grind_setting')) {
      context.handle(
        _grindSettingMeta,
        grindSetting.isAcceptableOrUnknown(
          data['grind_setting']!,
          _grindSettingMeta,
        ),
      );
    }
    if (data.containsKey('brew_time_seconds')) {
      context.handle(
        _brewTimeSecondsMeta,
        brewTimeSeconds.isAcceptableOrUnknown(
          data['brew_time_seconds']!,
          _brewTimeSecondsMeta,
        ),
      );
    }
    if (data.containsKey('rating')) {
      context.handle(
        _ratingMeta,
        rating.isAcceptableOrUnknown(data['rating']!, _ratingMeta),
      );
    }
    if (data.containsKey('tasting_notes')) {
      context.handle(
        _tastingNotesMeta,
        tastingNotes.isAcceptableOrUnknown(
          data['tasting_notes']!,
          _tastingNotesMeta,
        ),
      );
    }
    if (data.containsKey('flavour_tags_json')) {
      context.handle(
        _flavourTagsJsonMeta,
        flavourTagsJson.isAcceptableOrUnknown(
          data['flavour_tags_json']!,
          _flavourTagsJsonMeta,
        ),
      );
    }
    if (data.containsKey('is_favourite')) {
      context.handle(
        _isFavouriteMeta,
        isFavourite.isAcceptableOrUnknown(
          data['is_favourite']!,
          _isFavouriteMeta,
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
  BrewSession map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return BrewSession(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      beanId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}bean_id'],
      ),
      methodId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}method_id'],
      ),
      brewedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}brewed_at'],
      )!,
      doseGrams: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}dose_grams'],
      )!,
      yieldGrams: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}yield_grams'],
      )!,
      waterTempC: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}water_temp_c'],
      ),
      grindSetting: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}grind_setting'],
      ),
      brewTimeSeconds: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}brew_time_seconds'],
      ),
      rating: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}rating'],
      ),
      tastingNotes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tasting_notes'],
      ),
      flavourTagsJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}flavour_tags_json'],
      )!,
      isFavourite: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_favourite'],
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
  $BrewSessionsTable createAlias(String alias) {
    return $BrewSessionsTable(attachedDatabase, alias);
  }
}

class BrewSession extends DataClass implements Insertable<BrewSession> {
  final int id;
  final int? beanId;
  final int? methodId;
  final DateTime brewedAt;
  final double doseGrams;
  final double yieldGrams;
  final double? waterTempC;
  final String? grindSetting;
  final int? brewTimeSeconds;
  final double? rating;
  final String? tastingNotes;

  /// JSON-encoded array of user-entered flavour tag strings.
  final String flavourTagsJson;
  final bool isFavourite;
  final DateTime createdAt;
  final DateTime updatedAt;
  const BrewSession({
    required this.id,
    this.beanId,
    this.methodId,
    required this.brewedAt,
    required this.doseGrams,
    required this.yieldGrams,
    this.waterTempC,
    this.grindSetting,
    this.brewTimeSeconds,
    this.rating,
    this.tastingNotes,
    required this.flavourTagsJson,
    required this.isFavourite,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    if (!nullToAbsent || beanId != null) {
      map['bean_id'] = Variable<int>(beanId);
    }
    if (!nullToAbsent || methodId != null) {
      map['method_id'] = Variable<int>(methodId);
    }
    map['brewed_at'] = Variable<DateTime>(brewedAt);
    map['dose_grams'] = Variable<double>(doseGrams);
    map['yield_grams'] = Variable<double>(yieldGrams);
    if (!nullToAbsent || waterTempC != null) {
      map['water_temp_c'] = Variable<double>(waterTempC);
    }
    if (!nullToAbsent || grindSetting != null) {
      map['grind_setting'] = Variable<String>(grindSetting);
    }
    if (!nullToAbsent || brewTimeSeconds != null) {
      map['brew_time_seconds'] = Variable<int>(brewTimeSeconds);
    }
    if (!nullToAbsent || rating != null) {
      map['rating'] = Variable<double>(rating);
    }
    if (!nullToAbsent || tastingNotes != null) {
      map['tasting_notes'] = Variable<String>(tastingNotes);
    }
    map['flavour_tags_json'] = Variable<String>(flavourTagsJson);
    map['is_favourite'] = Variable<bool>(isFavourite);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  BrewSessionsCompanion toCompanion(bool nullToAbsent) {
    return BrewSessionsCompanion(
      id: Value(id),
      beanId: beanId == null && nullToAbsent
          ? const Value.absent()
          : Value(beanId),
      methodId: methodId == null && nullToAbsent
          ? const Value.absent()
          : Value(methodId),
      brewedAt: Value(brewedAt),
      doseGrams: Value(doseGrams),
      yieldGrams: Value(yieldGrams),
      waterTempC: waterTempC == null && nullToAbsent
          ? const Value.absent()
          : Value(waterTempC),
      grindSetting: grindSetting == null && nullToAbsent
          ? const Value.absent()
          : Value(grindSetting),
      brewTimeSeconds: brewTimeSeconds == null && nullToAbsent
          ? const Value.absent()
          : Value(brewTimeSeconds),
      rating: rating == null && nullToAbsent
          ? const Value.absent()
          : Value(rating),
      tastingNotes: tastingNotes == null && nullToAbsent
          ? const Value.absent()
          : Value(tastingNotes),
      flavourTagsJson: Value(flavourTagsJson),
      isFavourite: Value(isFavourite),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory BrewSession.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return BrewSession(
      id: serializer.fromJson<int>(json['id']),
      beanId: serializer.fromJson<int?>(json['beanId']),
      methodId: serializer.fromJson<int?>(json['methodId']),
      brewedAt: serializer.fromJson<DateTime>(json['brewedAt']),
      doseGrams: serializer.fromJson<double>(json['doseGrams']),
      yieldGrams: serializer.fromJson<double>(json['yieldGrams']),
      waterTempC: serializer.fromJson<double?>(json['waterTempC']),
      grindSetting: serializer.fromJson<String?>(json['grindSetting']),
      brewTimeSeconds: serializer.fromJson<int?>(json['brewTimeSeconds']),
      rating: serializer.fromJson<double?>(json['rating']),
      tastingNotes: serializer.fromJson<String?>(json['tastingNotes']),
      flavourTagsJson: serializer.fromJson<String>(json['flavourTagsJson']),
      isFavourite: serializer.fromJson<bool>(json['isFavourite']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'beanId': serializer.toJson<int?>(beanId),
      'methodId': serializer.toJson<int?>(methodId),
      'brewedAt': serializer.toJson<DateTime>(brewedAt),
      'doseGrams': serializer.toJson<double>(doseGrams),
      'yieldGrams': serializer.toJson<double>(yieldGrams),
      'waterTempC': serializer.toJson<double?>(waterTempC),
      'grindSetting': serializer.toJson<String?>(grindSetting),
      'brewTimeSeconds': serializer.toJson<int?>(brewTimeSeconds),
      'rating': serializer.toJson<double?>(rating),
      'tastingNotes': serializer.toJson<String?>(tastingNotes),
      'flavourTagsJson': serializer.toJson<String>(flavourTagsJson),
      'isFavourite': serializer.toJson<bool>(isFavourite),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  BrewSession copyWith({
    int? id,
    Value<int?> beanId = const Value.absent(),
    Value<int?> methodId = const Value.absent(),
    DateTime? brewedAt,
    double? doseGrams,
    double? yieldGrams,
    Value<double?> waterTempC = const Value.absent(),
    Value<String?> grindSetting = const Value.absent(),
    Value<int?> brewTimeSeconds = const Value.absent(),
    Value<double?> rating = const Value.absent(),
    Value<String?> tastingNotes = const Value.absent(),
    String? flavourTagsJson,
    bool? isFavourite,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => BrewSession(
    id: id ?? this.id,
    beanId: beanId.present ? beanId.value : this.beanId,
    methodId: methodId.present ? methodId.value : this.methodId,
    brewedAt: brewedAt ?? this.brewedAt,
    doseGrams: doseGrams ?? this.doseGrams,
    yieldGrams: yieldGrams ?? this.yieldGrams,
    waterTempC: waterTempC.present ? waterTempC.value : this.waterTempC,
    grindSetting: grindSetting.present ? grindSetting.value : this.grindSetting,
    brewTimeSeconds: brewTimeSeconds.present
        ? brewTimeSeconds.value
        : this.brewTimeSeconds,
    rating: rating.present ? rating.value : this.rating,
    tastingNotes: tastingNotes.present ? tastingNotes.value : this.tastingNotes,
    flavourTagsJson: flavourTagsJson ?? this.flavourTagsJson,
    isFavourite: isFavourite ?? this.isFavourite,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  BrewSession copyWithCompanion(BrewSessionsCompanion data) {
    return BrewSession(
      id: data.id.present ? data.id.value : this.id,
      beanId: data.beanId.present ? data.beanId.value : this.beanId,
      methodId: data.methodId.present ? data.methodId.value : this.methodId,
      brewedAt: data.brewedAt.present ? data.brewedAt.value : this.brewedAt,
      doseGrams: data.doseGrams.present ? data.doseGrams.value : this.doseGrams,
      yieldGrams: data.yieldGrams.present
          ? data.yieldGrams.value
          : this.yieldGrams,
      waterTempC: data.waterTempC.present
          ? data.waterTempC.value
          : this.waterTempC,
      grindSetting: data.grindSetting.present
          ? data.grindSetting.value
          : this.grindSetting,
      brewTimeSeconds: data.brewTimeSeconds.present
          ? data.brewTimeSeconds.value
          : this.brewTimeSeconds,
      rating: data.rating.present ? data.rating.value : this.rating,
      tastingNotes: data.tastingNotes.present
          ? data.tastingNotes.value
          : this.tastingNotes,
      flavourTagsJson: data.flavourTagsJson.present
          ? data.flavourTagsJson.value
          : this.flavourTagsJson,
      isFavourite: data.isFavourite.present
          ? data.isFavourite.value
          : this.isFavourite,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('BrewSession(')
          ..write('id: $id, ')
          ..write('beanId: $beanId, ')
          ..write('methodId: $methodId, ')
          ..write('brewedAt: $brewedAt, ')
          ..write('doseGrams: $doseGrams, ')
          ..write('yieldGrams: $yieldGrams, ')
          ..write('waterTempC: $waterTempC, ')
          ..write('grindSetting: $grindSetting, ')
          ..write('brewTimeSeconds: $brewTimeSeconds, ')
          ..write('rating: $rating, ')
          ..write('tastingNotes: $tastingNotes, ')
          ..write('flavourTagsJson: $flavourTagsJson, ')
          ..write('isFavourite: $isFavourite, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    beanId,
    methodId,
    brewedAt,
    doseGrams,
    yieldGrams,
    waterTempC,
    grindSetting,
    brewTimeSeconds,
    rating,
    tastingNotes,
    flavourTagsJson,
    isFavourite,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is BrewSession &&
          other.id == this.id &&
          other.beanId == this.beanId &&
          other.methodId == this.methodId &&
          other.brewedAt == this.brewedAt &&
          other.doseGrams == this.doseGrams &&
          other.yieldGrams == this.yieldGrams &&
          other.waterTempC == this.waterTempC &&
          other.grindSetting == this.grindSetting &&
          other.brewTimeSeconds == this.brewTimeSeconds &&
          other.rating == this.rating &&
          other.tastingNotes == this.tastingNotes &&
          other.flavourTagsJson == this.flavourTagsJson &&
          other.isFavourite == this.isFavourite &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class BrewSessionsCompanion extends UpdateCompanion<BrewSession> {
  final Value<int> id;
  final Value<int?> beanId;
  final Value<int?> methodId;
  final Value<DateTime> brewedAt;
  final Value<double> doseGrams;
  final Value<double> yieldGrams;
  final Value<double?> waterTempC;
  final Value<String?> grindSetting;
  final Value<int?> brewTimeSeconds;
  final Value<double?> rating;
  final Value<String?> tastingNotes;
  final Value<String> flavourTagsJson;
  final Value<bool> isFavourite;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  const BrewSessionsCompanion({
    this.id = const Value.absent(),
    this.beanId = const Value.absent(),
    this.methodId = const Value.absent(),
    this.brewedAt = const Value.absent(),
    this.doseGrams = const Value.absent(),
    this.yieldGrams = const Value.absent(),
    this.waterTempC = const Value.absent(),
    this.grindSetting = const Value.absent(),
    this.brewTimeSeconds = const Value.absent(),
    this.rating = const Value.absent(),
    this.tastingNotes = const Value.absent(),
    this.flavourTagsJson = const Value.absent(),
    this.isFavourite = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  BrewSessionsCompanion.insert({
    this.id = const Value.absent(),
    this.beanId = const Value.absent(),
    this.methodId = const Value.absent(),
    required DateTime brewedAt,
    required double doseGrams,
    required double yieldGrams,
    this.waterTempC = const Value.absent(),
    this.grindSetting = const Value.absent(),
    this.brewTimeSeconds = const Value.absent(),
    this.rating = const Value.absent(),
    this.tastingNotes = const Value.absent(),
    this.flavourTagsJson = const Value.absent(),
    this.isFavourite = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : brewedAt = Value(brewedAt),
       doseGrams = Value(doseGrams),
       yieldGrams = Value(yieldGrams),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<BrewSession> custom({
    Expression<int>? id,
    Expression<int>? beanId,
    Expression<int>? methodId,
    Expression<DateTime>? brewedAt,
    Expression<double>? doseGrams,
    Expression<double>? yieldGrams,
    Expression<double>? waterTempC,
    Expression<String>? grindSetting,
    Expression<int>? brewTimeSeconds,
    Expression<double>? rating,
    Expression<String>? tastingNotes,
    Expression<String>? flavourTagsJson,
    Expression<bool>? isFavourite,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (beanId != null) 'bean_id': beanId,
      if (methodId != null) 'method_id': methodId,
      if (brewedAt != null) 'brewed_at': brewedAt,
      if (doseGrams != null) 'dose_grams': doseGrams,
      if (yieldGrams != null) 'yield_grams': yieldGrams,
      if (waterTempC != null) 'water_temp_c': waterTempC,
      if (grindSetting != null) 'grind_setting': grindSetting,
      if (brewTimeSeconds != null) 'brew_time_seconds': brewTimeSeconds,
      if (rating != null) 'rating': rating,
      if (tastingNotes != null) 'tasting_notes': tastingNotes,
      if (flavourTagsJson != null) 'flavour_tags_json': flavourTagsJson,
      if (isFavourite != null) 'is_favourite': isFavourite,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  BrewSessionsCompanion copyWith({
    Value<int>? id,
    Value<int?>? beanId,
    Value<int?>? methodId,
    Value<DateTime>? brewedAt,
    Value<double>? doseGrams,
    Value<double>? yieldGrams,
    Value<double?>? waterTempC,
    Value<String?>? grindSetting,
    Value<int?>? brewTimeSeconds,
    Value<double?>? rating,
    Value<String?>? tastingNotes,
    Value<String>? flavourTagsJson,
    Value<bool>? isFavourite,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
  }) {
    return BrewSessionsCompanion(
      id: id ?? this.id,
      beanId: beanId ?? this.beanId,
      methodId: methodId ?? this.methodId,
      brewedAt: brewedAt ?? this.brewedAt,
      doseGrams: doseGrams ?? this.doseGrams,
      yieldGrams: yieldGrams ?? this.yieldGrams,
      waterTempC: waterTempC ?? this.waterTempC,
      grindSetting: grindSetting ?? this.grindSetting,
      brewTimeSeconds: brewTimeSeconds ?? this.brewTimeSeconds,
      rating: rating ?? this.rating,
      tastingNotes: tastingNotes ?? this.tastingNotes,
      flavourTagsJson: flavourTagsJson ?? this.flavourTagsJson,
      isFavourite: isFavourite ?? this.isFavourite,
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
    if (beanId.present) {
      map['bean_id'] = Variable<int>(beanId.value);
    }
    if (methodId.present) {
      map['method_id'] = Variable<int>(methodId.value);
    }
    if (brewedAt.present) {
      map['brewed_at'] = Variable<DateTime>(brewedAt.value);
    }
    if (doseGrams.present) {
      map['dose_grams'] = Variable<double>(doseGrams.value);
    }
    if (yieldGrams.present) {
      map['yield_grams'] = Variable<double>(yieldGrams.value);
    }
    if (waterTempC.present) {
      map['water_temp_c'] = Variable<double>(waterTempC.value);
    }
    if (grindSetting.present) {
      map['grind_setting'] = Variable<String>(grindSetting.value);
    }
    if (brewTimeSeconds.present) {
      map['brew_time_seconds'] = Variable<int>(brewTimeSeconds.value);
    }
    if (rating.present) {
      map['rating'] = Variable<double>(rating.value);
    }
    if (tastingNotes.present) {
      map['tasting_notes'] = Variable<String>(tastingNotes.value);
    }
    if (flavourTagsJson.present) {
      map['flavour_tags_json'] = Variable<String>(flavourTagsJson.value);
    }
    if (isFavourite.present) {
      map['is_favourite'] = Variable<bool>(isFavourite.value);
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
    return (StringBuffer('BrewSessionsCompanion(')
          ..write('id: $id, ')
          ..write('beanId: $beanId, ')
          ..write('methodId: $methodId, ')
          ..write('brewedAt: $brewedAt, ')
          ..write('doseGrams: $doseGrams, ')
          ..write('yieldGrams: $yieldGrams, ')
          ..write('waterTempC: $waterTempC, ')
          ..write('grindSetting: $grindSetting, ')
          ..write('brewTimeSeconds: $brewTimeSeconds, ')
          ..write('rating: $rating, ')
          ..write('tastingNotes: $tastingNotes, ')
          ..write('flavourTagsJson: $flavourTagsJson, ')
          ..write('isFavourite: $isFavourite, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $BrewRecipesTable extends BrewRecipes
    with TableInfo<$BrewRecipesTable, BrewRecipe> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $BrewRecipesTable(this.attachedDatabase, [this._alias]);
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
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 80,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _methodIdMeta = const VerificationMeta(
    'methodId',
  );
  @override
  late final GeneratedColumn<int> methodId = GeneratedColumn<int>(
    'method_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES brew_methods (id) ON DELETE SET NULL',
    ),
  );
  static const VerificationMeta _doseGramsMeta = const VerificationMeta(
    'doseGrams',
  );
  @override
  late final GeneratedColumn<double> doseGrams = GeneratedColumn<double>(
    'dose_grams',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _yieldGramsMeta = const VerificationMeta(
    'yieldGrams',
  );
  @override
  late final GeneratedColumn<double> yieldGrams = GeneratedColumn<double>(
    'yield_grams',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _waterTempCMeta = const VerificationMeta(
    'waterTempC',
  );
  @override
  late final GeneratedColumn<double> waterTempC = GeneratedColumn<double>(
    'water_temp_c',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _grindSettingMeta = const VerificationMeta(
    'grindSetting',
  );
  @override
  late final GeneratedColumn<String> grindSetting = GeneratedColumn<String>(
    'grind_setting',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _brewTimeSecondsMeta = const VerificationMeta(
    'brewTimeSeconds',
  );
  @override
  late final GeneratedColumn<int> brewTimeSeconds = GeneratedColumn<int>(
    'brew_time_seconds',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sourceBrewIdMeta = const VerificationMeta(
    'sourceBrewId',
  );
  @override
  late final GeneratedColumn<int> sourceBrewId = GeneratedColumn<int>(
    'source_brew_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES brew_sessions (id) ON DELETE SET NULL',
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
    methodId,
    doseGrams,
    yieldGrams,
    waterTempC,
    grindSetting,
    brewTimeSeconds,
    notes,
    sourceBrewId,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'brew_recipes';
  @override
  VerificationContext validateIntegrity(
    Insertable<BrewRecipe> instance, {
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
    if (data.containsKey('method_id')) {
      context.handle(
        _methodIdMeta,
        methodId.isAcceptableOrUnknown(data['method_id']!, _methodIdMeta),
      );
    }
    if (data.containsKey('dose_grams')) {
      context.handle(
        _doseGramsMeta,
        doseGrams.isAcceptableOrUnknown(data['dose_grams']!, _doseGramsMeta),
      );
    } else if (isInserting) {
      context.missing(_doseGramsMeta);
    }
    if (data.containsKey('yield_grams')) {
      context.handle(
        _yieldGramsMeta,
        yieldGrams.isAcceptableOrUnknown(data['yield_grams']!, _yieldGramsMeta),
      );
    } else if (isInserting) {
      context.missing(_yieldGramsMeta);
    }
    if (data.containsKey('water_temp_c')) {
      context.handle(
        _waterTempCMeta,
        waterTempC.isAcceptableOrUnknown(
          data['water_temp_c']!,
          _waterTempCMeta,
        ),
      );
    }
    if (data.containsKey('grind_setting')) {
      context.handle(
        _grindSettingMeta,
        grindSetting.isAcceptableOrUnknown(
          data['grind_setting']!,
          _grindSettingMeta,
        ),
      );
    }
    if (data.containsKey('brew_time_seconds')) {
      context.handle(
        _brewTimeSecondsMeta,
        brewTimeSeconds.isAcceptableOrUnknown(
          data['brew_time_seconds']!,
          _brewTimeSecondsMeta,
        ),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('source_brew_id')) {
      context.handle(
        _sourceBrewIdMeta,
        sourceBrewId.isAcceptableOrUnknown(
          data['source_brew_id']!,
          _sourceBrewIdMeta,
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
  BrewRecipe map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return BrewRecipe(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      methodId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}method_id'],
      ),
      doseGrams: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}dose_grams'],
      )!,
      yieldGrams: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}yield_grams'],
      )!,
      waterTempC: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}water_temp_c'],
      ),
      grindSetting: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}grind_setting'],
      ),
      brewTimeSeconds: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}brew_time_seconds'],
      ),
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
      sourceBrewId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}source_brew_id'],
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
  $BrewRecipesTable createAlias(String alias) {
    return $BrewRecipesTable(attachedDatabase, alias);
  }
}

class BrewRecipe extends DataClass implements Insertable<BrewRecipe> {
  final int id;
  final String name;
  final int? methodId;
  final double doseGrams;
  final double yieldGrams;
  final double? waterTempC;
  final String? grindSetting;
  final int? brewTimeSeconds;
  final String? notes;
  final int? sourceBrewId;
  final DateTime createdAt;
  final DateTime updatedAt;
  const BrewRecipe({
    required this.id,
    required this.name,
    this.methodId,
    required this.doseGrams,
    required this.yieldGrams,
    this.waterTempC,
    this.grindSetting,
    this.brewTimeSeconds,
    this.notes,
    this.sourceBrewId,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || methodId != null) {
      map['method_id'] = Variable<int>(methodId);
    }
    map['dose_grams'] = Variable<double>(doseGrams);
    map['yield_grams'] = Variable<double>(yieldGrams);
    if (!nullToAbsent || waterTempC != null) {
      map['water_temp_c'] = Variable<double>(waterTempC);
    }
    if (!nullToAbsent || grindSetting != null) {
      map['grind_setting'] = Variable<String>(grindSetting);
    }
    if (!nullToAbsent || brewTimeSeconds != null) {
      map['brew_time_seconds'] = Variable<int>(brewTimeSeconds);
    }
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    if (!nullToAbsent || sourceBrewId != null) {
      map['source_brew_id'] = Variable<int>(sourceBrewId);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  BrewRecipesCompanion toCompanion(bool nullToAbsent) {
    return BrewRecipesCompanion(
      id: Value(id),
      name: Value(name),
      methodId: methodId == null && nullToAbsent
          ? const Value.absent()
          : Value(methodId),
      doseGrams: Value(doseGrams),
      yieldGrams: Value(yieldGrams),
      waterTempC: waterTempC == null && nullToAbsent
          ? const Value.absent()
          : Value(waterTempC),
      grindSetting: grindSetting == null && nullToAbsent
          ? const Value.absent()
          : Value(grindSetting),
      brewTimeSeconds: brewTimeSeconds == null && nullToAbsent
          ? const Value.absent()
          : Value(brewTimeSeconds),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      sourceBrewId: sourceBrewId == null && nullToAbsent
          ? const Value.absent()
          : Value(sourceBrewId),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory BrewRecipe.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return BrewRecipe(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      methodId: serializer.fromJson<int?>(json['methodId']),
      doseGrams: serializer.fromJson<double>(json['doseGrams']),
      yieldGrams: serializer.fromJson<double>(json['yieldGrams']),
      waterTempC: serializer.fromJson<double?>(json['waterTempC']),
      grindSetting: serializer.fromJson<String?>(json['grindSetting']),
      brewTimeSeconds: serializer.fromJson<int?>(json['brewTimeSeconds']),
      notes: serializer.fromJson<String?>(json['notes']),
      sourceBrewId: serializer.fromJson<int?>(json['sourceBrewId']),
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
      'methodId': serializer.toJson<int?>(methodId),
      'doseGrams': serializer.toJson<double>(doseGrams),
      'yieldGrams': serializer.toJson<double>(yieldGrams),
      'waterTempC': serializer.toJson<double?>(waterTempC),
      'grindSetting': serializer.toJson<String?>(grindSetting),
      'brewTimeSeconds': serializer.toJson<int?>(brewTimeSeconds),
      'notes': serializer.toJson<String?>(notes),
      'sourceBrewId': serializer.toJson<int?>(sourceBrewId),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  BrewRecipe copyWith({
    int? id,
    String? name,
    Value<int?> methodId = const Value.absent(),
    double? doseGrams,
    double? yieldGrams,
    Value<double?> waterTempC = const Value.absent(),
    Value<String?> grindSetting = const Value.absent(),
    Value<int?> brewTimeSeconds = const Value.absent(),
    Value<String?> notes = const Value.absent(),
    Value<int?> sourceBrewId = const Value.absent(),
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => BrewRecipe(
    id: id ?? this.id,
    name: name ?? this.name,
    methodId: methodId.present ? methodId.value : this.methodId,
    doseGrams: doseGrams ?? this.doseGrams,
    yieldGrams: yieldGrams ?? this.yieldGrams,
    waterTempC: waterTempC.present ? waterTempC.value : this.waterTempC,
    grindSetting: grindSetting.present ? grindSetting.value : this.grindSetting,
    brewTimeSeconds: brewTimeSeconds.present
        ? brewTimeSeconds.value
        : this.brewTimeSeconds,
    notes: notes.present ? notes.value : this.notes,
    sourceBrewId: sourceBrewId.present ? sourceBrewId.value : this.sourceBrewId,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  BrewRecipe copyWithCompanion(BrewRecipesCompanion data) {
    return BrewRecipe(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      methodId: data.methodId.present ? data.methodId.value : this.methodId,
      doseGrams: data.doseGrams.present ? data.doseGrams.value : this.doseGrams,
      yieldGrams: data.yieldGrams.present
          ? data.yieldGrams.value
          : this.yieldGrams,
      waterTempC: data.waterTempC.present
          ? data.waterTempC.value
          : this.waterTempC,
      grindSetting: data.grindSetting.present
          ? data.grindSetting.value
          : this.grindSetting,
      brewTimeSeconds: data.brewTimeSeconds.present
          ? data.brewTimeSeconds.value
          : this.brewTimeSeconds,
      notes: data.notes.present ? data.notes.value : this.notes,
      sourceBrewId: data.sourceBrewId.present
          ? data.sourceBrewId.value
          : this.sourceBrewId,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('BrewRecipe(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('methodId: $methodId, ')
          ..write('doseGrams: $doseGrams, ')
          ..write('yieldGrams: $yieldGrams, ')
          ..write('waterTempC: $waterTempC, ')
          ..write('grindSetting: $grindSetting, ')
          ..write('brewTimeSeconds: $brewTimeSeconds, ')
          ..write('notes: $notes, ')
          ..write('sourceBrewId: $sourceBrewId, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    methodId,
    doseGrams,
    yieldGrams,
    waterTempC,
    grindSetting,
    brewTimeSeconds,
    notes,
    sourceBrewId,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is BrewRecipe &&
          other.id == this.id &&
          other.name == this.name &&
          other.methodId == this.methodId &&
          other.doseGrams == this.doseGrams &&
          other.yieldGrams == this.yieldGrams &&
          other.waterTempC == this.waterTempC &&
          other.grindSetting == this.grindSetting &&
          other.brewTimeSeconds == this.brewTimeSeconds &&
          other.notes == this.notes &&
          other.sourceBrewId == this.sourceBrewId &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class BrewRecipesCompanion extends UpdateCompanion<BrewRecipe> {
  final Value<int> id;
  final Value<String> name;
  final Value<int?> methodId;
  final Value<double> doseGrams;
  final Value<double> yieldGrams;
  final Value<double?> waterTempC;
  final Value<String?> grindSetting;
  final Value<int?> brewTimeSeconds;
  final Value<String?> notes;
  final Value<int?> sourceBrewId;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  const BrewRecipesCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.methodId = const Value.absent(),
    this.doseGrams = const Value.absent(),
    this.yieldGrams = const Value.absent(),
    this.waterTempC = const Value.absent(),
    this.grindSetting = const Value.absent(),
    this.brewTimeSeconds = const Value.absent(),
    this.notes = const Value.absent(),
    this.sourceBrewId = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  BrewRecipesCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    this.methodId = const Value.absent(),
    required double doseGrams,
    required double yieldGrams,
    this.waterTempC = const Value.absent(),
    this.grindSetting = const Value.absent(),
    this.brewTimeSeconds = const Value.absent(),
    this.notes = const Value.absent(),
    this.sourceBrewId = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : name = Value(name),
       doseGrams = Value(doseGrams),
       yieldGrams = Value(yieldGrams),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<BrewRecipe> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<int>? methodId,
    Expression<double>? doseGrams,
    Expression<double>? yieldGrams,
    Expression<double>? waterTempC,
    Expression<String>? grindSetting,
    Expression<int>? brewTimeSeconds,
    Expression<String>? notes,
    Expression<int>? sourceBrewId,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (methodId != null) 'method_id': methodId,
      if (doseGrams != null) 'dose_grams': doseGrams,
      if (yieldGrams != null) 'yield_grams': yieldGrams,
      if (waterTempC != null) 'water_temp_c': waterTempC,
      if (grindSetting != null) 'grind_setting': grindSetting,
      if (brewTimeSeconds != null) 'brew_time_seconds': brewTimeSeconds,
      if (notes != null) 'notes': notes,
      if (sourceBrewId != null) 'source_brew_id': sourceBrewId,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  BrewRecipesCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<int?>? methodId,
    Value<double>? doseGrams,
    Value<double>? yieldGrams,
    Value<double?>? waterTempC,
    Value<String?>? grindSetting,
    Value<int?>? brewTimeSeconds,
    Value<String?>? notes,
    Value<int?>? sourceBrewId,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
  }) {
    return BrewRecipesCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      methodId: methodId ?? this.methodId,
      doseGrams: doseGrams ?? this.doseGrams,
      yieldGrams: yieldGrams ?? this.yieldGrams,
      waterTempC: waterTempC ?? this.waterTempC,
      grindSetting: grindSetting ?? this.grindSetting,
      brewTimeSeconds: brewTimeSeconds ?? this.brewTimeSeconds,
      notes: notes ?? this.notes,
      sourceBrewId: sourceBrewId ?? this.sourceBrewId,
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
    if (methodId.present) {
      map['method_id'] = Variable<int>(methodId.value);
    }
    if (doseGrams.present) {
      map['dose_grams'] = Variable<double>(doseGrams.value);
    }
    if (yieldGrams.present) {
      map['yield_grams'] = Variable<double>(yieldGrams.value);
    }
    if (waterTempC.present) {
      map['water_temp_c'] = Variable<double>(waterTempC.value);
    }
    if (grindSetting.present) {
      map['grind_setting'] = Variable<String>(grindSetting.value);
    }
    if (brewTimeSeconds.present) {
      map['brew_time_seconds'] = Variable<int>(brewTimeSeconds.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (sourceBrewId.present) {
      map['source_brew_id'] = Variable<int>(sourceBrewId.value);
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
    return (StringBuffer('BrewRecipesCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('methodId: $methodId, ')
          ..write('doseGrams: $doseGrams, ')
          ..write('yieldGrams: $yieldGrams, ')
          ..write('waterTempC: $waterTempC, ')
          ..write('grindSetting: $grindSetting, ')
          ..write('brewTimeSeconds: $brewTimeSeconds, ')
          ..write('notes: $notes, ')
          ..write('sourceBrewId: $sourceBrewId, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $EquipmentItemsTable extends EquipmentItems
    with TableInfo<$EquipmentItemsTable, EquipmentItem> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $EquipmentItemsTable(this.attachedDatabase, [this._alias]);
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
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 80,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _typeMeta = const VerificationMeta('type');
  @override
  late final GeneratedColumn<String> type = GeneratedColumn<String>(
    'type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('other'),
  );
  static const VerificationMeta _brandModelMeta = const VerificationMeta(
    'brandModel',
  );
  @override
  late final GeneratedColumn<String> brandModel = GeneratedColumn<String>(
    'brand_model',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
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
    name,
    type,
    brandModel,
    notes,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'equipment_items';
  @override
  VerificationContext validateIntegrity(
    Insertable<EquipmentItem> instance, {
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
    if (data.containsKey('type')) {
      context.handle(
        _typeMeta,
        type.isAcceptableOrUnknown(data['type']!, _typeMeta),
      );
    }
    if (data.containsKey('brand_model')) {
      context.handle(
        _brandModelMeta,
        brandModel.isAcceptableOrUnknown(data['brand_model']!, _brandModelMeta),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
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
  EquipmentItem map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return EquipmentItem(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      type: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}type'],
      )!,
      brandModel: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}brand_model'],
      ),
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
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
  $EquipmentItemsTable createAlias(String alias) {
    return $EquipmentItemsTable(attachedDatabase, alias);
  }
}

class EquipmentItem extends DataClass implements Insertable<EquipmentItem> {
  final int id;
  final String name;
  final String type;
  final String? brandModel;
  final String? notes;
  final DateTime createdAt;
  final DateTime updatedAt;
  const EquipmentItem({
    required this.id,
    required this.name,
    required this.type,
    this.brandModel,
    this.notes,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['type'] = Variable<String>(type);
    if (!nullToAbsent || brandModel != null) {
      map['brand_model'] = Variable<String>(brandModel);
    }
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  EquipmentItemsCompanion toCompanion(bool nullToAbsent) {
    return EquipmentItemsCompanion(
      id: Value(id),
      name: Value(name),
      type: Value(type),
      brandModel: brandModel == null && nullToAbsent
          ? const Value.absent()
          : Value(brandModel),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory EquipmentItem.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return EquipmentItem(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      type: serializer.fromJson<String>(json['type']),
      brandModel: serializer.fromJson<String?>(json['brandModel']),
      notes: serializer.fromJson<String?>(json['notes']),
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
      'type': serializer.toJson<String>(type),
      'brandModel': serializer.toJson<String?>(brandModel),
      'notes': serializer.toJson<String?>(notes),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  EquipmentItem copyWith({
    int? id,
    String? name,
    String? type,
    Value<String?> brandModel = const Value.absent(),
    Value<String?> notes = const Value.absent(),
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => EquipmentItem(
    id: id ?? this.id,
    name: name ?? this.name,
    type: type ?? this.type,
    brandModel: brandModel.present ? brandModel.value : this.brandModel,
    notes: notes.present ? notes.value : this.notes,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  EquipmentItem copyWithCompanion(EquipmentItemsCompanion data) {
    return EquipmentItem(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      type: data.type.present ? data.type.value : this.type,
      brandModel: data.brandModel.present
          ? data.brandModel.value
          : this.brandModel,
      notes: data.notes.present ? data.notes.value : this.notes,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('EquipmentItem(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('type: $type, ')
          ..write('brandModel: $brandModel, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, name, type, brandModel, notes, createdAt, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is EquipmentItem &&
          other.id == this.id &&
          other.name == this.name &&
          other.type == this.type &&
          other.brandModel == this.brandModel &&
          other.notes == this.notes &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class EquipmentItemsCompanion extends UpdateCompanion<EquipmentItem> {
  final Value<int> id;
  final Value<String> name;
  final Value<String> type;
  final Value<String?> brandModel;
  final Value<String?> notes;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  const EquipmentItemsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.type = const Value.absent(),
    this.brandModel = const Value.absent(),
    this.notes = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  EquipmentItemsCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    this.type = const Value.absent(),
    this.brandModel = const Value.absent(),
    this.notes = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : name = Value(name),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<EquipmentItem> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? type,
    Expression<String>? brandModel,
    Expression<String>? notes,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (type != null) 'type': type,
      if (brandModel != null) 'brand_model': brandModel,
      if (notes != null) 'notes': notes,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  EquipmentItemsCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<String>? type,
    Value<String?>? brandModel,
    Value<String?>? notes,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
  }) {
    return EquipmentItemsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      type: type ?? this.type,
      brandModel: brandModel ?? this.brandModel,
      notes: notes ?? this.notes,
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
    if (type.present) {
      map['type'] = Variable<String>(type.value);
    }
    if (brandModel.present) {
      map['brand_model'] = Variable<String>(brandModel.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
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
    return (StringBuffer('EquipmentItemsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('type: $type, ')
          ..write('brandModel: $brandModel, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $AppSettingsTable extends AppSettings
    with TableInfo<$AppSettingsTable, AppSetting> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AppSettingsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _themePrefMeta = const VerificationMeta(
    'themePref',
  );
  @override
  late final GeneratedColumn<String> themePref = GeneratedColumn<String>(
    'theme_pref',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('system'),
  );
  static const VerificationMeta _weightUnitMeta = const VerificationMeta(
    'weightUnit',
  );
  @override
  late final GeneratedColumn<String> weightUnit = GeneratedColumn<String>(
    'weight_unit',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('g'),
  );
  static const VerificationMeta _tempUnitMeta = const VerificationMeta(
    'tempUnit',
  );
  @override
  late final GeneratedColumn<String> tempUnit = GeneratedColumn<String>(
    'temp_unit',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('C'),
  );
  static const VerificationMeta _notificationsEnabledMeta =
      const VerificationMeta('notificationsEnabled');
  @override
  late final GeneratedColumn<bool> notificationsEnabled = GeneratedColumn<bool>(
    'notifications_enabled',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("notifications_enabled" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _onboardingCompletedMeta =
      const VerificationMeta('onboardingCompleted');
  @override
  late final GeneratedColumn<bool> onboardingCompleted = GeneratedColumn<bool>(
    'onboarding_completed',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("onboarding_completed" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    themePref,
    weightUnit,
    tempUnit,
    notificationsEnabled,
    onboardingCompleted,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'app_settings';
  @override
  VerificationContext validateIntegrity(
    Insertable<AppSetting> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('theme_pref')) {
      context.handle(
        _themePrefMeta,
        themePref.isAcceptableOrUnknown(data['theme_pref']!, _themePrefMeta),
      );
    }
    if (data.containsKey('weight_unit')) {
      context.handle(
        _weightUnitMeta,
        weightUnit.isAcceptableOrUnknown(data['weight_unit']!, _weightUnitMeta),
      );
    }
    if (data.containsKey('temp_unit')) {
      context.handle(
        _tempUnitMeta,
        tempUnit.isAcceptableOrUnknown(data['temp_unit']!, _tempUnitMeta),
      );
    }
    if (data.containsKey('notifications_enabled')) {
      context.handle(
        _notificationsEnabledMeta,
        notificationsEnabled.isAcceptableOrUnknown(
          data['notifications_enabled']!,
          _notificationsEnabledMeta,
        ),
      );
    }
    if (data.containsKey('onboarding_completed')) {
      context.handle(
        _onboardingCompletedMeta,
        onboardingCompleted.isAcceptableOrUnknown(
          data['onboarding_completed']!,
          _onboardingCompletedMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AppSetting map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AppSetting(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      themePref: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}theme_pref'],
      )!,
      weightUnit: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}weight_unit'],
      )!,
      tempUnit: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}temp_unit'],
      )!,
      notificationsEnabled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}notifications_enabled'],
      )!,
      onboardingCompleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}onboarding_completed'],
      )!,
    );
  }

  @override
  $AppSettingsTable createAlias(String alias) {
    return $AppSettingsTable(attachedDatabase, alias);
  }
}

class AppSetting extends DataClass implements Insertable<AppSetting> {
  final int id;
  final String themePref;
  final String weightUnit;
  final String tempUnit;
  final bool notificationsEnabled;
  final bool onboardingCompleted;
  const AppSetting({
    required this.id,
    required this.themePref,
    required this.weightUnit,
    required this.tempUnit,
    required this.notificationsEnabled,
    required this.onboardingCompleted,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['theme_pref'] = Variable<String>(themePref);
    map['weight_unit'] = Variable<String>(weightUnit);
    map['temp_unit'] = Variable<String>(tempUnit);
    map['notifications_enabled'] = Variable<bool>(notificationsEnabled);
    map['onboarding_completed'] = Variable<bool>(onboardingCompleted);
    return map;
  }

  AppSettingsCompanion toCompanion(bool nullToAbsent) {
    return AppSettingsCompanion(
      id: Value(id),
      themePref: Value(themePref),
      weightUnit: Value(weightUnit),
      tempUnit: Value(tempUnit),
      notificationsEnabled: Value(notificationsEnabled),
      onboardingCompleted: Value(onboardingCompleted),
    );
  }

  factory AppSetting.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AppSetting(
      id: serializer.fromJson<int>(json['id']),
      themePref: serializer.fromJson<String>(json['themePref']),
      weightUnit: serializer.fromJson<String>(json['weightUnit']),
      tempUnit: serializer.fromJson<String>(json['tempUnit']),
      notificationsEnabled: serializer.fromJson<bool>(
        json['notificationsEnabled'],
      ),
      onboardingCompleted: serializer.fromJson<bool>(
        json['onboardingCompleted'],
      ),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'themePref': serializer.toJson<String>(themePref),
      'weightUnit': serializer.toJson<String>(weightUnit),
      'tempUnit': serializer.toJson<String>(tempUnit),
      'notificationsEnabled': serializer.toJson<bool>(notificationsEnabled),
      'onboardingCompleted': serializer.toJson<bool>(onboardingCompleted),
    };
  }

  AppSetting copyWith({
    int? id,
    String? themePref,
    String? weightUnit,
    String? tempUnit,
    bool? notificationsEnabled,
    bool? onboardingCompleted,
  }) => AppSetting(
    id: id ?? this.id,
    themePref: themePref ?? this.themePref,
    weightUnit: weightUnit ?? this.weightUnit,
    tempUnit: tempUnit ?? this.tempUnit,
    notificationsEnabled: notificationsEnabled ?? this.notificationsEnabled,
    onboardingCompleted: onboardingCompleted ?? this.onboardingCompleted,
  );
  AppSetting copyWithCompanion(AppSettingsCompanion data) {
    return AppSetting(
      id: data.id.present ? data.id.value : this.id,
      themePref: data.themePref.present ? data.themePref.value : this.themePref,
      weightUnit: data.weightUnit.present
          ? data.weightUnit.value
          : this.weightUnit,
      tempUnit: data.tempUnit.present ? data.tempUnit.value : this.tempUnit,
      notificationsEnabled: data.notificationsEnabled.present
          ? data.notificationsEnabled.value
          : this.notificationsEnabled,
      onboardingCompleted: data.onboardingCompleted.present
          ? data.onboardingCompleted.value
          : this.onboardingCompleted,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AppSetting(')
          ..write('id: $id, ')
          ..write('themePref: $themePref, ')
          ..write('weightUnit: $weightUnit, ')
          ..write('tempUnit: $tempUnit, ')
          ..write('notificationsEnabled: $notificationsEnabled, ')
          ..write('onboardingCompleted: $onboardingCompleted')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    themePref,
    weightUnit,
    tempUnit,
    notificationsEnabled,
    onboardingCompleted,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AppSetting &&
          other.id == this.id &&
          other.themePref == this.themePref &&
          other.weightUnit == this.weightUnit &&
          other.tempUnit == this.tempUnit &&
          other.notificationsEnabled == this.notificationsEnabled &&
          other.onboardingCompleted == this.onboardingCompleted);
}

class AppSettingsCompanion extends UpdateCompanion<AppSetting> {
  final Value<int> id;
  final Value<String> themePref;
  final Value<String> weightUnit;
  final Value<String> tempUnit;
  final Value<bool> notificationsEnabled;
  final Value<bool> onboardingCompleted;
  const AppSettingsCompanion({
    this.id = const Value.absent(),
    this.themePref = const Value.absent(),
    this.weightUnit = const Value.absent(),
    this.tempUnit = const Value.absent(),
    this.notificationsEnabled = const Value.absent(),
    this.onboardingCompleted = const Value.absent(),
  });
  AppSettingsCompanion.insert({
    this.id = const Value.absent(),
    this.themePref = const Value.absent(),
    this.weightUnit = const Value.absent(),
    this.tempUnit = const Value.absent(),
    this.notificationsEnabled = const Value.absent(),
    this.onboardingCompleted = const Value.absent(),
  });
  static Insertable<AppSetting> custom({
    Expression<int>? id,
    Expression<String>? themePref,
    Expression<String>? weightUnit,
    Expression<String>? tempUnit,
    Expression<bool>? notificationsEnabled,
    Expression<bool>? onboardingCompleted,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (themePref != null) 'theme_pref': themePref,
      if (weightUnit != null) 'weight_unit': weightUnit,
      if (tempUnit != null) 'temp_unit': tempUnit,
      if (notificationsEnabled != null)
        'notifications_enabled': notificationsEnabled,
      if (onboardingCompleted != null)
        'onboarding_completed': onboardingCompleted,
    });
  }

  AppSettingsCompanion copyWith({
    Value<int>? id,
    Value<String>? themePref,
    Value<String>? weightUnit,
    Value<String>? tempUnit,
    Value<bool>? notificationsEnabled,
    Value<bool>? onboardingCompleted,
  }) {
    return AppSettingsCompanion(
      id: id ?? this.id,
      themePref: themePref ?? this.themePref,
      weightUnit: weightUnit ?? this.weightUnit,
      tempUnit: tempUnit ?? this.tempUnit,
      notificationsEnabled: notificationsEnabled ?? this.notificationsEnabled,
      onboardingCompleted: onboardingCompleted ?? this.onboardingCompleted,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (themePref.present) {
      map['theme_pref'] = Variable<String>(themePref.value);
    }
    if (weightUnit.present) {
      map['weight_unit'] = Variable<String>(weightUnit.value);
    }
    if (tempUnit.present) {
      map['temp_unit'] = Variable<String>(tempUnit.value);
    }
    if (notificationsEnabled.present) {
      map['notifications_enabled'] = Variable<bool>(notificationsEnabled.value);
    }
    if (onboardingCompleted.present) {
      map['onboarding_completed'] = Variable<bool>(onboardingCompleted.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AppSettingsCompanion(')
          ..write('id: $id, ')
          ..write('themePref: $themePref, ')
          ..write('weightUnit: $weightUnit, ')
          ..write('tempUnit: $tempUnit, ')
          ..write('notificationsEnabled: $notificationsEnabled, ')
          ..write('onboardingCompleted: $onboardingCompleted')
          ..write(')'))
        .toString();
  }
}

abstract class _$BrewLogDatabase extends GeneratedDatabase {
  _$BrewLogDatabase(QueryExecutor e) : super(e);
  $BrewLogDatabaseManager get managers => $BrewLogDatabaseManager(this);
  late final $CoffeeBeansTable coffeeBeans = $CoffeeBeansTable(this);
  late final $BrewMethodsTable brewMethods = $BrewMethodsTable(this);
  late final $BrewSessionsTable brewSessions = $BrewSessionsTable(this);
  late final $BrewRecipesTable brewRecipes = $BrewRecipesTable(this);
  late final $EquipmentItemsTable equipmentItems = $EquipmentItemsTable(this);
  late final $AppSettingsTable appSettings = $AppSettingsTable(this);
  late final Index idxBeansName = Index(
    'idx_beans_name',
    'CREATE INDEX idx_beans_name ON coffee_beans (name)',
  );
  late final Index idxBeansRoastLevel = Index(
    'idx_beans_roast_level',
    'CREATE INDEX idx_beans_roast_level ON coffee_beans (roast_level)',
  );
  late final Index idxBeansRoastDate = Index(
    'idx_beans_roast_date',
    'CREATE INDEX idx_beans_roast_date ON coffee_beans (roast_date)',
  );
  late final Index idxBeansStatus = Index(
    'idx_beans_status',
    'CREATE INDEX idx_beans_status ON coffee_beans (is_finished, is_archived)',
  );
  late final Index idxMethodsName = Index(
    'idx_methods_name',
    'CREATE INDEX idx_methods_name ON brew_methods (name)',
  );
  late final Index idxBrewsBeanId = Index(
    'idx_brews_bean_id',
    'CREATE INDEX idx_brews_bean_id ON brew_sessions (bean_id)',
  );
  late final Index idxBrewsMethodId = Index(
    'idx_brews_method_id',
    'CREATE INDEX idx_brews_method_id ON brew_sessions (method_id)',
  );
  late final Index idxBrewsBrewedAt = Index(
    'idx_brews_brewed_at',
    'CREATE INDEX idx_brews_brewed_at ON brew_sessions (brewed_at)',
  );
  late final Index idxBrewsRating = Index(
    'idx_brews_rating',
    'CREATE INDEX idx_brews_rating ON brew_sessions (rating)',
  );
  late final Index idxBrewsFavourite = Index(
    'idx_brews_favourite',
    'CREATE INDEX idx_brews_favourite ON brew_sessions (is_favourite)',
  );
  late final Index idxRecipesName = Index(
    'idx_recipes_name',
    'CREATE INDEX idx_recipes_name ON brew_recipes (name)',
  );
  late final Index idxRecipesMethodId = Index(
    'idx_recipes_method_id',
    'CREATE INDEX idx_recipes_method_id ON brew_recipes (method_id)',
  );
  late final Index idxRecipesSourceBrewId = Index(
    'idx_recipes_source_brew_id',
    'CREATE INDEX idx_recipes_source_brew_id ON brew_recipes (source_brew_id)',
  );
  late final Index idxEquipmentType = Index(
    'idx_equipment_type',
    'CREATE INDEX idx_equipment_type ON equipment_items (type)',
  );
  late final Index idxEquipmentName = Index(
    'idx_equipment_name',
    'CREATE INDEX idx_equipment_name ON equipment_items (name)',
  );
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    coffeeBeans,
    brewMethods,
    brewSessions,
    brewRecipes,
    equipmentItems,
    appSettings,
    idxBeansName,
    idxBeansRoastLevel,
    idxBeansRoastDate,
    idxBeansStatus,
    idxMethodsName,
    idxBrewsBeanId,
    idxBrewsMethodId,
    idxBrewsBrewedAt,
    idxBrewsRating,
    idxBrewsFavourite,
    idxRecipesName,
    idxRecipesMethodId,
    idxRecipesSourceBrewId,
    idxEquipmentType,
    idxEquipmentName,
  ];
  @override
  StreamQueryUpdateRules get streamUpdateRules => const StreamQueryUpdateRules([
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'coffee_beans',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('brew_sessions', kind: UpdateKind.update)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'brew_methods',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('brew_sessions', kind: UpdateKind.update)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'brew_methods',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('brew_recipes', kind: UpdateKind.update)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'brew_sessions',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('brew_recipes', kind: UpdateKind.update)],
    ),
  ]);
}

typedef $$CoffeeBeansTableCreateCompanionBuilder =
    CoffeeBeansCompanion Function({
      Value<int> id,
      required String name,
      Value<String?> roaster,
      Value<String?> origin,
      Value<DateTime?> roastDate,
      Value<String> roastLevel,
      required double bagSizeGrams,
      required double remainingGrams,
      Value<double?> price,
      Value<String?> notes,
      Value<String?> photoPath,
      Value<bool> isFinished,
      Value<bool> isArchived,
      required DateTime createdAt,
      required DateTime updatedAt,
    });
typedef $$CoffeeBeansTableUpdateCompanionBuilder =
    CoffeeBeansCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<String?> roaster,
      Value<String?> origin,
      Value<DateTime?> roastDate,
      Value<String> roastLevel,
      Value<double> bagSizeGrams,
      Value<double> remainingGrams,
      Value<double?> price,
      Value<String?> notes,
      Value<String?> photoPath,
      Value<bool> isFinished,
      Value<bool> isArchived,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });

final class $$CoffeeBeansTableReferences
    extends BaseReferences<_$BrewLogDatabase, $CoffeeBeansTable, CoffeeBean> {
  $$CoffeeBeansTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$BrewSessionsTable, List<BrewSession>>
  _brewSessionsRefsTable(_$BrewLogDatabase db) => MultiTypedResultKey.fromTable(
    db.brewSessions,
    aliasName: 'coffee_beans__id__brew_sessions__bean_id',
  );

  $$BrewSessionsTableProcessedTableManager get brewSessionsRefs {
    final manager = $$BrewSessionsTableTableManager(
      $_db,
      $_db.brewSessions,
    ).filter((f) => f.beanId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_brewSessionsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$CoffeeBeansTableFilterComposer
    extends Composer<_$BrewLogDatabase, $CoffeeBeansTable> {
  $$CoffeeBeansTableFilterComposer({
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

  ColumnFilters<String> get roaster => $composableBuilder(
    column: $table.roaster,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get origin => $composableBuilder(
    column: $table.origin,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get roastDate => $composableBuilder(
    column: $table.roastDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get roastLevel => $composableBuilder(
    column: $table.roastLevel,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get bagSizeGrams => $composableBuilder(
    column: $table.bagSizeGrams,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get remainingGrams => $composableBuilder(
    column: $table.remainingGrams,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get price => $composableBuilder(
    column: $table.price,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get photoPath => $composableBuilder(
    column: $table.photoPath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isFinished => $composableBuilder(
    column: $table.isFinished,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isArchived => $composableBuilder(
    column: $table.isArchived,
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

  Expression<bool> brewSessionsRefs(
    Expression<bool> Function($$BrewSessionsTableFilterComposer f) f,
  ) {
    final $$BrewSessionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.brewSessions,
      getReferencedColumn: (t) => t.beanId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BrewSessionsTableFilterComposer(
            $db: $db,
            $table: $db.brewSessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$CoffeeBeansTableOrderingComposer
    extends Composer<_$BrewLogDatabase, $CoffeeBeansTable> {
  $$CoffeeBeansTableOrderingComposer({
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

  ColumnOrderings<String> get roaster => $composableBuilder(
    column: $table.roaster,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get origin => $composableBuilder(
    column: $table.origin,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get roastDate => $composableBuilder(
    column: $table.roastDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get roastLevel => $composableBuilder(
    column: $table.roastLevel,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get bagSizeGrams => $composableBuilder(
    column: $table.bagSizeGrams,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get remainingGrams => $composableBuilder(
    column: $table.remainingGrams,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get price => $composableBuilder(
    column: $table.price,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get photoPath => $composableBuilder(
    column: $table.photoPath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isFinished => $composableBuilder(
    column: $table.isFinished,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isArchived => $composableBuilder(
    column: $table.isArchived,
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

class $$CoffeeBeansTableAnnotationComposer
    extends Composer<_$BrewLogDatabase, $CoffeeBeansTable> {
  $$CoffeeBeansTableAnnotationComposer({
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

  GeneratedColumn<String> get roaster =>
      $composableBuilder(column: $table.roaster, builder: (column) => column);

  GeneratedColumn<String> get origin =>
      $composableBuilder(column: $table.origin, builder: (column) => column);

  GeneratedColumn<DateTime> get roastDate =>
      $composableBuilder(column: $table.roastDate, builder: (column) => column);

  GeneratedColumn<String> get roastLevel => $composableBuilder(
    column: $table.roastLevel,
    builder: (column) => column,
  );

  GeneratedColumn<double> get bagSizeGrams => $composableBuilder(
    column: $table.bagSizeGrams,
    builder: (column) => column,
  );

  GeneratedColumn<double> get remainingGrams => $composableBuilder(
    column: $table.remainingGrams,
    builder: (column) => column,
  );

  GeneratedColumn<double> get price =>
      $composableBuilder(column: $table.price, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<String> get photoPath =>
      $composableBuilder(column: $table.photoPath, builder: (column) => column);

  GeneratedColumn<bool> get isFinished => $composableBuilder(
    column: $table.isFinished,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isArchived => $composableBuilder(
    column: $table.isArchived,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  Expression<T> brewSessionsRefs<T extends Object>(
    Expression<T> Function($$BrewSessionsTableAnnotationComposer a) f,
  ) {
    final $$BrewSessionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.brewSessions,
      getReferencedColumn: (t) => t.beanId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BrewSessionsTableAnnotationComposer(
            $db: $db,
            $table: $db.brewSessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$CoffeeBeansTableTableManager
    extends
        RootTableManager<
          _$BrewLogDatabase,
          $CoffeeBeansTable,
          CoffeeBean,
          $$CoffeeBeansTableFilterComposer,
          $$CoffeeBeansTableOrderingComposer,
          $$CoffeeBeansTableAnnotationComposer,
          $$CoffeeBeansTableCreateCompanionBuilder,
          $$CoffeeBeansTableUpdateCompanionBuilder,
          (CoffeeBean, $$CoffeeBeansTableReferences),
          CoffeeBean,
          PrefetchHooks Function({bool brewSessionsRefs})
        > {
  $$CoffeeBeansTableTableManager(_$BrewLogDatabase db, $CoffeeBeansTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CoffeeBeansTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CoffeeBeansTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CoffeeBeansTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String?> roaster = const Value.absent(),
                Value<String?> origin = const Value.absent(),
                Value<DateTime?> roastDate = const Value.absent(),
                Value<String> roastLevel = const Value.absent(),
                Value<double> bagSizeGrams = const Value.absent(),
                Value<double> remainingGrams = const Value.absent(),
                Value<double?> price = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<String?> photoPath = const Value.absent(),
                Value<bool> isFinished = const Value.absent(),
                Value<bool> isArchived = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => CoffeeBeansCompanion(
                id: id,
                name: name,
                roaster: roaster,
                origin: origin,
                roastDate: roastDate,
                roastLevel: roastLevel,
                bagSizeGrams: bagSizeGrams,
                remainingGrams: remainingGrams,
                price: price,
                notes: notes,
                photoPath: photoPath,
                isFinished: isFinished,
                isArchived: isArchived,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                Value<String?> roaster = const Value.absent(),
                Value<String?> origin = const Value.absent(),
                Value<DateTime?> roastDate = const Value.absent(),
                Value<String> roastLevel = const Value.absent(),
                required double bagSizeGrams,
                required double remainingGrams,
                Value<double?> price = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<String?> photoPath = const Value.absent(),
                Value<bool> isFinished = const Value.absent(),
                Value<bool> isArchived = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
              }) => CoffeeBeansCompanion.insert(
                id: id,
                name: name,
                roaster: roaster,
                origin: origin,
                roastDate: roastDate,
                roastLevel: roastLevel,
                bagSizeGrams: bagSizeGrams,
                remainingGrams: remainingGrams,
                price: price,
                notes: notes,
                photoPath: photoPath,
                isFinished: isFinished,
                isArchived: isArchived,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$CoffeeBeansTable, CoffeeBean>(table),
                  $$CoffeeBeansTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({brewSessionsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (brewSessionsRefs) db.brewSessions],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (brewSessionsRefs)
                    await $_getPrefetchedDataByColumns<
                      CoffeeBean,
                      $CoffeeBeansTable,
                      BrewSession,
                      $BrewSessionsTable
                    >(
                      currentTable: table,
                      referencedTable: $$CoffeeBeansTableReferences
                          ._brewSessionsRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$CoffeeBeansTableReferences(
                            db,
                            table,
                            p0,
                          ).brewSessionsRefs,
                      currentColumn: 'id',
                      referencedColumn: 'bean_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$CoffeeBeansTableProcessedTableManager =
    ProcessedTableManager<
      _$BrewLogDatabase,
      $CoffeeBeansTable,
      CoffeeBean,
      $$CoffeeBeansTableFilterComposer,
      $$CoffeeBeansTableOrderingComposer,
      $$CoffeeBeansTableAnnotationComposer,
      $$CoffeeBeansTableCreateCompanionBuilder,
      $$CoffeeBeansTableUpdateCompanionBuilder,
      (CoffeeBean, $$CoffeeBeansTableReferences),
      CoffeeBean,
      PrefetchHooks Function({bool brewSessionsRefs})
    >;
typedef $$BrewMethodsTableCreateCompanionBuilder =
    BrewMethodsCompanion Function({
      Value<int> id,
      required String name,
      Value<String?> notes,
      Value<double?> defaultRatio,
      Value<double?> defaultTempC,
      required DateTime createdAt,
      required DateTime updatedAt,
    });
typedef $$BrewMethodsTableUpdateCompanionBuilder =
    BrewMethodsCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<String?> notes,
      Value<double?> defaultRatio,
      Value<double?> defaultTempC,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });

final class $$BrewMethodsTableReferences
    extends BaseReferences<_$BrewLogDatabase, $BrewMethodsTable, BrewMethod> {
  $$BrewMethodsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$BrewSessionsTable, List<BrewSession>>
  _brewSessionsRefsTable(_$BrewLogDatabase db) => MultiTypedResultKey.fromTable(
    db.brewSessions,
    aliasName: 'brew_methods__id__brew_sessions__method_id',
  );

  $$BrewSessionsTableProcessedTableManager get brewSessionsRefs {
    final manager = $$BrewSessionsTableTableManager(
      $_db,
      $_db.brewSessions,
    ).filter((f) => f.methodId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_brewSessionsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$BrewRecipesTable, List<BrewRecipe>>
  _brewRecipesRefsTable(_$BrewLogDatabase db) => MultiTypedResultKey.fromTable(
    db.brewRecipes,
    aliasName: 'brew_methods__id__brew_recipes__method_id',
  );

  $$BrewRecipesTableProcessedTableManager get brewRecipesRefs {
    final manager = $$BrewRecipesTableTableManager(
      $_db,
      $_db.brewRecipes,
    ).filter((f) => f.methodId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_brewRecipesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$BrewMethodsTableFilterComposer
    extends Composer<_$BrewLogDatabase, $BrewMethodsTable> {
  $$BrewMethodsTableFilterComposer({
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

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get defaultRatio => $composableBuilder(
    column: $table.defaultRatio,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get defaultTempC => $composableBuilder(
    column: $table.defaultTempC,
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

  Expression<bool> brewSessionsRefs(
    Expression<bool> Function($$BrewSessionsTableFilterComposer f) f,
  ) {
    final $$BrewSessionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.brewSessions,
      getReferencedColumn: (t) => t.methodId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BrewSessionsTableFilterComposer(
            $db: $db,
            $table: $db.brewSessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> brewRecipesRefs(
    Expression<bool> Function($$BrewRecipesTableFilterComposer f) f,
  ) {
    final $$BrewRecipesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.brewRecipes,
      getReferencedColumn: (t) => t.methodId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BrewRecipesTableFilterComposer(
            $db: $db,
            $table: $db.brewRecipes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$BrewMethodsTableOrderingComposer
    extends Composer<_$BrewLogDatabase, $BrewMethodsTable> {
  $$BrewMethodsTableOrderingComposer({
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

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get defaultRatio => $composableBuilder(
    column: $table.defaultRatio,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get defaultTempC => $composableBuilder(
    column: $table.defaultTempC,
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

class $$BrewMethodsTableAnnotationComposer
    extends Composer<_$BrewLogDatabase, $BrewMethodsTable> {
  $$BrewMethodsTableAnnotationComposer({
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

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<double> get defaultRatio => $composableBuilder(
    column: $table.defaultRatio,
    builder: (column) => column,
  );

  GeneratedColumn<double> get defaultTempC => $composableBuilder(
    column: $table.defaultTempC,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  Expression<T> brewSessionsRefs<T extends Object>(
    Expression<T> Function($$BrewSessionsTableAnnotationComposer a) f,
  ) {
    final $$BrewSessionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.brewSessions,
      getReferencedColumn: (t) => t.methodId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BrewSessionsTableAnnotationComposer(
            $db: $db,
            $table: $db.brewSessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> brewRecipesRefs<T extends Object>(
    Expression<T> Function($$BrewRecipesTableAnnotationComposer a) f,
  ) {
    final $$BrewRecipesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.brewRecipes,
      getReferencedColumn: (t) => t.methodId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BrewRecipesTableAnnotationComposer(
            $db: $db,
            $table: $db.brewRecipes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$BrewMethodsTableTableManager
    extends
        RootTableManager<
          _$BrewLogDatabase,
          $BrewMethodsTable,
          BrewMethod,
          $$BrewMethodsTableFilterComposer,
          $$BrewMethodsTableOrderingComposer,
          $$BrewMethodsTableAnnotationComposer,
          $$BrewMethodsTableCreateCompanionBuilder,
          $$BrewMethodsTableUpdateCompanionBuilder,
          (BrewMethod, $$BrewMethodsTableReferences),
          BrewMethod,
          PrefetchHooks Function({bool brewSessionsRefs, bool brewRecipesRefs})
        > {
  $$BrewMethodsTableTableManager(_$BrewLogDatabase db, $BrewMethodsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$BrewMethodsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$BrewMethodsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$BrewMethodsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<double?> defaultRatio = const Value.absent(),
                Value<double?> defaultTempC = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => BrewMethodsCompanion(
                id: id,
                name: name,
                notes: notes,
                defaultRatio: defaultRatio,
                defaultTempC: defaultTempC,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                Value<String?> notes = const Value.absent(),
                Value<double?> defaultRatio = const Value.absent(),
                Value<double?> defaultTempC = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
              }) => BrewMethodsCompanion.insert(
                id: id,
                name: name,
                notes: notes,
                defaultRatio: defaultRatio,
                defaultTempC: defaultTempC,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$BrewMethodsTable, BrewMethod>(table),
                  $$BrewMethodsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({brewSessionsRefs = false, brewRecipesRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (brewSessionsRefs) db.brewSessions,
                    if (brewRecipesRefs) db.brewRecipes,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (brewSessionsRefs)
                        await $_getPrefetchedDataByColumns<
                          BrewMethod,
                          $BrewMethodsTable,
                          BrewSession,
                          $BrewSessionsTable
                        >(
                          currentTable: table,
                          referencedTable: $$BrewMethodsTableReferences
                              ._brewSessionsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$BrewMethodsTableReferences(
                                db,
                                table,
                                p0,
                              ).brewSessionsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'method_id',
                          typedResults: items,
                        ),
                      if (brewRecipesRefs)
                        await $_getPrefetchedDataByColumns<
                          BrewMethod,
                          $BrewMethodsTable,
                          BrewRecipe,
                          $BrewRecipesTable
                        >(
                          currentTable: table,
                          referencedTable: $$BrewMethodsTableReferences
                              ._brewRecipesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$BrewMethodsTableReferences(
                                db,
                                table,
                                p0,
                              ).brewRecipesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'method_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$BrewMethodsTableProcessedTableManager =
    ProcessedTableManager<
      _$BrewLogDatabase,
      $BrewMethodsTable,
      BrewMethod,
      $$BrewMethodsTableFilterComposer,
      $$BrewMethodsTableOrderingComposer,
      $$BrewMethodsTableAnnotationComposer,
      $$BrewMethodsTableCreateCompanionBuilder,
      $$BrewMethodsTableUpdateCompanionBuilder,
      (BrewMethod, $$BrewMethodsTableReferences),
      BrewMethod,
      PrefetchHooks Function({bool brewSessionsRefs, bool brewRecipesRefs})
    >;
typedef $$BrewSessionsTableCreateCompanionBuilder =
    BrewSessionsCompanion Function({
      Value<int> id,
      Value<int?> beanId,
      Value<int?> methodId,
      required DateTime brewedAt,
      required double doseGrams,
      required double yieldGrams,
      Value<double?> waterTempC,
      Value<String?> grindSetting,
      Value<int?> brewTimeSeconds,
      Value<double?> rating,
      Value<String?> tastingNotes,
      Value<String> flavourTagsJson,
      Value<bool> isFavourite,
      required DateTime createdAt,
      required DateTime updatedAt,
    });
typedef $$BrewSessionsTableUpdateCompanionBuilder =
    BrewSessionsCompanion Function({
      Value<int> id,
      Value<int?> beanId,
      Value<int?> methodId,
      Value<DateTime> brewedAt,
      Value<double> doseGrams,
      Value<double> yieldGrams,
      Value<double?> waterTempC,
      Value<String?> grindSetting,
      Value<int?> brewTimeSeconds,
      Value<double?> rating,
      Value<String?> tastingNotes,
      Value<String> flavourTagsJson,
      Value<bool> isFavourite,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });

final class $$BrewSessionsTableReferences
    extends BaseReferences<_$BrewLogDatabase, $BrewSessionsTable, BrewSession> {
  $$BrewSessionsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $CoffeeBeansTable _beanIdTable(_$BrewLogDatabase db) =>
      db.coffeeBeans.createAlias('brew_sessions__bean_id__coffee_beans__id');

  $$CoffeeBeansTableProcessedTableManager? get beanId {
    final $_column = $_itemColumn<int>('bean_id');
    if ($_column == null) return null;
    final manager = $$CoffeeBeansTableTableManager(
      $_db,
      $_db.coffeeBeans,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_beanIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $BrewMethodsTable _methodIdTable(_$BrewLogDatabase db) =>
      db.brewMethods.createAlias('brew_sessions__method_id__brew_methods__id');

  $$BrewMethodsTableProcessedTableManager? get methodId {
    final $_column = $_itemColumn<int>('method_id');
    if ($_column == null) return null;
    final manager = $$BrewMethodsTableTableManager(
      $_db,
      $_db.brewMethods,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_methodIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$BrewRecipesTable, List<BrewRecipe>>
  _brewRecipesRefsTable(_$BrewLogDatabase db) => MultiTypedResultKey.fromTable(
    db.brewRecipes,
    aliasName: 'brew_sessions__id__brew_recipes__source_brew_id',
  );

  $$BrewRecipesTableProcessedTableManager get brewRecipesRefs {
    final manager = $$BrewRecipesTableTableManager(
      $_db,
      $_db.brewRecipes,
    ).filter((f) => f.sourceBrewId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_brewRecipesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$BrewSessionsTableFilterComposer
    extends Composer<_$BrewLogDatabase, $BrewSessionsTable> {
  $$BrewSessionsTableFilterComposer({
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

  ColumnFilters<DateTime> get brewedAt => $composableBuilder(
    column: $table.brewedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get doseGrams => $composableBuilder(
    column: $table.doseGrams,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get yieldGrams => $composableBuilder(
    column: $table.yieldGrams,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get waterTempC => $composableBuilder(
    column: $table.waterTempC,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get grindSetting => $composableBuilder(
    column: $table.grindSetting,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get brewTimeSeconds => $composableBuilder(
    column: $table.brewTimeSeconds,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get rating => $composableBuilder(
    column: $table.rating,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tastingNotes => $composableBuilder(
    column: $table.tastingNotes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get flavourTagsJson => $composableBuilder(
    column: $table.flavourTagsJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isFavourite => $composableBuilder(
    column: $table.isFavourite,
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

  $$CoffeeBeansTableFilterComposer get beanId {
    final $$CoffeeBeansTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.beanId,
      referencedTable: $db.coffeeBeans,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CoffeeBeansTableFilterComposer(
            $db: $db,
            $table: $db.coffeeBeans,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$BrewMethodsTableFilterComposer get methodId {
    final $$BrewMethodsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.methodId,
      referencedTable: $db.brewMethods,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BrewMethodsTableFilterComposer(
            $db: $db,
            $table: $db.brewMethods,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> brewRecipesRefs(
    Expression<bool> Function($$BrewRecipesTableFilterComposer f) f,
  ) {
    final $$BrewRecipesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.brewRecipes,
      getReferencedColumn: (t) => t.sourceBrewId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BrewRecipesTableFilterComposer(
            $db: $db,
            $table: $db.brewRecipes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$BrewSessionsTableOrderingComposer
    extends Composer<_$BrewLogDatabase, $BrewSessionsTable> {
  $$BrewSessionsTableOrderingComposer({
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

  ColumnOrderings<DateTime> get brewedAt => $composableBuilder(
    column: $table.brewedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get doseGrams => $composableBuilder(
    column: $table.doseGrams,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get yieldGrams => $composableBuilder(
    column: $table.yieldGrams,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get waterTempC => $composableBuilder(
    column: $table.waterTempC,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get grindSetting => $composableBuilder(
    column: $table.grindSetting,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get brewTimeSeconds => $composableBuilder(
    column: $table.brewTimeSeconds,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get rating => $composableBuilder(
    column: $table.rating,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tastingNotes => $composableBuilder(
    column: $table.tastingNotes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get flavourTagsJson => $composableBuilder(
    column: $table.flavourTagsJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isFavourite => $composableBuilder(
    column: $table.isFavourite,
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

  $$CoffeeBeansTableOrderingComposer get beanId {
    final $$CoffeeBeansTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.beanId,
      referencedTable: $db.coffeeBeans,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CoffeeBeansTableOrderingComposer(
            $db: $db,
            $table: $db.coffeeBeans,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$BrewMethodsTableOrderingComposer get methodId {
    final $$BrewMethodsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.methodId,
      referencedTable: $db.brewMethods,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BrewMethodsTableOrderingComposer(
            $db: $db,
            $table: $db.brewMethods,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$BrewSessionsTableAnnotationComposer
    extends Composer<_$BrewLogDatabase, $BrewSessionsTable> {
  $$BrewSessionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get brewedAt =>
      $composableBuilder(column: $table.brewedAt, builder: (column) => column);

  GeneratedColumn<double> get doseGrams =>
      $composableBuilder(column: $table.doseGrams, builder: (column) => column);

  GeneratedColumn<double> get yieldGrams => $composableBuilder(
    column: $table.yieldGrams,
    builder: (column) => column,
  );

  GeneratedColumn<double> get waterTempC => $composableBuilder(
    column: $table.waterTempC,
    builder: (column) => column,
  );

  GeneratedColumn<String> get grindSetting => $composableBuilder(
    column: $table.grindSetting,
    builder: (column) => column,
  );

  GeneratedColumn<int> get brewTimeSeconds => $composableBuilder(
    column: $table.brewTimeSeconds,
    builder: (column) => column,
  );

  GeneratedColumn<double> get rating =>
      $composableBuilder(column: $table.rating, builder: (column) => column);

  GeneratedColumn<String> get tastingNotes => $composableBuilder(
    column: $table.tastingNotes,
    builder: (column) => column,
  );

  GeneratedColumn<String> get flavourTagsJson => $composableBuilder(
    column: $table.flavourTagsJson,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isFavourite => $composableBuilder(
    column: $table.isFavourite,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $$CoffeeBeansTableAnnotationComposer get beanId {
    final $$CoffeeBeansTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.beanId,
      referencedTable: $db.coffeeBeans,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CoffeeBeansTableAnnotationComposer(
            $db: $db,
            $table: $db.coffeeBeans,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$BrewMethodsTableAnnotationComposer get methodId {
    final $$BrewMethodsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.methodId,
      referencedTable: $db.brewMethods,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BrewMethodsTableAnnotationComposer(
            $db: $db,
            $table: $db.brewMethods,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> brewRecipesRefs<T extends Object>(
    Expression<T> Function($$BrewRecipesTableAnnotationComposer a) f,
  ) {
    final $$BrewRecipesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.brewRecipes,
      getReferencedColumn: (t) => t.sourceBrewId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BrewRecipesTableAnnotationComposer(
            $db: $db,
            $table: $db.brewRecipes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$BrewSessionsTableTableManager
    extends
        RootTableManager<
          _$BrewLogDatabase,
          $BrewSessionsTable,
          BrewSession,
          $$BrewSessionsTableFilterComposer,
          $$BrewSessionsTableOrderingComposer,
          $$BrewSessionsTableAnnotationComposer,
          $$BrewSessionsTableCreateCompanionBuilder,
          $$BrewSessionsTableUpdateCompanionBuilder,
          (BrewSession, $$BrewSessionsTableReferences),
          BrewSession,
          PrefetchHooks Function({
            bool beanId,
            bool methodId,
            bool brewRecipesRefs,
          })
        > {
  $$BrewSessionsTableTableManager(
    _$BrewLogDatabase db,
    $BrewSessionsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$BrewSessionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$BrewSessionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$BrewSessionsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int?> beanId = const Value.absent(),
                Value<int?> methodId = const Value.absent(),
                Value<DateTime> brewedAt = const Value.absent(),
                Value<double> doseGrams = const Value.absent(),
                Value<double> yieldGrams = const Value.absent(),
                Value<double?> waterTempC = const Value.absent(),
                Value<String?> grindSetting = const Value.absent(),
                Value<int?> brewTimeSeconds = const Value.absent(),
                Value<double?> rating = const Value.absent(),
                Value<String?> tastingNotes = const Value.absent(),
                Value<String> flavourTagsJson = const Value.absent(),
                Value<bool> isFavourite = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => BrewSessionsCompanion(
                id: id,
                beanId: beanId,
                methodId: methodId,
                brewedAt: brewedAt,
                doseGrams: doseGrams,
                yieldGrams: yieldGrams,
                waterTempC: waterTempC,
                grindSetting: grindSetting,
                brewTimeSeconds: brewTimeSeconds,
                rating: rating,
                tastingNotes: tastingNotes,
                flavourTagsJson: flavourTagsJson,
                isFavourite: isFavourite,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int?> beanId = const Value.absent(),
                Value<int?> methodId = const Value.absent(),
                required DateTime brewedAt,
                required double doseGrams,
                required double yieldGrams,
                Value<double?> waterTempC = const Value.absent(),
                Value<String?> grindSetting = const Value.absent(),
                Value<int?> brewTimeSeconds = const Value.absent(),
                Value<double?> rating = const Value.absent(),
                Value<String?> tastingNotes = const Value.absent(),
                Value<String> flavourTagsJson = const Value.absent(),
                Value<bool> isFavourite = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
              }) => BrewSessionsCompanion.insert(
                id: id,
                beanId: beanId,
                methodId: methodId,
                brewedAt: brewedAt,
                doseGrams: doseGrams,
                yieldGrams: yieldGrams,
                waterTempC: waterTempC,
                grindSetting: grindSetting,
                brewTimeSeconds: brewTimeSeconds,
                rating: rating,
                tastingNotes: tastingNotes,
                flavourTagsJson: flavourTagsJson,
                isFavourite: isFavourite,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$BrewSessionsTable, BrewSession>(table),
                  $$BrewSessionsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({beanId = false, methodId = false, brewRecipesRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (brewRecipesRefs) db.brewRecipes,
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
                        if (beanId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.beanId,
                            referencedTable: $$BrewSessionsTableReferences
                                ._beanIdTable(db),
                            referencedColumn: $$BrewSessionsTableReferences
                                ._beanIdTable(db)
                                .id,
                          ) as T;
                        }
                        if (methodId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.methodId,
                            referencedTable: $$BrewSessionsTableReferences
                                ._methodIdTable(db),
                            referencedColumn: $$BrewSessionsTableReferences
                                ._methodIdTable(db)
                                .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (brewRecipesRefs)
                        await $_getPrefetchedDataByColumns<
                          BrewSession,
                          $BrewSessionsTable,
                          BrewRecipe,
                          $BrewRecipesTable
                        >(
                          currentTable: table,
                          referencedTable: $$BrewSessionsTableReferences
                              ._brewRecipesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$BrewSessionsTableReferences(
                                db,
                                table,
                                p0,
                              ).brewRecipesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'source_brew_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$BrewSessionsTableProcessedTableManager =
    ProcessedTableManager<
      _$BrewLogDatabase,
      $BrewSessionsTable,
      BrewSession,
      $$BrewSessionsTableFilterComposer,
      $$BrewSessionsTableOrderingComposer,
      $$BrewSessionsTableAnnotationComposer,
      $$BrewSessionsTableCreateCompanionBuilder,
      $$BrewSessionsTableUpdateCompanionBuilder,
      (BrewSession, $$BrewSessionsTableReferences),
      BrewSession,
      PrefetchHooks Function({bool beanId, bool methodId, bool brewRecipesRefs})
    >;
typedef $$BrewRecipesTableCreateCompanionBuilder =
    BrewRecipesCompanion Function({
      Value<int> id,
      required String name,
      Value<int?> methodId,
      required double doseGrams,
      required double yieldGrams,
      Value<double?> waterTempC,
      Value<String?> grindSetting,
      Value<int?> brewTimeSeconds,
      Value<String?> notes,
      Value<int?> sourceBrewId,
      required DateTime createdAt,
      required DateTime updatedAt,
    });
typedef $$BrewRecipesTableUpdateCompanionBuilder =
    BrewRecipesCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<int?> methodId,
      Value<double> doseGrams,
      Value<double> yieldGrams,
      Value<double?> waterTempC,
      Value<String?> grindSetting,
      Value<int?> brewTimeSeconds,
      Value<String?> notes,
      Value<int?> sourceBrewId,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });

final class $$BrewRecipesTableReferences
    extends BaseReferences<_$BrewLogDatabase, $BrewRecipesTable, BrewRecipe> {
  $$BrewRecipesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $BrewMethodsTable _methodIdTable(_$BrewLogDatabase db) =>
      db.brewMethods.createAlias('brew_recipes__method_id__brew_methods__id');

  $$BrewMethodsTableProcessedTableManager? get methodId {
    final $_column = $_itemColumn<int>('method_id');
    if ($_column == null) return null;
    final manager = $$BrewMethodsTableTableManager(
      $_db,
      $_db.brewMethods,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_methodIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $BrewSessionsTable _sourceBrewIdTable(_$BrewLogDatabase db) => db
      .brewSessions
      .createAlias('brew_recipes__source_brew_id__brew_sessions__id');

  $$BrewSessionsTableProcessedTableManager? get sourceBrewId {
    final $_column = $_itemColumn<int>('source_brew_id');
    if ($_column == null) return null;
    final manager = $$BrewSessionsTableTableManager(
      $_db,
      $_db.brewSessions,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_sourceBrewIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$BrewRecipesTableFilterComposer
    extends Composer<_$BrewLogDatabase, $BrewRecipesTable> {
  $$BrewRecipesTableFilterComposer({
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

  ColumnFilters<double> get doseGrams => $composableBuilder(
    column: $table.doseGrams,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get yieldGrams => $composableBuilder(
    column: $table.yieldGrams,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get waterTempC => $composableBuilder(
    column: $table.waterTempC,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get grindSetting => $composableBuilder(
    column: $table.grindSetting,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get brewTimeSeconds => $composableBuilder(
    column: $table.brewTimeSeconds,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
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

  $$BrewMethodsTableFilterComposer get methodId {
    final $$BrewMethodsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.methodId,
      referencedTable: $db.brewMethods,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BrewMethodsTableFilterComposer(
            $db: $db,
            $table: $db.brewMethods,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$BrewSessionsTableFilterComposer get sourceBrewId {
    final $$BrewSessionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sourceBrewId,
      referencedTable: $db.brewSessions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BrewSessionsTableFilterComposer(
            $db: $db,
            $table: $db.brewSessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$BrewRecipesTableOrderingComposer
    extends Composer<_$BrewLogDatabase, $BrewRecipesTable> {
  $$BrewRecipesTableOrderingComposer({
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

  ColumnOrderings<double> get doseGrams => $composableBuilder(
    column: $table.doseGrams,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get yieldGrams => $composableBuilder(
    column: $table.yieldGrams,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get waterTempC => $composableBuilder(
    column: $table.waterTempC,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get grindSetting => $composableBuilder(
    column: $table.grindSetting,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get brewTimeSeconds => $composableBuilder(
    column: $table.brewTimeSeconds,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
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

  $$BrewMethodsTableOrderingComposer get methodId {
    final $$BrewMethodsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.methodId,
      referencedTable: $db.brewMethods,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BrewMethodsTableOrderingComposer(
            $db: $db,
            $table: $db.brewMethods,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$BrewSessionsTableOrderingComposer get sourceBrewId {
    final $$BrewSessionsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sourceBrewId,
      referencedTable: $db.brewSessions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BrewSessionsTableOrderingComposer(
            $db: $db,
            $table: $db.brewSessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$BrewRecipesTableAnnotationComposer
    extends Composer<_$BrewLogDatabase, $BrewRecipesTable> {
  $$BrewRecipesTableAnnotationComposer({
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

  GeneratedColumn<double> get doseGrams =>
      $composableBuilder(column: $table.doseGrams, builder: (column) => column);

  GeneratedColumn<double> get yieldGrams => $composableBuilder(
    column: $table.yieldGrams,
    builder: (column) => column,
  );

  GeneratedColumn<double> get waterTempC => $composableBuilder(
    column: $table.waterTempC,
    builder: (column) => column,
  );

  GeneratedColumn<String> get grindSetting => $composableBuilder(
    column: $table.grindSetting,
    builder: (column) => column,
  );

  GeneratedColumn<int> get brewTimeSeconds => $composableBuilder(
    column: $table.brewTimeSeconds,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $$BrewMethodsTableAnnotationComposer get methodId {
    final $$BrewMethodsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.methodId,
      referencedTable: $db.brewMethods,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BrewMethodsTableAnnotationComposer(
            $db: $db,
            $table: $db.brewMethods,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$BrewSessionsTableAnnotationComposer get sourceBrewId {
    final $$BrewSessionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sourceBrewId,
      referencedTable: $db.brewSessions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BrewSessionsTableAnnotationComposer(
            $db: $db,
            $table: $db.brewSessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$BrewRecipesTableTableManager
    extends
        RootTableManager<
          _$BrewLogDatabase,
          $BrewRecipesTable,
          BrewRecipe,
          $$BrewRecipesTableFilterComposer,
          $$BrewRecipesTableOrderingComposer,
          $$BrewRecipesTableAnnotationComposer,
          $$BrewRecipesTableCreateCompanionBuilder,
          $$BrewRecipesTableUpdateCompanionBuilder,
          (BrewRecipe, $$BrewRecipesTableReferences),
          BrewRecipe,
          PrefetchHooks Function({bool methodId, bool sourceBrewId})
        > {
  $$BrewRecipesTableTableManager(_$BrewLogDatabase db, $BrewRecipesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$BrewRecipesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$BrewRecipesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$BrewRecipesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<int?> methodId = const Value.absent(),
                Value<double> doseGrams = const Value.absent(),
                Value<double> yieldGrams = const Value.absent(),
                Value<double?> waterTempC = const Value.absent(),
                Value<String?> grindSetting = const Value.absent(),
                Value<int?> brewTimeSeconds = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<int?> sourceBrewId = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => BrewRecipesCompanion(
                id: id,
                name: name,
                methodId: methodId,
                doseGrams: doseGrams,
                yieldGrams: yieldGrams,
                waterTempC: waterTempC,
                grindSetting: grindSetting,
                brewTimeSeconds: brewTimeSeconds,
                notes: notes,
                sourceBrewId: sourceBrewId,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                Value<int?> methodId = const Value.absent(),
                required double doseGrams,
                required double yieldGrams,
                Value<double?> waterTempC = const Value.absent(),
                Value<String?> grindSetting = const Value.absent(),
                Value<int?> brewTimeSeconds = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<int?> sourceBrewId = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
              }) => BrewRecipesCompanion.insert(
                id: id,
                name: name,
                methodId: methodId,
                doseGrams: doseGrams,
                yieldGrams: yieldGrams,
                waterTempC: waterTempC,
                grindSetting: grindSetting,
                brewTimeSeconds: brewTimeSeconds,
                notes: notes,
                sourceBrewId: sourceBrewId,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$BrewRecipesTable, BrewRecipe>(table),
                  $$BrewRecipesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({methodId = false, sourceBrewId = false}) {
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
                    if (methodId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.methodId,
                        referencedTable: $$BrewRecipesTableReferences
                            ._methodIdTable(db),
                        referencedColumn: $$BrewRecipesTableReferences
                            ._methodIdTable(db)
                            .id,
                      ) as T;
                    }
                    if (sourceBrewId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.sourceBrewId,
                        referencedTable: $$BrewRecipesTableReferences
                            ._sourceBrewIdTable(db),
                        referencedColumn: $$BrewRecipesTableReferences
                            ._sourceBrewIdTable(db)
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

typedef $$BrewRecipesTableProcessedTableManager =
    ProcessedTableManager<
      _$BrewLogDatabase,
      $BrewRecipesTable,
      BrewRecipe,
      $$BrewRecipesTableFilterComposer,
      $$BrewRecipesTableOrderingComposer,
      $$BrewRecipesTableAnnotationComposer,
      $$BrewRecipesTableCreateCompanionBuilder,
      $$BrewRecipesTableUpdateCompanionBuilder,
      (BrewRecipe, $$BrewRecipesTableReferences),
      BrewRecipe,
      PrefetchHooks Function({bool methodId, bool sourceBrewId})
    >;
typedef $$EquipmentItemsTableCreateCompanionBuilder =
    EquipmentItemsCompanion Function({
      Value<int> id,
      required String name,
      Value<String> type,
      Value<String?> brandModel,
      Value<String?> notes,
      required DateTime createdAt,
      required DateTime updatedAt,
    });
typedef $$EquipmentItemsTableUpdateCompanionBuilder =
    EquipmentItemsCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<String> type,
      Value<String?> brandModel,
      Value<String?> notes,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });

class $$EquipmentItemsTableFilterComposer
    extends Composer<_$BrewLogDatabase, $EquipmentItemsTable> {
  $$EquipmentItemsTableFilterComposer({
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

  ColumnFilters<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get brandModel => $composableBuilder(
    column: $table.brandModel,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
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

class $$EquipmentItemsTableOrderingComposer
    extends Composer<_$BrewLogDatabase, $EquipmentItemsTable> {
  $$EquipmentItemsTableOrderingComposer({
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

  ColumnOrderings<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get brandModel => $composableBuilder(
    column: $table.brandModel,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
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

class $$EquipmentItemsTableAnnotationComposer
    extends Composer<_$BrewLogDatabase, $EquipmentItemsTable> {
  $$EquipmentItemsTableAnnotationComposer({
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

  GeneratedColumn<String> get type =>
      $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumn<String> get brandModel => $composableBuilder(
    column: $table.brandModel,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$EquipmentItemsTableTableManager
    extends
        RootTableManager<
          _$BrewLogDatabase,
          $EquipmentItemsTable,
          EquipmentItem,
          $$EquipmentItemsTableFilterComposer,
          $$EquipmentItemsTableOrderingComposer,
          $$EquipmentItemsTableAnnotationComposer,
          $$EquipmentItemsTableCreateCompanionBuilder,
          $$EquipmentItemsTableUpdateCompanionBuilder,
          (
            EquipmentItem,
            BaseReferences<
              _$BrewLogDatabase,
              $EquipmentItemsTable,
              EquipmentItem
            >,
          ),
          EquipmentItem,
          PrefetchHooks Function()
        > {
  $$EquipmentItemsTableTableManager(
    _$BrewLogDatabase db,
    $EquipmentItemsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$EquipmentItemsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$EquipmentItemsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$EquipmentItemsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> type = const Value.absent(),
                Value<String?> brandModel = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => EquipmentItemsCompanion(
                id: id,
                name: name,
                type: type,
                brandModel: brandModel,
                notes: notes,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                Value<String> type = const Value.absent(),
                Value<String?> brandModel = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
              }) => EquipmentItemsCompanion.insert(
                id: id,
                name: name,
                type: type,
                brandModel: brandModel,
                notes: notes,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$EquipmentItemsTable, EquipmentItem>(table),
                  BaseReferences<
                    _$BrewLogDatabase,
                    $EquipmentItemsTable,
                    EquipmentItem
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$EquipmentItemsTableProcessedTableManager =
    ProcessedTableManager<
      _$BrewLogDatabase,
      $EquipmentItemsTable,
      EquipmentItem,
      $$EquipmentItemsTableFilterComposer,
      $$EquipmentItemsTableOrderingComposer,
      $$EquipmentItemsTableAnnotationComposer,
      $$EquipmentItemsTableCreateCompanionBuilder,
      $$EquipmentItemsTableUpdateCompanionBuilder,
      (
        EquipmentItem,
        BaseReferences<_$BrewLogDatabase, $EquipmentItemsTable, EquipmentItem>,
      ),
      EquipmentItem,
      PrefetchHooks Function()
    >;
typedef $$AppSettingsTableCreateCompanionBuilder =
    AppSettingsCompanion Function({
      Value<int> id,
      Value<String> themePref,
      Value<String> weightUnit,
      Value<String> tempUnit,
      Value<bool> notificationsEnabled,
      Value<bool> onboardingCompleted,
    });
typedef $$AppSettingsTableUpdateCompanionBuilder =
    AppSettingsCompanion Function({
      Value<int> id,
      Value<String> themePref,
      Value<String> weightUnit,
      Value<String> tempUnit,
      Value<bool> notificationsEnabled,
      Value<bool> onboardingCompleted,
    });

class $$AppSettingsTableFilterComposer
    extends Composer<_$BrewLogDatabase, $AppSettingsTable> {
  $$AppSettingsTableFilterComposer({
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

  ColumnFilters<String> get themePref => $composableBuilder(
    column: $table.themePref,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get weightUnit => $composableBuilder(
    column: $table.weightUnit,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tempUnit => $composableBuilder(
    column: $table.tempUnit,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get notificationsEnabled => $composableBuilder(
    column: $table.notificationsEnabled,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get onboardingCompleted => $composableBuilder(
    column: $table.onboardingCompleted,
    builder: (column) => ColumnFilters(column),
  );
}

class $$AppSettingsTableOrderingComposer
    extends Composer<_$BrewLogDatabase, $AppSettingsTable> {
  $$AppSettingsTableOrderingComposer({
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

  ColumnOrderings<String> get themePref => $composableBuilder(
    column: $table.themePref,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get weightUnit => $composableBuilder(
    column: $table.weightUnit,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tempUnit => $composableBuilder(
    column: $table.tempUnit,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get notificationsEnabled => $composableBuilder(
    column: $table.notificationsEnabled,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get onboardingCompleted => $composableBuilder(
    column: $table.onboardingCompleted,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AppSettingsTableAnnotationComposer
    extends Composer<_$BrewLogDatabase, $AppSettingsTable> {
  $$AppSettingsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get themePref =>
      $composableBuilder(column: $table.themePref, builder: (column) => column);

  GeneratedColumn<String> get weightUnit => $composableBuilder(
    column: $table.weightUnit,
    builder: (column) => column,
  );

  GeneratedColumn<String> get tempUnit =>
      $composableBuilder(column: $table.tempUnit, builder: (column) => column);

  GeneratedColumn<bool> get notificationsEnabled => $composableBuilder(
    column: $table.notificationsEnabled,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get onboardingCompleted => $composableBuilder(
    column: $table.onboardingCompleted,
    builder: (column) => column,
  );
}

class $$AppSettingsTableTableManager
    extends
        RootTableManager<
          _$BrewLogDatabase,
          $AppSettingsTable,
          AppSetting,
          $$AppSettingsTableFilterComposer,
          $$AppSettingsTableOrderingComposer,
          $$AppSettingsTableAnnotationComposer,
          $$AppSettingsTableCreateCompanionBuilder,
          $$AppSettingsTableUpdateCompanionBuilder,
          (
            AppSetting,
            BaseReferences<_$BrewLogDatabase, $AppSettingsTable, AppSetting>,
          ),
          AppSetting,
          PrefetchHooks Function()
        > {
  $$AppSettingsTableTableManager(_$BrewLogDatabase db, $AppSettingsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AppSettingsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AppSettingsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AppSettingsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> themePref = const Value.absent(),
                Value<String> weightUnit = const Value.absent(),
                Value<String> tempUnit = const Value.absent(),
                Value<bool> notificationsEnabled = const Value.absent(),
                Value<bool> onboardingCompleted = const Value.absent(),
              }) => AppSettingsCompanion(
                id: id,
                themePref: themePref,
                weightUnit: weightUnit,
                tempUnit: tempUnit,
                notificationsEnabled: notificationsEnabled,
                onboardingCompleted: onboardingCompleted,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> themePref = const Value.absent(),
                Value<String> weightUnit = const Value.absent(),
                Value<String> tempUnit = const Value.absent(),
                Value<bool> notificationsEnabled = const Value.absent(),
                Value<bool> onboardingCompleted = const Value.absent(),
              }) => AppSettingsCompanion.insert(
                id: id,
                themePref: themePref,
                weightUnit: weightUnit,
                tempUnit: tempUnit,
                notificationsEnabled: notificationsEnabled,
                onboardingCompleted: onboardingCompleted,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$AppSettingsTable, AppSetting>(table),
                  BaseReferences<
                    _$BrewLogDatabase,
                    $AppSettingsTable,
                    AppSetting
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AppSettingsTableProcessedTableManager =
    ProcessedTableManager<
      _$BrewLogDatabase,
      $AppSettingsTable,
      AppSetting,
      $$AppSettingsTableFilterComposer,
      $$AppSettingsTableOrderingComposer,
      $$AppSettingsTableAnnotationComposer,
      $$AppSettingsTableCreateCompanionBuilder,
      $$AppSettingsTableUpdateCompanionBuilder,
      (
        AppSetting,
        BaseReferences<_$BrewLogDatabase, $AppSettingsTable, AppSetting>,
      ),
      AppSetting,
      PrefetchHooks Function()
    >;

class $BrewLogDatabaseManager {
  final _$BrewLogDatabase _db;
  $BrewLogDatabaseManager(this._db);
  $$CoffeeBeansTableTableManager get coffeeBeans =>
      $$CoffeeBeansTableTableManager(_db, _db.coffeeBeans);
  $$BrewMethodsTableTableManager get brewMethods =>
      $$BrewMethodsTableTableManager(_db, _db.brewMethods);
  $$BrewSessionsTableTableManager get brewSessions =>
      $$BrewSessionsTableTableManager(_db, _db.brewSessions);
  $$BrewRecipesTableTableManager get brewRecipes =>
      $$BrewRecipesTableTableManager(_db, _db.brewRecipes);
  $$EquipmentItemsTableTableManager get equipmentItems =>
      $$EquipmentItemsTableTableManager(_db, _db.equipmentItems);
  $$AppSettingsTableTableManager get appSettings =>
      $$AppSettingsTableTableManager(_db, _db.appSettings);
}
