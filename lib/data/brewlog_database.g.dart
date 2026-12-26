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
  static const VerificationMeta _digestEnabledMeta = const VerificationMeta(
    'digestEnabled',
  );
  @override
  late final GeneratedColumn<bool> digestEnabled = GeneratedColumn<bool>(
    'digest_enabled',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("digest_enabled" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _digestHourMeta = const VerificationMeta(
    'digestHour',
  );
  @override
  late final GeneratedColumn<int> digestHour = GeneratedColumn<int>(
    'digest_hour',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(8),
  );
  static const VerificationMeta _lowStockThresholdGramsMeta =
      const VerificationMeta('lowStockThresholdGrams');
  @override
  late final GeneratedColumn<double> lowStockThresholdGrams =
      GeneratedColumn<double>(
        'low_stock_threshold_grams',
        aliasedName,
        false,
        type: DriftSqlType.double,
        requiredDuringInsert: false,
        defaultValue: const Constant(60.0),
      );
  static const VerificationMeta _freshnessAlertDaysMeta =
      const VerificationMeta('freshnessAlertDays');
  @override
  late final GeneratedColumn<int> freshnessAlertDays = GeneratedColumn<int>(
    'freshness_alert_days',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(7),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    themePref,
    weightUnit,
    tempUnit,
    notificationsEnabled,
    onboardingCompleted,
    digestEnabled,
    digestHour,
    lowStockThresholdGrams,
    freshnessAlertDays,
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
    if (data.containsKey('digest_enabled')) {
      context.handle(
        _digestEnabledMeta,
        digestEnabled.isAcceptableOrUnknown(
          data['digest_enabled']!,
          _digestEnabledMeta,
        ),
      );
    }
    if (data.containsKey('digest_hour')) {
      context.handle(
        _digestHourMeta,
        digestHour.isAcceptableOrUnknown(data['digest_hour']!, _digestHourMeta),
      );
    }
    if (data.containsKey('low_stock_threshold_grams')) {
      context.handle(
        _lowStockThresholdGramsMeta,
        lowStockThresholdGrams.isAcceptableOrUnknown(
          data['low_stock_threshold_grams']!,
          _lowStockThresholdGramsMeta,
        ),
      );
    }
    if (data.containsKey('freshness_alert_days')) {
      context.handle(
        _freshnessAlertDaysMeta,
        freshnessAlertDays.isAcceptableOrUnknown(
          data['freshness_alert_days']!,
          _freshnessAlertDaysMeta,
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
      digestEnabled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}digest_enabled'],
      )!,
      digestHour: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}digest_hour'],
      )!,
      lowStockThresholdGrams: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}low_stock_threshold_grams'],
      )!,
      freshnessAlertDays: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}freshness_alert_days'],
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
  final bool digestEnabled;
  final int digestHour;
  final double lowStockThresholdGrams;
  final int freshnessAlertDays;
  const AppSetting({
    required this.id,
    required this.themePref,
    required this.weightUnit,
    required this.tempUnit,
    required this.notificationsEnabled,
    required this.onboardingCompleted,
    required this.digestEnabled,
    required this.digestHour,
    required this.lowStockThresholdGrams,
    required this.freshnessAlertDays,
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
    map['digest_enabled'] = Variable<bool>(digestEnabled);
    map['digest_hour'] = Variable<int>(digestHour);
    map['low_stock_threshold_grams'] = Variable<double>(lowStockThresholdGrams);
    map['freshness_alert_days'] = Variable<int>(freshnessAlertDays);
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
      digestEnabled: Value(digestEnabled),
      digestHour: Value(digestHour),
      lowStockThresholdGrams: Value(lowStockThresholdGrams),
      freshnessAlertDays: Value(freshnessAlertDays),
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
      digestEnabled: serializer.fromJson<bool>(json['digestEnabled']),
      digestHour: serializer.fromJson<int>(json['digestHour']),
      lowStockThresholdGrams: serializer.fromJson<double>(
        json['lowStockThresholdGrams'],
      ),
      freshnessAlertDays: serializer.fromJson<int>(json['freshnessAlertDays']),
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
      'digestEnabled': serializer.toJson<bool>(digestEnabled),
      'digestHour': serializer.toJson<int>(digestHour),
      'lowStockThresholdGrams': serializer.toJson<double>(
        lowStockThresholdGrams,
      ),
      'freshnessAlertDays': serializer.toJson<int>(freshnessAlertDays),
    };
  }

  AppSetting copyWith({
    int? id,
    String? themePref,
    String? weightUnit,
    String? tempUnit,
    bool? notificationsEnabled,
    bool? onboardingCompleted,
    bool? digestEnabled,
    int? digestHour,
    double? lowStockThresholdGrams,
    int? freshnessAlertDays,
  }) => AppSetting(
    id: id ?? this.id,
    themePref: themePref ?? this.themePref,
    weightUnit: weightUnit ?? this.weightUnit,
    tempUnit: tempUnit ?? this.tempUnit,
    notificationsEnabled: notificationsEnabled ?? this.notificationsEnabled,
    onboardingCompleted: onboardingCompleted ?? this.onboardingCompleted,
    digestEnabled: digestEnabled ?? this.digestEnabled,
    digestHour: digestHour ?? this.digestHour,
    lowStockThresholdGrams:
        lowStockThresholdGrams ?? this.lowStockThresholdGrams,
    freshnessAlertDays: freshnessAlertDays ?? this.freshnessAlertDays,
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
      digestEnabled: data.digestEnabled.present
          ? data.digestEnabled.value
          : this.digestEnabled,
      digestHour: data.digestHour.present
          ? data.digestHour.value
          : this.digestHour,
      lowStockThresholdGrams: data.lowStockThresholdGrams.present
          ? data.lowStockThresholdGrams.value
          : this.lowStockThresholdGrams,
      freshnessAlertDays: data.freshnessAlertDays.present
          ? data.freshnessAlertDays.value
          : this.freshnessAlertDays,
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
          ..write('onboardingCompleted: $onboardingCompleted, ')
          ..write('digestEnabled: $digestEnabled, ')
          ..write('digestHour: $digestHour, ')
          ..write('lowStockThresholdGrams: $lowStockThresholdGrams, ')
          ..write('freshnessAlertDays: $freshnessAlertDays')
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
    digestEnabled,
    digestHour,
    lowStockThresholdGrams,
    freshnessAlertDays,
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
          other.onboardingCompleted == this.onboardingCompleted &&
          other.digestEnabled == this.digestEnabled &&
          other.digestHour == this.digestHour &&
          other.lowStockThresholdGrams == this.lowStockThresholdGrams &&
          other.freshnessAlertDays == this.freshnessAlertDays);
}

class AppSettingsCompanion extends UpdateCompanion<AppSetting> {
  final Value<int> id;
  final Value<String> themePref;
  final Value<String> weightUnit;
  final Value<String> tempUnit;
  final Value<bool> notificationsEnabled;
  final Value<bool> onboardingCompleted;
  final Value<bool> digestEnabled;
  final Value<int> digestHour;
  final Value<double> lowStockThresholdGrams;
  final Value<int> freshnessAlertDays;
  const AppSettingsCompanion({
    this.id = const Value.absent(),
    this.themePref = const Value.absent(),
    this.weightUnit = const Value.absent(),
    this.tempUnit = const Value.absent(),
    this.notificationsEnabled = const Value.absent(),
    this.onboardingCompleted = const Value.absent(),
    this.digestEnabled = const Value.absent(),
    this.digestHour = const Value.absent(),
    this.lowStockThresholdGrams = const Value.absent(),
    this.freshnessAlertDays = const Value.absent(),
  });
  AppSettingsCompanion.insert({
    this.id = const Value.absent(),
    this.themePref = const Value.absent(),
    this.weightUnit = const Value.absent(),
    this.tempUnit = const Value.absent(),
    this.notificationsEnabled = const Value.absent(),
    this.onboardingCompleted = const Value.absent(),
    this.digestEnabled = const Value.absent(),
    this.digestHour = const Value.absent(),
    this.lowStockThresholdGrams = const Value.absent(),
    this.freshnessAlertDays = const Value.absent(),
  });
  static Insertable<AppSetting> custom({
    Expression<int>? id,
    Expression<String>? themePref,
    Expression<String>? weightUnit,
    Expression<String>? tempUnit,
    Expression<bool>? notificationsEnabled,
    Expression<bool>? onboardingCompleted,
    Expression<bool>? digestEnabled,
    Expression<int>? digestHour,
    Expression<double>? lowStockThresholdGrams,
    Expression<int>? freshnessAlertDays,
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
      if (digestEnabled != null) 'digest_enabled': digestEnabled,
      if (digestHour != null) 'digest_hour': digestHour,
      if (lowStockThresholdGrams != null)
        'low_stock_threshold_grams': lowStockThresholdGrams,
      if (freshnessAlertDays != null)
        'freshness_alert_days': freshnessAlertDays,
    });
  }

  AppSettingsCompanion copyWith({
    Value<int>? id,
    Value<String>? themePref,
    Value<String>? weightUnit,
    Value<String>? tempUnit,
    Value<bool>? notificationsEnabled,
    Value<bool>? onboardingCompleted,
    Value<bool>? digestEnabled,
    Value<int>? digestHour,
    Value<double>? lowStockThresholdGrams,
    Value<int>? freshnessAlertDays,
  }) {
    return AppSettingsCompanion(
      id: id ?? this.id,
      themePref: themePref ?? this.themePref,
      weightUnit: weightUnit ?? this.weightUnit,
      tempUnit: tempUnit ?? this.tempUnit,
      notificationsEnabled: notificationsEnabled ?? this.notificationsEnabled,
      onboardingCompleted: onboardingCompleted ?? this.onboardingCompleted,
      digestEnabled: digestEnabled ?? this.digestEnabled,
      digestHour: digestHour ?? this.digestHour,
      lowStockThresholdGrams:
          lowStockThresholdGrams ?? this.lowStockThresholdGrams,
      freshnessAlertDays: freshnessAlertDays ?? this.freshnessAlertDays,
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
    if (digestEnabled.present) {
      map['digest_enabled'] = Variable<bool>(digestEnabled.value);
    }
    if (digestHour.present) {
      map['digest_hour'] = Variable<int>(digestHour.value);
    }
    if (lowStockThresholdGrams.present) {
      map['low_stock_threshold_grams'] = Variable<double>(
        lowStockThresholdGrams.value,
      );
    }
    if (freshnessAlertDays.present) {
      map['freshness_alert_days'] = Variable<int>(freshnessAlertDays.value);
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
          ..write('onboardingCompleted: $onboardingCompleted, ')
          ..write('digestEnabled: $digestEnabled, ')
          ..write('digestHour: $digestHour, ')
          ..write('lowStockThresholdGrams: $lowStockThresholdGrams, ')
          ..write('freshnessAlertDays: $freshnessAlertDays')
          ..write(')'))
        .toString();
  }
}

class $ExtractionReadingsTable extends ExtractionReadings
    with TableInfo<$ExtractionReadingsTable, ExtractionReading> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ExtractionReadingsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _brewIdMeta = const VerificationMeta('brewId');
  @override
  late final GeneratedColumn<int> brewId = GeneratedColumn<int>(
    'brew_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES brew_sessions (id) ON DELETE SET NULL',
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
  static const VerificationMeta _measuredAtMeta = const VerificationMeta(
    'measuredAt',
  );
  @override
  late final GeneratedColumn<DateTime> measuredAt = GeneratedColumn<DateTime>(
    'measured_at',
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
  static const VerificationMeta _tdsPercentMeta = const VerificationMeta(
    'tdsPercent',
  );
  @override
  late final GeneratedColumn<double> tdsPercent = GeneratedColumn<double>(
    'tds_percent',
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
    brewId,
    beanId,
    measuredAt,
    doseGrams,
    yieldGrams,
    tdsPercent,
    waterTempC,
    grindSetting,
    notes,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'extraction_readings';
  @override
  VerificationContext validateIntegrity(
    Insertable<ExtractionReading> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('brew_id')) {
      context.handle(
        _brewIdMeta,
        brewId.isAcceptableOrUnknown(data['brew_id']!, _brewIdMeta),
      );
    }
    if (data.containsKey('bean_id')) {
      context.handle(
        _beanIdMeta,
        beanId.isAcceptableOrUnknown(data['bean_id']!, _beanIdMeta),
      );
    }
    if (data.containsKey('measured_at')) {
      context.handle(
        _measuredAtMeta,
        measuredAt.isAcceptableOrUnknown(data['measured_at']!, _measuredAtMeta),
      );
    } else if (isInserting) {
      context.missing(_measuredAtMeta);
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
    if (data.containsKey('tds_percent')) {
      context.handle(
        _tdsPercentMeta,
        tdsPercent.isAcceptableOrUnknown(data['tds_percent']!, _tdsPercentMeta),
      );
    } else if (isInserting) {
      context.missing(_tdsPercentMeta);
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
  ExtractionReading map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ExtractionReading(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      brewId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}brew_id'],
      ),
      beanId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}bean_id'],
      ),
      measuredAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}measured_at'],
      )!,
      doseGrams: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}dose_grams'],
      )!,
      yieldGrams: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}yield_grams'],
      )!,
      tdsPercent: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}tds_percent'],
      )!,
      waterTempC: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}water_temp_c'],
      ),
      grindSetting: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}grind_setting'],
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
  $ExtractionReadingsTable createAlias(String alias) {
    return $ExtractionReadingsTable(attachedDatabase, alias);
  }
}

class ExtractionReading extends DataClass
    implements Insertable<ExtractionReading> {
  final int id;
  final int? brewId;
  final int? beanId;
  final DateTime measuredAt;
  final double doseGrams;
  final double yieldGrams;
  final double tdsPercent;
  final double? waterTempC;
  final String? grindSetting;
  final String? notes;
  final DateTime createdAt;
  final DateTime updatedAt;
  const ExtractionReading({
    required this.id,
    this.brewId,
    this.beanId,
    required this.measuredAt,
    required this.doseGrams,
    required this.yieldGrams,
    required this.tdsPercent,
    this.waterTempC,
    this.grindSetting,
    this.notes,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    if (!nullToAbsent || brewId != null) {
      map['brew_id'] = Variable<int>(brewId);
    }
    if (!nullToAbsent || beanId != null) {
      map['bean_id'] = Variable<int>(beanId);
    }
    map['measured_at'] = Variable<DateTime>(measuredAt);
    map['dose_grams'] = Variable<double>(doseGrams);
    map['yield_grams'] = Variable<double>(yieldGrams);
    map['tds_percent'] = Variable<double>(tdsPercent);
    if (!nullToAbsent || waterTempC != null) {
      map['water_temp_c'] = Variable<double>(waterTempC);
    }
    if (!nullToAbsent || grindSetting != null) {
      map['grind_setting'] = Variable<String>(grindSetting);
    }
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  ExtractionReadingsCompanion toCompanion(bool nullToAbsent) {
    return ExtractionReadingsCompanion(
      id: Value(id),
      brewId: brewId == null && nullToAbsent
          ? const Value.absent()
          : Value(brewId),
      beanId: beanId == null && nullToAbsent
          ? const Value.absent()
          : Value(beanId),
      measuredAt: Value(measuredAt),
      doseGrams: Value(doseGrams),
      yieldGrams: Value(yieldGrams),
      tdsPercent: Value(tdsPercent),
      waterTempC: waterTempC == null && nullToAbsent
          ? const Value.absent()
          : Value(waterTempC),
      grindSetting: grindSetting == null && nullToAbsent
          ? const Value.absent()
          : Value(grindSetting),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory ExtractionReading.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ExtractionReading(
      id: serializer.fromJson<int>(json['id']),
      brewId: serializer.fromJson<int?>(json['brewId']),
      beanId: serializer.fromJson<int?>(json['beanId']),
      measuredAt: serializer.fromJson<DateTime>(json['measuredAt']),
      doseGrams: serializer.fromJson<double>(json['doseGrams']),
      yieldGrams: serializer.fromJson<double>(json['yieldGrams']),
      tdsPercent: serializer.fromJson<double>(json['tdsPercent']),
      waterTempC: serializer.fromJson<double?>(json['waterTempC']),
      grindSetting: serializer.fromJson<String?>(json['grindSetting']),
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
      'brewId': serializer.toJson<int?>(brewId),
      'beanId': serializer.toJson<int?>(beanId),
      'measuredAt': serializer.toJson<DateTime>(measuredAt),
      'doseGrams': serializer.toJson<double>(doseGrams),
      'yieldGrams': serializer.toJson<double>(yieldGrams),
      'tdsPercent': serializer.toJson<double>(tdsPercent),
      'waterTempC': serializer.toJson<double?>(waterTempC),
      'grindSetting': serializer.toJson<String?>(grindSetting),
      'notes': serializer.toJson<String?>(notes),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  ExtractionReading copyWith({
    int? id,
    Value<int?> brewId = const Value.absent(),
    Value<int?> beanId = const Value.absent(),
    DateTime? measuredAt,
    double? doseGrams,
    double? yieldGrams,
    double? tdsPercent,
    Value<double?> waterTempC = const Value.absent(),
    Value<String?> grindSetting = const Value.absent(),
    Value<String?> notes = const Value.absent(),
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => ExtractionReading(
    id: id ?? this.id,
    brewId: brewId.present ? brewId.value : this.brewId,
    beanId: beanId.present ? beanId.value : this.beanId,
    measuredAt: measuredAt ?? this.measuredAt,
    doseGrams: doseGrams ?? this.doseGrams,
    yieldGrams: yieldGrams ?? this.yieldGrams,
    tdsPercent: tdsPercent ?? this.tdsPercent,
    waterTempC: waterTempC.present ? waterTempC.value : this.waterTempC,
    grindSetting: grindSetting.present ? grindSetting.value : this.grindSetting,
    notes: notes.present ? notes.value : this.notes,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  ExtractionReading copyWithCompanion(ExtractionReadingsCompanion data) {
    return ExtractionReading(
      id: data.id.present ? data.id.value : this.id,
      brewId: data.brewId.present ? data.brewId.value : this.brewId,
      beanId: data.beanId.present ? data.beanId.value : this.beanId,
      measuredAt: data.measuredAt.present
          ? data.measuredAt.value
          : this.measuredAt,
      doseGrams: data.doseGrams.present ? data.doseGrams.value : this.doseGrams,
      yieldGrams: data.yieldGrams.present
          ? data.yieldGrams.value
          : this.yieldGrams,
      tdsPercent: data.tdsPercent.present
          ? data.tdsPercent.value
          : this.tdsPercent,
      waterTempC: data.waterTempC.present
          ? data.waterTempC.value
          : this.waterTempC,
      grindSetting: data.grindSetting.present
          ? data.grindSetting.value
          : this.grindSetting,
      notes: data.notes.present ? data.notes.value : this.notes,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ExtractionReading(')
          ..write('id: $id, ')
          ..write('brewId: $brewId, ')
          ..write('beanId: $beanId, ')
          ..write('measuredAt: $measuredAt, ')
          ..write('doseGrams: $doseGrams, ')
          ..write('yieldGrams: $yieldGrams, ')
          ..write('tdsPercent: $tdsPercent, ')
          ..write('waterTempC: $waterTempC, ')
          ..write('grindSetting: $grindSetting, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    brewId,
    beanId,
    measuredAt,
    doseGrams,
    yieldGrams,
    tdsPercent,
    waterTempC,
    grindSetting,
    notes,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ExtractionReading &&
          other.id == this.id &&
          other.brewId == this.brewId &&
          other.beanId == this.beanId &&
          other.measuredAt == this.measuredAt &&
          other.doseGrams == this.doseGrams &&
          other.yieldGrams == this.yieldGrams &&
          other.tdsPercent == this.tdsPercent &&
          other.waterTempC == this.waterTempC &&
          other.grindSetting == this.grindSetting &&
          other.notes == this.notes &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class ExtractionReadingsCompanion extends UpdateCompanion<ExtractionReading> {
  final Value<int> id;
  final Value<int?> brewId;
  final Value<int?> beanId;
  final Value<DateTime> measuredAt;
  final Value<double> doseGrams;
  final Value<double> yieldGrams;
  final Value<double> tdsPercent;
  final Value<double?> waterTempC;
  final Value<String?> grindSetting;
  final Value<String?> notes;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  const ExtractionReadingsCompanion({
    this.id = const Value.absent(),
    this.brewId = const Value.absent(),
    this.beanId = const Value.absent(),
    this.measuredAt = const Value.absent(),
    this.doseGrams = const Value.absent(),
    this.yieldGrams = const Value.absent(),
    this.tdsPercent = const Value.absent(),
    this.waterTempC = const Value.absent(),
    this.grindSetting = const Value.absent(),
    this.notes = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  ExtractionReadingsCompanion.insert({
    this.id = const Value.absent(),
    this.brewId = const Value.absent(),
    this.beanId = const Value.absent(),
    required DateTime measuredAt,
    required double doseGrams,
    required double yieldGrams,
    required double tdsPercent,
    this.waterTempC = const Value.absent(),
    this.grindSetting = const Value.absent(),
    this.notes = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : measuredAt = Value(measuredAt),
       doseGrams = Value(doseGrams),
       yieldGrams = Value(yieldGrams),
       tdsPercent = Value(tdsPercent),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<ExtractionReading> custom({
    Expression<int>? id,
    Expression<int>? brewId,
    Expression<int>? beanId,
    Expression<DateTime>? measuredAt,
    Expression<double>? doseGrams,
    Expression<double>? yieldGrams,
    Expression<double>? tdsPercent,
    Expression<double>? waterTempC,
    Expression<String>? grindSetting,
    Expression<String>? notes,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (brewId != null) 'brew_id': brewId,
      if (beanId != null) 'bean_id': beanId,
      if (measuredAt != null) 'measured_at': measuredAt,
      if (doseGrams != null) 'dose_grams': doseGrams,
      if (yieldGrams != null) 'yield_grams': yieldGrams,
      if (tdsPercent != null) 'tds_percent': tdsPercent,
      if (waterTempC != null) 'water_temp_c': waterTempC,
      if (grindSetting != null) 'grind_setting': grindSetting,
      if (notes != null) 'notes': notes,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  ExtractionReadingsCompanion copyWith({
    Value<int>? id,
    Value<int?>? brewId,
    Value<int?>? beanId,
    Value<DateTime>? measuredAt,
    Value<double>? doseGrams,
    Value<double>? yieldGrams,
    Value<double>? tdsPercent,
    Value<double?>? waterTempC,
    Value<String?>? grindSetting,
    Value<String?>? notes,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
  }) {
    return ExtractionReadingsCompanion(
      id: id ?? this.id,
      brewId: brewId ?? this.brewId,
      beanId: beanId ?? this.beanId,
      measuredAt: measuredAt ?? this.measuredAt,
      doseGrams: doseGrams ?? this.doseGrams,
      yieldGrams: yieldGrams ?? this.yieldGrams,
      tdsPercent: tdsPercent ?? this.tdsPercent,
      waterTempC: waterTempC ?? this.waterTempC,
      grindSetting: grindSetting ?? this.grindSetting,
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
    if (brewId.present) {
      map['brew_id'] = Variable<int>(brewId.value);
    }
    if (beanId.present) {
      map['bean_id'] = Variable<int>(beanId.value);
    }
    if (measuredAt.present) {
      map['measured_at'] = Variable<DateTime>(measuredAt.value);
    }
    if (doseGrams.present) {
      map['dose_grams'] = Variable<double>(doseGrams.value);
    }
    if (yieldGrams.present) {
      map['yield_grams'] = Variable<double>(yieldGrams.value);
    }
    if (tdsPercent.present) {
      map['tds_percent'] = Variable<double>(tdsPercent.value);
    }
    if (waterTempC.present) {
      map['water_temp_c'] = Variable<double>(waterTempC.value);
    }
    if (grindSetting.present) {
      map['grind_setting'] = Variable<String>(grindSetting.value);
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
    return (StringBuffer('ExtractionReadingsCompanion(')
          ..write('id: $id, ')
          ..write('brewId: $brewId, ')
          ..write('beanId: $beanId, ')
          ..write('measuredAt: $measuredAt, ')
          ..write('doseGrams: $doseGrams, ')
          ..write('yieldGrams: $yieldGrams, ')
          ..write('tdsPercent: $tdsPercent, ')
          ..write('waterTempC: $waterTempC, ')
          ..write('grindSetting: $grindSetting, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $GrinderSettingLogsTable extends GrinderSettingLogs
    with TableInfo<$GrinderSettingLogsTable, GrinderSettingLog> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $GrinderSettingLogsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _equipmentIdMeta = const VerificationMeta(
    'equipmentId',
  );
  @override
  late final GeneratedColumn<int> equipmentId = GeneratedColumn<int>(
    'equipment_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES equipment_items (id) ON DELETE SET NULL',
    ),
  );
  static const VerificationMeta _settingLabelMeta = const VerificationMeta(
    'settingLabel',
  );
  @override
  late final GeneratedColumn<String> settingLabel = GeneratedColumn<String>(
    'setting_label',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 120,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _settingValueMeta = const VerificationMeta(
    'settingValue',
  );
  @override
  late final GeneratedColumn<double> settingValue = GeneratedColumn<double>(
    'setting_value',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _dialedInMeta = const VerificationMeta(
    'dialedIn',
  );
  @override
  late final GeneratedColumn<bool> dialedIn = GeneratedColumn<bool>(
    'dialed_in',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("dialed_in" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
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
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _loggedAtMeta = const VerificationMeta(
    'loggedAt',
  );
  @override
  late final GeneratedColumn<DateTime> loggedAt = GeneratedColumn<DateTime>(
    'logged_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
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
    beanId,
    methodId,
    equipmentId,
    settingLabel,
    settingValue,
    dialedIn,
    rating,
    notes,
    loggedAt,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'grinder_setting_logs';
  @override
  VerificationContext validateIntegrity(
    Insertable<GrinderSettingLog> instance, {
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
    if (data.containsKey('equipment_id')) {
      context.handle(
        _equipmentIdMeta,
        equipmentId.isAcceptableOrUnknown(
          data['equipment_id']!,
          _equipmentIdMeta,
        ),
      );
    }
    if (data.containsKey('setting_label')) {
      context.handle(
        _settingLabelMeta,
        settingLabel.isAcceptableOrUnknown(
          data['setting_label']!,
          _settingLabelMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_settingLabelMeta);
    }
    if (data.containsKey('setting_value')) {
      context.handle(
        _settingValueMeta,
        settingValue.isAcceptableOrUnknown(
          data['setting_value']!,
          _settingValueMeta,
        ),
      );
    }
    if (data.containsKey('dialed_in')) {
      context.handle(
        _dialedInMeta,
        dialedIn.isAcceptableOrUnknown(data['dialed_in']!, _dialedInMeta),
      );
    }
    if (data.containsKey('rating')) {
      context.handle(
        _ratingMeta,
        rating.isAcceptableOrUnknown(data['rating']!, _ratingMeta),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('logged_at')) {
      context.handle(
        _loggedAtMeta,
        loggedAt.isAcceptableOrUnknown(data['logged_at']!, _loggedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_loggedAtMeta);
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
  GrinderSettingLog map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return GrinderSettingLog(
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
      equipmentId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}equipment_id'],
      ),
      settingLabel: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}setting_label'],
      )!,
      settingValue: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}setting_value'],
      ),
      dialedIn: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}dialed_in'],
      )!,
      rating: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}rating'],
      ),
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
      loggedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}logged_at'],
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
  $GrinderSettingLogsTable createAlias(String alias) {
    return $GrinderSettingLogsTable(attachedDatabase, alias);
  }
}

class GrinderSettingLog extends DataClass
    implements Insertable<GrinderSettingLog> {
  final int id;
  final int? beanId;
  final int? methodId;
  final int? equipmentId;
  final String settingLabel;
  final double? settingValue;
  final bool dialedIn;
  final double? rating;
  final String? notes;
  final DateTime loggedAt;
  final DateTime createdAt;
  final DateTime updatedAt;
  const GrinderSettingLog({
    required this.id,
    this.beanId,
    this.methodId,
    this.equipmentId,
    required this.settingLabel,
    this.settingValue,
    required this.dialedIn,
    this.rating,
    this.notes,
    required this.loggedAt,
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
    if (!nullToAbsent || equipmentId != null) {
      map['equipment_id'] = Variable<int>(equipmentId);
    }
    map['setting_label'] = Variable<String>(settingLabel);
    if (!nullToAbsent || settingValue != null) {
      map['setting_value'] = Variable<double>(settingValue);
    }
    map['dialed_in'] = Variable<bool>(dialedIn);
    if (!nullToAbsent || rating != null) {
      map['rating'] = Variable<double>(rating);
    }
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['logged_at'] = Variable<DateTime>(loggedAt);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  GrinderSettingLogsCompanion toCompanion(bool nullToAbsent) {
    return GrinderSettingLogsCompanion(
      id: Value(id),
      beanId: beanId == null && nullToAbsent
          ? const Value.absent()
          : Value(beanId),
      methodId: methodId == null && nullToAbsent
          ? const Value.absent()
          : Value(methodId),
      equipmentId: equipmentId == null && nullToAbsent
          ? const Value.absent()
          : Value(equipmentId),
      settingLabel: Value(settingLabel),
      settingValue: settingValue == null && nullToAbsent
          ? const Value.absent()
          : Value(settingValue),
      dialedIn: Value(dialedIn),
      rating: rating == null && nullToAbsent
          ? const Value.absent()
          : Value(rating),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      loggedAt: Value(loggedAt),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory GrinderSettingLog.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return GrinderSettingLog(
      id: serializer.fromJson<int>(json['id']),
      beanId: serializer.fromJson<int?>(json['beanId']),
      methodId: serializer.fromJson<int?>(json['methodId']),
      equipmentId: serializer.fromJson<int?>(json['equipmentId']),
      settingLabel: serializer.fromJson<String>(json['settingLabel']),
      settingValue: serializer.fromJson<double?>(json['settingValue']),
      dialedIn: serializer.fromJson<bool>(json['dialedIn']),
      rating: serializer.fromJson<double?>(json['rating']),
      notes: serializer.fromJson<String?>(json['notes']),
      loggedAt: serializer.fromJson<DateTime>(json['loggedAt']),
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
      'equipmentId': serializer.toJson<int?>(equipmentId),
      'settingLabel': serializer.toJson<String>(settingLabel),
      'settingValue': serializer.toJson<double?>(settingValue),
      'dialedIn': serializer.toJson<bool>(dialedIn),
      'rating': serializer.toJson<double?>(rating),
      'notes': serializer.toJson<String?>(notes),
      'loggedAt': serializer.toJson<DateTime>(loggedAt),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  GrinderSettingLog copyWith({
    int? id,
    Value<int?> beanId = const Value.absent(),
    Value<int?> methodId = const Value.absent(),
    Value<int?> equipmentId = const Value.absent(),
    String? settingLabel,
    Value<double?> settingValue = const Value.absent(),
    bool? dialedIn,
    Value<double?> rating = const Value.absent(),
    Value<String?> notes = const Value.absent(),
    DateTime? loggedAt,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => GrinderSettingLog(
    id: id ?? this.id,
    beanId: beanId.present ? beanId.value : this.beanId,
    methodId: methodId.present ? methodId.value : this.methodId,
    equipmentId: equipmentId.present ? equipmentId.value : this.equipmentId,
    settingLabel: settingLabel ?? this.settingLabel,
    settingValue: settingValue.present ? settingValue.value : this.settingValue,
    dialedIn: dialedIn ?? this.dialedIn,
    rating: rating.present ? rating.value : this.rating,
    notes: notes.present ? notes.value : this.notes,
    loggedAt: loggedAt ?? this.loggedAt,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  GrinderSettingLog copyWithCompanion(GrinderSettingLogsCompanion data) {
    return GrinderSettingLog(
      id: data.id.present ? data.id.value : this.id,
      beanId: data.beanId.present ? data.beanId.value : this.beanId,
      methodId: data.methodId.present ? data.methodId.value : this.methodId,
      equipmentId: data.equipmentId.present
          ? data.equipmentId.value
          : this.equipmentId,
      settingLabel: data.settingLabel.present
          ? data.settingLabel.value
          : this.settingLabel,
      settingValue: data.settingValue.present
          ? data.settingValue.value
          : this.settingValue,
      dialedIn: data.dialedIn.present ? data.dialedIn.value : this.dialedIn,
      rating: data.rating.present ? data.rating.value : this.rating,
      notes: data.notes.present ? data.notes.value : this.notes,
      loggedAt: data.loggedAt.present ? data.loggedAt.value : this.loggedAt,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('GrinderSettingLog(')
          ..write('id: $id, ')
          ..write('beanId: $beanId, ')
          ..write('methodId: $methodId, ')
          ..write('equipmentId: $equipmentId, ')
          ..write('settingLabel: $settingLabel, ')
          ..write('settingValue: $settingValue, ')
          ..write('dialedIn: $dialedIn, ')
          ..write('rating: $rating, ')
          ..write('notes: $notes, ')
          ..write('loggedAt: $loggedAt, ')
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
    equipmentId,
    settingLabel,
    settingValue,
    dialedIn,
    rating,
    notes,
    loggedAt,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is GrinderSettingLog &&
          other.id == this.id &&
          other.beanId == this.beanId &&
          other.methodId == this.methodId &&
          other.equipmentId == this.equipmentId &&
          other.settingLabel == this.settingLabel &&
          other.settingValue == this.settingValue &&
          other.dialedIn == this.dialedIn &&
          other.rating == this.rating &&
          other.notes == this.notes &&
          other.loggedAt == this.loggedAt &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class GrinderSettingLogsCompanion extends UpdateCompanion<GrinderSettingLog> {
  final Value<int> id;
  final Value<int?> beanId;
  final Value<int?> methodId;
  final Value<int?> equipmentId;
  final Value<String> settingLabel;
  final Value<double?> settingValue;
  final Value<bool> dialedIn;
  final Value<double?> rating;
  final Value<String?> notes;
  final Value<DateTime> loggedAt;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  const GrinderSettingLogsCompanion({
    this.id = const Value.absent(),
    this.beanId = const Value.absent(),
    this.methodId = const Value.absent(),
    this.equipmentId = const Value.absent(),
    this.settingLabel = const Value.absent(),
    this.settingValue = const Value.absent(),
    this.dialedIn = const Value.absent(),
    this.rating = const Value.absent(),
    this.notes = const Value.absent(),
    this.loggedAt = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  GrinderSettingLogsCompanion.insert({
    this.id = const Value.absent(),
    this.beanId = const Value.absent(),
    this.methodId = const Value.absent(),
    this.equipmentId = const Value.absent(),
    required String settingLabel,
    this.settingValue = const Value.absent(),
    this.dialedIn = const Value.absent(),
    this.rating = const Value.absent(),
    this.notes = const Value.absent(),
    required DateTime loggedAt,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : settingLabel = Value(settingLabel),
       loggedAt = Value(loggedAt),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<GrinderSettingLog> custom({
    Expression<int>? id,
    Expression<int>? beanId,
    Expression<int>? methodId,
    Expression<int>? equipmentId,
    Expression<String>? settingLabel,
    Expression<double>? settingValue,
    Expression<bool>? dialedIn,
    Expression<double>? rating,
    Expression<String>? notes,
    Expression<DateTime>? loggedAt,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (beanId != null) 'bean_id': beanId,
      if (methodId != null) 'method_id': methodId,
      if (equipmentId != null) 'equipment_id': equipmentId,
      if (settingLabel != null) 'setting_label': settingLabel,
      if (settingValue != null) 'setting_value': settingValue,
      if (dialedIn != null) 'dialed_in': dialedIn,
      if (rating != null) 'rating': rating,
      if (notes != null) 'notes': notes,
      if (loggedAt != null) 'logged_at': loggedAt,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  GrinderSettingLogsCompanion copyWith({
    Value<int>? id,
    Value<int?>? beanId,
    Value<int?>? methodId,
    Value<int?>? equipmentId,
    Value<String>? settingLabel,
    Value<double?>? settingValue,
    Value<bool>? dialedIn,
    Value<double?>? rating,
    Value<String?>? notes,
    Value<DateTime>? loggedAt,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
  }) {
    return GrinderSettingLogsCompanion(
      id: id ?? this.id,
      beanId: beanId ?? this.beanId,
      methodId: methodId ?? this.methodId,
      equipmentId: equipmentId ?? this.equipmentId,
      settingLabel: settingLabel ?? this.settingLabel,
      settingValue: settingValue ?? this.settingValue,
      dialedIn: dialedIn ?? this.dialedIn,
      rating: rating ?? this.rating,
      notes: notes ?? this.notes,
      loggedAt: loggedAt ?? this.loggedAt,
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
    if (equipmentId.present) {
      map['equipment_id'] = Variable<int>(equipmentId.value);
    }
    if (settingLabel.present) {
      map['setting_label'] = Variable<String>(settingLabel.value);
    }
    if (settingValue.present) {
      map['setting_value'] = Variable<double>(settingValue.value);
    }
    if (dialedIn.present) {
      map['dialed_in'] = Variable<bool>(dialedIn.value);
    }
    if (rating.present) {
      map['rating'] = Variable<double>(rating.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (loggedAt.present) {
      map['logged_at'] = Variable<DateTime>(loggedAt.value);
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
    return (StringBuffer('GrinderSettingLogsCompanion(')
          ..write('id: $id, ')
          ..write('beanId: $beanId, ')
          ..write('methodId: $methodId, ')
          ..write('equipmentId: $equipmentId, ')
          ..write('settingLabel: $settingLabel, ')
          ..write('settingValue: $settingValue, ')
          ..write('dialedIn: $dialedIn, ')
          ..write('rating: $rating, ')
          ..write('notes: $notes, ')
          ..write('loggedAt: $loggedAt, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $WaterRecipesTable extends WaterRecipes
    with TableInfo<$WaterRecipesTable, WaterRecipe> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $WaterRecipesTable(this.attachedDatabase, [this._alias]);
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
      maxTextLength: 120,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _volumeMlMeta = const VerificationMeta(
    'volumeMl',
  );
  @override
  late final GeneratedColumn<double> volumeMl = GeneratedColumn<double>(
    'volume_ml',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(1000.0),
  );
  static const VerificationMeta _epsomGramsMeta = const VerificationMeta(
    'epsomGrams',
  );
  @override
  late final GeneratedColumn<double> epsomGrams = GeneratedColumn<double>(
    'epsom_grams',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  static const VerificationMeta _gypsumGramsMeta = const VerificationMeta(
    'gypsumGrams',
  );
  @override
  late final GeneratedColumn<double> gypsumGrams = GeneratedColumn<double>(
    'gypsum_grams',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  static const VerificationMeta _bakingSodaGramsMeta = const VerificationMeta(
    'bakingSodaGrams',
  );
  @override
  late final GeneratedColumn<double> bakingSodaGrams = GeneratedColumn<double>(
    'baking_soda_grams',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  static const VerificationMeta _calciumChlorideGramsMeta =
      const VerificationMeta('calciumChlorideGrams');
  @override
  late final GeneratedColumn<double> calciumChlorideGrams =
      GeneratedColumn<double>(
        'calcium_chloride_grams',
        aliasedName,
        false,
        type: DriftSqlType.double,
        requiredDuringInsert: false,
        defaultValue: const Constant(0.0),
      );
  static const VerificationMeta _magnesiumChlorideGramsMeta =
      const VerificationMeta('magnesiumChlorideGrams');
  @override
  late final GeneratedColumn<double> magnesiumChlorideGrams =
      GeneratedColumn<double>(
        'magnesium_chloride_grams',
        aliasedName,
        false,
        type: DriftSqlType.double,
        requiredDuringInsert: false,
        defaultValue: const Constant(0.0),
      );
  static const VerificationMeta _potassiumBicarbonateGramsMeta =
      const VerificationMeta('potassiumBicarbonateGrams');
  @override
  late final GeneratedColumn<double> potassiumBicarbonateGrams =
      GeneratedColumn<double>(
        'potassium_bicarbonate_grams',
        aliasedName,
        false,
        type: DriftSqlType.double,
        requiredDuringInsert: false,
        defaultValue: const Constant(0.0),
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
    volumeMl,
    epsomGrams,
    gypsumGrams,
    bakingSodaGrams,
    calciumChlorideGrams,
    magnesiumChlorideGrams,
    potassiumBicarbonateGrams,
    notes,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'water_recipes';
  @override
  VerificationContext validateIntegrity(
    Insertable<WaterRecipe> instance, {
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
    if (data.containsKey('volume_ml')) {
      context.handle(
        _volumeMlMeta,
        volumeMl.isAcceptableOrUnknown(data['volume_ml']!, _volumeMlMeta),
      );
    }
    if (data.containsKey('epsom_grams')) {
      context.handle(
        _epsomGramsMeta,
        epsomGrams.isAcceptableOrUnknown(data['epsom_grams']!, _epsomGramsMeta),
      );
    }
    if (data.containsKey('gypsum_grams')) {
      context.handle(
        _gypsumGramsMeta,
        gypsumGrams.isAcceptableOrUnknown(
          data['gypsum_grams']!,
          _gypsumGramsMeta,
        ),
      );
    }
    if (data.containsKey('baking_soda_grams')) {
      context.handle(
        _bakingSodaGramsMeta,
        bakingSodaGrams.isAcceptableOrUnknown(
          data['baking_soda_grams']!,
          _bakingSodaGramsMeta,
        ),
      );
    }
    if (data.containsKey('calcium_chloride_grams')) {
      context.handle(
        _calciumChlorideGramsMeta,
        calciumChlorideGrams.isAcceptableOrUnknown(
          data['calcium_chloride_grams']!,
          _calciumChlorideGramsMeta,
        ),
      );
    }
    if (data.containsKey('magnesium_chloride_grams')) {
      context.handle(
        _magnesiumChlorideGramsMeta,
        magnesiumChlorideGrams.isAcceptableOrUnknown(
          data['magnesium_chloride_grams']!,
          _magnesiumChlorideGramsMeta,
        ),
      );
    }
    if (data.containsKey('potassium_bicarbonate_grams')) {
      context.handle(
        _potassiumBicarbonateGramsMeta,
        potassiumBicarbonateGrams.isAcceptableOrUnknown(
          data['potassium_bicarbonate_grams']!,
          _potassiumBicarbonateGramsMeta,
        ),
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
  WaterRecipe map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return WaterRecipe(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      volumeMl: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}volume_ml'],
      )!,
      epsomGrams: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}epsom_grams'],
      )!,
      gypsumGrams: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}gypsum_grams'],
      )!,
      bakingSodaGrams: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}baking_soda_grams'],
      )!,
      calciumChlorideGrams: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}calcium_chloride_grams'],
      )!,
      magnesiumChlorideGrams: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}magnesium_chloride_grams'],
      )!,
      potassiumBicarbonateGrams: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}potassium_bicarbonate_grams'],
      )!,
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
  $WaterRecipesTable createAlias(String alias) {
    return $WaterRecipesTable(attachedDatabase, alias);
  }
}

class WaterRecipe extends DataClass implements Insertable<WaterRecipe> {
  final int id;
  final String name;
  final double volumeMl;
  final double epsomGrams;
  final double gypsumGrams;
  final double bakingSodaGrams;
  final double calciumChlorideGrams;
  final double magnesiumChlorideGrams;
  final double potassiumBicarbonateGrams;
  final String? notes;
  final DateTime createdAt;
  final DateTime updatedAt;
  const WaterRecipe({
    required this.id,
    required this.name,
    required this.volumeMl,
    required this.epsomGrams,
    required this.gypsumGrams,
    required this.bakingSodaGrams,
    required this.calciumChlorideGrams,
    required this.magnesiumChlorideGrams,
    required this.potassiumBicarbonateGrams,
    this.notes,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['volume_ml'] = Variable<double>(volumeMl);
    map['epsom_grams'] = Variable<double>(epsomGrams);
    map['gypsum_grams'] = Variable<double>(gypsumGrams);
    map['baking_soda_grams'] = Variable<double>(bakingSodaGrams);
    map['calcium_chloride_grams'] = Variable<double>(calciumChlorideGrams);
    map['magnesium_chloride_grams'] = Variable<double>(magnesiumChlorideGrams);
    map['potassium_bicarbonate_grams'] = Variable<double>(
      potassiumBicarbonateGrams,
    );
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  WaterRecipesCompanion toCompanion(bool nullToAbsent) {
    return WaterRecipesCompanion(
      id: Value(id),
      name: Value(name),
      volumeMl: Value(volumeMl),
      epsomGrams: Value(epsomGrams),
      gypsumGrams: Value(gypsumGrams),
      bakingSodaGrams: Value(bakingSodaGrams),
      calciumChlorideGrams: Value(calciumChlorideGrams),
      magnesiumChlorideGrams: Value(magnesiumChlorideGrams),
      potassiumBicarbonateGrams: Value(potassiumBicarbonateGrams),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory WaterRecipe.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return WaterRecipe(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      volumeMl: serializer.fromJson<double>(json['volumeMl']),
      epsomGrams: serializer.fromJson<double>(json['epsomGrams']),
      gypsumGrams: serializer.fromJson<double>(json['gypsumGrams']),
      bakingSodaGrams: serializer.fromJson<double>(json['bakingSodaGrams']),
      calciumChlorideGrams: serializer.fromJson<double>(
        json['calciumChlorideGrams'],
      ),
      magnesiumChlorideGrams: serializer.fromJson<double>(
        json['magnesiumChlorideGrams'],
      ),
      potassiumBicarbonateGrams: serializer.fromJson<double>(
        json['potassiumBicarbonateGrams'],
      ),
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
      'volumeMl': serializer.toJson<double>(volumeMl),
      'epsomGrams': serializer.toJson<double>(epsomGrams),
      'gypsumGrams': serializer.toJson<double>(gypsumGrams),
      'bakingSodaGrams': serializer.toJson<double>(bakingSodaGrams),
      'calciumChlorideGrams': serializer.toJson<double>(calciumChlorideGrams),
      'magnesiumChlorideGrams': serializer.toJson<double>(
        magnesiumChlorideGrams,
      ),
      'potassiumBicarbonateGrams': serializer.toJson<double>(
        potassiumBicarbonateGrams,
      ),
      'notes': serializer.toJson<String?>(notes),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  WaterRecipe copyWith({
    int? id,
    String? name,
    double? volumeMl,
    double? epsomGrams,
    double? gypsumGrams,
    double? bakingSodaGrams,
    double? calciumChlorideGrams,
    double? magnesiumChlorideGrams,
    double? potassiumBicarbonateGrams,
    Value<String?> notes = const Value.absent(),
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => WaterRecipe(
    id: id ?? this.id,
    name: name ?? this.name,
    volumeMl: volumeMl ?? this.volumeMl,
    epsomGrams: epsomGrams ?? this.epsomGrams,
    gypsumGrams: gypsumGrams ?? this.gypsumGrams,
    bakingSodaGrams: bakingSodaGrams ?? this.bakingSodaGrams,
    calciumChlorideGrams: calciumChlorideGrams ?? this.calciumChlorideGrams,
    magnesiumChlorideGrams:
        magnesiumChlorideGrams ?? this.magnesiumChlorideGrams,
    potassiumBicarbonateGrams:
        potassiumBicarbonateGrams ?? this.potassiumBicarbonateGrams,
    notes: notes.present ? notes.value : this.notes,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  WaterRecipe copyWithCompanion(WaterRecipesCompanion data) {
    return WaterRecipe(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      volumeMl: data.volumeMl.present ? data.volumeMl.value : this.volumeMl,
      epsomGrams: data.epsomGrams.present
          ? data.epsomGrams.value
          : this.epsomGrams,
      gypsumGrams: data.gypsumGrams.present
          ? data.gypsumGrams.value
          : this.gypsumGrams,
      bakingSodaGrams: data.bakingSodaGrams.present
          ? data.bakingSodaGrams.value
          : this.bakingSodaGrams,
      calciumChlorideGrams: data.calciumChlorideGrams.present
          ? data.calciumChlorideGrams.value
          : this.calciumChlorideGrams,
      magnesiumChlorideGrams: data.magnesiumChlorideGrams.present
          ? data.magnesiumChlorideGrams.value
          : this.magnesiumChlorideGrams,
      potassiumBicarbonateGrams: data.potassiumBicarbonateGrams.present
          ? data.potassiumBicarbonateGrams.value
          : this.potassiumBicarbonateGrams,
      notes: data.notes.present ? data.notes.value : this.notes,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('WaterRecipe(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('volumeMl: $volumeMl, ')
          ..write('epsomGrams: $epsomGrams, ')
          ..write('gypsumGrams: $gypsumGrams, ')
          ..write('bakingSodaGrams: $bakingSodaGrams, ')
          ..write('calciumChlorideGrams: $calciumChlorideGrams, ')
          ..write('magnesiumChlorideGrams: $magnesiumChlorideGrams, ')
          ..write('potassiumBicarbonateGrams: $potassiumBicarbonateGrams, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    volumeMl,
    epsomGrams,
    gypsumGrams,
    bakingSodaGrams,
    calciumChlorideGrams,
    magnesiumChlorideGrams,
    potassiumBicarbonateGrams,
    notes,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is WaterRecipe &&
          other.id == this.id &&
          other.name == this.name &&
          other.volumeMl == this.volumeMl &&
          other.epsomGrams == this.epsomGrams &&
          other.gypsumGrams == this.gypsumGrams &&
          other.bakingSodaGrams == this.bakingSodaGrams &&
          other.calciumChlorideGrams == this.calciumChlorideGrams &&
          other.magnesiumChlorideGrams == this.magnesiumChlorideGrams &&
          other.potassiumBicarbonateGrams == this.potassiumBicarbonateGrams &&
          other.notes == this.notes &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class WaterRecipesCompanion extends UpdateCompanion<WaterRecipe> {
  final Value<int> id;
  final Value<String> name;
  final Value<double> volumeMl;
  final Value<double> epsomGrams;
  final Value<double> gypsumGrams;
  final Value<double> bakingSodaGrams;
  final Value<double> calciumChlorideGrams;
  final Value<double> magnesiumChlorideGrams;
  final Value<double> potassiumBicarbonateGrams;
  final Value<String?> notes;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  const WaterRecipesCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.volumeMl = const Value.absent(),
    this.epsomGrams = const Value.absent(),
    this.gypsumGrams = const Value.absent(),
    this.bakingSodaGrams = const Value.absent(),
    this.calciumChlorideGrams = const Value.absent(),
    this.magnesiumChlorideGrams = const Value.absent(),
    this.potassiumBicarbonateGrams = const Value.absent(),
    this.notes = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  WaterRecipesCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    this.volumeMl = const Value.absent(),
    this.epsomGrams = const Value.absent(),
    this.gypsumGrams = const Value.absent(),
    this.bakingSodaGrams = const Value.absent(),
    this.calciumChlorideGrams = const Value.absent(),
    this.magnesiumChlorideGrams = const Value.absent(),
    this.potassiumBicarbonateGrams = const Value.absent(),
    this.notes = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : name = Value(name),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<WaterRecipe> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<double>? volumeMl,
    Expression<double>? epsomGrams,
    Expression<double>? gypsumGrams,
    Expression<double>? bakingSodaGrams,
    Expression<double>? calciumChlorideGrams,
    Expression<double>? magnesiumChlorideGrams,
    Expression<double>? potassiumBicarbonateGrams,
    Expression<String>? notes,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (volumeMl != null) 'volume_ml': volumeMl,
      if (epsomGrams != null) 'epsom_grams': epsomGrams,
      if (gypsumGrams != null) 'gypsum_grams': gypsumGrams,
      if (bakingSodaGrams != null) 'baking_soda_grams': bakingSodaGrams,
      if (calciumChlorideGrams != null)
        'calcium_chloride_grams': calciumChlorideGrams,
      if (magnesiumChlorideGrams != null)
        'magnesium_chloride_grams': magnesiumChlorideGrams,
      if (potassiumBicarbonateGrams != null)
        'potassium_bicarbonate_grams': potassiumBicarbonateGrams,
      if (notes != null) 'notes': notes,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  WaterRecipesCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<double>? volumeMl,
    Value<double>? epsomGrams,
    Value<double>? gypsumGrams,
    Value<double>? bakingSodaGrams,
    Value<double>? calciumChlorideGrams,
    Value<double>? magnesiumChlorideGrams,
    Value<double>? potassiumBicarbonateGrams,
    Value<String?>? notes,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
  }) {
    return WaterRecipesCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      volumeMl: volumeMl ?? this.volumeMl,
      epsomGrams: epsomGrams ?? this.epsomGrams,
      gypsumGrams: gypsumGrams ?? this.gypsumGrams,
      bakingSodaGrams: bakingSodaGrams ?? this.bakingSodaGrams,
      calciumChlorideGrams: calciumChlorideGrams ?? this.calciumChlorideGrams,
      magnesiumChlorideGrams:
          magnesiumChlorideGrams ?? this.magnesiumChlorideGrams,
      potassiumBicarbonateGrams:
          potassiumBicarbonateGrams ?? this.potassiumBicarbonateGrams,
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
    if (volumeMl.present) {
      map['volume_ml'] = Variable<double>(volumeMl.value);
    }
    if (epsomGrams.present) {
      map['epsom_grams'] = Variable<double>(epsomGrams.value);
    }
    if (gypsumGrams.present) {
      map['gypsum_grams'] = Variable<double>(gypsumGrams.value);
    }
    if (bakingSodaGrams.present) {
      map['baking_soda_grams'] = Variable<double>(bakingSodaGrams.value);
    }
    if (calciumChlorideGrams.present) {
      map['calcium_chloride_grams'] = Variable<double>(
        calciumChlorideGrams.value,
      );
    }
    if (magnesiumChlorideGrams.present) {
      map['magnesium_chloride_grams'] = Variable<double>(
        magnesiumChlorideGrams.value,
      );
    }
    if (potassiumBicarbonateGrams.present) {
      map['potassium_bicarbonate_grams'] = Variable<double>(
        potassiumBicarbonateGrams.value,
      );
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
    return (StringBuffer('WaterRecipesCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('volumeMl: $volumeMl, ')
          ..write('epsomGrams: $epsomGrams, ')
          ..write('gypsumGrams: $gypsumGrams, ')
          ..write('bakingSodaGrams: $bakingSodaGrams, ')
          ..write('calciumChlorideGrams: $calciumChlorideGrams, ')
          ..write('magnesiumChlorideGrams: $magnesiumChlorideGrams, ')
          ..write('potassiumBicarbonateGrams: $potassiumBicarbonateGrams, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $TimerStepsTable extends TimerSteps
    with TableInfo<$TimerStepsTable, TimerStep> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TimerStepsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _recipeIdMeta = const VerificationMeta(
    'recipeId',
  );
  @override
  late final GeneratedColumn<int> recipeId = GeneratedColumn<int>(
    'recipe_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES brew_recipes (id) ON DELETE SET NULL',
    ),
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 120,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _instructionMeta = const VerificationMeta(
    'instruction',
  );
  @override
  late final GeneratedColumn<String> instruction = GeneratedColumn<String>(
    'instruction',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _durationSecondsMeta = const VerificationMeta(
    'durationSeconds',
  );
  @override
  late final GeneratedColumn<int> durationSeconds = GeneratedColumn<int>(
    'duration_seconds',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _targetWaterGramsMeta = const VerificationMeta(
    'targetWaterGrams',
  );
  @override
  late final GeneratedColumn<double> targetWaterGrams = GeneratedColumn<double>(
    'target_water_grams',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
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
    methodId,
    recipeId,
    title,
    instruction,
    durationSeconds,
    targetWaterGrams,
    sortOrder,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'timer_steps';
  @override
  VerificationContext validateIntegrity(
    Insertable<TimerStep> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('method_id')) {
      context.handle(
        _methodIdMeta,
        methodId.isAcceptableOrUnknown(data['method_id']!, _methodIdMeta),
      );
    }
    if (data.containsKey('recipe_id')) {
      context.handle(
        _recipeIdMeta,
        recipeId.isAcceptableOrUnknown(data['recipe_id']!, _recipeIdMeta),
      );
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('instruction')) {
      context.handle(
        _instructionMeta,
        instruction.isAcceptableOrUnknown(
          data['instruction']!,
          _instructionMeta,
        ),
      );
    }
    if (data.containsKey('duration_seconds')) {
      context.handle(
        _durationSecondsMeta,
        durationSeconds.isAcceptableOrUnknown(
          data['duration_seconds']!,
          _durationSecondsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_durationSecondsMeta);
    }
    if (data.containsKey('target_water_grams')) {
      context.handle(
        _targetWaterGramsMeta,
        targetWaterGrams.isAcceptableOrUnknown(
          data['target_water_grams']!,
          _targetWaterGramsMeta,
        ),
      );
    }
    if (data.containsKey('sort_order')) {
      context.handle(
        _sortOrderMeta,
        sortOrder.isAcceptableOrUnknown(data['sort_order']!, _sortOrderMeta),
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
  TimerStep map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TimerStep(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      methodId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}method_id'],
      ),
      recipeId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}recipe_id'],
      ),
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      instruction: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}instruction'],
      ),
      durationSeconds: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}duration_seconds'],
      )!,
      targetWaterGrams: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}target_water_grams'],
      ),
      sortOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sort_order'],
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
  $TimerStepsTable createAlias(String alias) {
    return $TimerStepsTable(attachedDatabase, alias);
  }
}

class TimerStep extends DataClass implements Insertable<TimerStep> {
  final int id;
  final int? methodId;
  final int? recipeId;
  final String title;
  final String? instruction;
  final int durationSeconds;
  final double? targetWaterGrams;
  final int sortOrder;
  final DateTime createdAt;
  final DateTime updatedAt;
  const TimerStep({
    required this.id,
    this.methodId,
    this.recipeId,
    required this.title,
    this.instruction,
    required this.durationSeconds,
    this.targetWaterGrams,
    required this.sortOrder,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    if (!nullToAbsent || methodId != null) {
      map['method_id'] = Variable<int>(methodId);
    }
    if (!nullToAbsent || recipeId != null) {
      map['recipe_id'] = Variable<int>(recipeId);
    }
    map['title'] = Variable<String>(title);
    if (!nullToAbsent || instruction != null) {
      map['instruction'] = Variable<String>(instruction);
    }
    map['duration_seconds'] = Variable<int>(durationSeconds);
    if (!nullToAbsent || targetWaterGrams != null) {
      map['target_water_grams'] = Variable<double>(targetWaterGrams);
    }
    map['sort_order'] = Variable<int>(sortOrder);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  TimerStepsCompanion toCompanion(bool nullToAbsent) {
    return TimerStepsCompanion(
      id: Value(id),
      methodId: methodId == null && nullToAbsent
          ? const Value.absent()
          : Value(methodId),
      recipeId: recipeId == null && nullToAbsent
          ? const Value.absent()
          : Value(recipeId),
      title: Value(title),
      instruction: instruction == null && nullToAbsent
          ? const Value.absent()
          : Value(instruction),
      durationSeconds: Value(durationSeconds),
      targetWaterGrams: targetWaterGrams == null && nullToAbsent
          ? const Value.absent()
          : Value(targetWaterGrams),
      sortOrder: Value(sortOrder),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory TimerStep.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TimerStep(
      id: serializer.fromJson<int>(json['id']),
      methodId: serializer.fromJson<int?>(json['methodId']),
      recipeId: serializer.fromJson<int?>(json['recipeId']),
      title: serializer.fromJson<String>(json['title']),
      instruction: serializer.fromJson<String?>(json['instruction']),
      durationSeconds: serializer.fromJson<int>(json['durationSeconds']),
      targetWaterGrams: serializer.fromJson<double?>(json['targetWaterGrams']),
      sortOrder: serializer.fromJson<int>(json['sortOrder']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'methodId': serializer.toJson<int?>(methodId),
      'recipeId': serializer.toJson<int?>(recipeId),
      'title': serializer.toJson<String>(title),
      'instruction': serializer.toJson<String?>(instruction),
      'durationSeconds': serializer.toJson<int>(durationSeconds),
      'targetWaterGrams': serializer.toJson<double?>(targetWaterGrams),
      'sortOrder': serializer.toJson<int>(sortOrder),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  TimerStep copyWith({
    int? id,
    Value<int?> methodId = const Value.absent(),
    Value<int?> recipeId = const Value.absent(),
    String? title,
    Value<String?> instruction = const Value.absent(),
    int? durationSeconds,
    Value<double?> targetWaterGrams = const Value.absent(),
    int? sortOrder,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => TimerStep(
    id: id ?? this.id,
    methodId: methodId.present ? methodId.value : this.methodId,
    recipeId: recipeId.present ? recipeId.value : this.recipeId,
    title: title ?? this.title,
    instruction: instruction.present ? instruction.value : this.instruction,
    durationSeconds: durationSeconds ?? this.durationSeconds,
    targetWaterGrams: targetWaterGrams.present
        ? targetWaterGrams.value
        : this.targetWaterGrams,
    sortOrder: sortOrder ?? this.sortOrder,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  TimerStep copyWithCompanion(TimerStepsCompanion data) {
    return TimerStep(
      id: data.id.present ? data.id.value : this.id,
      methodId: data.methodId.present ? data.methodId.value : this.methodId,
      recipeId: data.recipeId.present ? data.recipeId.value : this.recipeId,
      title: data.title.present ? data.title.value : this.title,
      instruction: data.instruction.present
          ? data.instruction.value
          : this.instruction,
      durationSeconds: data.durationSeconds.present
          ? data.durationSeconds.value
          : this.durationSeconds,
      targetWaterGrams: data.targetWaterGrams.present
          ? data.targetWaterGrams.value
          : this.targetWaterGrams,
      sortOrder: data.sortOrder.present ? data.sortOrder.value : this.sortOrder,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TimerStep(')
          ..write('id: $id, ')
          ..write('methodId: $methodId, ')
          ..write('recipeId: $recipeId, ')
          ..write('title: $title, ')
          ..write('instruction: $instruction, ')
          ..write('durationSeconds: $durationSeconds, ')
          ..write('targetWaterGrams: $targetWaterGrams, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    methodId,
    recipeId,
    title,
    instruction,
    durationSeconds,
    targetWaterGrams,
    sortOrder,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TimerStep &&
          other.id == this.id &&
          other.methodId == this.methodId &&
          other.recipeId == this.recipeId &&
          other.title == this.title &&
          other.instruction == this.instruction &&
          other.durationSeconds == this.durationSeconds &&
          other.targetWaterGrams == this.targetWaterGrams &&
          other.sortOrder == this.sortOrder &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class TimerStepsCompanion extends UpdateCompanion<TimerStep> {
  final Value<int> id;
  final Value<int?> methodId;
  final Value<int?> recipeId;
  final Value<String> title;
  final Value<String?> instruction;
  final Value<int> durationSeconds;
  final Value<double?> targetWaterGrams;
  final Value<int> sortOrder;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  const TimerStepsCompanion({
    this.id = const Value.absent(),
    this.methodId = const Value.absent(),
    this.recipeId = const Value.absent(),
    this.title = const Value.absent(),
    this.instruction = const Value.absent(),
    this.durationSeconds = const Value.absent(),
    this.targetWaterGrams = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  TimerStepsCompanion.insert({
    this.id = const Value.absent(),
    this.methodId = const Value.absent(),
    this.recipeId = const Value.absent(),
    required String title,
    this.instruction = const Value.absent(),
    required int durationSeconds,
    this.targetWaterGrams = const Value.absent(),
    this.sortOrder = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : title = Value(title),
       durationSeconds = Value(durationSeconds),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<TimerStep> custom({
    Expression<int>? id,
    Expression<int>? methodId,
    Expression<int>? recipeId,
    Expression<String>? title,
    Expression<String>? instruction,
    Expression<int>? durationSeconds,
    Expression<double>? targetWaterGrams,
    Expression<int>? sortOrder,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (methodId != null) 'method_id': methodId,
      if (recipeId != null) 'recipe_id': recipeId,
      if (title != null) 'title': title,
      if (instruction != null) 'instruction': instruction,
      if (durationSeconds != null) 'duration_seconds': durationSeconds,
      if (targetWaterGrams != null) 'target_water_grams': targetWaterGrams,
      if (sortOrder != null) 'sort_order': sortOrder,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  TimerStepsCompanion copyWith({
    Value<int>? id,
    Value<int?>? methodId,
    Value<int?>? recipeId,
    Value<String>? title,
    Value<String?>? instruction,
    Value<int>? durationSeconds,
    Value<double?>? targetWaterGrams,
    Value<int>? sortOrder,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
  }) {
    return TimerStepsCompanion(
      id: id ?? this.id,
      methodId: methodId ?? this.methodId,
      recipeId: recipeId ?? this.recipeId,
      title: title ?? this.title,
      instruction: instruction ?? this.instruction,
      durationSeconds: durationSeconds ?? this.durationSeconds,
      targetWaterGrams: targetWaterGrams ?? this.targetWaterGrams,
      sortOrder: sortOrder ?? this.sortOrder,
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
    if (methodId.present) {
      map['method_id'] = Variable<int>(methodId.value);
    }
    if (recipeId.present) {
      map['recipe_id'] = Variable<int>(recipeId.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (instruction.present) {
      map['instruction'] = Variable<String>(instruction.value);
    }
    if (durationSeconds.present) {
      map['duration_seconds'] = Variable<int>(durationSeconds.value);
    }
    if (targetWaterGrams.present) {
      map['target_water_grams'] = Variable<double>(targetWaterGrams.value);
    }
    if (sortOrder.present) {
      map['sort_order'] = Variable<int>(sortOrder.value);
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
    return (StringBuffer('TimerStepsCompanion(')
          ..write('id: $id, ')
          ..write('methodId: $methodId, ')
          ..write('recipeId: $recipeId, ')
          ..write('title: $title, ')
          ..write('instruction: $instruction, ')
          ..write('durationSeconds: $durationSeconds, ')
          ..write('targetWaterGrams: $targetWaterGrams, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $TimerLapsTable extends TimerLaps
    with TableInfo<$TimerLapsTable, TimerLap> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TimerLapsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _brewIdMeta = const VerificationMeta('brewId');
  @override
  late final GeneratedColumn<int> brewId = GeneratedColumn<int>(
    'brew_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES brew_sessions (id) ON DELETE SET NULL',
    ),
  );
  static const VerificationMeta _sessionLabelMeta = const VerificationMeta(
    'sessionLabel',
  );
  @override
  late final GeneratedColumn<String> sessionLabel = GeneratedColumn<String>(
    'session_label',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 120,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _stepTitleMeta = const VerificationMeta(
    'stepTitle',
  );
  @override
  late final GeneratedColumn<String> stepTitle = GeneratedColumn<String>(
    'step_title',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 120,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _splitSecondsMeta = const VerificationMeta(
    'splitSeconds',
  );
  @override
  late final GeneratedColumn<int> splitSeconds = GeneratedColumn<int>(
    'split_seconds',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _totalSecondsMeta = const VerificationMeta(
    'totalSeconds',
  );
  @override
  late final GeneratedColumn<int> totalSeconds = GeneratedColumn<int>(
    'total_seconds',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _recordedAtMeta = const VerificationMeta(
    'recordedAt',
  );
  @override
  late final GeneratedColumn<DateTime> recordedAt = GeneratedColumn<DateTime>(
    'recorded_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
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
  @override
  List<GeneratedColumn> get $columns => [
    id,
    brewId,
    sessionLabel,
    stepTitle,
    splitSeconds,
    totalSeconds,
    recordedAt,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'timer_laps';
  @override
  VerificationContext validateIntegrity(
    Insertable<TimerLap> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('brew_id')) {
      context.handle(
        _brewIdMeta,
        brewId.isAcceptableOrUnknown(data['brew_id']!, _brewIdMeta),
      );
    }
    if (data.containsKey('session_label')) {
      context.handle(
        _sessionLabelMeta,
        sessionLabel.isAcceptableOrUnknown(
          data['session_label']!,
          _sessionLabelMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_sessionLabelMeta);
    }
    if (data.containsKey('step_title')) {
      context.handle(
        _stepTitleMeta,
        stepTitle.isAcceptableOrUnknown(data['step_title']!, _stepTitleMeta),
      );
    } else if (isInserting) {
      context.missing(_stepTitleMeta);
    }
    if (data.containsKey('split_seconds')) {
      context.handle(
        _splitSecondsMeta,
        splitSeconds.isAcceptableOrUnknown(
          data['split_seconds']!,
          _splitSecondsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_splitSecondsMeta);
    }
    if (data.containsKey('total_seconds')) {
      context.handle(
        _totalSecondsMeta,
        totalSeconds.isAcceptableOrUnknown(
          data['total_seconds']!,
          _totalSecondsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_totalSecondsMeta);
    }
    if (data.containsKey('recorded_at')) {
      context.handle(
        _recordedAtMeta,
        recordedAt.isAcceptableOrUnknown(data['recorded_at']!, _recordedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_recordedAtMeta);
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
  TimerLap map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TimerLap(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      brewId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}brew_id'],
      ),
      sessionLabel: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}session_label'],
      )!,
      stepTitle: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}step_title'],
      )!,
      splitSeconds: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}split_seconds'],
      )!,
      totalSeconds: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}total_seconds'],
      )!,
      recordedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}recorded_at'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $TimerLapsTable createAlias(String alias) {
    return $TimerLapsTable(attachedDatabase, alias);
  }
}

class TimerLap extends DataClass implements Insertable<TimerLap> {
  final int id;
  final int? brewId;
  final String sessionLabel;
  final String stepTitle;
  final int splitSeconds;
  final int totalSeconds;
  final DateTime recordedAt;
  final DateTime createdAt;
  const TimerLap({
    required this.id,
    this.brewId,
    required this.sessionLabel,
    required this.stepTitle,
    required this.splitSeconds,
    required this.totalSeconds,
    required this.recordedAt,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    if (!nullToAbsent || brewId != null) {
      map['brew_id'] = Variable<int>(brewId);
    }
    map['session_label'] = Variable<String>(sessionLabel);
    map['step_title'] = Variable<String>(stepTitle);
    map['split_seconds'] = Variable<int>(splitSeconds);
    map['total_seconds'] = Variable<int>(totalSeconds);
    map['recorded_at'] = Variable<DateTime>(recordedAt);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  TimerLapsCompanion toCompanion(bool nullToAbsent) {
    return TimerLapsCompanion(
      id: Value(id),
      brewId: brewId == null && nullToAbsent
          ? const Value.absent()
          : Value(brewId),
      sessionLabel: Value(sessionLabel),
      stepTitle: Value(stepTitle),
      splitSeconds: Value(splitSeconds),
      totalSeconds: Value(totalSeconds),
      recordedAt: Value(recordedAt),
      createdAt: Value(createdAt),
    );
  }

  factory TimerLap.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TimerLap(
      id: serializer.fromJson<int>(json['id']),
      brewId: serializer.fromJson<int?>(json['brewId']),
      sessionLabel: serializer.fromJson<String>(json['sessionLabel']),
      stepTitle: serializer.fromJson<String>(json['stepTitle']),
      splitSeconds: serializer.fromJson<int>(json['splitSeconds']),
      totalSeconds: serializer.fromJson<int>(json['totalSeconds']),
      recordedAt: serializer.fromJson<DateTime>(json['recordedAt']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'brewId': serializer.toJson<int?>(brewId),
      'sessionLabel': serializer.toJson<String>(sessionLabel),
      'stepTitle': serializer.toJson<String>(stepTitle),
      'splitSeconds': serializer.toJson<int>(splitSeconds),
      'totalSeconds': serializer.toJson<int>(totalSeconds),
      'recordedAt': serializer.toJson<DateTime>(recordedAt),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  TimerLap copyWith({
    int? id,
    Value<int?> brewId = const Value.absent(),
    String? sessionLabel,
    String? stepTitle,
    int? splitSeconds,
    int? totalSeconds,
    DateTime? recordedAt,
    DateTime? createdAt,
  }) => TimerLap(
    id: id ?? this.id,
    brewId: brewId.present ? brewId.value : this.brewId,
    sessionLabel: sessionLabel ?? this.sessionLabel,
    stepTitle: stepTitle ?? this.stepTitle,
    splitSeconds: splitSeconds ?? this.splitSeconds,
    totalSeconds: totalSeconds ?? this.totalSeconds,
    recordedAt: recordedAt ?? this.recordedAt,
    createdAt: createdAt ?? this.createdAt,
  );
  TimerLap copyWithCompanion(TimerLapsCompanion data) {
    return TimerLap(
      id: data.id.present ? data.id.value : this.id,
      brewId: data.brewId.present ? data.brewId.value : this.brewId,
      sessionLabel: data.sessionLabel.present
          ? data.sessionLabel.value
          : this.sessionLabel,
      stepTitle: data.stepTitle.present ? data.stepTitle.value : this.stepTitle,
      splitSeconds: data.splitSeconds.present
          ? data.splitSeconds.value
          : this.splitSeconds,
      totalSeconds: data.totalSeconds.present
          ? data.totalSeconds.value
          : this.totalSeconds,
      recordedAt: data.recordedAt.present
          ? data.recordedAt.value
          : this.recordedAt,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TimerLap(')
          ..write('id: $id, ')
          ..write('brewId: $brewId, ')
          ..write('sessionLabel: $sessionLabel, ')
          ..write('stepTitle: $stepTitle, ')
          ..write('splitSeconds: $splitSeconds, ')
          ..write('totalSeconds: $totalSeconds, ')
          ..write('recordedAt: $recordedAt, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    brewId,
    sessionLabel,
    stepTitle,
    splitSeconds,
    totalSeconds,
    recordedAt,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TimerLap &&
          other.id == this.id &&
          other.brewId == this.brewId &&
          other.sessionLabel == this.sessionLabel &&
          other.stepTitle == this.stepTitle &&
          other.splitSeconds == this.splitSeconds &&
          other.totalSeconds == this.totalSeconds &&
          other.recordedAt == this.recordedAt &&
          other.createdAt == this.createdAt);
}

class TimerLapsCompanion extends UpdateCompanion<TimerLap> {
  final Value<int> id;
  final Value<int?> brewId;
  final Value<String> sessionLabel;
  final Value<String> stepTitle;
  final Value<int> splitSeconds;
  final Value<int> totalSeconds;
  final Value<DateTime> recordedAt;
  final Value<DateTime> createdAt;
  const TimerLapsCompanion({
    this.id = const Value.absent(),
    this.brewId = const Value.absent(),
    this.sessionLabel = const Value.absent(),
    this.stepTitle = const Value.absent(),
    this.splitSeconds = const Value.absent(),
    this.totalSeconds = const Value.absent(),
    this.recordedAt = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  TimerLapsCompanion.insert({
    this.id = const Value.absent(),
    this.brewId = const Value.absent(),
    required String sessionLabel,
    required String stepTitle,
    required int splitSeconds,
    required int totalSeconds,
    required DateTime recordedAt,
    required DateTime createdAt,
  }) : sessionLabel = Value(sessionLabel),
       stepTitle = Value(stepTitle),
       splitSeconds = Value(splitSeconds),
       totalSeconds = Value(totalSeconds),
       recordedAt = Value(recordedAt),
       createdAt = Value(createdAt);
  static Insertable<TimerLap> custom({
    Expression<int>? id,
    Expression<int>? brewId,
    Expression<String>? sessionLabel,
    Expression<String>? stepTitle,
    Expression<int>? splitSeconds,
    Expression<int>? totalSeconds,
    Expression<DateTime>? recordedAt,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (brewId != null) 'brew_id': brewId,
      if (sessionLabel != null) 'session_label': sessionLabel,
      if (stepTitle != null) 'step_title': stepTitle,
      if (splitSeconds != null) 'split_seconds': splitSeconds,
      if (totalSeconds != null) 'total_seconds': totalSeconds,
      if (recordedAt != null) 'recorded_at': recordedAt,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  TimerLapsCompanion copyWith({
    Value<int>? id,
    Value<int?>? brewId,
    Value<String>? sessionLabel,
    Value<String>? stepTitle,
    Value<int>? splitSeconds,
    Value<int>? totalSeconds,
    Value<DateTime>? recordedAt,
    Value<DateTime>? createdAt,
  }) {
    return TimerLapsCompanion(
      id: id ?? this.id,
      brewId: brewId ?? this.brewId,
      sessionLabel: sessionLabel ?? this.sessionLabel,
      stepTitle: stepTitle ?? this.stepTitle,
      splitSeconds: splitSeconds ?? this.splitSeconds,
      totalSeconds: totalSeconds ?? this.totalSeconds,
      recordedAt: recordedAt ?? this.recordedAt,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (brewId.present) {
      map['brew_id'] = Variable<int>(brewId.value);
    }
    if (sessionLabel.present) {
      map['session_label'] = Variable<String>(sessionLabel.value);
    }
    if (stepTitle.present) {
      map['step_title'] = Variable<String>(stepTitle.value);
    }
    if (splitSeconds.present) {
      map['split_seconds'] = Variable<int>(splitSeconds.value);
    }
    if (totalSeconds.present) {
      map['total_seconds'] = Variable<int>(totalSeconds.value);
    }
    if (recordedAt.present) {
      map['recorded_at'] = Variable<DateTime>(recordedAt.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TimerLapsCompanion(')
          ..write('id: $id, ')
          ..write('brewId: $brewId, ')
          ..write('sessionLabel: $sessionLabel, ')
          ..write('stepTitle: $stepTitle, ')
          ..write('splitSeconds: $splitSeconds, ')
          ..write('totalSeconds: $totalSeconds, ')
          ..write('recordedAt: $recordedAt, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $FlavourEntriesTable extends FlavourEntries
    with TableInfo<$FlavourEntriesTable, FlavourEntry> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FlavourEntriesTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _brewIdMeta = const VerificationMeta('brewId');
  @override
  late final GeneratedColumn<int> brewId = GeneratedColumn<int>(
    'brew_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES brew_sessions (id) ON DELETE SET NULL',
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
  static const VerificationMeta _categoryMeta = const VerificationMeta(
    'category',
  );
  @override
  late final GeneratedColumn<String> category = GeneratedColumn<String>(
    'category',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 120,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _descriptorMeta = const VerificationMeta(
    'descriptor',
  );
  @override
  late final GeneratedColumn<String> descriptor = GeneratedColumn<String>(
    'descriptor',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 120,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _intensityMeta = const VerificationMeta(
    'intensity',
  );
  @override
  late final GeneratedColumn<double> intensity = GeneratedColumn<double>(
    'intensity',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(3.0),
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
  static const VerificationMeta _tastedAtMeta = const VerificationMeta(
    'tastedAt',
  );
  @override
  late final GeneratedColumn<DateTime> tastedAt = GeneratedColumn<DateTime>(
    'tasted_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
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
    brewId,
    beanId,
    category,
    descriptor,
    intensity,
    notes,
    tastedAt,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'flavour_entries';
  @override
  VerificationContext validateIntegrity(
    Insertable<FlavourEntry> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('brew_id')) {
      context.handle(
        _brewIdMeta,
        brewId.isAcceptableOrUnknown(data['brew_id']!, _brewIdMeta),
      );
    }
    if (data.containsKey('bean_id')) {
      context.handle(
        _beanIdMeta,
        beanId.isAcceptableOrUnknown(data['bean_id']!, _beanIdMeta),
      );
    }
    if (data.containsKey('category')) {
      context.handle(
        _categoryMeta,
        category.isAcceptableOrUnknown(data['category']!, _categoryMeta),
      );
    } else if (isInserting) {
      context.missing(_categoryMeta);
    }
    if (data.containsKey('descriptor')) {
      context.handle(
        _descriptorMeta,
        descriptor.isAcceptableOrUnknown(data['descriptor']!, _descriptorMeta),
      );
    } else if (isInserting) {
      context.missing(_descriptorMeta);
    }
    if (data.containsKey('intensity')) {
      context.handle(
        _intensityMeta,
        intensity.isAcceptableOrUnknown(data['intensity']!, _intensityMeta),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('tasted_at')) {
      context.handle(
        _tastedAtMeta,
        tastedAt.isAcceptableOrUnknown(data['tasted_at']!, _tastedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_tastedAtMeta);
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
  FlavourEntry map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FlavourEntry(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      brewId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}brew_id'],
      ),
      beanId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}bean_id'],
      ),
      category: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category'],
      )!,
      descriptor: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}descriptor'],
      )!,
      intensity: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}intensity'],
      )!,
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
      tastedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}tasted_at'],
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
  $FlavourEntriesTable createAlias(String alias) {
    return $FlavourEntriesTable(attachedDatabase, alias);
  }
}

class FlavourEntry extends DataClass implements Insertable<FlavourEntry> {
  final int id;
  final int? brewId;
  final int? beanId;
  final String category;
  final String descriptor;
  final double intensity;
  final String? notes;
  final DateTime tastedAt;
  final DateTime createdAt;
  final DateTime updatedAt;
  const FlavourEntry({
    required this.id,
    this.brewId,
    this.beanId,
    required this.category,
    required this.descriptor,
    required this.intensity,
    this.notes,
    required this.tastedAt,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    if (!nullToAbsent || brewId != null) {
      map['brew_id'] = Variable<int>(brewId);
    }
    if (!nullToAbsent || beanId != null) {
      map['bean_id'] = Variable<int>(beanId);
    }
    map['category'] = Variable<String>(category);
    map['descriptor'] = Variable<String>(descriptor);
    map['intensity'] = Variable<double>(intensity);
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['tasted_at'] = Variable<DateTime>(tastedAt);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  FlavourEntriesCompanion toCompanion(bool nullToAbsent) {
    return FlavourEntriesCompanion(
      id: Value(id),
      brewId: brewId == null && nullToAbsent
          ? const Value.absent()
          : Value(brewId),
      beanId: beanId == null && nullToAbsent
          ? const Value.absent()
          : Value(beanId),
      category: Value(category),
      descriptor: Value(descriptor),
      intensity: Value(intensity),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      tastedAt: Value(tastedAt),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory FlavourEntry.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FlavourEntry(
      id: serializer.fromJson<int>(json['id']),
      brewId: serializer.fromJson<int?>(json['brewId']),
      beanId: serializer.fromJson<int?>(json['beanId']),
      category: serializer.fromJson<String>(json['category']),
      descriptor: serializer.fromJson<String>(json['descriptor']),
      intensity: serializer.fromJson<double>(json['intensity']),
      notes: serializer.fromJson<String?>(json['notes']),
      tastedAt: serializer.fromJson<DateTime>(json['tastedAt']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'brewId': serializer.toJson<int?>(brewId),
      'beanId': serializer.toJson<int?>(beanId),
      'category': serializer.toJson<String>(category),
      'descriptor': serializer.toJson<String>(descriptor),
      'intensity': serializer.toJson<double>(intensity),
      'notes': serializer.toJson<String?>(notes),
      'tastedAt': serializer.toJson<DateTime>(tastedAt),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  FlavourEntry copyWith({
    int? id,
    Value<int?> brewId = const Value.absent(),
    Value<int?> beanId = const Value.absent(),
    String? category,
    String? descriptor,
    double? intensity,
    Value<String?> notes = const Value.absent(),
    DateTime? tastedAt,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => FlavourEntry(
    id: id ?? this.id,
    brewId: brewId.present ? brewId.value : this.brewId,
    beanId: beanId.present ? beanId.value : this.beanId,
    category: category ?? this.category,
    descriptor: descriptor ?? this.descriptor,
    intensity: intensity ?? this.intensity,
    notes: notes.present ? notes.value : this.notes,
    tastedAt: tastedAt ?? this.tastedAt,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  FlavourEntry copyWithCompanion(FlavourEntriesCompanion data) {
    return FlavourEntry(
      id: data.id.present ? data.id.value : this.id,
      brewId: data.brewId.present ? data.brewId.value : this.brewId,
      beanId: data.beanId.present ? data.beanId.value : this.beanId,
      category: data.category.present ? data.category.value : this.category,
      descriptor: data.descriptor.present
          ? data.descriptor.value
          : this.descriptor,
      intensity: data.intensity.present ? data.intensity.value : this.intensity,
      notes: data.notes.present ? data.notes.value : this.notes,
      tastedAt: data.tastedAt.present ? data.tastedAt.value : this.tastedAt,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FlavourEntry(')
          ..write('id: $id, ')
          ..write('brewId: $brewId, ')
          ..write('beanId: $beanId, ')
          ..write('category: $category, ')
          ..write('descriptor: $descriptor, ')
          ..write('intensity: $intensity, ')
          ..write('notes: $notes, ')
          ..write('tastedAt: $tastedAt, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    brewId,
    beanId,
    category,
    descriptor,
    intensity,
    notes,
    tastedAt,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FlavourEntry &&
          other.id == this.id &&
          other.brewId == this.brewId &&
          other.beanId == this.beanId &&
          other.category == this.category &&
          other.descriptor == this.descriptor &&
          other.intensity == this.intensity &&
          other.notes == this.notes &&
          other.tastedAt == this.tastedAt &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class FlavourEntriesCompanion extends UpdateCompanion<FlavourEntry> {
  final Value<int> id;
  final Value<int?> brewId;
  final Value<int?> beanId;
  final Value<String> category;
  final Value<String> descriptor;
  final Value<double> intensity;
  final Value<String?> notes;
  final Value<DateTime> tastedAt;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  const FlavourEntriesCompanion({
    this.id = const Value.absent(),
    this.brewId = const Value.absent(),
    this.beanId = const Value.absent(),
    this.category = const Value.absent(),
    this.descriptor = const Value.absent(),
    this.intensity = const Value.absent(),
    this.notes = const Value.absent(),
    this.tastedAt = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  FlavourEntriesCompanion.insert({
    this.id = const Value.absent(),
    this.brewId = const Value.absent(),
    this.beanId = const Value.absent(),
    required String category,
    required String descriptor,
    this.intensity = const Value.absent(),
    this.notes = const Value.absent(),
    required DateTime tastedAt,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : category = Value(category),
       descriptor = Value(descriptor),
       tastedAt = Value(tastedAt),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<FlavourEntry> custom({
    Expression<int>? id,
    Expression<int>? brewId,
    Expression<int>? beanId,
    Expression<String>? category,
    Expression<String>? descriptor,
    Expression<double>? intensity,
    Expression<String>? notes,
    Expression<DateTime>? tastedAt,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (brewId != null) 'brew_id': brewId,
      if (beanId != null) 'bean_id': beanId,
      if (category != null) 'category': category,
      if (descriptor != null) 'descriptor': descriptor,
      if (intensity != null) 'intensity': intensity,
      if (notes != null) 'notes': notes,
      if (tastedAt != null) 'tasted_at': tastedAt,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  FlavourEntriesCompanion copyWith({
    Value<int>? id,
    Value<int?>? brewId,
    Value<int?>? beanId,
    Value<String>? category,
    Value<String>? descriptor,
    Value<double>? intensity,
    Value<String?>? notes,
    Value<DateTime>? tastedAt,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
  }) {
    return FlavourEntriesCompanion(
      id: id ?? this.id,
      brewId: brewId ?? this.brewId,
      beanId: beanId ?? this.beanId,
      category: category ?? this.category,
      descriptor: descriptor ?? this.descriptor,
      intensity: intensity ?? this.intensity,
      notes: notes ?? this.notes,
      tastedAt: tastedAt ?? this.tastedAt,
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
    if (brewId.present) {
      map['brew_id'] = Variable<int>(brewId.value);
    }
    if (beanId.present) {
      map['bean_id'] = Variable<int>(beanId.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(category.value);
    }
    if (descriptor.present) {
      map['descriptor'] = Variable<String>(descriptor.value);
    }
    if (intensity.present) {
      map['intensity'] = Variable<double>(intensity.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (tastedAt.present) {
      map['tasted_at'] = Variable<DateTime>(tastedAt.value);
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
    return (StringBuffer('FlavourEntriesCompanion(')
          ..write('id: $id, ')
          ..write('brewId: $brewId, ')
          ..write('beanId: $beanId, ')
          ..write('category: $category, ')
          ..write('descriptor: $descriptor, ')
          ..write('intensity: $intensity, ')
          ..write('notes: $notes, ')
          ..write('tastedAt: $tastedAt, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $StorageEventsTable extends StorageEvents
    with TableInfo<$StorageEventsTable, StorageEvent> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $StorageEventsTable(this.attachedDatabase, [this._alias]);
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
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES coffee_beans (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _eventTypeMeta = const VerificationMeta(
    'eventType',
  );
  @override
  late final GeneratedColumn<String> eventType = GeneratedColumn<String>(
    'event_type',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 120,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _occurredAtMeta = const VerificationMeta(
    'occurredAt',
  );
  @override
  late final GeneratedColumn<DateTime> occurredAt = GeneratedColumn<DateTime>(
    'occurred_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _gramsMeta = const VerificationMeta('grams');
  @override
  late final GeneratedColumn<double> grams = GeneratedColumn<double>(
    'grams',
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
    beanId,
    eventType,
    occurredAt,
    grams,
    notes,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'storage_events';
  @override
  VerificationContext validateIntegrity(
    Insertable<StorageEvent> instance, {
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
    } else if (isInserting) {
      context.missing(_beanIdMeta);
    }
    if (data.containsKey('event_type')) {
      context.handle(
        _eventTypeMeta,
        eventType.isAcceptableOrUnknown(data['event_type']!, _eventTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_eventTypeMeta);
    }
    if (data.containsKey('occurred_at')) {
      context.handle(
        _occurredAtMeta,
        occurredAt.isAcceptableOrUnknown(data['occurred_at']!, _occurredAtMeta),
      );
    } else if (isInserting) {
      context.missing(_occurredAtMeta);
    }
    if (data.containsKey('grams')) {
      context.handle(
        _gramsMeta,
        grams.isAcceptableOrUnknown(data['grams']!, _gramsMeta),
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
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  StorageEvent map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return StorageEvent(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      beanId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}bean_id'],
      )!,
      eventType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}event_type'],
      )!,
      occurredAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}occurred_at'],
      )!,
      grams: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}grams'],
      ),
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $StorageEventsTable createAlias(String alias) {
    return $StorageEventsTable(attachedDatabase, alias);
  }
}

class StorageEvent extends DataClass implements Insertable<StorageEvent> {
  final int id;
  final int beanId;
  final String eventType;
  final DateTime occurredAt;
  final double? grams;
  final String? notes;
  final DateTime createdAt;
  const StorageEvent({
    required this.id,
    required this.beanId,
    required this.eventType,
    required this.occurredAt,
    this.grams,
    this.notes,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['bean_id'] = Variable<int>(beanId);
    map['event_type'] = Variable<String>(eventType);
    map['occurred_at'] = Variable<DateTime>(occurredAt);
    if (!nullToAbsent || grams != null) {
      map['grams'] = Variable<double>(grams);
    }
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  StorageEventsCompanion toCompanion(bool nullToAbsent) {
    return StorageEventsCompanion(
      id: Value(id),
      beanId: Value(beanId),
      eventType: Value(eventType),
      occurredAt: Value(occurredAt),
      grams: grams == null && nullToAbsent
          ? const Value.absent()
          : Value(grams),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      createdAt: Value(createdAt),
    );
  }

  factory StorageEvent.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return StorageEvent(
      id: serializer.fromJson<int>(json['id']),
      beanId: serializer.fromJson<int>(json['beanId']),
      eventType: serializer.fromJson<String>(json['eventType']),
      occurredAt: serializer.fromJson<DateTime>(json['occurredAt']),
      grams: serializer.fromJson<double?>(json['grams']),
      notes: serializer.fromJson<String?>(json['notes']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'beanId': serializer.toJson<int>(beanId),
      'eventType': serializer.toJson<String>(eventType),
      'occurredAt': serializer.toJson<DateTime>(occurredAt),
      'grams': serializer.toJson<double?>(grams),
      'notes': serializer.toJson<String?>(notes),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  StorageEvent copyWith({
    int? id,
    int? beanId,
    String? eventType,
    DateTime? occurredAt,
    Value<double?> grams = const Value.absent(),
    Value<String?> notes = const Value.absent(),
    DateTime? createdAt,
  }) => StorageEvent(
    id: id ?? this.id,
    beanId: beanId ?? this.beanId,
    eventType: eventType ?? this.eventType,
    occurredAt: occurredAt ?? this.occurredAt,
    grams: grams.present ? grams.value : this.grams,
    notes: notes.present ? notes.value : this.notes,
    createdAt: createdAt ?? this.createdAt,
  );
  StorageEvent copyWithCompanion(StorageEventsCompanion data) {
    return StorageEvent(
      id: data.id.present ? data.id.value : this.id,
      beanId: data.beanId.present ? data.beanId.value : this.beanId,
      eventType: data.eventType.present ? data.eventType.value : this.eventType,
      occurredAt: data.occurredAt.present
          ? data.occurredAt.value
          : this.occurredAt,
      grams: data.grams.present ? data.grams.value : this.grams,
      notes: data.notes.present ? data.notes.value : this.notes,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('StorageEvent(')
          ..write('id: $id, ')
          ..write('beanId: $beanId, ')
          ..write('eventType: $eventType, ')
          ..write('occurredAt: $occurredAt, ')
          ..write('grams: $grams, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, beanId, eventType, occurredAt, grams, notes, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is StorageEvent &&
          other.id == this.id &&
          other.beanId == this.beanId &&
          other.eventType == this.eventType &&
          other.occurredAt == this.occurredAt &&
          other.grams == this.grams &&
          other.notes == this.notes &&
          other.createdAt == this.createdAt);
}

class StorageEventsCompanion extends UpdateCompanion<StorageEvent> {
  final Value<int> id;
  final Value<int> beanId;
  final Value<String> eventType;
  final Value<DateTime> occurredAt;
  final Value<double?> grams;
  final Value<String?> notes;
  final Value<DateTime> createdAt;
  const StorageEventsCompanion({
    this.id = const Value.absent(),
    this.beanId = const Value.absent(),
    this.eventType = const Value.absent(),
    this.occurredAt = const Value.absent(),
    this.grams = const Value.absent(),
    this.notes = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  StorageEventsCompanion.insert({
    this.id = const Value.absent(),
    required int beanId,
    required String eventType,
    required DateTime occurredAt,
    this.grams = const Value.absent(),
    this.notes = const Value.absent(),
    required DateTime createdAt,
  }) : beanId = Value(beanId),
       eventType = Value(eventType),
       occurredAt = Value(occurredAt),
       createdAt = Value(createdAt);
  static Insertable<StorageEvent> custom({
    Expression<int>? id,
    Expression<int>? beanId,
    Expression<String>? eventType,
    Expression<DateTime>? occurredAt,
    Expression<double>? grams,
    Expression<String>? notes,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (beanId != null) 'bean_id': beanId,
      if (eventType != null) 'event_type': eventType,
      if (occurredAt != null) 'occurred_at': occurredAt,
      if (grams != null) 'grams': grams,
      if (notes != null) 'notes': notes,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  StorageEventsCompanion copyWith({
    Value<int>? id,
    Value<int>? beanId,
    Value<String>? eventType,
    Value<DateTime>? occurredAt,
    Value<double?>? grams,
    Value<String?>? notes,
    Value<DateTime>? createdAt,
  }) {
    return StorageEventsCompanion(
      id: id ?? this.id,
      beanId: beanId ?? this.beanId,
      eventType: eventType ?? this.eventType,
      occurredAt: occurredAt ?? this.occurredAt,
      grams: grams ?? this.grams,
      notes: notes ?? this.notes,
      createdAt: createdAt ?? this.createdAt,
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
    if (eventType.present) {
      map['event_type'] = Variable<String>(eventType.value);
    }
    if (occurredAt.present) {
      map['occurred_at'] = Variable<DateTime>(occurredAt.value);
    }
    if (grams.present) {
      map['grams'] = Variable<double>(grams.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('StorageEventsCompanion(')
          ..write('id: $id, ')
          ..write('beanId: $beanId, ')
          ..write('eventType: $eventType, ')
          ..write('occurredAt: $occurredAt, ')
          ..write('grams: $grams, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $MaintenanceTasksTable extends MaintenanceTasks
    with TableInfo<$MaintenanceTasksTable, MaintenanceTask> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MaintenanceTasksTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _equipmentIdMeta = const VerificationMeta(
    'equipmentId',
  );
  @override
  late final GeneratedColumn<int> equipmentId = GeneratedColumn<int>(
    'equipment_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES equipment_items (id) ON DELETE SET NULL',
    ),
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 120,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _taskTypeMeta = const VerificationMeta(
    'taskType',
  );
  @override
  late final GeneratedColumn<String> taskType = GeneratedColumn<String>(
    'task_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('clean'),
  );
  static const VerificationMeta _intervalDaysMeta = const VerificationMeta(
    'intervalDays',
  );
  @override
  late final GeneratedColumn<int> intervalDays = GeneratedColumn<int>(
    'interval_days',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(30),
  );
  static const VerificationMeta _lastDoneAtMeta = const VerificationMeta(
    'lastDoneAt',
  );
  @override
  late final GeneratedColumn<DateTime> lastDoneAt = GeneratedColumn<DateTime>(
    'last_done_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _nextDueAtMeta = const VerificationMeta(
    'nextDueAt',
  );
  @override
  late final GeneratedColumn<DateTime> nextDueAt = GeneratedColumn<DateTime>(
    'next_due_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _completionCountMeta = const VerificationMeta(
    'completionCount',
  );
  @override
  late final GeneratedColumn<int> completionCount = GeneratedColumn<int>(
    'completion_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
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
    equipmentId,
    title,
    taskType,
    intervalDays,
    lastDoneAt,
    nextDueAt,
    completionCount,
    notes,
    isActive,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'maintenance_tasks';
  @override
  VerificationContext validateIntegrity(
    Insertable<MaintenanceTask> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('equipment_id')) {
      context.handle(
        _equipmentIdMeta,
        equipmentId.isAcceptableOrUnknown(
          data['equipment_id']!,
          _equipmentIdMeta,
        ),
      );
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('task_type')) {
      context.handle(
        _taskTypeMeta,
        taskType.isAcceptableOrUnknown(data['task_type']!, _taskTypeMeta),
      );
    }
    if (data.containsKey('interval_days')) {
      context.handle(
        _intervalDaysMeta,
        intervalDays.isAcceptableOrUnknown(
          data['interval_days']!,
          _intervalDaysMeta,
        ),
      );
    }
    if (data.containsKey('last_done_at')) {
      context.handle(
        _lastDoneAtMeta,
        lastDoneAt.isAcceptableOrUnknown(
          data['last_done_at']!,
          _lastDoneAtMeta,
        ),
      );
    }
    if (data.containsKey('next_due_at')) {
      context.handle(
        _nextDueAtMeta,
        nextDueAt.isAcceptableOrUnknown(data['next_due_at']!, _nextDueAtMeta),
      );
    } else if (isInserting) {
      context.missing(_nextDueAtMeta);
    }
    if (data.containsKey('completion_count')) {
      context.handle(
        _completionCountMeta,
        completionCount.isAcceptableOrUnknown(
          data['completion_count']!,
          _completionCountMeta,
        ),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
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
  MaintenanceTask map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MaintenanceTask(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      equipmentId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}equipment_id'],
      ),
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      taskType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}task_type'],
      )!,
      intervalDays: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}interval_days'],
      )!,
      lastDoneAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}last_done_at'],
      ),
      nextDueAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}next_due_at'],
      )!,
      completionCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}completion_count'],
      )!,
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
      isActive: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_active'],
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
  $MaintenanceTasksTable createAlias(String alias) {
    return $MaintenanceTasksTable(attachedDatabase, alias);
  }
}

class MaintenanceTask extends DataClass implements Insertable<MaintenanceTask> {
  final int id;
  final int? equipmentId;
  final String title;
  final String taskType;
  final int intervalDays;
  final DateTime? lastDoneAt;
  final DateTime nextDueAt;
  final int completionCount;
  final String? notes;
  final bool isActive;
  final DateTime createdAt;
  final DateTime updatedAt;
  const MaintenanceTask({
    required this.id,
    this.equipmentId,
    required this.title,
    required this.taskType,
    required this.intervalDays,
    this.lastDoneAt,
    required this.nextDueAt,
    required this.completionCount,
    this.notes,
    required this.isActive,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    if (!nullToAbsent || equipmentId != null) {
      map['equipment_id'] = Variable<int>(equipmentId);
    }
    map['title'] = Variable<String>(title);
    map['task_type'] = Variable<String>(taskType);
    map['interval_days'] = Variable<int>(intervalDays);
    if (!nullToAbsent || lastDoneAt != null) {
      map['last_done_at'] = Variable<DateTime>(lastDoneAt);
    }
    map['next_due_at'] = Variable<DateTime>(nextDueAt);
    map['completion_count'] = Variable<int>(completionCount);
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['is_active'] = Variable<bool>(isActive);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  MaintenanceTasksCompanion toCompanion(bool nullToAbsent) {
    return MaintenanceTasksCompanion(
      id: Value(id),
      equipmentId: equipmentId == null && nullToAbsent
          ? const Value.absent()
          : Value(equipmentId),
      title: Value(title),
      taskType: Value(taskType),
      intervalDays: Value(intervalDays),
      lastDoneAt: lastDoneAt == null && nullToAbsent
          ? const Value.absent()
          : Value(lastDoneAt),
      nextDueAt: Value(nextDueAt),
      completionCount: Value(completionCount),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      isActive: Value(isActive),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory MaintenanceTask.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MaintenanceTask(
      id: serializer.fromJson<int>(json['id']),
      equipmentId: serializer.fromJson<int?>(json['equipmentId']),
      title: serializer.fromJson<String>(json['title']),
      taskType: serializer.fromJson<String>(json['taskType']),
      intervalDays: serializer.fromJson<int>(json['intervalDays']),
      lastDoneAt: serializer.fromJson<DateTime?>(json['lastDoneAt']),
      nextDueAt: serializer.fromJson<DateTime>(json['nextDueAt']),
      completionCount: serializer.fromJson<int>(json['completionCount']),
      notes: serializer.fromJson<String?>(json['notes']),
      isActive: serializer.fromJson<bool>(json['isActive']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'equipmentId': serializer.toJson<int?>(equipmentId),
      'title': serializer.toJson<String>(title),
      'taskType': serializer.toJson<String>(taskType),
      'intervalDays': serializer.toJson<int>(intervalDays),
      'lastDoneAt': serializer.toJson<DateTime?>(lastDoneAt),
      'nextDueAt': serializer.toJson<DateTime>(nextDueAt),
      'completionCount': serializer.toJson<int>(completionCount),
      'notes': serializer.toJson<String?>(notes),
      'isActive': serializer.toJson<bool>(isActive),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  MaintenanceTask copyWith({
    int? id,
    Value<int?> equipmentId = const Value.absent(),
    String? title,
    String? taskType,
    int? intervalDays,
    Value<DateTime?> lastDoneAt = const Value.absent(),
    DateTime? nextDueAt,
    int? completionCount,
    Value<String?> notes = const Value.absent(),
    bool? isActive,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => MaintenanceTask(
    id: id ?? this.id,
    equipmentId: equipmentId.present ? equipmentId.value : this.equipmentId,
    title: title ?? this.title,
    taskType: taskType ?? this.taskType,
    intervalDays: intervalDays ?? this.intervalDays,
    lastDoneAt: lastDoneAt.present ? lastDoneAt.value : this.lastDoneAt,
    nextDueAt: nextDueAt ?? this.nextDueAt,
    completionCount: completionCount ?? this.completionCount,
    notes: notes.present ? notes.value : this.notes,
    isActive: isActive ?? this.isActive,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  MaintenanceTask copyWithCompanion(MaintenanceTasksCompanion data) {
    return MaintenanceTask(
      id: data.id.present ? data.id.value : this.id,
      equipmentId: data.equipmentId.present
          ? data.equipmentId.value
          : this.equipmentId,
      title: data.title.present ? data.title.value : this.title,
      taskType: data.taskType.present ? data.taskType.value : this.taskType,
      intervalDays: data.intervalDays.present
          ? data.intervalDays.value
          : this.intervalDays,
      lastDoneAt: data.lastDoneAt.present
          ? data.lastDoneAt.value
          : this.lastDoneAt,
      nextDueAt: data.nextDueAt.present ? data.nextDueAt.value : this.nextDueAt,
      completionCount: data.completionCount.present
          ? data.completionCount.value
          : this.completionCount,
      notes: data.notes.present ? data.notes.value : this.notes,
      isActive: data.isActive.present ? data.isActive.value : this.isActive,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MaintenanceTask(')
          ..write('id: $id, ')
          ..write('equipmentId: $equipmentId, ')
          ..write('title: $title, ')
          ..write('taskType: $taskType, ')
          ..write('intervalDays: $intervalDays, ')
          ..write('lastDoneAt: $lastDoneAt, ')
          ..write('nextDueAt: $nextDueAt, ')
          ..write('completionCount: $completionCount, ')
          ..write('notes: $notes, ')
          ..write('isActive: $isActive, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    equipmentId,
    title,
    taskType,
    intervalDays,
    lastDoneAt,
    nextDueAt,
    completionCount,
    notes,
    isActive,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MaintenanceTask &&
          other.id == this.id &&
          other.equipmentId == this.equipmentId &&
          other.title == this.title &&
          other.taskType == this.taskType &&
          other.intervalDays == this.intervalDays &&
          other.lastDoneAt == this.lastDoneAt &&
          other.nextDueAt == this.nextDueAt &&
          other.completionCount == this.completionCount &&
          other.notes == this.notes &&
          other.isActive == this.isActive &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class MaintenanceTasksCompanion extends UpdateCompanion<MaintenanceTask> {
  final Value<int> id;
  final Value<int?> equipmentId;
  final Value<String> title;
  final Value<String> taskType;
  final Value<int> intervalDays;
  final Value<DateTime?> lastDoneAt;
  final Value<DateTime> nextDueAt;
  final Value<int> completionCount;
  final Value<String?> notes;
  final Value<bool> isActive;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  const MaintenanceTasksCompanion({
    this.id = const Value.absent(),
    this.equipmentId = const Value.absent(),
    this.title = const Value.absent(),
    this.taskType = const Value.absent(),
    this.intervalDays = const Value.absent(),
    this.lastDoneAt = const Value.absent(),
    this.nextDueAt = const Value.absent(),
    this.completionCount = const Value.absent(),
    this.notes = const Value.absent(),
    this.isActive = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  MaintenanceTasksCompanion.insert({
    this.id = const Value.absent(),
    this.equipmentId = const Value.absent(),
    required String title,
    this.taskType = const Value.absent(),
    this.intervalDays = const Value.absent(),
    this.lastDoneAt = const Value.absent(),
    required DateTime nextDueAt,
    this.completionCount = const Value.absent(),
    this.notes = const Value.absent(),
    this.isActive = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : title = Value(title),
       nextDueAt = Value(nextDueAt),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<MaintenanceTask> custom({
    Expression<int>? id,
    Expression<int>? equipmentId,
    Expression<String>? title,
    Expression<String>? taskType,
    Expression<int>? intervalDays,
    Expression<DateTime>? lastDoneAt,
    Expression<DateTime>? nextDueAt,
    Expression<int>? completionCount,
    Expression<String>? notes,
    Expression<bool>? isActive,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (equipmentId != null) 'equipment_id': equipmentId,
      if (title != null) 'title': title,
      if (taskType != null) 'task_type': taskType,
      if (intervalDays != null) 'interval_days': intervalDays,
      if (lastDoneAt != null) 'last_done_at': lastDoneAt,
      if (nextDueAt != null) 'next_due_at': nextDueAt,
      if (completionCount != null) 'completion_count': completionCount,
      if (notes != null) 'notes': notes,
      if (isActive != null) 'is_active': isActive,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  MaintenanceTasksCompanion copyWith({
    Value<int>? id,
    Value<int?>? equipmentId,
    Value<String>? title,
    Value<String>? taskType,
    Value<int>? intervalDays,
    Value<DateTime?>? lastDoneAt,
    Value<DateTime>? nextDueAt,
    Value<int>? completionCount,
    Value<String?>? notes,
    Value<bool>? isActive,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
  }) {
    return MaintenanceTasksCompanion(
      id: id ?? this.id,
      equipmentId: equipmentId ?? this.equipmentId,
      title: title ?? this.title,
      taskType: taskType ?? this.taskType,
      intervalDays: intervalDays ?? this.intervalDays,
      lastDoneAt: lastDoneAt ?? this.lastDoneAt,
      nextDueAt: nextDueAt ?? this.nextDueAt,
      completionCount: completionCount ?? this.completionCount,
      notes: notes ?? this.notes,
      isActive: isActive ?? this.isActive,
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
    if (equipmentId.present) {
      map['equipment_id'] = Variable<int>(equipmentId.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (taskType.present) {
      map['task_type'] = Variable<String>(taskType.value);
    }
    if (intervalDays.present) {
      map['interval_days'] = Variable<int>(intervalDays.value);
    }
    if (lastDoneAt.present) {
      map['last_done_at'] = Variable<DateTime>(lastDoneAt.value);
    }
    if (nextDueAt.present) {
      map['next_due_at'] = Variable<DateTime>(nextDueAt.value);
    }
    if (completionCount.present) {
      map['completion_count'] = Variable<int>(completionCount.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (isActive.present) {
      map['is_active'] = Variable<bool>(isActive.value);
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
    return (StringBuffer('MaintenanceTasksCompanion(')
          ..write('id: $id, ')
          ..write('equipmentId: $equipmentId, ')
          ..write('title: $title, ')
          ..write('taskType: $taskType, ')
          ..write('intervalDays: $intervalDays, ')
          ..write('lastDoneAt: $lastDoneAt, ')
          ..write('nextDueAt: $nextDueAt, ')
          ..write('completionCount: $completionCount, ')
          ..write('notes: $notes, ')
          ..write('isActive: $isActive, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $WishlistItemsTable extends WishlistItems
    with TableInfo<$WishlistItemsTable, WishlistItem> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $WishlistItemsTable(this.attachedDatabase, [this._alias]);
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
      maxTextLength: 120,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _kindMeta = const VerificationMeta('kind');
  @override
  late final GeneratedColumn<String> kind = GeneratedColumn<String>(
    'kind',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 120,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('beans'),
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
  static const VerificationMeta _locationMeta = const VerificationMeta(
    'location',
  );
  @override
  late final GeneratedColumn<String> location = GeneratedColumn<String>(
    'location',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _priorityMeta = const VerificationMeta(
    'priority',
  );
  @override
  late final GeneratedColumn<int> priority = GeneratedColumn<int>(
    'priority',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(3),
  );
  static const VerificationMeta _estimatedPriceMeta = const VerificationMeta(
    'estimatedPrice',
  );
  @override
  late final GeneratedColumn<double> estimatedPrice = GeneratedColumn<double>(
    'estimated_price',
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
  static const VerificationMeta _isDoneMeta = const VerificationMeta('isDone');
  @override
  late final GeneratedColumn<bool> isDone = GeneratedColumn<bool>(
    'is_done',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_done" IN (0, 1))',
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
    kind,
    roaster,
    location,
    priority,
    estimatedPrice,
    notes,
    isDone,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'wishlist_items';
  @override
  VerificationContext validateIntegrity(
    Insertable<WishlistItem> instance, {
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
    if (data.containsKey('kind')) {
      context.handle(
        _kindMeta,
        kind.isAcceptableOrUnknown(data['kind']!, _kindMeta),
      );
    }
    if (data.containsKey('roaster')) {
      context.handle(
        _roasterMeta,
        roaster.isAcceptableOrUnknown(data['roaster']!, _roasterMeta),
      );
    }
    if (data.containsKey('location')) {
      context.handle(
        _locationMeta,
        location.isAcceptableOrUnknown(data['location']!, _locationMeta),
      );
    }
    if (data.containsKey('priority')) {
      context.handle(
        _priorityMeta,
        priority.isAcceptableOrUnknown(data['priority']!, _priorityMeta),
      );
    }
    if (data.containsKey('estimated_price')) {
      context.handle(
        _estimatedPriceMeta,
        estimatedPrice.isAcceptableOrUnknown(
          data['estimated_price']!,
          _estimatedPriceMeta,
        ),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('is_done')) {
      context.handle(
        _isDoneMeta,
        isDone.isAcceptableOrUnknown(data['is_done']!, _isDoneMeta),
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
  WishlistItem map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return WishlistItem(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      kind: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}kind'],
      )!,
      roaster: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}roaster'],
      ),
      location: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}location'],
      ),
      priority: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}priority'],
      )!,
      estimatedPrice: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}estimated_price'],
      ),
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
      isDone: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_done'],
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
  $WishlistItemsTable createAlias(String alias) {
    return $WishlistItemsTable(attachedDatabase, alias);
  }
}

class WishlistItem extends DataClass implements Insertable<WishlistItem> {
  final int id;
  final String name;
  final String kind;
  final String? roaster;
  final String? location;
  final int priority;
  final double? estimatedPrice;
  final String? notes;
  final bool isDone;
  final DateTime createdAt;
  final DateTime updatedAt;
  const WishlistItem({
    required this.id,
    required this.name,
    required this.kind,
    this.roaster,
    this.location,
    required this.priority,
    this.estimatedPrice,
    this.notes,
    required this.isDone,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['kind'] = Variable<String>(kind);
    if (!nullToAbsent || roaster != null) {
      map['roaster'] = Variable<String>(roaster);
    }
    if (!nullToAbsent || location != null) {
      map['location'] = Variable<String>(location);
    }
    map['priority'] = Variable<int>(priority);
    if (!nullToAbsent || estimatedPrice != null) {
      map['estimated_price'] = Variable<double>(estimatedPrice);
    }
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['is_done'] = Variable<bool>(isDone);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  WishlistItemsCompanion toCompanion(bool nullToAbsent) {
    return WishlistItemsCompanion(
      id: Value(id),
      name: Value(name),
      kind: Value(kind),
      roaster: roaster == null && nullToAbsent
          ? const Value.absent()
          : Value(roaster),
      location: location == null && nullToAbsent
          ? const Value.absent()
          : Value(location),
      priority: Value(priority),
      estimatedPrice: estimatedPrice == null && nullToAbsent
          ? const Value.absent()
          : Value(estimatedPrice),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      isDone: Value(isDone),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory WishlistItem.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return WishlistItem(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      kind: serializer.fromJson<String>(json['kind']),
      roaster: serializer.fromJson<String?>(json['roaster']),
      location: serializer.fromJson<String?>(json['location']),
      priority: serializer.fromJson<int>(json['priority']),
      estimatedPrice: serializer.fromJson<double?>(json['estimatedPrice']),
      notes: serializer.fromJson<String?>(json['notes']),
      isDone: serializer.fromJson<bool>(json['isDone']),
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
      'kind': serializer.toJson<String>(kind),
      'roaster': serializer.toJson<String?>(roaster),
      'location': serializer.toJson<String?>(location),
      'priority': serializer.toJson<int>(priority),
      'estimatedPrice': serializer.toJson<double?>(estimatedPrice),
      'notes': serializer.toJson<String?>(notes),
      'isDone': serializer.toJson<bool>(isDone),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  WishlistItem copyWith({
    int? id,
    String? name,
    String? kind,
    Value<String?> roaster = const Value.absent(),
    Value<String?> location = const Value.absent(),
    int? priority,
    Value<double?> estimatedPrice = const Value.absent(),
    Value<String?> notes = const Value.absent(),
    bool? isDone,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => WishlistItem(
    id: id ?? this.id,
    name: name ?? this.name,
    kind: kind ?? this.kind,
    roaster: roaster.present ? roaster.value : this.roaster,
    location: location.present ? location.value : this.location,
    priority: priority ?? this.priority,
    estimatedPrice: estimatedPrice.present
        ? estimatedPrice.value
        : this.estimatedPrice,
    notes: notes.present ? notes.value : this.notes,
    isDone: isDone ?? this.isDone,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  WishlistItem copyWithCompanion(WishlistItemsCompanion data) {
    return WishlistItem(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      kind: data.kind.present ? data.kind.value : this.kind,
      roaster: data.roaster.present ? data.roaster.value : this.roaster,
      location: data.location.present ? data.location.value : this.location,
      priority: data.priority.present ? data.priority.value : this.priority,
      estimatedPrice: data.estimatedPrice.present
          ? data.estimatedPrice.value
          : this.estimatedPrice,
      notes: data.notes.present ? data.notes.value : this.notes,
      isDone: data.isDone.present ? data.isDone.value : this.isDone,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('WishlistItem(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('kind: $kind, ')
          ..write('roaster: $roaster, ')
          ..write('location: $location, ')
          ..write('priority: $priority, ')
          ..write('estimatedPrice: $estimatedPrice, ')
          ..write('notes: $notes, ')
          ..write('isDone: $isDone, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    kind,
    roaster,
    location,
    priority,
    estimatedPrice,
    notes,
    isDone,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is WishlistItem &&
          other.id == this.id &&
          other.name == this.name &&
          other.kind == this.kind &&
          other.roaster == this.roaster &&
          other.location == this.location &&
          other.priority == this.priority &&
          other.estimatedPrice == this.estimatedPrice &&
          other.notes == this.notes &&
          other.isDone == this.isDone &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class WishlistItemsCompanion extends UpdateCompanion<WishlistItem> {
  final Value<int> id;
  final Value<String> name;
  final Value<String> kind;
  final Value<String?> roaster;
  final Value<String?> location;
  final Value<int> priority;
  final Value<double?> estimatedPrice;
  final Value<String?> notes;
  final Value<bool> isDone;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  const WishlistItemsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.kind = const Value.absent(),
    this.roaster = const Value.absent(),
    this.location = const Value.absent(),
    this.priority = const Value.absent(),
    this.estimatedPrice = const Value.absent(),
    this.notes = const Value.absent(),
    this.isDone = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  WishlistItemsCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    this.kind = const Value.absent(),
    this.roaster = const Value.absent(),
    this.location = const Value.absent(),
    this.priority = const Value.absent(),
    this.estimatedPrice = const Value.absent(),
    this.notes = const Value.absent(),
    this.isDone = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : name = Value(name),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<WishlistItem> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? kind,
    Expression<String>? roaster,
    Expression<String>? location,
    Expression<int>? priority,
    Expression<double>? estimatedPrice,
    Expression<String>? notes,
    Expression<bool>? isDone,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (kind != null) 'kind': kind,
      if (roaster != null) 'roaster': roaster,
      if (location != null) 'location': location,
      if (priority != null) 'priority': priority,
      if (estimatedPrice != null) 'estimated_price': estimatedPrice,
      if (notes != null) 'notes': notes,
      if (isDone != null) 'is_done': isDone,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  WishlistItemsCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<String>? kind,
    Value<String?>? roaster,
    Value<String?>? location,
    Value<int>? priority,
    Value<double?>? estimatedPrice,
    Value<String?>? notes,
    Value<bool>? isDone,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
  }) {
    return WishlistItemsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      kind: kind ?? this.kind,
      roaster: roaster ?? this.roaster,
      location: location ?? this.location,
      priority: priority ?? this.priority,
      estimatedPrice: estimatedPrice ?? this.estimatedPrice,
      notes: notes ?? this.notes,
      isDone: isDone ?? this.isDone,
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
    if (kind.present) {
      map['kind'] = Variable<String>(kind.value);
    }
    if (roaster.present) {
      map['roaster'] = Variable<String>(roaster.value);
    }
    if (location.present) {
      map['location'] = Variable<String>(location.value);
    }
    if (priority.present) {
      map['priority'] = Variable<int>(priority.value);
    }
    if (estimatedPrice.present) {
      map['estimated_price'] = Variable<double>(estimatedPrice.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (isDone.present) {
      map['is_done'] = Variable<bool>(isDone.value);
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
    return (StringBuffer('WishlistItemsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('kind: $kind, ')
          ..write('roaster: $roaster, ')
          ..write('location: $location, ')
          ..write('priority: $priority, ')
          ..write('estimatedPrice: $estimatedPrice, ')
          ..write('notes: $notes, ')
          ..write('isDone: $isDone, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $RoasterEntriesTable extends RoasterEntries
    with TableInfo<$RoasterEntriesTable, RoasterEntry> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RoasterEntriesTable(this.attachedDatabase, [this._alias]);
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
      maxTextLength: 120,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _locationMeta = const VerificationMeta(
    'location',
  );
  @override
  late final GeneratedColumn<String> location = GeneratedColumn<String>(
    'location',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _websiteMeta = const VerificationMeta(
    'website',
  );
  @override
  late final GeneratedColumn<String> website = GeneratedColumn<String>(
    'website',
    aliasedName,
    true,
    type: DriftSqlType.string,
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
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _visitedMeta = const VerificationMeta(
    'visited',
  );
  @override
  late final GeneratedColumn<bool> visited = GeneratedColumn<bool>(
    'visited',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("visited" IN (0, 1))',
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
    location,
    website,
    rating,
    notes,
    visited,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'roaster_entries';
  @override
  VerificationContext validateIntegrity(
    Insertable<RoasterEntry> instance, {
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
    if (data.containsKey('location')) {
      context.handle(
        _locationMeta,
        location.isAcceptableOrUnknown(data['location']!, _locationMeta),
      );
    }
    if (data.containsKey('website')) {
      context.handle(
        _websiteMeta,
        website.isAcceptableOrUnknown(data['website']!, _websiteMeta),
      );
    }
    if (data.containsKey('rating')) {
      context.handle(
        _ratingMeta,
        rating.isAcceptableOrUnknown(data['rating']!, _ratingMeta),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('visited')) {
      context.handle(
        _visitedMeta,
        visited.isAcceptableOrUnknown(data['visited']!, _visitedMeta),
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
  RoasterEntry map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return RoasterEntry(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      location: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}location'],
      ),
      website: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}website'],
      ),
      rating: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}rating'],
      ),
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
      visited: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}visited'],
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
  $RoasterEntriesTable createAlias(String alias) {
    return $RoasterEntriesTable(attachedDatabase, alias);
  }
}

class RoasterEntry extends DataClass implements Insertable<RoasterEntry> {
  final int id;
  final String name;
  final String? location;
  final String? website;
  final double? rating;
  final String? notes;
  final bool visited;
  final DateTime createdAt;
  final DateTime updatedAt;
  const RoasterEntry({
    required this.id,
    required this.name,
    this.location,
    this.website,
    this.rating,
    this.notes,
    required this.visited,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || location != null) {
      map['location'] = Variable<String>(location);
    }
    if (!nullToAbsent || website != null) {
      map['website'] = Variable<String>(website);
    }
    if (!nullToAbsent || rating != null) {
      map['rating'] = Variable<double>(rating);
    }
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['visited'] = Variable<bool>(visited);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  RoasterEntriesCompanion toCompanion(bool nullToAbsent) {
    return RoasterEntriesCompanion(
      id: Value(id),
      name: Value(name),
      location: location == null && nullToAbsent
          ? const Value.absent()
          : Value(location),
      website: website == null && nullToAbsent
          ? const Value.absent()
          : Value(website),
      rating: rating == null && nullToAbsent
          ? const Value.absent()
          : Value(rating),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      visited: Value(visited),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory RoasterEntry.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return RoasterEntry(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      location: serializer.fromJson<String?>(json['location']),
      website: serializer.fromJson<String?>(json['website']),
      rating: serializer.fromJson<double?>(json['rating']),
      notes: serializer.fromJson<String?>(json['notes']),
      visited: serializer.fromJson<bool>(json['visited']),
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
      'location': serializer.toJson<String?>(location),
      'website': serializer.toJson<String?>(website),
      'rating': serializer.toJson<double?>(rating),
      'notes': serializer.toJson<String?>(notes),
      'visited': serializer.toJson<bool>(visited),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  RoasterEntry copyWith({
    int? id,
    String? name,
    Value<String?> location = const Value.absent(),
    Value<String?> website = const Value.absent(),
    Value<double?> rating = const Value.absent(),
    Value<String?> notes = const Value.absent(),
    bool? visited,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => RoasterEntry(
    id: id ?? this.id,
    name: name ?? this.name,
    location: location.present ? location.value : this.location,
    website: website.present ? website.value : this.website,
    rating: rating.present ? rating.value : this.rating,
    notes: notes.present ? notes.value : this.notes,
    visited: visited ?? this.visited,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  RoasterEntry copyWithCompanion(RoasterEntriesCompanion data) {
    return RoasterEntry(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      location: data.location.present ? data.location.value : this.location,
      website: data.website.present ? data.website.value : this.website,
      rating: data.rating.present ? data.rating.value : this.rating,
      notes: data.notes.present ? data.notes.value : this.notes,
      visited: data.visited.present ? data.visited.value : this.visited,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('RoasterEntry(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('location: $location, ')
          ..write('website: $website, ')
          ..write('rating: $rating, ')
          ..write('notes: $notes, ')
          ..write('visited: $visited, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    location,
    website,
    rating,
    notes,
    visited,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RoasterEntry &&
          other.id == this.id &&
          other.name == this.name &&
          other.location == this.location &&
          other.website == this.website &&
          other.rating == this.rating &&
          other.notes == this.notes &&
          other.visited == this.visited &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class RoasterEntriesCompanion extends UpdateCompanion<RoasterEntry> {
  final Value<int> id;
  final Value<String> name;
  final Value<String?> location;
  final Value<String?> website;
  final Value<double?> rating;
  final Value<String?> notes;
  final Value<bool> visited;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  const RoasterEntriesCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.location = const Value.absent(),
    this.website = const Value.absent(),
    this.rating = const Value.absent(),
    this.notes = const Value.absent(),
    this.visited = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  RoasterEntriesCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    this.location = const Value.absent(),
    this.website = const Value.absent(),
    this.rating = const Value.absent(),
    this.notes = const Value.absent(),
    this.visited = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : name = Value(name),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<RoasterEntry> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? location,
    Expression<String>? website,
    Expression<double>? rating,
    Expression<String>? notes,
    Expression<bool>? visited,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (location != null) 'location': location,
      if (website != null) 'website': website,
      if (rating != null) 'rating': rating,
      if (notes != null) 'notes': notes,
      if (visited != null) 'visited': visited,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  RoasterEntriesCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<String?>? location,
    Value<String?>? website,
    Value<double?>? rating,
    Value<String?>? notes,
    Value<bool>? visited,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
  }) {
    return RoasterEntriesCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      location: location ?? this.location,
      website: website ?? this.website,
      rating: rating ?? this.rating,
      notes: notes ?? this.notes,
      visited: visited ?? this.visited,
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
    if (location.present) {
      map['location'] = Variable<String>(location.value);
    }
    if (website.present) {
      map['website'] = Variable<String>(website.value);
    }
    if (rating.present) {
      map['rating'] = Variable<double>(rating.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (visited.present) {
      map['visited'] = Variable<bool>(visited.value);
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
    return (StringBuffer('RoasterEntriesCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('location: $location, ')
          ..write('website: $website, ')
          ..write('rating: $rating, ')
          ..write('notes: $notes, ')
          ..write('visited: $visited, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $RecipeVersionsTable extends RecipeVersions
    with TableInfo<$RecipeVersionsTable, RecipeVersion> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RecipeVersionsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _recipeIdMeta = const VerificationMeta(
    'recipeId',
  );
  @override
  late final GeneratedColumn<int> recipeId = GeneratedColumn<int>(
    'recipe_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES brew_recipes (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _versionNumberMeta = const VerificationMeta(
    'versionNumber',
  );
  @override
  late final GeneratedColumn<int> versionNumber = GeneratedColumn<int>(
    'version_number',
    aliasedName,
    false,
    type: DriftSqlType.int,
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
  static const VerificationMeta _changeSummaryMeta = const VerificationMeta(
    'changeSummary',
  );
  @override
  late final GeneratedColumn<String> changeSummary = GeneratedColumn<String>(
    'change_summary',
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
  @override
  List<GeneratedColumn> get $columns => [
    id,
    recipeId,
    versionNumber,
    doseGrams,
    yieldGrams,
    waterTempC,
    grindSetting,
    brewTimeSeconds,
    changeSummary,
    notes,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'recipe_versions';
  @override
  VerificationContext validateIntegrity(
    Insertable<RecipeVersion> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('recipe_id')) {
      context.handle(
        _recipeIdMeta,
        recipeId.isAcceptableOrUnknown(data['recipe_id']!, _recipeIdMeta),
      );
    } else if (isInserting) {
      context.missing(_recipeIdMeta);
    }
    if (data.containsKey('version_number')) {
      context.handle(
        _versionNumberMeta,
        versionNumber.isAcceptableOrUnknown(
          data['version_number']!,
          _versionNumberMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_versionNumberMeta);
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
    if (data.containsKey('change_summary')) {
      context.handle(
        _changeSummaryMeta,
        changeSummary.isAcceptableOrUnknown(
          data['change_summary']!,
          _changeSummaryMeta,
        ),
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
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  RecipeVersion map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return RecipeVersion(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      recipeId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}recipe_id'],
      )!,
      versionNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}version_number'],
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
      changeSummary: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}change_summary'],
      ),
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $RecipeVersionsTable createAlias(String alias) {
    return $RecipeVersionsTable(attachedDatabase, alias);
  }
}

class RecipeVersion extends DataClass implements Insertable<RecipeVersion> {
  final int id;
  final int recipeId;
  final int versionNumber;
  final double doseGrams;
  final double yieldGrams;
  final double? waterTempC;
  final String? grindSetting;
  final int? brewTimeSeconds;
  final String? changeSummary;
  final String? notes;
  final DateTime createdAt;
  const RecipeVersion({
    required this.id,
    required this.recipeId,
    required this.versionNumber,
    required this.doseGrams,
    required this.yieldGrams,
    this.waterTempC,
    this.grindSetting,
    this.brewTimeSeconds,
    this.changeSummary,
    this.notes,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['recipe_id'] = Variable<int>(recipeId);
    map['version_number'] = Variable<int>(versionNumber);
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
    if (!nullToAbsent || changeSummary != null) {
      map['change_summary'] = Variable<String>(changeSummary);
    }
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  RecipeVersionsCompanion toCompanion(bool nullToAbsent) {
    return RecipeVersionsCompanion(
      id: Value(id),
      recipeId: Value(recipeId),
      versionNumber: Value(versionNumber),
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
      changeSummary: changeSummary == null && nullToAbsent
          ? const Value.absent()
          : Value(changeSummary),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      createdAt: Value(createdAt),
    );
  }

  factory RecipeVersion.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return RecipeVersion(
      id: serializer.fromJson<int>(json['id']),
      recipeId: serializer.fromJson<int>(json['recipeId']),
      versionNumber: serializer.fromJson<int>(json['versionNumber']),
      doseGrams: serializer.fromJson<double>(json['doseGrams']),
      yieldGrams: serializer.fromJson<double>(json['yieldGrams']),
      waterTempC: serializer.fromJson<double?>(json['waterTempC']),
      grindSetting: serializer.fromJson<String?>(json['grindSetting']),
      brewTimeSeconds: serializer.fromJson<int?>(json['brewTimeSeconds']),
      changeSummary: serializer.fromJson<String?>(json['changeSummary']),
      notes: serializer.fromJson<String?>(json['notes']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'recipeId': serializer.toJson<int>(recipeId),
      'versionNumber': serializer.toJson<int>(versionNumber),
      'doseGrams': serializer.toJson<double>(doseGrams),
      'yieldGrams': serializer.toJson<double>(yieldGrams),
      'waterTempC': serializer.toJson<double?>(waterTempC),
      'grindSetting': serializer.toJson<String?>(grindSetting),
      'brewTimeSeconds': serializer.toJson<int?>(brewTimeSeconds),
      'changeSummary': serializer.toJson<String?>(changeSummary),
      'notes': serializer.toJson<String?>(notes),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  RecipeVersion copyWith({
    int? id,
    int? recipeId,
    int? versionNumber,
    double? doseGrams,
    double? yieldGrams,
    Value<double?> waterTempC = const Value.absent(),
    Value<String?> grindSetting = const Value.absent(),
    Value<int?> brewTimeSeconds = const Value.absent(),
    Value<String?> changeSummary = const Value.absent(),
    Value<String?> notes = const Value.absent(),
    DateTime? createdAt,
  }) => RecipeVersion(
    id: id ?? this.id,
    recipeId: recipeId ?? this.recipeId,
    versionNumber: versionNumber ?? this.versionNumber,
    doseGrams: doseGrams ?? this.doseGrams,
    yieldGrams: yieldGrams ?? this.yieldGrams,
    waterTempC: waterTempC.present ? waterTempC.value : this.waterTempC,
    grindSetting: grindSetting.present ? grindSetting.value : this.grindSetting,
    brewTimeSeconds: brewTimeSeconds.present
        ? brewTimeSeconds.value
        : this.brewTimeSeconds,
    changeSummary: changeSummary.present
        ? changeSummary.value
        : this.changeSummary,
    notes: notes.present ? notes.value : this.notes,
    createdAt: createdAt ?? this.createdAt,
  );
  RecipeVersion copyWithCompanion(RecipeVersionsCompanion data) {
    return RecipeVersion(
      id: data.id.present ? data.id.value : this.id,
      recipeId: data.recipeId.present ? data.recipeId.value : this.recipeId,
      versionNumber: data.versionNumber.present
          ? data.versionNumber.value
          : this.versionNumber,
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
      changeSummary: data.changeSummary.present
          ? data.changeSummary.value
          : this.changeSummary,
      notes: data.notes.present ? data.notes.value : this.notes,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('RecipeVersion(')
          ..write('id: $id, ')
          ..write('recipeId: $recipeId, ')
          ..write('versionNumber: $versionNumber, ')
          ..write('doseGrams: $doseGrams, ')
          ..write('yieldGrams: $yieldGrams, ')
          ..write('waterTempC: $waterTempC, ')
          ..write('grindSetting: $grindSetting, ')
          ..write('brewTimeSeconds: $brewTimeSeconds, ')
          ..write('changeSummary: $changeSummary, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    recipeId,
    versionNumber,
    doseGrams,
    yieldGrams,
    waterTempC,
    grindSetting,
    brewTimeSeconds,
    changeSummary,
    notes,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RecipeVersion &&
          other.id == this.id &&
          other.recipeId == this.recipeId &&
          other.versionNumber == this.versionNumber &&
          other.doseGrams == this.doseGrams &&
          other.yieldGrams == this.yieldGrams &&
          other.waterTempC == this.waterTempC &&
          other.grindSetting == this.grindSetting &&
          other.brewTimeSeconds == this.brewTimeSeconds &&
          other.changeSummary == this.changeSummary &&
          other.notes == this.notes &&
          other.createdAt == this.createdAt);
}

class RecipeVersionsCompanion extends UpdateCompanion<RecipeVersion> {
  final Value<int> id;
  final Value<int> recipeId;
  final Value<int> versionNumber;
  final Value<double> doseGrams;
  final Value<double> yieldGrams;
  final Value<double?> waterTempC;
  final Value<String?> grindSetting;
  final Value<int?> brewTimeSeconds;
  final Value<String?> changeSummary;
  final Value<String?> notes;
  final Value<DateTime> createdAt;
  const RecipeVersionsCompanion({
    this.id = const Value.absent(),
    this.recipeId = const Value.absent(),
    this.versionNumber = const Value.absent(),
    this.doseGrams = const Value.absent(),
    this.yieldGrams = const Value.absent(),
    this.waterTempC = const Value.absent(),
    this.grindSetting = const Value.absent(),
    this.brewTimeSeconds = const Value.absent(),
    this.changeSummary = const Value.absent(),
    this.notes = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  RecipeVersionsCompanion.insert({
    this.id = const Value.absent(),
    required int recipeId,
    required int versionNumber,
    required double doseGrams,
    required double yieldGrams,
    this.waterTempC = const Value.absent(),
    this.grindSetting = const Value.absent(),
    this.brewTimeSeconds = const Value.absent(),
    this.changeSummary = const Value.absent(),
    this.notes = const Value.absent(),
    required DateTime createdAt,
  }) : recipeId = Value(recipeId),
       versionNumber = Value(versionNumber),
       doseGrams = Value(doseGrams),
       yieldGrams = Value(yieldGrams),
       createdAt = Value(createdAt);
  static Insertable<RecipeVersion> custom({
    Expression<int>? id,
    Expression<int>? recipeId,
    Expression<int>? versionNumber,
    Expression<double>? doseGrams,
    Expression<double>? yieldGrams,
    Expression<double>? waterTempC,
    Expression<String>? grindSetting,
    Expression<int>? brewTimeSeconds,
    Expression<String>? changeSummary,
    Expression<String>? notes,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (recipeId != null) 'recipe_id': recipeId,
      if (versionNumber != null) 'version_number': versionNumber,
      if (doseGrams != null) 'dose_grams': doseGrams,
      if (yieldGrams != null) 'yield_grams': yieldGrams,
      if (waterTempC != null) 'water_temp_c': waterTempC,
      if (grindSetting != null) 'grind_setting': grindSetting,
      if (brewTimeSeconds != null) 'brew_time_seconds': brewTimeSeconds,
      if (changeSummary != null) 'change_summary': changeSummary,
      if (notes != null) 'notes': notes,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  RecipeVersionsCompanion copyWith({
    Value<int>? id,
    Value<int>? recipeId,
    Value<int>? versionNumber,
    Value<double>? doseGrams,
    Value<double>? yieldGrams,
    Value<double?>? waterTempC,
    Value<String?>? grindSetting,
    Value<int?>? brewTimeSeconds,
    Value<String?>? changeSummary,
    Value<String?>? notes,
    Value<DateTime>? createdAt,
  }) {
    return RecipeVersionsCompanion(
      id: id ?? this.id,
      recipeId: recipeId ?? this.recipeId,
      versionNumber: versionNumber ?? this.versionNumber,
      doseGrams: doseGrams ?? this.doseGrams,
      yieldGrams: yieldGrams ?? this.yieldGrams,
      waterTempC: waterTempC ?? this.waterTempC,
      grindSetting: grindSetting ?? this.grindSetting,
      brewTimeSeconds: brewTimeSeconds ?? this.brewTimeSeconds,
      changeSummary: changeSummary ?? this.changeSummary,
      notes: notes ?? this.notes,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (recipeId.present) {
      map['recipe_id'] = Variable<int>(recipeId.value);
    }
    if (versionNumber.present) {
      map['version_number'] = Variable<int>(versionNumber.value);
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
    if (changeSummary.present) {
      map['change_summary'] = Variable<String>(changeSummary.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RecipeVersionsCompanion(')
          ..write('id: $id, ')
          ..write('recipeId: $recipeId, ')
          ..write('versionNumber: $versionNumber, ')
          ..write('doseGrams: $doseGrams, ')
          ..write('yieldGrams: $yieldGrams, ')
          ..write('waterTempC: $waterTempC, ')
          ..write('grindSetting: $grindSetting, ')
          ..write('brewTimeSeconds: $brewTimeSeconds, ')
          ..write('changeSummary: $changeSummary, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $ExperimentNotesTable extends ExperimentNotes
    with TableInfo<$ExperimentNotesTable, ExperimentNote> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ExperimentNotesTable(this.attachedDatabase, [this._alias]);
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
      maxTextLength: 120,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _recipeIdMeta = const VerificationMeta(
    'recipeId',
  );
  @override
  late final GeneratedColumn<int> recipeId = GeneratedColumn<int>(
    'recipe_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES brew_recipes (id) ON DELETE SET NULL',
    ),
  );
  static const VerificationMeta _variableMeta = const VerificationMeta(
    'variable',
  );
  @override
  late final GeneratedColumn<String> variable = GeneratedColumn<String>(
    'variable',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 120,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _hypothesisMeta = const VerificationMeta(
    'hypothesis',
  );
  @override
  late final GeneratedColumn<String> hypothesis = GeneratedColumn<String>(
    'hypothesis',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _variantAMeta = const VerificationMeta(
    'variantA',
  );
  @override
  late final GeneratedColumn<String> variantA = GeneratedColumn<String>(
    'variant_a',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 120,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _variantBMeta = const VerificationMeta(
    'variantB',
  );
  @override
  late final GeneratedColumn<String> variantB = GeneratedColumn<String>(
    'variant_b',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 120,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _resultNotesMeta = const VerificationMeta(
    'resultNotes',
  );
  @override
  late final GeneratedColumn<String> resultNotes = GeneratedColumn<String>(
    'result_notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _winnerMeta = const VerificationMeta('winner');
  @override
  late final GeneratedColumn<String> winner = GeneratedColumn<String>(
    'winner',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _ratingAMeta = const VerificationMeta(
    'ratingA',
  );
  @override
  late final GeneratedColumn<double> ratingA = GeneratedColumn<double>(
    'rating_a',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _ratingBMeta = const VerificationMeta(
    'ratingB',
  );
  @override
  late final GeneratedColumn<double> ratingB = GeneratedColumn<double>(
    'rating_b',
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
    recipeId,
    variable,
    hypothesis,
    variantA,
    variantB,
    resultNotes,
    winner,
    ratingA,
    ratingB,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'experiment_notes';
  @override
  VerificationContext validateIntegrity(
    Insertable<ExperimentNote> instance, {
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
    if (data.containsKey('recipe_id')) {
      context.handle(
        _recipeIdMeta,
        recipeId.isAcceptableOrUnknown(data['recipe_id']!, _recipeIdMeta),
      );
    }
    if (data.containsKey('variable')) {
      context.handle(
        _variableMeta,
        variable.isAcceptableOrUnknown(data['variable']!, _variableMeta),
      );
    } else if (isInserting) {
      context.missing(_variableMeta);
    }
    if (data.containsKey('hypothesis')) {
      context.handle(
        _hypothesisMeta,
        hypothesis.isAcceptableOrUnknown(data['hypothesis']!, _hypothesisMeta),
      );
    }
    if (data.containsKey('variant_a')) {
      context.handle(
        _variantAMeta,
        variantA.isAcceptableOrUnknown(data['variant_a']!, _variantAMeta),
      );
    } else if (isInserting) {
      context.missing(_variantAMeta);
    }
    if (data.containsKey('variant_b')) {
      context.handle(
        _variantBMeta,
        variantB.isAcceptableOrUnknown(data['variant_b']!, _variantBMeta),
      );
    } else if (isInserting) {
      context.missing(_variantBMeta);
    }
    if (data.containsKey('result_notes')) {
      context.handle(
        _resultNotesMeta,
        resultNotes.isAcceptableOrUnknown(
          data['result_notes']!,
          _resultNotesMeta,
        ),
      );
    }
    if (data.containsKey('winner')) {
      context.handle(
        _winnerMeta,
        winner.isAcceptableOrUnknown(data['winner']!, _winnerMeta),
      );
    }
    if (data.containsKey('rating_a')) {
      context.handle(
        _ratingAMeta,
        ratingA.isAcceptableOrUnknown(data['rating_a']!, _ratingAMeta),
      );
    }
    if (data.containsKey('rating_b')) {
      context.handle(
        _ratingBMeta,
        ratingB.isAcceptableOrUnknown(data['rating_b']!, _ratingBMeta),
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
  ExperimentNote map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ExperimentNote(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      recipeId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}recipe_id'],
      ),
      variable: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}variable'],
      )!,
      hypothesis: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}hypothesis'],
      ),
      variantA: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}variant_a'],
      )!,
      variantB: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}variant_b'],
      )!,
      resultNotes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}result_notes'],
      ),
      winner: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}winner'],
      ),
      ratingA: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}rating_a'],
      ),
      ratingB: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}rating_b'],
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
  $ExperimentNotesTable createAlias(String alias) {
    return $ExperimentNotesTable(attachedDatabase, alias);
  }
}

class ExperimentNote extends DataClass implements Insertable<ExperimentNote> {
  final int id;
  final String name;
  final int? recipeId;
  final String variable;
  final String? hypothesis;
  final String variantA;
  final String variantB;
  final String? resultNotes;
  final String? winner;
  final double? ratingA;
  final double? ratingB;
  final DateTime createdAt;
  final DateTime updatedAt;
  const ExperimentNote({
    required this.id,
    required this.name,
    this.recipeId,
    required this.variable,
    this.hypothesis,
    required this.variantA,
    required this.variantB,
    this.resultNotes,
    this.winner,
    this.ratingA,
    this.ratingB,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || recipeId != null) {
      map['recipe_id'] = Variable<int>(recipeId);
    }
    map['variable'] = Variable<String>(variable);
    if (!nullToAbsent || hypothesis != null) {
      map['hypothesis'] = Variable<String>(hypothesis);
    }
    map['variant_a'] = Variable<String>(variantA);
    map['variant_b'] = Variable<String>(variantB);
    if (!nullToAbsent || resultNotes != null) {
      map['result_notes'] = Variable<String>(resultNotes);
    }
    if (!nullToAbsent || winner != null) {
      map['winner'] = Variable<String>(winner);
    }
    if (!nullToAbsent || ratingA != null) {
      map['rating_a'] = Variable<double>(ratingA);
    }
    if (!nullToAbsent || ratingB != null) {
      map['rating_b'] = Variable<double>(ratingB);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  ExperimentNotesCompanion toCompanion(bool nullToAbsent) {
    return ExperimentNotesCompanion(
      id: Value(id),
      name: Value(name),
      recipeId: recipeId == null && nullToAbsent
          ? const Value.absent()
          : Value(recipeId),
      variable: Value(variable),
      hypothesis: hypothesis == null && nullToAbsent
          ? const Value.absent()
          : Value(hypothesis),
      variantA: Value(variantA),
      variantB: Value(variantB),
      resultNotes: resultNotes == null && nullToAbsent
          ? const Value.absent()
          : Value(resultNotes),
      winner: winner == null && nullToAbsent
          ? const Value.absent()
          : Value(winner),
      ratingA: ratingA == null && nullToAbsent
          ? const Value.absent()
          : Value(ratingA),
      ratingB: ratingB == null && nullToAbsent
          ? const Value.absent()
          : Value(ratingB),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory ExperimentNote.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ExperimentNote(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      recipeId: serializer.fromJson<int?>(json['recipeId']),
      variable: serializer.fromJson<String>(json['variable']),
      hypothesis: serializer.fromJson<String?>(json['hypothesis']),
      variantA: serializer.fromJson<String>(json['variantA']),
      variantB: serializer.fromJson<String>(json['variantB']),
      resultNotes: serializer.fromJson<String?>(json['resultNotes']),
      winner: serializer.fromJson<String?>(json['winner']),
      ratingA: serializer.fromJson<double?>(json['ratingA']),
      ratingB: serializer.fromJson<double?>(json['ratingB']),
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
      'recipeId': serializer.toJson<int?>(recipeId),
      'variable': serializer.toJson<String>(variable),
      'hypothesis': serializer.toJson<String?>(hypothesis),
      'variantA': serializer.toJson<String>(variantA),
      'variantB': serializer.toJson<String>(variantB),
      'resultNotes': serializer.toJson<String?>(resultNotes),
      'winner': serializer.toJson<String?>(winner),
      'ratingA': serializer.toJson<double?>(ratingA),
      'ratingB': serializer.toJson<double?>(ratingB),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  ExperimentNote copyWith({
    int? id,
    String? name,
    Value<int?> recipeId = const Value.absent(),
    String? variable,
    Value<String?> hypothesis = const Value.absent(),
    String? variantA,
    String? variantB,
    Value<String?> resultNotes = const Value.absent(),
    Value<String?> winner = const Value.absent(),
    Value<double?> ratingA = const Value.absent(),
    Value<double?> ratingB = const Value.absent(),
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => ExperimentNote(
    id: id ?? this.id,
    name: name ?? this.name,
    recipeId: recipeId.present ? recipeId.value : this.recipeId,
    variable: variable ?? this.variable,
    hypothesis: hypothesis.present ? hypothesis.value : this.hypothesis,
    variantA: variantA ?? this.variantA,
    variantB: variantB ?? this.variantB,
    resultNotes: resultNotes.present ? resultNotes.value : this.resultNotes,
    winner: winner.present ? winner.value : this.winner,
    ratingA: ratingA.present ? ratingA.value : this.ratingA,
    ratingB: ratingB.present ? ratingB.value : this.ratingB,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  ExperimentNote copyWithCompanion(ExperimentNotesCompanion data) {
    return ExperimentNote(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      recipeId: data.recipeId.present ? data.recipeId.value : this.recipeId,
      variable: data.variable.present ? data.variable.value : this.variable,
      hypothesis: data.hypothesis.present
          ? data.hypothesis.value
          : this.hypothesis,
      variantA: data.variantA.present ? data.variantA.value : this.variantA,
      variantB: data.variantB.present ? data.variantB.value : this.variantB,
      resultNotes: data.resultNotes.present
          ? data.resultNotes.value
          : this.resultNotes,
      winner: data.winner.present ? data.winner.value : this.winner,
      ratingA: data.ratingA.present ? data.ratingA.value : this.ratingA,
      ratingB: data.ratingB.present ? data.ratingB.value : this.ratingB,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ExperimentNote(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('recipeId: $recipeId, ')
          ..write('variable: $variable, ')
          ..write('hypothesis: $hypothesis, ')
          ..write('variantA: $variantA, ')
          ..write('variantB: $variantB, ')
          ..write('resultNotes: $resultNotes, ')
          ..write('winner: $winner, ')
          ..write('ratingA: $ratingA, ')
          ..write('ratingB: $ratingB, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    recipeId,
    variable,
    hypothesis,
    variantA,
    variantB,
    resultNotes,
    winner,
    ratingA,
    ratingB,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ExperimentNote &&
          other.id == this.id &&
          other.name == this.name &&
          other.recipeId == this.recipeId &&
          other.variable == this.variable &&
          other.hypothesis == this.hypothesis &&
          other.variantA == this.variantA &&
          other.variantB == this.variantB &&
          other.resultNotes == this.resultNotes &&
          other.winner == this.winner &&
          other.ratingA == this.ratingA &&
          other.ratingB == this.ratingB &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class ExperimentNotesCompanion extends UpdateCompanion<ExperimentNote> {
  final Value<int> id;
  final Value<String> name;
  final Value<int?> recipeId;
  final Value<String> variable;
  final Value<String?> hypothesis;
  final Value<String> variantA;
  final Value<String> variantB;
  final Value<String?> resultNotes;
  final Value<String?> winner;
  final Value<double?> ratingA;
  final Value<double?> ratingB;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  const ExperimentNotesCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.recipeId = const Value.absent(),
    this.variable = const Value.absent(),
    this.hypothesis = const Value.absent(),
    this.variantA = const Value.absent(),
    this.variantB = const Value.absent(),
    this.resultNotes = const Value.absent(),
    this.winner = const Value.absent(),
    this.ratingA = const Value.absent(),
    this.ratingB = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  ExperimentNotesCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    this.recipeId = const Value.absent(),
    required String variable,
    this.hypothesis = const Value.absent(),
    required String variantA,
    required String variantB,
    this.resultNotes = const Value.absent(),
    this.winner = const Value.absent(),
    this.ratingA = const Value.absent(),
    this.ratingB = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : name = Value(name),
       variable = Value(variable),
       variantA = Value(variantA),
       variantB = Value(variantB),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<ExperimentNote> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<int>? recipeId,
    Expression<String>? variable,
    Expression<String>? hypothesis,
    Expression<String>? variantA,
    Expression<String>? variantB,
    Expression<String>? resultNotes,
    Expression<String>? winner,
    Expression<double>? ratingA,
    Expression<double>? ratingB,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (recipeId != null) 'recipe_id': recipeId,
      if (variable != null) 'variable': variable,
      if (hypothesis != null) 'hypothesis': hypothesis,
      if (variantA != null) 'variant_a': variantA,
      if (variantB != null) 'variant_b': variantB,
      if (resultNotes != null) 'result_notes': resultNotes,
      if (winner != null) 'winner': winner,
      if (ratingA != null) 'rating_a': ratingA,
      if (ratingB != null) 'rating_b': ratingB,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  ExperimentNotesCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<int?>? recipeId,
    Value<String>? variable,
    Value<String?>? hypothesis,
    Value<String>? variantA,
    Value<String>? variantB,
    Value<String?>? resultNotes,
    Value<String?>? winner,
    Value<double?>? ratingA,
    Value<double?>? ratingB,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
  }) {
    return ExperimentNotesCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      recipeId: recipeId ?? this.recipeId,
      variable: variable ?? this.variable,
      hypothesis: hypothesis ?? this.hypothesis,
      variantA: variantA ?? this.variantA,
      variantB: variantB ?? this.variantB,
      resultNotes: resultNotes ?? this.resultNotes,
      winner: winner ?? this.winner,
      ratingA: ratingA ?? this.ratingA,
      ratingB: ratingB ?? this.ratingB,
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
    if (recipeId.present) {
      map['recipe_id'] = Variable<int>(recipeId.value);
    }
    if (variable.present) {
      map['variable'] = Variable<String>(variable.value);
    }
    if (hypothesis.present) {
      map['hypothesis'] = Variable<String>(hypothesis.value);
    }
    if (variantA.present) {
      map['variant_a'] = Variable<String>(variantA.value);
    }
    if (variantB.present) {
      map['variant_b'] = Variable<String>(variantB.value);
    }
    if (resultNotes.present) {
      map['result_notes'] = Variable<String>(resultNotes.value);
    }
    if (winner.present) {
      map['winner'] = Variable<String>(winner.value);
    }
    if (ratingA.present) {
      map['rating_a'] = Variable<double>(ratingA.value);
    }
    if (ratingB.present) {
      map['rating_b'] = Variable<double>(ratingB.value);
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
    return (StringBuffer('ExperimentNotesCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('recipeId: $recipeId, ')
          ..write('variable: $variable, ')
          ..write('hypothesis: $hypothesis, ')
          ..write('variantA: $variantA, ')
          ..write('variantB: $variantB, ')
          ..write('resultNotes: $resultNotes, ')
          ..write('winner: $winner, ')
          ..write('ratingA: $ratingA, ')
          ..write('ratingB: $ratingB, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $SavedFiltersTable extends SavedFilters
    with TableInfo<$SavedFiltersTable, SavedFilter> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SavedFiltersTable(this.attachedDatabase, [this._alias]);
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
      maxTextLength: 120,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _scopeMeta = const VerificationMeta('scope');
  @override
  late final GeneratedColumn<String> scope = GeneratedColumn<String>(
    'scope',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 120,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('brews'),
  );
  static const VerificationMeta _queryTextMeta = const VerificationMeta(
    'queryText',
  );
  @override
  late final GeneratedColumn<String> queryText = GeneratedColumn<String>(
    'query_text',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _minRatingMeta = const VerificationMeta(
    'minRating',
  );
  @override
  late final GeneratedColumn<double> minRating = GeneratedColumn<double>(
    'min_rating',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _favouritesOnlyMeta = const VerificationMeta(
    'favouritesOnly',
  );
  @override
  late final GeneratedColumn<bool> favouritesOnly = GeneratedColumn<bool>(
    'favourites_only',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("favourites_only" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _roastLevelMeta = const VerificationMeta(
    'roastLevel',
  );
  @override
  late final GeneratedColumn<String> roastLevel = GeneratedColumn<String>(
    'roast_level',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _freshnessMeta = const VerificationMeta(
    'freshness',
  );
  @override
  late final GeneratedColumn<String> freshness = GeneratedColumn<String>(
    'freshness',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sortOrderMeta = const VerificationMeta(
    'sortOrder',
  );
  @override
  late final GeneratedColumn<String> sortOrder = GeneratedColumn<String>(
    'sort_order',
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
    scope,
    queryText,
    minRating,
    favouritesOnly,
    roastLevel,
    freshness,
    sortOrder,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'saved_filters';
  @override
  VerificationContext validateIntegrity(
    Insertable<SavedFilter> instance, {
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
    if (data.containsKey('scope')) {
      context.handle(
        _scopeMeta,
        scope.isAcceptableOrUnknown(data['scope']!, _scopeMeta),
      );
    }
    if (data.containsKey('query_text')) {
      context.handle(
        _queryTextMeta,
        queryText.isAcceptableOrUnknown(data['query_text']!, _queryTextMeta),
      );
    }
    if (data.containsKey('min_rating')) {
      context.handle(
        _minRatingMeta,
        minRating.isAcceptableOrUnknown(data['min_rating']!, _minRatingMeta),
      );
    }
    if (data.containsKey('favourites_only')) {
      context.handle(
        _favouritesOnlyMeta,
        favouritesOnly.isAcceptableOrUnknown(
          data['favourites_only']!,
          _favouritesOnlyMeta,
        ),
      );
    }
    if (data.containsKey('roast_level')) {
      context.handle(
        _roastLevelMeta,
        roastLevel.isAcceptableOrUnknown(data['roast_level']!, _roastLevelMeta),
      );
    }
    if (data.containsKey('freshness')) {
      context.handle(
        _freshnessMeta,
        freshness.isAcceptableOrUnknown(data['freshness']!, _freshnessMeta),
      );
    }
    if (data.containsKey('sort_order')) {
      context.handle(
        _sortOrderMeta,
        sortOrder.isAcceptableOrUnknown(data['sort_order']!, _sortOrderMeta),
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
  SavedFilter map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SavedFilter(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      scope: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}scope'],
      )!,
      queryText: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}query_text'],
      ),
      minRating: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}min_rating'],
      ),
      favouritesOnly: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}favourites_only'],
      )!,
      roastLevel: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}roast_level'],
      ),
      freshness: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}freshness'],
      ),
      sortOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sort_order'],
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
  $SavedFiltersTable createAlias(String alias) {
    return $SavedFiltersTable(attachedDatabase, alias);
  }
}

class SavedFilter extends DataClass implements Insertable<SavedFilter> {
  final int id;
  final String name;
  final String scope;
  final String? queryText;
  final double? minRating;
  final bool favouritesOnly;
  final String? roastLevel;
  final String? freshness;
  final String? sortOrder;
  final DateTime createdAt;
  final DateTime updatedAt;
  const SavedFilter({
    required this.id,
    required this.name,
    required this.scope,
    this.queryText,
    this.minRating,
    required this.favouritesOnly,
    this.roastLevel,
    this.freshness,
    this.sortOrder,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['scope'] = Variable<String>(scope);
    if (!nullToAbsent || queryText != null) {
      map['query_text'] = Variable<String>(queryText);
    }
    if (!nullToAbsent || minRating != null) {
      map['min_rating'] = Variable<double>(minRating);
    }
    map['favourites_only'] = Variable<bool>(favouritesOnly);
    if (!nullToAbsent || roastLevel != null) {
      map['roast_level'] = Variable<String>(roastLevel);
    }
    if (!nullToAbsent || freshness != null) {
      map['freshness'] = Variable<String>(freshness);
    }
    if (!nullToAbsent || sortOrder != null) {
      map['sort_order'] = Variable<String>(sortOrder);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  SavedFiltersCompanion toCompanion(bool nullToAbsent) {
    return SavedFiltersCompanion(
      id: Value(id),
      name: Value(name),
      scope: Value(scope),
      queryText: queryText == null && nullToAbsent
          ? const Value.absent()
          : Value(queryText),
      minRating: minRating == null && nullToAbsent
          ? const Value.absent()
          : Value(minRating),
      favouritesOnly: Value(favouritesOnly),
      roastLevel: roastLevel == null && nullToAbsent
          ? const Value.absent()
          : Value(roastLevel),
      freshness: freshness == null && nullToAbsent
          ? const Value.absent()
          : Value(freshness),
      sortOrder: sortOrder == null && nullToAbsent
          ? const Value.absent()
          : Value(sortOrder),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory SavedFilter.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SavedFilter(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      scope: serializer.fromJson<String>(json['scope']),
      queryText: serializer.fromJson<String?>(json['queryText']),
      minRating: serializer.fromJson<double?>(json['minRating']),
      favouritesOnly: serializer.fromJson<bool>(json['favouritesOnly']),
      roastLevel: serializer.fromJson<String?>(json['roastLevel']),
      freshness: serializer.fromJson<String?>(json['freshness']),
      sortOrder: serializer.fromJson<String?>(json['sortOrder']),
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
      'scope': serializer.toJson<String>(scope),
      'queryText': serializer.toJson<String?>(queryText),
      'minRating': serializer.toJson<double?>(minRating),
      'favouritesOnly': serializer.toJson<bool>(favouritesOnly),
      'roastLevel': serializer.toJson<String?>(roastLevel),
      'freshness': serializer.toJson<String?>(freshness),
      'sortOrder': serializer.toJson<String?>(sortOrder),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  SavedFilter copyWith({
    int? id,
    String? name,
    String? scope,
    Value<String?> queryText = const Value.absent(),
    Value<double?> minRating = const Value.absent(),
    bool? favouritesOnly,
    Value<String?> roastLevel = const Value.absent(),
    Value<String?> freshness = const Value.absent(),
    Value<String?> sortOrder = const Value.absent(),
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => SavedFilter(
    id: id ?? this.id,
    name: name ?? this.name,
    scope: scope ?? this.scope,
    queryText: queryText.present ? queryText.value : this.queryText,
    minRating: minRating.present ? minRating.value : this.minRating,
    favouritesOnly: favouritesOnly ?? this.favouritesOnly,
    roastLevel: roastLevel.present ? roastLevel.value : this.roastLevel,
    freshness: freshness.present ? freshness.value : this.freshness,
    sortOrder: sortOrder.present ? sortOrder.value : this.sortOrder,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  SavedFilter copyWithCompanion(SavedFiltersCompanion data) {
    return SavedFilter(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      scope: data.scope.present ? data.scope.value : this.scope,
      queryText: data.queryText.present ? data.queryText.value : this.queryText,
      minRating: data.minRating.present ? data.minRating.value : this.minRating,
      favouritesOnly: data.favouritesOnly.present
          ? data.favouritesOnly.value
          : this.favouritesOnly,
      roastLevel: data.roastLevel.present
          ? data.roastLevel.value
          : this.roastLevel,
      freshness: data.freshness.present ? data.freshness.value : this.freshness,
      sortOrder: data.sortOrder.present ? data.sortOrder.value : this.sortOrder,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SavedFilter(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('scope: $scope, ')
          ..write('queryText: $queryText, ')
          ..write('minRating: $minRating, ')
          ..write('favouritesOnly: $favouritesOnly, ')
          ..write('roastLevel: $roastLevel, ')
          ..write('freshness: $freshness, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    scope,
    queryText,
    minRating,
    favouritesOnly,
    roastLevel,
    freshness,
    sortOrder,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SavedFilter &&
          other.id == this.id &&
          other.name == this.name &&
          other.scope == this.scope &&
          other.queryText == this.queryText &&
          other.minRating == this.minRating &&
          other.favouritesOnly == this.favouritesOnly &&
          other.roastLevel == this.roastLevel &&
          other.freshness == this.freshness &&
          other.sortOrder == this.sortOrder &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class SavedFiltersCompanion extends UpdateCompanion<SavedFilter> {
  final Value<int> id;
  final Value<String> name;
  final Value<String> scope;
  final Value<String?> queryText;
  final Value<double?> minRating;
  final Value<bool> favouritesOnly;
  final Value<String?> roastLevel;
  final Value<String?> freshness;
  final Value<String?> sortOrder;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  const SavedFiltersCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.scope = const Value.absent(),
    this.queryText = const Value.absent(),
    this.minRating = const Value.absent(),
    this.favouritesOnly = const Value.absent(),
    this.roastLevel = const Value.absent(),
    this.freshness = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  SavedFiltersCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    this.scope = const Value.absent(),
    this.queryText = const Value.absent(),
    this.minRating = const Value.absent(),
    this.favouritesOnly = const Value.absent(),
    this.roastLevel = const Value.absent(),
    this.freshness = const Value.absent(),
    this.sortOrder = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : name = Value(name),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<SavedFilter> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? scope,
    Expression<String>? queryText,
    Expression<double>? minRating,
    Expression<bool>? favouritesOnly,
    Expression<String>? roastLevel,
    Expression<String>? freshness,
    Expression<String>? sortOrder,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (scope != null) 'scope': scope,
      if (queryText != null) 'query_text': queryText,
      if (minRating != null) 'min_rating': minRating,
      if (favouritesOnly != null) 'favourites_only': favouritesOnly,
      if (roastLevel != null) 'roast_level': roastLevel,
      if (freshness != null) 'freshness': freshness,
      if (sortOrder != null) 'sort_order': sortOrder,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  SavedFiltersCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<String>? scope,
    Value<String?>? queryText,
    Value<double?>? minRating,
    Value<bool>? favouritesOnly,
    Value<String?>? roastLevel,
    Value<String?>? freshness,
    Value<String?>? sortOrder,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
  }) {
    return SavedFiltersCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      scope: scope ?? this.scope,
      queryText: queryText ?? this.queryText,
      minRating: minRating ?? this.minRating,
      favouritesOnly: favouritesOnly ?? this.favouritesOnly,
      roastLevel: roastLevel ?? this.roastLevel,
      freshness: freshness ?? this.freshness,
      sortOrder: sortOrder ?? this.sortOrder,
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
    if (scope.present) {
      map['scope'] = Variable<String>(scope.value);
    }
    if (queryText.present) {
      map['query_text'] = Variable<String>(queryText.value);
    }
    if (minRating.present) {
      map['min_rating'] = Variable<double>(minRating.value);
    }
    if (favouritesOnly.present) {
      map['favourites_only'] = Variable<bool>(favouritesOnly.value);
    }
    if (roastLevel.present) {
      map['roast_level'] = Variable<String>(roastLevel.value);
    }
    if (freshness.present) {
      map['freshness'] = Variable<String>(freshness.value);
    }
    if (sortOrder.present) {
      map['sort_order'] = Variable<String>(sortOrder.value);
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
    return (StringBuffer('SavedFiltersCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('scope: $scope, ')
          ..write('queryText: $queryText, ')
          ..write('minRating: $minRating, ')
          ..write('favouritesOnly: $favouritesOnly, ')
          ..write('roastLevel: $roastLevel, ')
          ..write('freshness: $freshness, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $BrewPhotosTable extends BrewPhotos
    with TableInfo<$BrewPhotosTable, BrewPhoto> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $BrewPhotosTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _brewIdMeta = const VerificationMeta('brewId');
  @override
  late final GeneratedColumn<int> brewId = GeneratedColumn<int>(
    'brew_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES brew_sessions (id) ON DELETE SET NULL',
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
  static const VerificationMeta _photoPathMeta = const VerificationMeta(
    'photoPath',
  );
  @override
  late final GeneratedColumn<String> photoPath = GeneratedColumn<String>(
    'photo_path',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _captionMeta = const VerificationMeta(
    'caption',
  );
  @override
  late final GeneratedColumn<String> caption = GeneratedColumn<String>(
    'caption',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _takenAtMeta = const VerificationMeta(
    'takenAt',
  );
  @override
  late final GeneratedColumn<DateTime> takenAt = GeneratedColumn<DateTime>(
    'taken_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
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
  @override
  List<GeneratedColumn> get $columns => [
    id,
    brewId,
    beanId,
    photoPath,
    caption,
    takenAt,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'brew_photos';
  @override
  VerificationContext validateIntegrity(
    Insertable<BrewPhoto> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('brew_id')) {
      context.handle(
        _brewIdMeta,
        brewId.isAcceptableOrUnknown(data['brew_id']!, _brewIdMeta),
      );
    }
    if (data.containsKey('bean_id')) {
      context.handle(
        _beanIdMeta,
        beanId.isAcceptableOrUnknown(data['bean_id']!, _beanIdMeta),
      );
    }
    if (data.containsKey('photo_path')) {
      context.handle(
        _photoPathMeta,
        photoPath.isAcceptableOrUnknown(data['photo_path']!, _photoPathMeta),
      );
    } else if (isInserting) {
      context.missing(_photoPathMeta);
    }
    if (data.containsKey('caption')) {
      context.handle(
        _captionMeta,
        caption.isAcceptableOrUnknown(data['caption']!, _captionMeta),
      );
    }
    if (data.containsKey('taken_at')) {
      context.handle(
        _takenAtMeta,
        takenAt.isAcceptableOrUnknown(data['taken_at']!, _takenAtMeta),
      );
    } else if (isInserting) {
      context.missing(_takenAtMeta);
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
  BrewPhoto map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return BrewPhoto(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      brewId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}brew_id'],
      ),
      beanId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}bean_id'],
      ),
      photoPath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}photo_path'],
      )!,
      caption: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}caption'],
      ),
      takenAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}taken_at'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $BrewPhotosTable createAlias(String alias) {
    return $BrewPhotosTable(attachedDatabase, alias);
  }
}

class BrewPhoto extends DataClass implements Insertable<BrewPhoto> {
  final int id;
  final int? brewId;
  final int? beanId;
  final String photoPath;
  final String? caption;
  final DateTime takenAt;
  final DateTime createdAt;
  const BrewPhoto({
    required this.id,
    this.brewId,
    this.beanId,
    required this.photoPath,
    this.caption,
    required this.takenAt,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    if (!nullToAbsent || brewId != null) {
      map['brew_id'] = Variable<int>(brewId);
    }
    if (!nullToAbsent || beanId != null) {
      map['bean_id'] = Variable<int>(beanId);
    }
    map['photo_path'] = Variable<String>(photoPath);
    if (!nullToAbsent || caption != null) {
      map['caption'] = Variable<String>(caption);
    }
    map['taken_at'] = Variable<DateTime>(takenAt);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  BrewPhotosCompanion toCompanion(bool nullToAbsent) {
    return BrewPhotosCompanion(
      id: Value(id),
      brewId: brewId == null && nullToAbsent
          ? const Value.absent()
          : Value(brewId),
      beanId: beanId == null && nullToAbsent
          ? const Value.absent()
          : Value(beanId),
      photoPath: Value(photoPath),
      caption: caption == null && nullToAbsent
          ? const Value.absent()
          : Value(caption),
      takenAt: Value(takenAt),
      createdAt: Value(createdAt),
    );
  }

  factory BrewPhoto.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return BrewPhoto(
      id: serializer.fromJson<int>(json['id']),
      brewId: serializer.fromJson<int?>(json['brewId']),
      beanId: serializer.fromJson<int?>(json['beanId']),
      photoPath: serializer.fromJson<String>(json['photoPath']),
      caption: serializer.fromJson<String?>(json['caption']),
      takenAt: serializer.fromJson<DateTime>(json['takenAt']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'brewId': serializer.toJson<int?>(brewId),
      'beanId': serializer.toJson<int?>(beanId),
      'photoPath': serializer.toJson<String>(photoPath),
      'caption': serializer.toJson<String?>(caption),
      'takenAt': serializer.toJson<DateTime>(takenAt),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  BrewPhoto copyWith({
    int? id,
    Value<int?> brewId = const Value.absent(),
    Value<int?> beanId = const Value.absent(),
    String? photoPath,
    Value<String?> caption = const Value.absent(),
    DateTime? takenAt,
    DateTime? createdAt,
  }) => BrewPhoto(
    id: id ?? this.id,
    brewId: brewId.present ? brewId.value : this.brewId,
    beanId: beanId.present ? beanId.value : this.beanId,
    photoPath: photoPath ?? this.photoPath,
    caption: caption.present ? caption.value : this.caption,
    takenAt: takenAt ?? this.takenAt,
    createdAt: createdAt ?? this.createdAt,
  );
  BrewPhoto copyWithCompanion(BrewPhotosCompanion data) {
    return BrewPhoto(
      id: data.id.present ? data.id.value : this.id,
      brewId: data.brewId.present ? data.brewId.value : this.brewId,
      beanId: data.beanId.present ? data.beanId.value : this.beanId,
      photoPath: data.photoPath.present ? data.photoPath.value : this.photoPath,
      caption: data.caption.present ? data.caption.value : this.caption,
      takenAt: data.takenAt.present ? data.takenAt.value : this.takenAt,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('BrewPhoto(')
          ..write('id: $id, ')
          ..write('brewId: $brewId, ')
          ..write('beanId: $beanId, ')
          ..write('photoPath: $photoPath, ')
          ..write('caption: $caption, ')
          ..write('takenAt: $takenAt, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, brewId, beanId, photoPath, caption, takenAt, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is BrewPhoto &&
          other.id == this.id &&
          other.brewId == this.brewId &&
          other.beanId == this.beanId &&
          other.photoPath == this.photoPath &&
          other.caption == this.caption &&
          other.takenAt == this.takenAt &&
          other.createdAt == this.createdAt);
}

class BrewPhotosCompanion extends UpdateCompanion<BrewPhoto> {
  final Value<int> id;
  final Value<int?> brewId;
  final Value<int?> beanId;
  final Value<String> photoPath;
  final Value<String?> caption;
  final Value<DateTime> takenAt;
  final Value<DateTime> createdAt;
  const BrewPhotosCompanion({
    this.id = const Value.absent(),
    this.brewId = const Value.absent(),
    this.beanId = const Value.absent(),
    this.photoPath = const Value.absent(),
    this.caption = const Value.absent(),
    this.takenAt = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  BrewPhotosCompanion.insert({
    this.id = const Value.absent(),
    this.brewId = const Value.absent(),
    this.beanId = const Value.absent(),
    required String photoPath,
    this.caption = const Value.absent(),
    required DateTime takenAt,
    required DateTime createdAt,
  }) : photoPath = Value(photoPath),
       takenAt = Value(takenAt),
       createdAt = Value(createdAt);
  static Insertable<BrewPhoto> custom({
    Expression<int>? id,
    Expression<int>? brewId,
    Expression<int>? beanId,
    Expression<String>? photoPath,
    Expression<String>? caption,
    Expression<DateTime>? takenAt,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (brewId != null) 'brew_id': brewId,
      if (beanId != null) 'bean_id': beanId,
      if (photoPath != null) 'photo_path': photoPath,
      if (caption != null) 'caption': caption,
      if (takenAt != null) 'taken_at': takenAt,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  BrewPhotosCompanion copyWith({
    Value<int>? id,
    Value<int?>? brewId,
    Value<int?>? beanId,
    Value<String>? photoPath,
    Value<String?>? caption,
    Value<DateTime>? takenAt,
    Value<DateTime>? createdAt,
  }) {
    return BrewPhotosCompanion(
      id: id ?? this.id,
      brewId: brewId ?? this.brewId,
      beanId: beanId ?? this.beanId,
      photoPath: photoPath ?? this.photoPath,
      caption: caption ?? this.caption,
      takenAt: takenAt ?? this.takenAt,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (brewId.present) {
      map['brew_id'] = Variable<int>(brewId.value);
    }
    if (beanId.present) {
      map['bean_id'] = Variable<int>(beanId.value);
    }
    if (photoPath.present) {
      map['photo_path'] = Variable<String>(photoPath.value);
    }
    if (caption.present) {
      map['caption'] = Variable<String>(caption.value);
    }
    if (takenAt.present) {
      map['taken_at'] = Variable<DateTime>(takenAt.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('BrewPhotosCompanion(')
          ..write('id: $id, ')
          ..write('brewId: $brewId, ')
          ..write('beanId: $beanId, ')
          ..write('photoPath: $photoPath, ')
          ..write('caption: $caption, ')
          ..write('takenAt: $takenAt, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $BackupSnapshotsTable extends BackupSnapshots
    with TableInfo<$BackupSnapshotsTable, BackupSnapshot> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $BackupSnapshotsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _labelMeta = const VerificationMeta('label');
  @override
  late final GeneratedColumn<String> label = GeneratedColumn<String>(
    'label',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 120,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _schemaVersionMeta = const VerificationMeta(
    'schemaVersion',
  );
  @override
  late final GeneratedColumn<int> schemaVersion = GeneratedColumn<int>(
    'schema_version',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _payloadJsonMeta = const VerificationMeta(
    'payloadJson',
  );
  @override
  late final GeneratedColumn<String> payloadJson = GeneratedColumn<String>(
    'payload_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _checksumMeta = const VerificationMeta(
    'checksum',
  );
  @override
  late final GeneratedColumn<String> checksum = GeneratedColumn<String>(
    'checksum',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sizeBytesMeta = const VerificationMeta(
    'sizeBytes',
  );
  @override
  late final GeneratedColumn<int> sizeBytes = GeneratedColumn<int>(
    'size_bytes',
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
  @override
  List<GeneratedColumn> get $columns => [
    id,
    label,
    schemaVersion,
    payloadJson,
    checksum,
    sizeBytes,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'backup_snapshots';
  @override
  VerificationContext validateIntegrity(
    Insertable<BackupSnapshot> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('label')) {
      context.handle(
        _labelMeta,
        label.isAcceptableOrUnknown(data['label']!, _labelMeta),
      );
    } else if (isInserting) {
      context.missing(_labelMeta);
    }
    if (data.containsKey('schema_version')) {
      context.handle(
        _schemaVersionMeta,
        schemaVersion.isAcceptableOrUnknown(
          data['schema_version']!,
          _schemaVersionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_schemaVersionMeta);
    }
    if (data.containsKey('payload_json')) {
      context.handle(
        _payloadJsonMeta,
        payloadJson.isAcceptableOrUnknown(
          data['payload_json']!,
          _payloadJsonMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_payloadJsonMeta);
    }
    if (data.containsKey('checksum')) {
      context.handle(
        _checksumMeta,
        checksum.isAcceptableOrUnknown(data['checksum']!, _checksumMeta),
      );
    } else if (isInserting) {
      context.missing(_checksumMeta);
    }
    if (data.containsKey('size_bytes')) {
      context.handle(
        _sizeBytesMeta,
        sizeBytes.isAcceptableOrUnknown(data['size_bytes']!, _sizeBytesMeta),
      );
    } else if (isInserting) {
      context.missing(_sizeBytesMeta);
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
  BackupSnapshot map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return BackupSnapshot(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      label: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}label'],
      )!,
      schemaVersion: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}schema_version'],
      )!,
      payloadJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}payload_json'],
      )!,
      checksum: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}checksum'],
      )!,
      sizeBytes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}size_bytes'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $BackupSnapshotsTable createAlias(String alias) {
    return $BackupSnapshotsTable(attachedDatabase, alias);
  }
}

class BackupSnapshot extends DataClass implements Insertable<BackupSnapshot> {
  final int id;
  final String label;
  final int schemaVersion;
  final String payloadJson;
  final String checksum;
  final int sizeBytes;
  final DateTime createdAt;
  const BackupSnapshot({
    required this.id,
    required this.label,
    required this.schemaVersion,
    required this.payloadJson,
    required this.checksum,
    required this.sizeBytes,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['label'] = Variable<String>(label);
    map['schema_version'] = Variable<int>(schemaVersion);
    map['payload_json'] = Variable<String>(payloadJson);
    map['checksum'] = Variable<String>(checksum);
    map['size_bytes'] = Variable<int>(sizeBytes);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  BackupSnapshotsCompanion toCompanion(bool nullToAbsent) {
    return BackupSnapshotsCompanion(
      id: Value(id),
      label: Value(label),
      schemaVersion: Value(schemaVersion),
      payloadJson: Value(payloadJson),
      checksum: Value(checksum),
      sizeBytes: Value(sizeBytes),
      createdAt: Value(createdAt),
    );
  }

  factory BackupSnapshot.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return BackupSnapshot(
      id: serializer.fromJson<int>(json['id']),
      label: serializer.fromJson<String>(json['label']),
      schemaVersion: serializer.fromJson<int>(json['schemaVersion']),
      payloadJson: serializer.fromJson<String>(json['payloadJson']),
      checksum: serializer.fromJson<String>(json['checksum']),
      sizeBytes: serializer.fromJson<int>(json['sizeBytes']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'label': serializer.toJson<String>(label),
      'schemaVersion': serializer.toJson<int>(schemaVersion),
      'payloadJson': serializer.toJson<String>(payloadJson),
      'checksum': serializer.toJson<String>(checksum),
      'sizeBytes': serializer.toJson<int>(sizeBytes),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  BackupSnapshot copyWith({
    int? id,
    String? label,
    int? schemaVersion,
    String? payloadJson,
    String? checksum,
    int? sizeBytes,
    DateTime? createdAt,
  }) => BackupSnapshot(
    id: id ?? this.id,
    label: label ?? this.label,
    schemaVersion: schemaVersion ?? this.schemaVersion,
    payloadJson: payloadJson ?? this.payloadJson,
    checksum: checksum ?? this.checksum,
    sizeBytes: sizeBytes ?? this.sizeBytes,
    createdAt: createdAt ?? this.createdAt,
  );
  BackupSnapshot copyWithCompanion(BackupSnapshotsCompanion data) {
    return BackupSnapshot(
      id: data.id.present ? data.id.value : this.id,
      label: data.label.present ? data.label.value : this.label,
      schemaVersion: data.schemaVersion.present
          ? data.schemaVersion.value
          : this.schemaVersion,
      payloadJson: data.payloadJson.present
          ? data.payloadJson.value
          : this.payloadJson,
      checksum: data.checksum.present ? data.checksum.value : this.checksum,
      sizeBytes: data.sizeBytes.present ? data.sizeBytes.value : this.sizeBytes,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('BackupSnapshot(')
          ..write('id: $id, ')
          ..write('label: $label, ')
          ..write('schemaVersion: $schemaVersion, ')
          ..write('payloadJson: $payloadJson, ')
          ..write('checksum: $checksum, ')
          ..write('sizeBytes: $sizeBytes, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    label,
    schemaVersion,
    payloadJson,
    checksum,
    sizeBytes,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is BackupSnapshot &&
          other.id == this.id &&
          other.label == this.label &&
          other.schemaVersion == this.schemaVersion &&
          other.payloadJson == this.payloadJson &&
          other.checksum == this.checksum &&
          other.sizeBytes == this.sizeBytes &&
          other.createdAt == this.createdAt);
}

class BackupSnapshotsCompanion extends UpdateCompanion<BackupSnapshot> {
  final Value<int> id;
  final Value<String> label;
  final Value<int> schemaVersion;
  final Value<String> payloadJson;
  final Value<String> checksum;
  final Value<int> sizeBytes;
  final Value<DateTime> createdAt;
  const BackupSnapshotsCompanion({
    this.id = const Value.absent(),
    this.label = const Value.absent(),
    this.schemaVersion = const Value.absent(),
    this.payloadJson = const Value.absent(),
    this.checksum = const Value.absent(),
    this.sizeBytes = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  BackupSnapshotsCompanion.insert({
    this.id = const Value.absent(),
    required String label,
    required int schemaVersion,
    required String payloadJson,
    required String checksum,
    required int sizeBytes,
    required DateTime createdAt,
  }) : label = Value(label),
       schemaVersion = Value(schemaVersion),
       payloadJson = Value(payloadJson),
       checksum = Value(checksum),
       sizeBytes = Value(sizeBytes),
       createdAt = Value(createdAt);
  static Insertable<BackupSnapshot> custom({
    Expression<int>? id,
    Expression<String>? label,
    Expression<int>? schemaVersion,
    Expression<String>? payloadJson,
    Expression<String>? checksum,
    Expression<int>? sizeBytes,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (label != null) 'label': label,
      if (schemaVersion != null) 'schema_version': schemaVersion,
      if (payloadJson != null) 'payload_json': payloadJson,
      if (checksum != null) 'checksum': checksum,
      if (sizeBytes != null) 'size_bytes': sizeBytes,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  BackupSnapshotsCompanion copyWith({
    Value<int>? id,
    Value<String>? label,
    Value<int>? schemaVersion,
    Value<String>? payloadJson,
    Value<String>? checksum,
    Value<int>? sizeBytes,
    Value<DateTime>? createdAt,
  }) {
    return BackupSnapshotsCompanion(
      id: id ?? this.id,
      label: label ?? this.label,
      schemaVersion: schemaVersion ?? this.schemaVersion,
      payloadJson: payloadJson ?? this.payloadJson,
      checksum: checksum ?? this.checksum,
      sizeBytes: sizeBytes ?? this.sizeBytes,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (label.present) {
      map['label'] = Variable<String>(label.value);
    }
    if (schemaVersion.present) {
      map['schema_version'] = Variable<int>(schemaVersion.value);
    }
    if (payloadJson.present) {
      map['payload_json'] = Variable<String>(payloadJson.value);
    }
    if (checksum.present) {
      map['checksum'] = Variable<String>(checksum.value);
    }
    if (sizeBytes.present) {
      map['size_bytes'] = Variable<int>(sizeBytes.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('BackupSnapshotsCompanion(')
          ..write('id: $id, ')
          ..write('label: $label, ')
          ..write('schemaVersion: $schemaVersion, ')
          ..write('payloadJson: $payloadJson, ')
          ..write('checksum: $checksum, ')
          ..write('sizeBytes: $sizeBytes, ')
          ..write('createdAt: $createdAt')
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
  late final $ExtractionReadingsTable extractionReadings =
      $ExtractionReadingsTable(this);
  late final $GrinderSettingLogsTable grinderSettingLogs =
      $GrinderSettingLogsTable(this);
  late final $WaterRecipesTable waterRecipes = $WaterRecipesTable(this);
  late final $TimerStepsTable timerSteps = $TimerStepsTable(this);
  late final $TimerLapsTable timerLaps = $TimerLapsTable(this);
  late final $FlavourEntriesTable flavourEntries = $FlavourEntriesTable(this);
  late final $StorageEventsTable storageEvents = $StorageEventsTable(this);
  late final $MaintenanceTasksTable maintenanceTasks = $MaintenanceTasksTable(
    this,
  );
  late final $WishlistItemsTable wishlistItems = $WishlistItemsTable(this);
  late final $RoasterEntriesTable roasterEntries = $RoasterEntriesTable(this);
  late final $RecipeVersionsTable recipeVersions = $RecipeVersionsTable(this);
  late final $ExperimentNotesTable experimentNotes = $ExperimentNotesTable(
    this,
  );
  late final $SavedFiltersTable savedFilters = $SavedFiltersTable(this);
  late final $BrewPhotosTable brewPhotos = $BrewPhotosTable(this);
  late final $BackupSnapshotsTable backupSnapshots = $BackupSnapshotsTable(
    this,
  );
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
    extractionReadings,
    grinderSettingLogs,
    waterRecipes,
    timerSteps,
    timerLaps,
    flavourEntries,
    storageEvents,
    maintenanceTasks,
    wishlistItems,
    roasterEntries,
    recipeVersions,
    experimentNotes,
    savedFilters,
    brewPhotos,
    backupSnapshots,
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
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'brew_sessions',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('extraction_readings', kind: UpdateKind.update)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'coffee_beans',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('extraction_readings', kind: UpdateKind.update)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'coffee_beans',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('grinder_setting_logs', kind: UpdateKind.update)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'brew_methods',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('grinder_setting_logs', kind: UpdateKind.update)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'equipment_items',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('grinder_setting_logs', kind: UpdateKind.update)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'brew_methods',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('timer_steps', kind: UpdateKind.update)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'brew_recipes',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('timer_steps', kind: UpdateKind.update)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'brew_sessions',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('timer_laps', kind: UpdateKind.update)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'brew_sessions',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('flavour_entries', kind: UpdateKind.update)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'coffee_beans',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('flavour_entries', kind: UpdateKind.update)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'coffee_beans',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('storage_events', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'equipment_items',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('maintenance_tasks', kind: UpdateKind.update)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'brew_recipes',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('recipe_versions', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'brew_recipes',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('experiment_notes', kind: UpdateKind.update)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'brew_sessions',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('brew_photos', kind: UpdateKind.update)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'coffee_beans',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('brew_photos', kind: UpdateKind.update)],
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

  static MultiTypedResultKey<$ExtractionReadingsTable, List<ExtractionReading>>
  _extractionReadingsRefsTable(_$BrewLogDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.extractionReadings,
        aliasName: 'coffee_beans__id__extraction_readings__bean_id',
      );

  $$ExtractionReadingsTableProcessedTableManager get extractionReadingsRefs {
    final manager = $$ExtractionReadingsTableTableManager(
      $_db,
      $_db.extractionReadings,
    ).filter((f) => f.beanId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _extractionReadingsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$GrinderSettingLogsTable, List<GrinderSettingLog>>
  _grinderSettingLogsRefsTable(_$BrewLogDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.grinderSettingLogs,
        aliasName: 'coffee_beans__id__grinder_setting_logs__bean_id',
      );

  $$GrinderSettingLogsTableProcessedTableManager get grinderSettingLogsRefs {
    final manager = $$GrinderSettingLogsTableTableManager(
      $_db,
      $_db.grinderSettingLogs,
    ).filter((f) => f.beanId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _grinderSettingLogsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$FlavourEntriesTable, List<FlavourEntry>>
  _flavourEntriesRefsTable(_$BrewLogDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.flavourEntries,
        aliasName: 'coffee_beans__id__flavour_entries__bean_id',
      );

  $$FlavourEntriesTableProcessedTableManager get flavourEntriesRefs {
    final manager = $$FlavourEntriesTableTableManager(
      $_db,
      $_db.flavourEntries,
    ).filter((f) => f.beanId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_flavourEntriesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$StorageEventsTable, List<StorageEvent>>
  _storageEventsRefsTable(_$BrewLogDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.storageEvents,
        aliasName: 'coffee_beans__id__storage_events__bean_id',
      );

  $$StorageEventsTableProcessedTableManager get storageEventsRefs {
    final manager = $$StorageEventsTableTableManager(
      $_db,
      $_db.storageEvents,
    ).filter((f) => f.beanId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_storageEventsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$BrewPhotosTable, List<BrewPhoto>>
  _brewPhotosRefsTable(_$BrewLogDatabase db) => MultiTypedResultKey.fromTable(
    db.brewPhotos,
    aliasName: 'coffee_beans__id__brew_photos__bean_id',
  );

  $$BrewPhotosTableProcessedTableManager get brewPhotosRefs {
    final manager = $$BrewPhotosTableTableManager(
      $_db,
      $_db.brewPhotos,
    ).filter((f) => f.beanId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_brewPhotosRefsTable($_db));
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

  Expression<bool> extractionReadingsRefs(
    Expression<bool> Function($$ExtractionReadingsTableFilterComposer f) f,
  ) {
    final $$ExtractionReadingsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.extractionReadings,
      getReferencedColumn: (t) => t.beanId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExtractionReadingsTableFilterComposer(
            $db: $db,
            $table: $db.extractionReadings,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> grinderSettingLogsRefs(
    Expression<bool> Function($$GrinderSettingLogsTableFilterComposer f) f,
  ) {
    final $$GrinderSettingLogsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.grinderSettingLogs,
      getReferencedColumn: (t) => t.beanId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$GrinderSettingLogsTableFilterComposer(
            $db: $db,
            $table: $db.grinderSettingLogs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> flavourEntriesRefs(
    Expression<bool> Function($$FlavourEntriesTableFilterComposer f) f,
  ) {
    final $$FlavourEntriesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.flavourEntries,
      getReferencedColumn: (t) => t.beanId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FlavourEntriesTableFilterComposer(
            $db: $db,
            $table: $db.flavourEntries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> storageEventsRefs(
    Expression<bool> Function($$StorageEventsTableFilterComposer f) f,
  ) {
    final $$StorageEventsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.storageEvents,
      getReferencedColumn: (t) => t.beanId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$StorageEventsTableFilterComposer(
            $db: $db,
            $table: $db.storageEvents,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> brewPhotosRefs(
    Expression<bool> Function($$BrewPhotosTableFilterComposer f) f,
  ) {
    final $$BrewPhotosTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.brewPhotos,
      getReferencedColumn: (t) => t.beanId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BrewPhotosTableFilterComposer(
            $db: $db,
            $table: $db.brewPhotos,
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

  Expression<T> extractionReadingsRefs<T extends Object>(
    Expression<T> Function($$ExtractionReadingsTableAnnotationComposer a) f,
  ) {
    final $$ExtractionReadingsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.extractionReadings,
          getReferencedColumn: (t) => t.beanId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ExtractionReadingsTableAnnotationComposer(
                $db: $db,
                $table: $db.extractionReadings,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> grinderSettingLogsRefs<T extends Object>(
    Expression<T> Function($$GrinderSettingLogsTableAnnotationComposer a) f,
  ) {
    final $$GrinderSettingLogsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.grinderSettingLogs,
          getReferencedColumn: (t) => t.beanId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$GrinderSettingLogsTableAnnotationComposer(
                $db: $db,
                $table: $db.grinderSettingLogs,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> flavourEntriesRefs<T extends Object>(
    Expression<T> Function($$FlavourEntriesTableAnnotationComposer a) f,
  ) {
    final $$FlavourEntriesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.flavourEntries,
      getReferencedColumn: (t) => t.beanId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FlavourEntriesTableAnnotationComposer(
            $db: $db,
            $table: $db.flavourEntries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> storageEventsRefs<T extends Object>(
    Expression<T> Function($$StorageEventsTableAnnotationComposer a) f,
  ) {
    final $$StorageEventsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.storageEvents,
      getReferencedColumn: (t) => t.beanId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$StorageEventsTableAnnotationComposer(
            $db: $db,
            $table: $db.storageEvents,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> brewPhotosRefs<T extends Object>(
    Expression<T> Function($$BrewPhotosTableAnnotationComposer a) f,
  ) {
    final $$BrewPhotosTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.brewPhotos,
      getReferencedColumn: (t) => t.beanId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BrewPhotosTableAnnotationComposer(
            $db: $db,
            $table: $db.brewPhotos,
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
          PrefetchHooks Function({
            bool brewSessionsRefs,
            bool extractionReadingsRefs,
            bool grinderSettingLogsRefs,
            bool flavourEntriesRefs,
            bool storageEventsRefs,
            bool brewPhotosRefs,
          })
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
          prefetchHooksCallback:
              ({
                brewSessionsRefs = false,
                extractionReadingsRefs = false,
                grinderSettingLogsRefs = false,
                flavourEntriesRefs = false,
                storageEventsRefs = false,
                brewPhotosRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (brewSessionsRefs) db.brewSessions,
                    if (extractionReadingsRefs) db.extractionReadings,
                    if (grinderSettingLogsRefs) db.grinderSettingLogs,
                    if (flavourEntriesRefs) db.flavourEntries,
                    if (storageEventsRefs) db.storageEvents,
                    if (brewPhotosRefs) db.brewPhotos,
                  ],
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
                      if (extractionReadingsRefs)
                        await $_getPrefetchedDataByColumns<
                          CoffeeBean,
                          $CoffeeBeansTable,
                          ExtractionReading,
                          $ExtractionReadingsTable
                        >(
                          currentTable: table,
                          referencedTable: $$CoffeeBeansTableReferences
                              ._extractionReadingsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$CoffeeBeansTableReferences(
                                db,
                                table,
                                p0,
                              ).extractionReadingsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'bean_id',
                          typedResults: items,
                        ),
                      if (grinderSettingLogsRefs)
                        await $_getPrefetchedDataByColumns<
                          CoffeeBean,
                          $CoffeeBeansTable,
                          GrinderSettingLog,
                          $GrinderSettingLogsTable
                        >(
                          currentTable: table,
                          referencedTable: $$CoffeeBeansTableReferences
                              ._grinderSettingLogsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$CoffeeBeansTableReferences(
                                db,
                                table,
                                p0,
                              ).grinderSettingLogsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'bean_id',
                          typedResults: items,
                        ),
                      if (flavourEntriesRefs)
                        await $_getPrefetchedDataByColumns<
                          CoffeeBean,
                          $CoffeeBeansTable,
                          FlavourEntry,
                          $FlavourEntriesTable
                        >(
                          currentTable: table,
                          referencedTable: $$CoffeeBeansTableReferences
                              ._flavourEntriesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$CoffeeBeansTableReferences(
                                db,
                                table,
                                p0,
                              ).flavourEntriesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'bean_id',
                          typedResults: items,
                        ),
                      if (storageEventsRefs)
                        await $_getPrefetchedDataByColumns<
                          CoffeeBean,
                          $CoffeeBeansTable,
                          StorageEvent,
                          $StorageEventsTable
                        >(
                          currentTable: table,
                          referencedTable: $$CoffeeBeansTableReferences
                              ._storageEventsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$CoffeeBeansTableReferences(
                                db,
                                table,
                                p0,
                              ).storageEventsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'bean_id',
                          typedResults: items,
                        ),
                      if (brewPhotosRefs)
                        await $_getPrefetchedDataByColumns<
                          CoffeeBean,
                          $CoffeeBeansTable,
                          BrewPhoto,
                          $BrewPhotosTable
                        >(
                          currentTable: table,
                          referencedTable: $$CoffeeBeansTableReferences
                              ._brewPhotosRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$CoffeeBeansTableReferences(
                                db,
                                table,
                                p0,
                              ).brewPhotosRefs,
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
      PrefetchHooks Function({
        bool brewSessionsRefs,
        bool extractionReadingsRefs,
        bool grinderSettingLogsRefs,
        bool flavourEntriesRefs,
        bool storageEventsRefs,
        bool brewPhotosRefs,
      })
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

  static MultiTypedResultKey<$GrinderSettingLogsTable, List<GrinderSettingLog>>
  _grinderSettingLogsRefsTable(_$BrewLogDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.grinderSettingLogs,
        aliasName: 'brew_methods__id__grinder_setting_logs__method_id',
      );

  $$GrinderSettingLogsTableProcessedTableManager get grinderSettingLogsRefs {
    final manager = $$GrinderSettingLogsTableTableManager(
      $_db,
      $_db.grinderSettingLogs,
    ).filter((f) => f.methodId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _grinderSettingLogsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$TimerStepsTable, List<TimerStep>>
  _timerStepsRefsTable(_$BrewLogDatabase db) => MultiTypedResultKey.fromTable(
    db.timerSteps,
    aliasName: 'brew_methods__id__timer_steps__method_id',
  );

  $$TimerStepsTableProcessedTableManager get timerStepsRefs {
    final manager = $$TimerStepsTableTableManager(
      $_db,
      $_db.timerSteps,
    ).filter((f) => f.methodId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_timerStepsRefsTable($_db));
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

  Expression<bool> grinderSettingLogsRefs(
    Expression<bool> Function($$GrinderSettingLogsTableFilterComposer f) f,
  ) {
    final $$GrinderSettingLogsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.grinderSettingLogs,
      getReferencedColumn: (t) => t.methodId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$GrinderSettingLogsTableFilterComposer(
            $db: $db,
            $table: $db.grinderSettingLogs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> timerStepsRefs(
    Expression<bool> Function($$TimerStepsTableFilterComposer f) f,
  ) {
    final $$TimerStepsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.timerSteps,
      getReferencedColumn: (t) => t.methodId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TimerStepsTableFilterComposer(
            $db: $db,
            $table: $db.timerSteps,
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

  Expression<T> grinderSettingLogsRefs<T extends Object>(
    Expression<T> Function($$GrinderSettingLogsTableAnnotationComposer a) f,
  ) {
    final $$GrinderSettingLogsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.grinderSettingLogs,
          getReferencedColumn: (t) => t.methodId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$GrinderSettingLogsTableAnnotationComposer(
                $db: $db,
                $table: $db.grinderSettingLogs,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> timerStepsRefs<T extends Object>(
    Expression<T> Function($$TimerStepsTableAnnotationComposer a) f,
  ) {
    final $$TimerStepsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.timerSteps,
      getReferencedColumn: (t) => t.methodId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TimerStepsTableAnnotationComposer(
            $db: $db,
            $table: $db.timerSteps,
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
          PrefetchHooks Function({
            bool brewSessionsRefs,
            bool brewRecipesRefs,
            bool grinderSettingLogsRefs,
            bool timerStepsRefs,
          })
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
              ({
                brewSessionsRefs = false,
                brewRecipesRefs = false,
                grinderSettingLogsRefs = false,
                timerStepsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (brewSessionsRefs) db.brewSessions,
                    if (brewRecipesRefs) db.brewRecipes,
                    if (grinderSettingLogsRefs) db.grinderSettingLogs,
                    if (timerStepsRefs) db.timerSteps,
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
                      if (grinderSettingLogsRefs)
                        await $_getPrefetchedDataByColumns<
                          BrewMethod,
                          $BrewMethodsTable,
                          GrinderSettingLog,
                          $GrinderSettingLogsTable
                        >(
                          currentTable: table,
                          referencedTable: $$BrewMethodsTableReferences
                              ._grinderSettingLogsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$BrewMethodsTableReferences(
                                db,
                                table,
                                p0,
                              ).grinderSettingLogsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'method_id',
                          typedResults: items,
                        ),
                      if (timerStepsRefs)
                        await $_getPrefetchedDataByColumns<
                          BrewMethod,
                          $BrewMethodsTable,
                          TimerStep,
                          $TimerStepsTable
                        >(
                          currentTable: table,
                          referencedTable: $$BrewMethodsTableReferences
                              ._timerStepsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$BrewMethodsTableReferences(
                                db,
                                table,
                                p0,
                              ).timerStepsRefs,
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
      PrefetchHooks Function({
        bool brewSessionsRefs,
        bool brewRecipesRefs,
        bool grinderSettingLogsRefs,
        bool timerStepsRefs,
      })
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

  static MultiTypedResultKey<$ExtractionReadingsTable, List<ExtractionReading>>
  _extractionReadingsRefsTable(_$BrewLogDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.extractionReadings,
        aliasName: 'brew_sessions__id__extraction_readings__brew_id',
      );

  $$ExtractionReadingsTableProcessedTableManager get extractionReadingsRefs {
    final manager = $$ExtractionReadingsTableTableManager(
      $_db,
      $_db.extractionReadings,
    ).filter((f) => f.brewId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _extractionReadingsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$TimerLapsTable, List<TimerLap>>
  _timerLapsRefsTable(_$BrewLogDatabase db) => MultiTypedResultKey.fromTable(
    db.timerLaps,
    aliasName: 'brew_sessions__id__timer_laps__brew_id',
  );

  $$TimerLapsTableProcessedTableManager get timerLapsRefs {
    final manager = $$TimerLapsTableTableManager(
      $_db,
      $_db.timerLaps,
    ).filter((f) => f.brewId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_timerLapsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$FlavourEntriesTable, List<FlavourEntry>>
  _flavourEntriesRefsTable(_$BrewLogDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.flavourEntries,
        aliasName: 'brew_sessions__id__flavour_entries__brew_id',
      );

  $$FlavourEntriesTableProcessedTableManager get flavourEntriesRefs {
    final manager = $$FlavourEntriesTableTableManager(
      $_db,
      $_db.flavourEntries,
    ).filter((f) => f.brewId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_flavourEntriesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$BrewPhotosTable, List<BrewPhoto>>
  _brewPhotosRefsTable(_$BrewLogDatabase db) => MultiTypedResultKey.fromTable(
    db.brewPhotos,
    aliasName: 'brew_sessions__id__brew_photos__brew_id',
  );

  $$BrewPhotosTableProcessedTableManager get brewPhotosRefs {
    final manager = $$BrewPhotosTableTableManager(
      $_db,
      $_db.brewPhotos,
    ).filter((f) => f.brewId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_brewPhotosRefsTable($_db));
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

  Expression<bool> extractionReadingsRefs(
    Expression<bool> Function($$ExtractionReadingsTableFilterComposer f) f,
  ) {
    final $$ExtractionReadingsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.extractionReadings,
      getReferencedColumn: (t) => t.brewId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExtractionReadingsTableFilterComposer(
            $db: $db,
            $table: $db.extractionReadings,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> timerLapsRefs(
    Expression<bool> Function($$TimerLapsTableFilterComposer f) f,
  ) {
    final $$TimerLapsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.timerLaps,
      getReferencedColumn: (t) => t.brewId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TimerLapsTableFilterComposer(
            $db: $db,
            $table: $db.timerLaps,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> flavourEntriesRefs(
    Expression<bool> Function($$FlavourEntriesTableFilterComposer f) f,
  ) {
    final $$FlavourEntriesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.flavourEntries,
      getReferencedColumn: (t) => t.brewId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FlavourEntriesTableFilterComposer(
            $db: $db,
            $table: $db.flavourEntries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> brewPhotosRefs(
    Expression<bool> Function($$BrewPhotosTableFilterComposer f) f,
  ) {
    final $$BrewPhotosTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.brewPhotos,
      getReferencedColumn: (t) => t.brewId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BrewPhotosTableFilterComposer(
            $db: $db,
            $table: $db.brewPhotos,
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

  Expression<T> extractionReadingsRefs<T extends Object>(
    Expression<T> Function($$ExtractionReadingsTableAnnotationComposer a) f,
  ) {
    final $$ExtractionReadingsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.extractionReadings,
          getReferencedColumn: (t) => t.brewId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ExtractionReadingsTableAnnotationComposer(
                $db: $db,
                $table: $db.extractionReadings,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> timerLapsRefs<T extends Object>(
    Expression<T> Function($$TimerLapsTableAnnotationComposer a) f,
  ) {
    final $$TimerLapsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.timerLaps,
      getReferencedColumn: (t) => t.brewId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TimerLapsTableAnnotationComposer(
            $db: $db,
            $table: $db.timerLaps,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> flavourEntriesRefs<T extends Object>(
    Expression<T> Function($$FlavourEntriesTableAnnotationComposer a) f,
  ) {
    final $$FlavourEntriesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.flavourEntries,
      getReferencedColumn: (t) => t.brewId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FlavourEntriesTableAnnotationComposer(
            $db: $db,
            $table: $db.flavourEntries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> brewPhotosRefs<T extends Object>(
    Expression<T> Function($$BrewPhotosTableAnnotationComposer a) f,
  ) {
    final $$BrewPhotosTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.brewPhotos,
      getReferencedColumn: (t) => t.brewId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BrewPhotosTableAnnotationComposer(
            $db: $db,
            $table: $db.brewPhotos,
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
            bool extractionReadingsRefs,
            bool timerLapsRefs,
            bool flavourEntriesRefs,
            bool brewPhotosRefs,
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
              ({
                beanId = false,
                methodId = false,
                brewRecipesRefs = false,
                extractionReadingsRefs = false,
                timerLapsRefs = false,
                flavourEntriesRefs = false,
                brewPhotosRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (brewRecipesRefs) db.brewRecipes,
                    if (extractionReadingsRefs) db.extractionReadings,
                    if (timerLapsRefs) db.timerLaps,
                    if (flavourEntriesRefs) db.flavourEntries,
                    if (brewPhotosRefs) db.brewPhotos,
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
                      if (extractionReadingsRefs)
                        await $_getPrefetchedDataByColumns<
                          BrewSession,
                          $BrewSessionsTable,
                          ExtractionReading,
                          $ExtractionReadingsTable
                        >(
                          currentTable: table,
                          referencedTable: $$BrewSessionsTableReferences
                              ._extractionReadingsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$BrewSessionsTableReferences(
                                db,
                                table,
                                p0,
                              ).extractionReadingsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'brew_id',
                          typedResults: items,
                        ),
                      if (timerLapsRefs)
                        await $_getPrefetchedDataByColumns<
                          BrewSession,
                          $BrewSessionsTable,
                          TimerLap,
                          $TimerLapsTable
                        >(
                          currentTable: table,
                          referencedTable: $$BrewSessionsTableReferences
                              ._timerLapsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$BrewSessionsTableReferences(
                                db,
                                table,
                                p0,
                              ).timerLapsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'brew_id',
                          typedResults: items,
                        ),
                      if (flavourEntriesRefs)
                        await $_getPrefetchedDataByColumns<
                          BrewSession,
                          $BrewSessionsTable,
                          FlavourEntry,
                          $FlavourEntriesTable
                        >(
                          currentTable: table,
                          referencedTable: $$BrewSessionsTableReferences
                              ._flavourEntriesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$BrewSessionsTableReferences(
                                db,
                                table,
                                p0,
                              ).flavourEntriesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'brew_id',
                          typedResults: items,
                        ),
                      if (brewPhotosRefs)
                        await $_getPrefetchedDataByColumns<
                          BrewSession,
                          $BrewSessionsTable,
                          BrewPhoto,
                          $BrewPhotosTable
                        >(
                          currentTable: table,
                          referencedTable: $$BrewSessionsTableReferences
                              ._brewPhotosRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$BrewSessionsTableReferences(
                                db,
                                table,
                                p0,
                              ).brewPhotosRefs,
                          currentColumn: 'id',
                          referencedColumn: 'brew_id',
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
      PrefetchHooks Function({
        bool beanId,
        bool methodId,
        bool brewRecipesRefs,
        bool extractionReadingsRefs,
        bool timerLapsRefs,
        bool flavourEntriesRefs,
        bool brewPhotosRefs,
      })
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

  static MultiTypedResultKey<$TimerStepsTable, List<TimerStep>>
  _timerStepsRefsTable(_$BrewLogDatabase db) => MultiTypedResultKey.fromTable(
    db.timerSteps,
    aliasName: 'brew_recipes__id__timer_steps__recipe_id',
  );

  $$TimerStepsTableProcessedTableManager get timerStepsRefs {
    final manager = $$TimerStepsTableTableManager(
      $_db,
      $_db.timerSteps,
    ).filter((f) => f.recipeId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_timerStepsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$RecipeVersionsTable, List<RecipeVersion>>
  _recipeVersionsRefsTable(_$BrewLogDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.recipeVersions,
        aliasName: 'brew_recipes__id__recipe_versions__recipe_id',
      );

  $$RecipeVersionsTableProcessedTableManager get recipeVersionsRefs {
    final manager = $$RecipeVersionsTableTableManager(
      $_db,
      $_db.recipeVersions,
    ).filter((f) => f.recipeId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_recipeVersionsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$ExperimentNotesTable, List<ExperimentNote>>
  _experimentNotesRefsTable(_$BrewLogDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.experimentNotes,
        aliasName: 'brew_recipes__id__experiment_notes__recipe_id',
      );

  $$ExperimentNotesTableProcessedTableManager get experimentNotesRefs {
    final manager = $$ExperimentNotesTableTableManager(
      $_db,
      $_db.experimentNotes,
    ).filter((f) => f.recipeId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _experimentNotesRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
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

  Expression<bool> timerStepsRefs(
    Expression<bool> Function($$TimerStepsTableFilterComposer f) f,
  ) {
    final $$TimerStepsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.timerSteps,
      getReferencedColumn: (t) => t.recipeId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TimerStepsTableFilterComposer(
            $db: $db,
            $table: $db.timerSteps,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> recipeVersionsRefs(
    Expression<bool> Function($$RecipeVersionsTableFilterComposer f) f,
  ) {
    final $$RecipeVersionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.recipeVersions,
      getReferencedColumn: (t) => t.recipeId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RecipeVersionsTableFilterComposer(
            $db: $db,
            $table: $db.recipeVersions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> experimentNotesRefs(
    Expression<bool> Function($$ExperimentNotesTableFilterComposer f) f,
  ) {
    final $$ExperimentNotesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.experimentNotes,
      getReferencedColumn: (t) => t.recipeId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExperimentNotesTableFilterComposer(
            $db: $db,
            $table: $db.experimentNotes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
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

  Expression<T> timerStepsRefs<T extends Object>(
    Expression<T> Function($$TimerStepsTableAnnotationComposer a) f,
  ) {
    final $$TimerStepsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.timerSteps,
      getReferencedColumn: (t) => t.recipeId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TimerStepsTableAnnotationComposer(
            $db: $db,
            $table: $db.timerSteps,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> recipeVersionsRefs<T extends Object>(
    Expression<T> Function($$RecipeVersionsTableAnnotationComposer a) f,
  ) {
    final $$RecipeVersionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.recipeVersions,
      getReferencedColumn: (t) => t.recipeId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RecipeVersionsTableAnnotationComposer(
            $db: $db,
            $table: $db.recipeVersions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> experimentNotesRefs<T extends Object>(
    Expression<T> Function($$ExperimentNotesTableAnnotationComposer a) f,
  ) {
    final $$ExperimentNotesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.experimentNotes,
      getReferencedColumn: (t) => t.recipeId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExperimentNotesTableAnnotationComposer(
            $db: $db,
            $table: $db.experimentNotes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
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
          PrefetchHooks Function({
            bool methodId,
            bool sourceBrewId,
            bool timerStepsRefs,
            bool recipeVersionsRefs,
            bool experimentNotesRefs,
          })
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
          prefetchHooksCallback:
              ({
                methodId = false,
                sourceBrewId = false,
                timerStepsRefs = false,
                recipeVersionsRefs = false,
                experimentNotesRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (timerStepsRefs) db.timerSteps,
                    if (recipeVersionsRefs) db.recipeVersions,
                    if (experimentNotesRefs) db.experimentNotes,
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
                    return [
                      if (timerStepsRefs)
                        await $_getPrefetchedDataByColumns<
                          BrewRecipe,
                          $BrewRecipesTable,
                          TimerStep,
                          $TimerStepsTable
                        >(
                          currentTable: table,
                          referencedTable: $$BrewRecipesTableReferences
                              ._timerStepsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$BrewRecipesTableReferences(
                                db,
                                table,
                                p0,
                              ).timerStepsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'recipe_id',
                          typedResults: items,
                        ),
                      if (recipeVersionsRefs)
                        await $_getPrefetchedDataByColumns<
                          BrewRecipe,
                          $BrewRecipesTable,
                          RecipeVersion,
                          $RecipeVersionsTable
                        >(
                          currentTable: table,
                          referencedTable: $$BrewRecipesTableReferences
                              ._recipeVersionsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$BrewRecipesTableReferences(
                                db,
                                table,
                                p0,
                              ).recipeVersionsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'recipe_id',
                          typedResults: items,
                        ),
                      if (experimentNotesRefs)
                        await $_getPrefetchedDataByColumns<
                          BrewRecipe,
                          $BrewRecipesTable,
                          ExperimentNote,
                          $ExperimentNotesTable
                        >(
                          currentTable: table,
                          referencedTable: $$BrewRecipesTableReferences
                              ._experimentNotesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$BrewRecipesTableReferences(
                                db,
                                table,
                                p0,
                              ).experimentNotesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'recipe_id',
                          typedResults: items,
                        ),
                    ];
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
      PrefetchHooks Function({
        bool methodId,
        bool sourceBrewId,
        bool timerStepsRefs,
        bool recipeVersionsRefs,
        bool experimentNotesRefs,
      })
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

final class $$EquipmentItemsTableReferences
    extends
        BaseReferences<_$BrewLogDatabase, $EquipmentItemsTable, EquipmentItem> {
  $$EquipmentItemsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static MultiTypedResultKey<$GrinderSettingLogsTable, List<GrinderSettingLog>>
  _grinderSettingLogsRefsTable(_$BrewLogDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.grinderSettingLogs,
        aliasName: 'equipment_items__id__grinder_setting_logs__equipment_id',
      );

  $$GrinderSettingLogsTableProcessedTableManager get grinderSettingLogsRefs {
    final manager = $$GrinderSettingLogsTableTableManager(
      $_db,
      $_db.grinderSettingLogs,
    ).filter((f) => f.equipmentId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _grinderSettingLogsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$MaintenanceTasksTable, List<MaintenanceTask>>
  _maintenanceTasksRefsTable(_$BrewLogDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.maintenanceTasks,
        aliasName: 'equipment_items__id__maintenance_tasks__equipment_id',
      );

  $$MaintenanceTasksTableProcessedTableManager get maintenanceTasksRefs {
    final manager = $$MaintenanceTasksTableTableManager(
      $_db,
      $_db.maintenanceTasks,
    ).filter((f) => f.equipmentId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _maintenanceTasksRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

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

  Expression<bool> grinderSettingLogsRefs(
    Expression<bool> Function($$GrinderSettingLogsTableFilterComposer f) f,
  ) {
    final $$GrinderSettingLogsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.grinderSettingLogs,
      getReferencedColumn: (t) => t.equipmentId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$GrinderSettingLogsTableFilterComposer(
            $db: $db,
            $table: $db.grinderSettingLogs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> maintenanceTasksRefs(
    Expression<bool> Function($$MaintenanceTasksTableFilterComposer f) f,
  ) {
    final $$MaintenanceTasksTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.maintenanceTasks,
      getReferencedColumn: (t) => t.equipmentId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MaintenanceTasksTableFilterComposer(
            $db: $db,
            $table: $db.maintenanceTasks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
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

  Expression<T> grinderSettingLogsRefs<T extends Object>(
    Expression<T> Function($$GrinderSettingLogsTableAnnotationComposer a) f,
  ) {
    final $$GrinderSettingLogsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.grinderSettingLogs,
          getReferencedColumn: (t) => t.equipmentId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$GrinderSettingLogsTableAnnotationComposer(
                $db: $db,
                $table: $db.grinderSettingLogs,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> maintenanceTasksRefs<T extends Object>(
    Expression<T> Function($$MaintenanceTasksTableAnnotationComposer a) f,
  ) {
    final $$MaintenanceTasksTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.maintenanceTasks,
      getReferencedColumn: (t) => t.equipmentId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MaintenanceTasksTableAnnotationComposer(
            $db: $db,
            $table: $db.maintenanceTasks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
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
          (EquipmentItem, $$EquipmentItemsTableReferences),
          EquipmentItem,
          PrefetchHooks Function({
            bool grinderSettingLogsRefs,
            bool maintenanceTasksRefs,
          })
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
                  $$EquipmentItemsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({grinderSettingLogsRefs = false, maintenanceTasksRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (grinderSettingLogsRefs) db.grinderSettingLogs,
                    if (maintenanceTasksRefs) db.maintenanceTasks,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (grinderSettingLogsRefs)
                        await $_getPrefetchedDataByColumns<
                          EquipmentItem,
                          $EquipmentItemsTable,
                          GrinderSettingLog,
                          $GrinderSettingLogsTable
                        >(
                          currentTable: table,
                          referencedTable: $$EquipmentItemsTableReferences
                              ._grinderSettingLogsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$EquipmentItemsTableReferences(
                                db,
                                table,
                                p0,
                              ).grinderSettingLogsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'equipment_id',
                          typedResults: items,
                        ),
                      if (maintenanceTasksRefs)
                        await $_getPrefetchedDataByColumns<
                          EquipmentItem,
                          $EquipmentItemsTable,
                          MaintenanceTask,
                          $MaintenanceTasksTable
                        >(
                          currentTable: table,
                          referencedTable: $$EquipmentItemsTableReferences
                              ._maintenanceTasksRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$EquipmentItemsTableReferences(
                                db,
                                table,
                                p0,
                              ).maintenanceTasksRefs,
                          currentColumn: 'id',
                          referencedColumn: 'equipment_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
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
      (EquipmentItem, $$EquipmentItemsTableReferences),
      EquipmentItem,
      PrefetchHooks Function({
        bool grinderSettingLogsRefs,
        bool maintenanceTasksRefs,
      })
    >;
typedef $$AppSettingsTableCreateCompanionBuilder =
    AppSettingsCompanion Function({
      Value<int> id,
      Value<String> themePref,
      Value<String> weightUnit,
      Value<String> tempUnit,
      Value<bool> notificationsEnabled,
      Value<bool> onboardingCompleted,
      Value<bool> digestEnabled,
      Value<int> digestHour,
      Value<double> lowStockThresholdGrams,
      Value<int> freshnessAlertDays,
    });
typedef $$AppSettingsTableUpdateCompanionBuilder =
    AppSettingsCompanion Function({
      Value<int> id,
      Value<String> themePref,
      Value<String> weightUnit,
      Value<String> tempUnit,
      Value<bool> notificationsEnabled,
      Value<bool> onboardingCompleted,
      Value<bool> digestEnabled,
      Value<int> digestHour,
      Value<double> lowStockThresholdGrams,
      Value<int> freshnessAlertDays,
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

  ColumnFilters<bool> get digestEnabled => $composableBuilder(
    column: $table.digestEnabled,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get digestHour => $composableBuilder(
    column: $table.digestHour,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get lowStockThresholdGrams => $composableBuilder(
    column: $table.lowStockThresholdGrams,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get freshnessAlertDays => $composableBuilder(
    column: $table.freshnessAlertDays,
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

  ColumnOrderings<bool> get digestEnabled => $composableBuilder(
    column: $table.digestEnabled,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get digestHour => $composableBuilder(
    column: $table.digestHour,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get lowStockThresholdGrams => $composableBuilder(
    column: $table.lowStockThresholdGrams,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get freshnessAlertDays => $composableBuilder(
    column: $table.freshnessAlertDays,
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

  GeneratedColumn<bool> get digestEnabled => $composableBuilder(
    column: $table.digestEnabled,
    builder: (column) => column,
  );

  GeneratedColumn<int> get digestHour => $composableBuilder(
    column: $table.digestHour,
    builder: (column) => column,
  );

  GeneratedColumn<double> get lowStockThresholdGrams => $composableBuilder(
    column: $table.lowStockThresholdGrams,
    builder: (column) => column,
  );

  GeneratedColumn<int> get freshnessAlertDays => $composableBuilder(
    column: $table.freshnessAlertDays,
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
                Value<bool> digestEnabled = const Value.absent(),
                Value<int> digestHour = const Value.absent(),
                Value<double> lowStockThresholdGrams = const Value.absent(),
                Value<int> freshnessAlertDays = const Value.absent(),
              }) => AppSettingsCompanion(
                id: id,
                themePref: themePref,
                weightUnit: weightUnit,
                tempUnit: tempUnit,
                notificationsEnabled: notificationsEnabled,
                onboardingCompleted: onboardingCompleted,
                digestEnabled: digestEnabled,
                digestHour: digestHour,
                lowStockThresholdGrams: lowStockThresholdGrams,
                freshnessAlertDays: freshnessAlertDays,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> themePref = const Value.absent(),
                Value<String> weightUnit = const Value.absent(),
                Value<String> tempUnit = const Value.absent(),
                Value<bool> notificationsEnabled = const Value.absent(),
                Value<bool> onboardingCompleted = const Value.absent(),
                Value<bool> digestEnabled = const Value.absent(),
                Value<int> digestHour = const Value.absent(),
                Value<double> lowStockThresholdGrams = const Value.absent(),
                Value<int> freshnessAlertDays = const Value.absent(),
              }) => AppSettingsCompanion.insert(
                id: id,
                themePref: themePref,
                weightUnit: weightUnit,
                tempUnit: tempUnit,
                notificationsEnabled: notificationsEnabled,
                onboardingCompleted: onboardingCompleted,
                digestEnabled: digestEnabled,
                digestHour: digestHour,
                lowStockThresholdGrams: lowStockThresholdGrams,
                freshnessAlertDays: freshnessAlertDays,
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
typedef $$ExtractionReadingsTableCreateCompanionBuilder =
    ExtractionReadingsCompanion Function({
      Value<int> id,
      Value<int?> brewId,
      Value<int?> beanId,
      required DateTime measuredAt,
      required double doseGrams,
      required double yieldGrams,
      required double tdsPercent,
      Value<double?> waterTempC,
      Value<String?> grindSetting,
      Value<String?> notes,
      required DateTime createdAt,
      required DateTime updatedAt,
    });
typedef $$ExtractionReadingsTableUpdateCompanionBuilder =
    ExtractionReadingsCompanion Function({
      Value<int> id,
      Value<int?> brewId,
      Value<int?> beanId,
      Value<DateTime> measuredAt,
      Value<double> doseGrams,
      Value<double> yieldGrams,
      Value<double> tdsPercent,
      Value<double?> waterTempC,
      Value<String?> grindSetting,
      Value<String?> notes,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });

final class $$ExtractionReadingsTableReferences
    extends
        BaseReferences<
          _$BrewLogDatabase,
          $ExtractionReadingsTable,
          ExtractionReading
        > {
  $$ExtractionReadingsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $BrewSessionsTable _brewIdTable(_$BrewLogDatabase db) => db
      .brewSessions
      .createAlias('extraction_readings__brew_id__brew_sessions__id');

  $$BrewSessionsTableProcessedTableManager? get brewId {
    final $_column = $_itemColumn<int>('brew_id');
    if ($_column == null) return null;
    final manager = $$BrewSessionsTableTableManager(
      $_db,
      $_db.brewSessions,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_brewIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $CoffeeBeansTable _beanIdTable(_$BrewLogDatabase db) => db.coffeeBeans
      .createAlias('extraction_readings__bean_id__coffee_beans__id');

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
}

class $$ExtractionReadingsTableFilterComposer
    extends Composer<_$BrewLogDatabase, $ExtractionReadingsTable> {
  $$ExtractionReadingsTableFilterComposer({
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

  ColumnFilters<DateTime> get measuredAt => $composableBuilder(
    column: $table.measuredAt,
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

  ColumnFilters<double> get tdsPercent => $composableBuilder(
    column: $table.tdsPercent,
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

  $$BrewSessionsTableFilterComposer get brewId {
    final $$BrewSessionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.brewId,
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
}

class $$ExtractionReadingsTableOrderingComposer
    extends Composer<_$BrewLogDatabase, $ExtractionReadingsTable> {
  $$ExtractionReadingsTableOrderingComposer({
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

  ColumnOrderings<DateTime> get measuredAt => $composableBuilder(
    column: $table.measuredAt,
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

  ColumnOrderings<double> get tdsPercent => $composableBuilder(
    column: $table.tdsPercent,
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

  $$BrewSessionsTableOrderingComposer get brewId {
    final $$BrewSessionsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.brewId,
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
}

class $$ExtractionReadingsTableAnnotationComposer
    extends Composer<_$BrewLogDatabase, $ExtractionReadingsTable> {
  $$ExtractionReadingsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get measuredAt => $composableBuilder(
    column: $table.measuredAt,
    builder: (column) => column,
  );

  GeneratedColumn<double> get doseGrams =>
      $composableBuilder(column: $table.doseGrams, builder: (column) => column);

  GeneratedColumn<double> get yieldGrams => $composableBuilder(
    column: $table.yieldGrams,
    builder: (column) => column,
  );

  GeneratedColumn<double> get tdsPercent => $composableBuilder(
    column: $table.tdsPercent,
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

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $$BrewSessionsTableAnnotationComposer get brewId {
    final $$BrewSessionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.brewId,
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
}

class $$ExtractionReadingsTableTableManager
    extends
        RootTableManager<
          _$BrewLogDatabase,
          $ExtractionReadingsTable,
          ExtractionReading,
          $$ExtractionReadingsTableFilterComposer,
          $$ExtractionReadingsTableOrderingComposer,
          $$ExtractionReadingsTableAnnotationComposer,
          $$ExtractionReadingsTableCreateCompanionBuilder,
          $$ExtractionReadingsTableUpdateCompanionBuilder,
          (ExtractionReading, $$ExtractionReadingsTableReferences),
          ExtractionReading,
          PrefetchHooks Function({bool brewId, bool beanId})
        > {
  $$ExtractionReadingsTableTableManager(
    _$BrewLogDatabase db,
    $ExtractionReadingsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ExtractionReadingsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ExtractionReadingsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ExtractionReadingsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int?> brewId = const Value.absent(),
                Value<int?> beanId = const Value.absent(),
                Value<DateTime> measuredAt = const Value.absent(),
                Value<double> doseGrams = const Value.absent(),
                Value<double> yieldGrams = const Value.absent(),
                Value<double> tdsPercent = const Value.absent(),
                Value<double?> waterTempC = const Value.absent(),
                Value<String?> grindSetting = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => ExtractionReadingsCompanion(
                id: id,
                brewId: brewId,
                beanId: beanId,
                measuredAt: measuredAt,
                doseGrams: doseGrams,
                yieldGrams: yieldGrams,
                tdsPercent: tdsPercent,
                waterTempC: waterTempC,
                grindSetting: grindSetting,
                notes: notes,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int?> brewId = const Value.absent(),
                Value<int?> beanId = const Value.absent(),
                required DateTime measuredAt,
                required double doseGrams,
                required double yieldGrams,
                required double tdsPercent,
                Value<double?> waterTempC = const Value.absent(),
                Value<String?> grindSetting = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
              }) => ExtractionReadingsCompanion.insert(
                id: id,
                brewId: brewId,
                beanId: beanId,
                measuredAt: measuredAt,
                doseGrams: doseGrams,
                yieldGrams: yieldGrams,
                tdsPercent: tdsPercent,
                waterTempC: waterTempC,
                grindSetting: grindSetting,
                notes: notes,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ExtractionReadingsTable, ExtractionReading>(
                    table,
                  ),
                  $$ExtractionReadingsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({brewId = false, beanId = false}) {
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
                    if (brewId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.brewId,
                        referencedTable: $$ExtractionReadingsTableReferences
                            ._brewIdTable(db),
                        referencedColumn: $$ExtractionReadingsTableReferences
                            ._brewIdTable(db)
                            .id,
                      ) as T;
                    }
                    if (beanId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.beanId,
                        referencedTable: $$ExtractionReadingsTableReferences
                            ._beanIdTable(db),
                        referencedColumn: $$ExtractionReadingsTableReferences
                            ._beanIdTable(db)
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

typedef $$ExtractionReadingsTableProcessedTableManager =
    ProcessedTableManager<
      _$BrewLogDatabase,
      $ExtractionReadingsTable,
      ExtractionReading,
      $$ExtractionReadingsTableFilterComposer,
      $$ExtractionReadingsTableOrderingComposer,
      $$ExtractionReadingsTableAnnotationComposer,
      $$ExtractionReadingsTableCreateCompanionBuilder,
      $$ExtractionReadingsTableUpdateCompanionBuilder,
      (ExtractionReading, $$ExtractionReadingsTableReferences),
      ExtractionReading,
      PrefetchHooks Function({bool brewId, bool beanId})
    >;
typedef $$GrinderSettingLogsTableCreateCompanionBuilder =
    GrinderSettingLogsCompanion Function({
      Value<int> id,
      Value<int?> beanId,
      Value<int?> methodId,
      Value<int?> equipmentId,
      required String settingLabel,
      Value<double?> settingValue,
      Value<bool> dialedIn,
      Value<double?> rating,
      Value<String?> notes,
      required DateTime loggedAt,
      required DateTime createdAt,
      required DateTime updatedAt,
    });
typedef $$GrinderSettingLogsTableUpdateCompanionBuilder =
    GrinderSettingLogsCompanion Function({
      Value<int> id,
      Value<int?> beanId,
      Value<int?> methodId,
      Value<int?> equipmentId,
      Value<String> settingLabel,
      Value<double?> settingValue,
      Value<bool> dialedIn,
      Value<double?> rating,
      Value<String?> notes,
      Value<DateTime> loggedAt,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });

final class $$GrinderSettingLogsTableReferences
    extends
        BaseReferences<
          _$BrewLogDatabase,
          $GrinderSettingLogsTable,
          GrinderSettingLog
        > {
  $$GrinderSettingLogsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $CoffeeBeansTable _beanIdTable(_$BrewLogDatabase db) => db.coffeeBeans
      .createAlias('grinder_setting_logs__bean_id__coffee_beans__id');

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

  static $BrewMethodsTable _methodIdTable(_$BrewLogDatabase db) => db
      .brewMethods
      .createAlias('grinder_setting_logs__method_id__brew_methods__id');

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

  static $EquipmentItemsTable _equipmentIdTable(_$BrewLogDatabase db) => db
      .equipmentItems
      .createAlias('grinder_setting_logs__equipment_id__equipment_items__id');

  $$EquipmentItemsTableProcessedTableManager? get equipmentId {
    final $_column = $_itemColumn<int>('equipment_id');
    if ($_column == null) return null;
    final manager = $$EquipmentItemsTableTableManager(
      $_db,
      $_db.equipmentItems,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_equipmentIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$GrinderSettingLogsTableFilterComposer
    extends Composer<_$BrewLogDatabase, $GrinderSettingLogsTable> {
  $$GrinderSettingLogsTableFilterComposer({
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

  ColumnFilters<String> get settingLabel => $composableBuilder(
    column: $table.settingLabel,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get settingValue => $composableBuilder(
    column: $table.settingValue,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get dialedIn => $composableBuilder(
    column: $table.dialedIn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get rating => $composableBuilder(
    column: $table.rating,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get loggedAt => $composableBuilder(
    column: $table.loggedAt,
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

  $$EquipmentItemsTableFilterComposer get equipmentId {
    final $$EquipmentItemsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.equipmentId,
      referencedTable: $db.equipmentItems,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EquipmentItemsTableFilterComposer(
            $db: $db,
            $table: $db.equipmentItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$GrinderSettingLogsTableOrderingComposer
    extends Composer<_$BrewLogDatabase, $GrinderSettingLogsTable> {
  $$GrinderSettingLogsTableOrderingComposer({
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

  ColumnOrderings<String> get settingLabel => $composableBuilder(
    column: $table.settingLabel,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get settingValue => $composableBuilder(
    column: $table.settingValue,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get dialedIn => $composableBuilder(
    column: $table.dialedIn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get rating => $composableBuilder(
    column: $table.rating,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get loggedAt => $composableBuilder(
    column: $table.loggedAt,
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

  $$EquipmentItemsTableOrderingComposer get equipmentId {
    final $$EquipmentItemsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.equipmentId,
      referencedTable: $db.equipmentItems,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EquipmentItemsTableOrderingComposer(
            $db: $db,
            $table: $db.equipmentItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$GrinderSettingLogsTableAnnotationComposer
    extends Composer<_$BrewLogDatabase, $GrinderSettingLogsTable> {
  $$GrinderSettingLogsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get settingLabel => $composableBuilder(
    column: $table.settingLabel,
    builder: (column) => column,
  );

  GeneratedColumn<double> get settingValue => $composableBuilder(
    column: $table.settingValue,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get dialedIn =>
      $composableBuilder(column: $table.dialedIn, builder: (column) => column);

  GeneratedColumn<double> get rating =>
      $composableBuilder(column: $table.rating, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<DateTime> get loggedAt =>
      $composableBuilder(column: $table.loggedAt, builder: (column) => column);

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

  $$EquipmentItemsTableAnnotationComposer get equipmentId {
    final $$EquipmentItemsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.equipmentId,
      referencedTable: $db.equipmentItems,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EquipmentItemsTableAnnotationComposer(
            $db: $db,
            $table: $db.equipmentItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$GrinderSettingLogsTableTableManager
    extends
        RootTableManager<
          _$BrewLogDatabase,
          $GrinderSettingLogsTable,
          GrinderSettingLog,
          $$GrinderSettingLogsTableFilterComposer,
          $$GrinderSettingLogsTableOrderingComposer,
          $$GrinderSettingLogsTableAnnotationComposer,
          $$GrinderSettingLogsTableCreateCompanionBuilder,
          $$GrinderSettingLogsTableUpdateCompanionBuilder,
          (GrinderSettingLog, $$GrinderSettingLogsTableReferences),
          GrinderSettingLog,
          PrefetchHooks Function({bool beanId, bool methodId, bool equipmentId})
        > {
  $$GrinderSettingLogsTableTableManager(
    _$BrewLogDatabase db,
    $GrinderSettingLogsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$GrinderSettingLogsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$GrinderSettingLogsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$GrinderSettingLogsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int?> beanId = const Value.absent(),
                Value<int?> methodId = const Value.absent(),
                Value<int?> equipmentId = const Value.absent(),
                Value<String> settingLabel = const Value.absent(),
                Value<double?> settingValue = const Value.absent(),
                Value<bool> dialedIn = const Value.absent(),
                Value<double?> rating = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<DateTime> loggedAt = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => GrinderSettingLogsCompanion(
                id: id,
                beanId: beanId,
                methodId: methodId,
                equipmentId: equipmentId,
                settingLabel: settingLabel,
                settingValue: settingValue,
                dialedIn: dialedIn,
                rating: rating,
                notes: notes,
                loggedAt: loggedAt,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int?> beanId = const Value.absent(),
                Value<int?> methodId = const Value.absent(),
                Value<int?> equipmentId = const Value.absent(),
                required String settingLabel,
                Value<double?> settingValue = const Value.absent(),
                Value<bool> dialedIn = const Value.absent(),
                Value<double?> rating = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                required DateTime loggedAt,
                required DateTime createdAt,
                required DateTime updatedAt,
              }) => GrinderSettingLogsCompanion.insert(
                id: id,
                beanId: beanId,
                methodId: methodId,
                equipmentId: equipmentId,
                settingLabel: settingLabel,
                settingValue: settingValue,
                dialedIn: dialedIn,
                rating: rating,
                notes: notes,
                loggedAt: loggedAt,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$GrinderSettingLogsTable, GrinderSettingLog>(
                    table,
                  ),
                  $$GrinderSettingLogsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({beanId = false, methodId = false, equipmentId = false}) {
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
                        if (beanId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.beanId,
                            referencedTable: $$GrinderSettingLogsTableReferences
                                ._beanIdTable(db),
                            referencedColumn:
                                $$GrinderSettingLogsTableReferences
                                    ._beanIdTable(db)
                                    .id,
                          ) as T;
                        }
                        if (methodId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.methodId,
                            referencedTable: $$GrinderSettingLogsTableReferences
                                ._methodIdTable(db),
                            referencedColumn:
                                $$GrinderSettingLogsTableReferences
                                    ._methodIdTable(db)
                                    .id,
                          ) as T;
                        }
                        if (equipmentId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.equipmentId,
                            referencedTable: $$GrinderSettingLogsTableReferences
                                ._equipmentIdTable(db),
                            referencedColumn:
                                $$GrinderSettingLogsTableReferences
                                    ._equipmentIdTable(db)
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

typedef $$GrinderSettingLogsTableProcessedTableManager =
    ProcessedTableManager<
      _$BrewLogDatabase,
      $GrinderSettingLogsTable,
      GrinderSettingLog,
      $$GrinderSettingLogsTableFilterComposer,
      $$GrinderSettingLogsTableOrderingComposer,
      $$GrinderSettingLogsTableAnnotationComposer,
      $$GrinderSettingLogsTableCreateCompanionBuilder,
      $$GrinderSettingLogsTableUpdateCompanionBuilder,
      (GrinderSettingLog, $$GrinderSettingLogsTableReferences),
      GrinderSettingLog,
      PrefetchHooks Function({bool beanId, bool methodId, bool equipmentId})
    >;
typedef $$WaterRecipesTableCreateCompanionBuilder =
    WaterRecipesCompanion Function({
      Value<int> id,
      required String name,
      Value<double> volumeMl,
      Value<double> epsomGrams,
      Value<double> gypsumGrams,
      Value<double> bakingSodaGrams,
      Value<double> calciumChlorideGrams,
      Value<double> magnesiumChlorideGrams,
      Value<double> potassiumBicarbonateGrams,
      Value<String?> notes,
      required DateTime createdAt,
      required DateTime updatedAt,
    });
typedef $$WaterRecipesTableUpdateCompanionBuilder =
    WaterRecipesCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<double> volumeMl,
      Value<double> epsomGrams,
      Value<double> gypsumGrams,
      Value<double> bakingSodaGrams,
      Value<double> calciumChlorideGrams,
      Value<double> magnesiumChlorideGrams,
      Value<double> potassiumBicarbonateGrams,
      Value<String?> notes,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });

class $$WaterRecipesTableFilterComposer
    extends Composer<_$BrewLogDatabase, $WaterRecipesTable> {
  $$WaterRecipesTableFilterComposer({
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

  ColumnFilters<double> get volumeMl => $composableBuilder(
    column: $table.volumeMl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get epsomGrams => $composableBuilder(
    column: $table.epsomGrams,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get gypsumGrams => $composableBuilder(
    column: $table.gypsumGrams,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get bakingSodaGrams => $composableBuilder(
    column: $table.bakingSodaGrams,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get calciumChlorideGrams => $composableBuilder(
    column: $table.calciumChlorideGrams,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get magnesiumChlorideGrams => $composableBuilder(
    column: $table.magnesiumChlorideGrams,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get potassiumBicarbonateGrams => $composableBuilder(
    column: $table.potassiumBicarbonateGrams,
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

class $$WaterRecipesTableOrderingComposer
    extends Composer<_$BrewLogDatabase, $WaterRecipesTable> {
  $$WaterRecipesTableOrderingComposer({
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

  ColumnOrderings<double> get volumeMl => $composableBuilder(
    column: $table.volumeMl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get epsomGrams => $composableBuilder(
    column: $table.epsomGrams,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get gypsumGrams => $composableBuilder(
    column: $table.gypsumGrams,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get bakingSodaGrams => $composableBuilder(
    column: $table.bakingSodaGrams,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get calciumChlorideGrams => $composableBuilder(
    column: $table.calciumChlorideGrams,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get magnesiumChlorideGrams => $composableBuilder(
    column: $table.magnesiumChlorideGrams,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get potassiumBicarbonateGrams => $composableBuilder(
    column: $table.potassiumBicarbonateGrams,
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

class $$WaterRecipesTableAnnotationComposer
    extends Composer<_$BrewLogDatabase, $WaterRecipesTable> {
  $$WaterRecipesTableAnnotationComposer({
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

  GeneratedColumn<double> get volumeMl =>
      $composableBuilder(column: $table.volumeMl, builder: (column) => column);

  GeneratedColumn<double> get epsomGrams => $composableBuilder(
    column: $table.epsomGrams,
    builder: (column) => column,
  );

  GeneratedColumn<double> get gypsumGrams => $composableBuilder(
    column: $table.gypsumGrams,
    builder: (column) => column,
  );

  GeneratedColumn<double> get bakingSodaGrams => $composableBuilder(
    column: $table.bakingSodaGrams,
    builder: (column) => column,
  );

  GeneratedColumn<double> get calciumChlorideGrams => $composableBuilder(
    column: $table.calciumChlorideGrams,
    builder: (column) => column,
  );

  GeneratedColumn<double> get magnesiumChlorideGrams => $composableBuilder(
    column: $table.magnesiumChlorideGrams,
    builder: (column) => column,
  );

  GeneratedColumn<double> get potassiumBicarbonateGrams => $composableBuilder(
    column: $table.potassiumBicarbonateGrams,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$WaterRecipesTableTableManager
    extends
        RootTableManager<
          _$BrewLogDatabase,
          $WaterRecipesTable,
          WaterRecipe,
          $$WaterRecipesTableFilterComposer,
          $$WaterRecipesTableOrderingComposer,
          $$WaterRecipesTableAnnotationComposer,
          $$WaterRecipesTableCreateCompanionBuilder,
          $$WaterRecipesTableUpdateCompanionBuilder,
          (
            WaterRecipe,
            BaseReferences<_$BrewLogDatabase, $WaterRecipesTable, WaterRecipe>,
          ),
          WaterRecipe,
          PrefetchHooks Function()
        > {
  $$WaterRecipesTableTableManager(
    _$BrewLogDatabase db,
    $WaterRecipesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$WaterRecipesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$WaterRecipesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$WaterRecipesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<double> volumeMl = const Value.absent(),
                Value<double> epsomGrams = const Value.absent(),
                Value<double> gypsumGrams = const Value.absent(),
                Value<double> bakingSodaGrams = const Value.absent(),
                Value<double> calciumChlorideGrams = const Value.absent(),
                Value<double> magnesiumChlorideGrams = const Value.absent(),
                Value<double> potassiumBicarbonateGrams = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => WaterRecipesCompanion(
                id: id,
                name: name,
                volumeMl: volumeMl,
                epsomGrams: epsomGrams,
                gypsumGrams: gypsumGrams,
                bakingSodaGrams: bakingSodaGrams,
                calciumChlorideGrams: calciumChlorideGrams,
                magnesiumChlorideGrams: magnesiumChlorideGrams,
                potassiumBicarbonateGrams: potassiumBicarbonateGrams,
                notes: notes,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                Value<double> volumeMl = const Value.absent(),
                Value<double> epsomGrams = const Value.absent(),
                Value<double> gypsumGrams = const Value.absent(),
                Value<double> bakingSodaGrams = const Value.absent(),
                Value<double> calciumChlorideGrams = const Value.absent(),
                Value<double> magnesiumChlorideGrams = const Value.absent(),
                Value<double> potassiumBicarbonateGrams = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
              }) => WaterRecipesCompanion.insert(
                id: id,
                name: name,
                volumeMl: volumeMl,
                epsomGrams: epsomGrams,
                gypsumGrams: gypsumGrams,
                bakingSodaGrams: bakingSodaGrams,
                calciumChlorideGrams: calciumChlorideGrams,
                magnesiumChlorideGrams: magnesiumChlorideGrams,
                potassiumBicarbonateGrams: potassiumBicarbonateGrams,
                notes: notes,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$WaterRecipesTable, WaterRecipe>(table),
                  BaseReferences<
                    _$BrewLogDatabase,
                    $WaterRecipesTable,
                    WaterRecipe
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$WaterRecipesTableProcessedTableManager =
    ProcessedTableManager<
      _$BrewLogDatabase,
      $WaterRecipesTable,
      WaterRecipe,
      $$WaterRecipesTableFilterComposer,
      $$WaterRecipesTableOrderingComposer,
      $$WaterRecipesTableAnnotationComposer,
      $$WaterRecipesTableCreateCompanionBuilder,
      $$WaterRecipesTableUpdateCompanionBuilder,
      (
        WaterRecipe,
        BaseReferences<_$BrewLogDatabase, $WaterRecipesTable, WaterRecipe>,
      ),
      WaterRecipe,
      PrefetchHooks Function()
    >;
typedef $$TimerStepsTableCreateCompanionBuilder = TimerStepsCompanion Function({
  Value<int> id,
  Value<int?> methodId,
  Value<int?> recipeId,
  required String title,
  Value<String?> instruction,
  required int durationSeconds,
  Value<double?> targetWaterGrams,
  Value<int> sortOrder,
  required DateTime createdAt,
  required DateTime updatedAt,
});
typedef $$TimerStepsTableUpdateCompanionBuilder = TimerStepsCompanion Function({
  Value<int> id,
  Value<int?> methodId,
  Value<int?> recipeId,
  Value<String> title,
  Value<String?> instruction,
  Value<int> durationSeconds,
  Value<double?> targetWaterGrams,
  Value<int> sortOrder,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
});

final class $$TimerStepsTableReferences
    extends BaseReferences<_$BrewLogDatabase, $TimerStepsTable, TimerStep> {
  $$TimerStepsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $BrewMethodsTable _methodIdTable(_$BrewLogDatabase db) =>
      db.brewMethods.createAlias('timer_steps__method_id__brew_methods__id');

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

  static $BrewRecipesTable _recipeIdTable(_$BrewLogDatabase db) =>
      db.brewRecipes.createAlias('timer_steps__recipe_id__brew_recipes__id');

  $$BrewRecipesTableProcessedTableManager? get recipeId {
    final $_column = $_itemColumn<int>('recipe_id');
    if ($_column == null) return null;
    final manager = $$BrewRecipesTableTableManager(
      $_db,
      $_db.brewRecipes,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_recipeIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$TimerStepsTableFilterComposer
    extends Composer<_$BrewLogDatabase, $TimerStepsTable> {
  $$TimerStepsTableFilterComposer({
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

  ColumnFilters<String> get instruction => $composableBuilder(
    column: $table.instruction,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get durationSeconds => $composableBuilder(
    column: $table.durationSeconds,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get targetWaterGrams => $composableBuilder(
    column: $table.targetWaterGrams,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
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

  $$BrewRecipesTableFilterComposer get recipeId {
    final $$BrewRecipesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.recipeId,
      referencedTable: $db.brewRecipes,
      getReferencedColumn: (t) => t.id,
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
    return composer;
  }
}

class $$TimerStepsTableOrderingComposer
    extends Composer<_$BrewLogDatabase, $TimerStepsTable> {
  $$TimerStepsTableOrderingComposer({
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

  ColumnOrderings<String> get instruction => $composableBuilder(
    column: $table.instruction,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get durationSeconds => $composableBuilder(
    column: $table.durationSeconds,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get targetWaterGrams => $composableBuilder(
    column: $table.targetWaterGrams,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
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

  $$BrewRecipesTableOrderingComposer get recipeId {
    final $$BrewRecipesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.recipeId,
      referencedTable: $db.brewRecipes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BrewRecipesTableOrderingComposer(
            $db: $db,
            $table: $db.brewRecipes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TimerStepsTableAnnotationComposer
    extends Composer<_$BrewLogDatabase, $TimerStepsTable> {
  $$TimerStepsTableAnnotationComposer({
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

  GeneratedColumn<String> get instruction => $composableBuilder(
    column: $table.instruction,
    builder: (column) => column,
  );

  GeneratedColumn<int> get durationSeconds => $composableBuilder(
    column: $table.durationSeconds,
    builder: (column) => column,
  );

  GeneratedColumn<double> get targetWaterGrams => $composableBuilder(
    column: $table.targetWaterGrams,
    builder: (column) => column,
  );

  GeneratedColumn<int> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => column);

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

  $$BrewRecipesTableAnnotationComposer get recipeId {
    final $$BrewRecipesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.recipeId,
      referencedTable: $db.brewRecipes,
      getReferencedColumn: (t) => t.id,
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
    return composer;
  }
}

class $$TimerStepsTableTableManager
    extends
        RootTableManager<
          _$BrewLogDatabase,
          $TimerStepsTable,
          TimerStep,
          $$TimerStepsTableFilterComposer,
          $$TimerStepsTableOrderingComposer,
          $$TimerStepsTableAnnotationComposer,
          $$TimerStepsTableCreateCompanionBuilder,
          $$TimerStepsTableUpdateCompanionBuilder,
          (TimerStep, $$TimerStepsTableReferences),
          TimerStep,
          PrefetchHooks Function({bool methodId, bool recipeId})
        > {
  $$TimerStepsTableTableManager(_$BrewLogDatabase db, $TimerStepsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TimerStepsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TimerStepsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TimerStepsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int?> methodId = const Value.absent(),
                Value<int?> recipeId = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String?> instruction = const Value.absent(),
                Value<int> durationSeconds = const Value.absent(),
                Value<double?> targetWaterGrams = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => TimerStepsCompanion(
                id: id,
                methodId: methodId,
                recipeId: recipeId,
                title: title,
                instruction: instruction,
                durationSeconds: durationSeconds,
                targetWaterGrams: targetWaterGrams,
                sortOrder: sortOrder,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int?> methodId = const Value.absent(),
                Value<int?> recipeId = const Value.absent(),
                required String title,
                Value<String?> instruction = const Value.absent(),
                required int durationSeconds,
                Value<double?> targetWaterGrams = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
              }) => TimerStepsCompanion.insert(
                id: id,
                methodId: methodId,
                recipeId: recipeId,
                title: title,
                instruction: instruction,
                durationSeconds: durationSeconds,
                targetWaterGrams: targetWaterGrams,
                sortOrder: sortOrder,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$TimerStepsTable, TimerStep>(table),
                  $$TimerStepsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({methodId = false, recipeId = false}) {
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
                        referencedTable: $$TimerStepsTableReferences
                            ._methodIdTable(db),
                        referencedColumn: $$TimerStepsTableReferences
                            ._methodIdTable(db)
                            .id,
                      ) as T;
                    }
                    if (recipeId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.recipeId,
                        referencedTable: $$TimerStepsTableReferences
                            ._recipeIdTable(db),
                        referencedColumn: $$TimerStepsTableReferences
                            ._recipeIdTable(db)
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

typedef $$TimerStepsTableProcessedTableManager =
    ProcessedTableManager<
      _$BrewLogDatabase,
      $TimerStepsTable,
      TimerStep,
      $$TimerStepsTableFilterComposer,
      $$TimerStepsTableOrderingComposer,
      $$TimerStepsTableAnnotationComposer,
      $$TimerStepsTableCreateCompanionBuilder,
      $$TimerStepsTableUpdateCompanionBuilder,
      (TimerStep, $$TimerStepsTableReferences),
      TimerStep,
      PrefetchHooks Function({bool methodId, bool recipeId})
    >;
typedef $$TimerLapsTableCreateCompanionBuilder = TimerLapsCompanion Function({
  Value<int> id,
  Value<int?> brewId,
  required String sessionLabel,
  required String stepTitle,
  required int splitSeconds,
  required int totalSeconds,
  required DateTime recordedAt,
  required DateTime createdAt,
});
typedef $$TimerLapsTableUpdateCompanionBuilder = TimerLapsCompanion Function({
  Value<int> id,
  Value<int?> brewId,
  Value<String> sessionLabel,
  Value<String> stepTitle,
  Value<int> splitSeconds,
  Value<int> totalSeconds,
  Value<DateTime> recordedAt,
  Value<DateTime> createdAt,
});

final class $$TimerLapsTableReferences
    extends BaseReferences<_$BrewLogDatabase, $TimerLapsTable, TimerLap> {
  $$TimerLapsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $BrewSessionsTable _brewIdTable(_$BrewLogDatabase db) =>
      db.brewSessions.createAlias('timer_laps__brew_id__brew_sessions__id');

  $$BrewSessionsTableProcessedTableManager? get brewId {
    final $_column = $_itemColumn<int>('brew_id');
    if ($_column == null) return null;
    final manager = $$BrewSessionsTableTableManager(
      $_db,
      $_db.brewSessions,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_brewIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$TimerLapsTableFilterComposer
    extends Composer<_$BrewLogDatabase, $TimerLapsTable> {
  $$TimerLapsTableFilterComposer({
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

  ColumnFilters<String> get sessionLabel => $composableBuilder(
    column: $table.sessionLabel,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get stepTitle => $composableBuilder(
    column: $table.stepTitle,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get splitSeconds => $composableBuilder(
    column: $table.splitSeconds,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get totalSeconds => $composableBuilder(
    column: $table.totalSeconds,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get recordedAt => $composableBuilder(
    column: $table.recordedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  $$BrewSessionsTableFilterComposer get brewId {
    final $$BrewSessionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.brewId,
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

class $$TimerLapsTableOrderingComposer
    extends Composer<_$BrewLogDatabase, $TimerLapsTable> {
  $$TimerLapsTableOrderingComposer({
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

  ColumnOrderings<String> get sessionLabel => $composableBuilder(
    column: $table.sessionLabel,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get stepTitle => $composableBuilder(
    column: $table.stepTitle,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get splitSeconds => $composableBuilder(
    column: $table.splitSeconds,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get totalSeconds => $composableBuilder(
    column: $table.totalSeconds,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get recordedAt => $composableBuilder(
    column: $table.recordedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$BrewSessionsTableOrderingComposer get brewId {
    final $$BrewSessionsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.brewId,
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

class $$TimerLapsTableAnnotationComposer
    extends Composer<_$BrewLogDatabase, $TimerLapsTable> {
  $$TimerLapsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get sessionLabel => $composableBuilder(
    column: $table.sessionLabel,
    builder: (column) => column,
  );

  GeneratedColumn<String> get stepTitle =>
      $composableBuilder(column: $table.stepTitle, builder: (column) => column);

  GeneratedColumn<int> get splitSeconds => $composableBuilder(
    column: $table.splitSeconds,
    builder: (column) => column,
  );

  GeneratedColumn<int> get totalSeconds => $composableBuilder(
    column: $table.totalSeconds,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get recordedAt => $composableBuilder(
    column: $table.recordedAt,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$BrewSessionsTableAnnotationComposer get brewId {
    final $$BrewSessionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.brewId,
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

class $$TimerLapsTableTableManager
    extends
        RootTableManager<
          _$BrewLogDatabase,
          $TimerLapsTable,
          TimerLap,
          $$TimerLapsTableFilterComposer,
          $$TimerLapsTableOrderingComposer,
          $$TimerLapsTableAnnotationComposer,
          $$TimerLapsTableCreateCompanionBuilder,
          $$TimerLapsTableUpdateCompanionBuilder,
          (TimerLap, $$TimerLapsTableReferences),
          TimerLap,
          PrefetchHooks Function({bool brewId})
        > {
  $$TimerLapsTableTableManager(_$BrewLogDatabase db, $TimerLapsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TimerLapsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TimerLapsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TimerLapsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int?> brewId = const Value.absent(),
                Value<String> sessionLabel = const Value.absent(),
                Value<String> stepTitle = const Value.absent(),
                Value<int> splitSeconds = const Value.absent(),
                Value<int> totalSeconds = const Value.absent(),
                Value<DateTime> recordedAt = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => TimerLapsCompanion(
                id: id,
                brewId: brewId,
                sessionLabel: sessionLabel,
                stepTitle: stepTitle,
                splitSeconds: splitSeconds,
                totalSeconds: totalSeconds,
                recordedAt: recordedAt,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int?> brewId = const Value.absent(),
                required String sessionLabel,
                required String stepTitle,
                required int splitSeconds,
                required int totalSeconds,
                required DateTime recordedAt,
                required DateTime createdAt,
              }) => TimerLapsCompanion.insert(
                id: id,
                brewId: brewId,
                sessionLabel: sessionLabel,
                stepTitle: stepTitle,
                splitSeconds: splitSeconds,
                totalSeconds: totalSeconds,
                recordedAt: recordedAt,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$TimerLapsTable, TimerLap>(table),
                  $$TimerLapsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({brewId = false}) {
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
                    if (brewId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.brewId,
                        referencedTable: $$TimerLapsTableReferences
                            ._brewIdTable(db),
                        referencedColumn: $$TimerLapsTableReferences
                            ._brewIdTable(db)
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

typedef $$TimerLapsTableProcessedTableManager =
    ProcessedTableManager<
      _$BrewLogDatabase,
      $TimerLapsTable,
      TimerLap,
      $$TimerLapsTableFilterComposer,
      $$TimerLapsTableOrderingComposer,
      $$TimerLapsTableAnnotationComposer,
      $$TimerLapsTableCreateCompanionBuilder,
      $$TimerLapsTableUpdateCompanionBuilder,
      (TimerLap, $$TimerLapsTableReferences),
      TimerLap,
      PrefetchHooks Function({bool brewId})
    >;
typedef $$FlavourEntriesTableCreateCompanionBuilder =
    FlavourEntriesCompanion Function({
      Value<int> id,
      Value<int?> brewId,
      Value<int?> beanId,
      required String category,
      required String descriptor,
      Value<double> intensity,
      Value<String?> notes,
      required DateTime tastedAt,
      required DateTime createdAt,
      required DateTime updatedAt,
    });
typedef $$FlavourEntriesTableUpdateCompanionBuilder =
    FlavourEntriesCompanion Function({
      Value<int> id,
      Value<int?> brewId,
      Value<int?> beanId,
      Value<String> category,
      Value<String> descriptor,
      Value<double> intensity,
      Value<String?> notes,
      Value<DateTime> tastedAt,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });

final class $$FlavourEntriesTableReferences
    extends
        BaseReferences<_$BrewLogDatabase, $FlavourEntriesTable, FlavourEntry> {
  $$FlavourEntriesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $BrewSessionsTable _brewIdTable(_$BrewLogDatabase db) => db
      .brewSessions
      .createAlias('flavour_entries__brew_id__brew_sessions__id');

  $$BrewSessionsTableProcessedTableManager? get brewId {
    final $_column = $_itemColumn<int>('brew_id');
    if ($_column == null) return null;
    final manager = $$BrewSessionsTableTableManager(
      $_db,
      $_db.brewSessions,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_brewIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $CoffeeBeansTable _beanIdTable(_$BrewLogDatabase db) =>
      db.coffeeBeans.createAlias('flavour_entries__bean_id__coffee_beans__id');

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
}

class $$FlavourEntriesTableFilterComposer
    extends Composer<_$BrewLogDatabase, $FlavourEntriesTable> {
  $$FlavourEntriesTableFilterComposer({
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

  ColumnFilters<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get descriptor => $composableBuilder(
    column: $table.descriptor,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get intensity => $composableBuilder(
    column: $table.intensity,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get tastedAt => $composableBuilder(
    column: $table.tastedAt,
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

  $$BrewSessionsTableFilterComposer get brewId {
    final $$BrewSessionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.brewId,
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
}

class $$FlavourEntriesTableOrderingComposer
    extends Composer<_$BrewLogDatabase, $FlavourEntriesTable> {
  $$FlavourEntriesTableOrderingComposer({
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

  ColumnOrderings<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get descriptor => $composableBuilder(
    column: $table.descriptor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get intensity => $composableBuilder(
    column: $table.intensity,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get tastedAt => $composableBuilder(
    column: $table.tastedAt,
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

  $$BrewSessionsTableOrderingComposer get brewId {
    final $$BrewSessionsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.brewId,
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
}

class $$FlavourEntriesTableAnnotationComposer
    extends Composer<_$BrewLogDatabase, $FlavourEntriesTable> {
  $$FlavourEntriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<String> get descriptor => $composableBuilder(
    column: $table.descriptor,
    builder: (column) => column,
  );

  GeneratedColumn<double> get intensity =>
      $composableBuilder(column: $table.intensity, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<DateTime> get tastedAt =>
      $composableBuilder(column: $table.tastedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $$BrewSessionsTableAnnotationComposer get brewId {
    final $$BrewSessionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.brewId,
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
}

class $$FlavourEntriesTableTableManager
    extends
        RootTableManager<
          _$BrewLogDatabase,
          $FlavourEntriesTable,
          FlavourEntry,
          $$FlavourEntriesTableFilterComposer,
          $$FlavourEntriesTableOrderingComposer,
          $$FlavourEntriesTableAnnotationComposer,
          $$FlavourEntriesTableCreateCompanionBuilder,
          $$FlavourEntriesTableUpdateCompanionBuilder,
          (FlavourEntry, $$FlavourEntriesTableReferences),
          FlavourEntry,
          PrefetchHooks Function({bool brewId, bool beanId})
        > {
  $$FlavourEntriesTableTableManager(
    _$BrewLogDatabase db,
    $FlavourEntriesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FlavourEntriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$FlavourEntriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$FlavourEntriesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int?> brewId = const Value.absent(),
                Value<int?> beanId = const Value.absent(),
                Value<String> category = const Value.absent(),
                Value<String> descriptor = const Value.absent(),
                Value<double> intensity = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<DateTime> tastedAt = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => FlavourEntriesCompanion(
                id: id,
                brewId: brewId,
                beanId: beanId,
                category: category,
                descriptor: descriptor,
                intensity: intensity,
                notes: notes,
                tastedAt: tastedAt,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int?> brewId = const Value.absent(),
                Value<int?> beanId = const Value.absent(),
                required String category,
                required String descriptor,
                Value<double> intensity = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                required DateTime tastedAt,
                required DateTime createdAt,
                required DateTime updatedAt,
              }) => FlavourEntriesCompanion.insert(
                id: id,
                brewId: brewId,
                beanId: beanId,
                category: category,
                descriptor: descriptor,
                intensity: intensity,
                notes: notes,
                tastedAt: tastedAt,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$FlavourEntriesTable, FlavourEntry>(table),
                  $$FlavourEntriesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({brewId = false, beanId = false}) {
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
                    if (brewId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.brewId,
                        referencedTable: $$FlavourEntriesTableReferences
                            ._brewIdTable(db),
                        referencedColumn: $$FlavourEntriesTableReferences
                            ._brewIdTable(db)
                            .id,
                      ) as T;
                    }
                    if (beanId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.beanId,
                        referencedTable: $$FlavourEntriesTableReferences
                            ._beanIdTable(db),
                        referencedColumn: $$FlavourEntriesTableReferences
                            ._beanIdTable(db)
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

typedef $$FlavourEntriesTableProcessedTableManager =
    ProcessedTableManager<
      _$BrewLogDatabase,
      $FlavourEntriesTable,
      FlavourEntry,
      $$FlavourEntriesTableFilterComposer,
      $$FlavourEntriesTableOrderingComposer,
      $$FlavourEntriesTableAnnotationComposer,
      $$FlavourEntriesTableCreateCompanionBuilder,
      $$FlavourEntriesTableUpdateCompanionBuilder,
      (FlavourEntry, $$FlavourEntriesTableReferences),
      FlavourEntry,
      PrefetchHooks Function({bool brewId, bool beanId})
    >;
typedef $$StorageEventsTableCreateCompanionBuilder =
    StorageEventsCompanion Function({
      Value<int> id,
      required int beanId,
      required String eventType,
      required DateTime occurredAt,
      Value<double?> grams,
      Value<String?> notes,
      required DateTime createdAt,
    });
typedef $$StorageEventsTableUpdateCompanionBuilder =
    StorageEventsCompanion Function({
      Value<int> id,
      Value<int> beanId,
      Value<String> eventType,
      Value<DateTime> occurredAt,
      Value<double?> grams,
      Value<String?> notes,
      Value<DateTime> createdAt,
    });

final class $$StorageEventsTableReferences
    extends
        BaseReferences<_$BrewLogDatabase, $StorageEventsTable, StorageEvent> {
  $$StorageEventsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $CoffeeBeansTable _beanIdTable(_$BrewLogDatabase db) =>
      db.coffeeBeans.createAlias('storage_events__bean_id__coffee_beans__id');

  $$CoffeeBeansTableProcessedTableManager get beanId {
    final $_column = $_itemColumn<int>('bean_id')!;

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
}

class $$StorageEventsTableFilterComposer
    extends Composer<_$BrewLogDatabase, $StorageEventsTable> {
  $$StorageEventsTableFilterComposer({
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

  ColumnFilters<String> get eventType => $composableBuilder(
    column: $table.eventType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get occurredAt => $composableBuilder(
    column: $table.occurredAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get grams => $composableBuilder(
    column: $table.grams,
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
}

class $$StorageEventsTableOrderingComposer
    extends Composer<_$BrewLogDatabase, $StorageEventsTable> {
  $$StorageEventsTableOrderingComposer({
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

  ColumnOrderings<String> get eventType => $composableBuilder(
    column: $table.eventType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get occurredAt => $composableBuilder(
    column: $table.occurredAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get grams => $composableBuilder(
    column: $table.grams,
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
}

class $$StorageEventsTableAnnotationComposer
    extends Composer<_$BrewLogDatabase, $StorageEventsTable> {
  $$StorageEventsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get eventType =>
      $composableBuilder(column: $table.eventType, builder: (column) => column);

  GeneratedColumn<DateTime> get occurredAt => $composableBuilder(
    column: $table.occurredAt,
    builder: (column) => column,
  );

  GeneratedColumn<double> get grams =>
      $composableBuilder(column: $table.grams, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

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
}

class $$StorageEventsTableTableManager
    extends
        RootTableManager<
          _$BrewLogDatabase,
          $StorageEventsTable,
          StorageEvent,
          $$StorageEventsTableFilterComposer,
          $$StorageEventsTableOrderingComposer,
          $$StorageEventsTableAnnotationComposer,
          $$StorageEventsTableCreateCompanionBuilder,
          $$StorageEventsTableUpdateCompanionBuilder,
          (StorageEvent, $$StorageEventsTableReferences),
          StorageEvent,
          PrefetchHooks Function({bool beanId})
        > {
  $$StorageEventsTableTableManager(
    _$BrewLogDatabase db,
    $StorageEventsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$StorageEventsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$StorageEventsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$StorageEventsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> beanId = const Value.absent(),
                Value<String> eventType = const Value.absent(),
                Value<DateTime> occurredAt = const Value.absent(),
                Value<double?> grams = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => StorageEventsCompanion(
                id: id,
                beanId: beanId,
                eventType: eventType,
                occurredAt: occurredAt,
                grams: grams,
                notes: notes,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int beanId,
                required String eventType,
                required DateTime occurredAt,
                Value<double?> grams = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                required DateTime createdAt,
              }) => StorageEventsCompanion.insert(
                id: id,
                beanId: beanId,
                eventType: eventType,
                occurredAt: occurredAt,
                grams: grams,
                notes: notes,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$StorageEventsTable, StorageEvent>(table),
                  $$StorageEventsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({beanId = false}) {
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
                    if (beanId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.beanId,
                        referencedTable: $$StorageEventsTableReferences
                            ._beanIdTable(db),
                        referencedColumn: $$StorageEventsTableReferences
                            ._beanIdTable(db)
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

typedef $$StorageEventsTableProcessedTableManager =
    ProcessedTableManager<
      _$BrewLogDatabase,
      $StorageEventsTable,
      StorageEvent,
      $$StorageEventsTableFilterComposer,
      $$StorageEventsTableOrderingComposer,
      $$StorageEventsTableAnnotationComposer,
      $$StorageEventsTableCreateCompanionBuilder,
      $$StorageEventsTableUpdateCompanionBuilder,
      (StorageEvent, $$StorageEventsTableReferences),
      StorageEvent,
      PrefetchHooks Function({bool beanId})
    >;
typedef $$MaintenanceTasksTableCreateCompanionBuilder =
    MaintenanceTasksCompanion Function({
      Value<int> id,
      Value<int?> equipmentId,
      required String title,
      Value<String> taskType,
      Value<int> intervalDays,
      Value<DateTime?> lastDoneAt,
      required DateTime nextDueAt,
      Value<int> completionCount,
      Value<String?> notes,
      Value<bool> isActive,
      required DateTime createdAt,
      required DateTime updatedAt,
    });
typedef $$MaintenanceTasksTableUpdateCompanionBuilder =
    MaintenanceTasksCompanion Function({
      Value<int> id,
      Value<int?> equipmentId,
      Value<String> title,
      Value<String> taskType,
      Value<int> intervalDays,
      Value<DateTime?> lastDoneAt,
      Value<DateTime> nextDueAt,
      Value<int> completionCount,
      Value<String?> notes,
      Value<bool> isActive,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });

final class $$MaintenanceTasksTableReferences
    extends
        BaseReferences<
          _$BrewLogDatabase,
          $MaintenanceTasksTable,
          MaintenanceTask
        > {
  $$MaintenanceTasksTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $EquipmentItemsTable _equipmentIdTable(_$BrewLogDatabase db) => db
      .equipmentItems
      .createAlias('maintenance_tasks__equipment_id__equipment_items__id');

  $$EquipmentItemsTableProcessedTableManager? get equipmentId {
    final $_column = $_itemColumn<int>('equipment_id');
    if ($_column == null) return null;
    final manager = $$EquipmentItemsTableTableManager(
      $_db,
      $_db.equipmentItems,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_equipmentIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$MaintenanceTasksTableFilterComposer
    extends Composer<_$BrewLogDatabase, $MaintenanceTasksTable> {
  $$MaintenanceTasksTableFilterComposer({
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

  ColumnFilters<String> get taskType => $composableBuilder(
    column: $table.taskType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get intervalDays => $composableBuilder(
    column: $table.intervalDays,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get lastDoneAt => $composableBuilder(
    column: $table.lastDoneAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get nextDueAt => $composableBuilder(
    column: $table.nextDueAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get completionCount => $composableBuilder(
    column: $table.completionCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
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

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$EquipmentItemsTableFilterComposer get equipmentId {
    final $$EquipmentItemsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.equipmentId,
      referencedTable: $db.equipmentItems,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EquipmentItemsTableFilterComposer(
            $db: $db,
            $table: $db.equipmentItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$MaintenanceTasksTableOrderingComposer
    extends Composer<_$BrewLogDatabase, $MaintenanceTasksTable> {
  $$MaintenanceTasksTableOrderingComposer({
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

  ColumnOrderings<String> get taskType => $composableBuilder(
    column: $table.taskType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get intervalDays => $composableBuilder(
    column: $table.intervalDays,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get lastDoneAt => $composableBuilder(
    column: $table.lastDoneAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get nextDueAt => $composableBuilder(
    column: $table.nextDueAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get completionCount => $composableBuilder(
    column: $table.completionCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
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

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$EquipmentItemsTableOrderingComposer get equipmentId {
    final $$EquipmentItemsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.equipmentId,
      referencedTable: $db.equipmentItems,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EquipmentItemsTableOrderingComposer(
            $db: $db,
            $table: $db.equipmentItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$MaintenanceTasksTableAnnotationComposer
    extends Composer<_$BrewLogDatabase, $MaintenanceTasksTable> {
  $$MaintenanceTasksTableAnnotationComposer({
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

  GeneratedColumn<String> get taskType =>
      $composableBuilder(column: $table.taskType, builder: (column) => column);

  GeneratedColumn<int> get intervalDays => $composableBuilder(
    column: $table.intervalDays,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get lastDoneAt => $composableBuilder(
    column: $table.lastDoneAt,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get nextDueAt =>
      $composableBuilder(column: $table.nextDueAt, builder: (column) => column);

  GeneratedColumn<int> get completionCount => $composableBuilder(
    column: $table.completionCount,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<bool> get isActive =>
      $composableBuilder(column: $table.isActive, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $$EquipmentItemsTableAnnotationComposer get equipmentId {
    final $$EquipmentItemsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.equipmentId,
      referencedTable: $db.equipmentItems,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EquipmentItemsTableAnnotationComposer(
            $db: $db,
            $table: $db.equipmentItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$MaintenanceTasksTableTableManager
    extends
        RootTableManager<
          _$BrewLogDatabase,
          $MaintenanceTasksTable,
          MaintenanceTask,
          $$MaintenanceTasksTableFilterComposer,
          $$MaintenanceTasksTableOrderingComposer,
          $$MaintenanceTasksTableAnnotationComposer,
          $$MaintenanceTasksTableCreateCompanionBuilder,
          $$MaintenanceTasksTableUpdateCompanionBuilder,
          (MaintenanceTask, $$MaintenanceTasksTableReferences),
          MaintenanceTask,
          PrefetchHooks Function({bool equipmentId})
        > {
  $$MaintenanceTasksTableTableManager(
    _$BrewLogDatabase db,
    $MaintenanceTasksTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MaintenanceTasksTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MaintenanceTasksTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MaintenanceTasksTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int?> equipmentId = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String> taskType = const Value.absent(),
                Value<int> intervalDays = const Value.absent(),
                Value<DateTime?> lastDoneAt = const Value.absent(),
                Value<DateTime> nextDueAt = const Value.absent(),
                Value<int> completionCount = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => MaintenanceTasksCompanion(
                id: id,
                equipmentId: equipmentId,
                title: title,
                taskType: taskType,
                intervalDays: intervalDays,
                lastDoneAt: lastDoneAt,
                nextDueAt: nextDueAt,
                completionCount: completionCount,
                notes: notes,
                isActive: isActive,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int?> equipmentId = const Value.absent(),
                required String title,
                Value<String> taskType = const Value.absent(),
                Value<int> intervalDays = const Value.absent(),
                Value<DateTime?> lastDoneAt = const Value.absent(),
                required DateTime nextDueAt,
                Value<int> completionCount = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
              }) => MaintenanceTasksCompanion.insert(
                id: id,
                equipmentId: equipmentId,
                title: title,
                taskType: taskType,
                intervalDays: intervalDays,
                lastDoneAt: lastDoneAt,
                nextDueAt: nextDueAt,
                completionCount: completionCount,
                notes: notes,
                isActive: isActive,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$MaintenanceTasksTable, MaintenanceTask>(table),
                  $$MaintenanceTasksTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({equipmentId = false}) {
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
                    if (equipmentId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.equipmentId,
                        referencedTable: $$MaintenanceTasksTableReferences
                            ._equipmentIdTable(db),
                        referencedColumn: $$MaintenanceTasksTableReferences
                            ._equipmentIdTable(db)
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

typedef $$MaintenanceTasksTableProcessedTableManager =
    ProcessedTableManager<
      _$BrewLogDatabase,
      $MaintenanceTasksTable,
      MaintenanceTask,
      $$MaintenanceTasksTableFilterComposer,
      $$MaintenanceTasksTableOrderingComposer,
      $$MaintenanceTasksTableAnnotationComposer,
      $$MaintenanceTasksTableCreateCompanionBuilder,
      $$MaintenanceTasksTableUpdateCompanionBuilder,
      (MaintenanceTask, $$MaintenanceTasksTableReferences),
      MaintenanceTask,
      PrefetchHooks Function({bool equipmentId})
    >;
typedef $$WishlistItemsTableCreateCompanionBuilder =
    WishlistItemsCompanion Function({
      Value<int> id,
      required String name,
      Value<String> kind,
      Value<String?> roaster,
      Value<String?> location,
      Value<int> priority,
      Value<double?> estimatedPrice,
      Value<String?> notes,
      Value<bool> isDone,
      required DateTime createdAt,
      required DateTime updatedAt,
    });
typedef $$WishlistItemsTableUpdateCompanionBuilder =
    WishlistItemsCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<String> kind,
      Value<String?> roaster,
      Value<String?> location,
      Value<int> priority,
      Value<double?> estimatedPrice,
      Value<String?> notes,
      Value<bool> isDone,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });

class $$WishlistItemsTableFilterComposer
    extends Composer<_$BrewLogDatabase, $WishlistItemsTable> {
  $$WishlistItemsTableFilterComposer({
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

  ColumnFilters<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get roaster => $composableBuilder(
    column: $table.roaster,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get location => $composableBuilder(
    column: $table.location,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get priority => $composableBuilder(
    column: $table.priority,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get estimatedPrice => $composableBuilder(
    column: $table.estimatedPrice,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDone => $composableBuilder(
    column: $table.isDone,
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

class $$WishlistItemsTableOrderingComposer
    extends Composer<_$BrewLogDatabase, $WishlistItemsTable> {
  $$WishlistItemsTableOrderingComposer({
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

  ColumnOrderings<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get roaster => $composableBuilder(
    column: $table.roaster,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get location => $composableBuilder(
    column: $table.location,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get priority => $composableBuilder(
    column: $table.priority,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get estimatedPrice => $composableBuilder(
    column: $table.estimatedPrice,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDone => $composableBuilder(
    column: $table.isDone,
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

class $$WishlistItemsTableAnnotationComposer
    extends Composer<_$BrewLogDatabase, $WishlistItemsTable> {
  $$WishlistItemsTableAnnotationComposer({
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

  GeneratedColumn<String> get kind =>
      $composableBuilder(column: $table.kind, builder: (column) => column);

  GeneratedColumn<String> get roaster =>
      $composableBuilder(column: $table.roaster, builder: (column) => column);

  GeneratedColumn<String> get location =>
      $composableBuilder(column: $table.location, builder: (column) => column);

  GeneratedColumn<int> get priority =>
      $composableBuilder(column: $table.priority, builder: (column) => column);

  GeneratedColumn<double> get estimatedPrice => $composableBuilder(
    column: $table.estimatedPrice,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<bool> get isDone =>
      $composableBuilder(column: $table.isDone, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$WishlistItemsTableTableManager
    extends
        RootTableManager<
          _$BrewLogDatabase,
          $WishlistItemsTable,
          WishlistItem,
          $$WishlistItemsTableFilterComposer,
          $$WishlistItemsTableOrderingComposer,
          $$WishlistItemsTableAnnotationComposer,
          $$WishlistItemsTableCreateCompanionBuilder,
          $$WishlistItemsTableUpdateCompanionBuilder,
          (
            WishlistItem,
            BaseReferences<
              _$BrewLogDatabase,
              $WishlistItemsTable,
              WishlistItem
            >,
          ),
          WishlistItem,
          PrefetchHooks Function()
        > {
  $$WishlistItemsTableTableManager(
    _$BrewLogDatabase db,
    $WishlistItemsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$WishlistItemsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$WishlistItemsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$WishlistItemsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> kind = const Value.absent(),
                Value<String?> roaster = const Value.absent(),
                Value<String?> location = const Value.absent(),
                Value<int> priority = const Value.absent(),
                Value<double?> estimatedPrice = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<bool> isDone = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => WishlistItemsCompanion(
                id: id,
                name: name,
                kind: kind,
                roaster: roaster,
                location: location,
                priority: priority,
                estimatedPrice: estimatedPrice,
                notes: notes,
                isDone: isDone,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                Value<String> kind = const Value.absent(),
                Value<String?> roaster = const Value.absent(),
                Value<String?> location = const Value.absent(),
                Value<int> priority = const Value.absent(),
                Value<double?> estimatedPrice = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<bool> isDone = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
              }) => WishlistItemsCompanion.insert(
                id: id,
                name: name,
                kind: kind,
                roaster: roaster,
                location: location,
                priority: priority,
                estimatedPrice: estimatedPrice,
                notes: notes,
                isDone: isDone,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$WishlistItemsTable, WishlistItem>(table),
                  BaseReferences<
                    _$BrewLogDatabase,
                    $WishlistItemsTable,
                    WishlistItem
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$WishlistItemsTableProcessedTableManager =
    ProcessedTableManager<
      _$BrewLogDatabase,
      $WishlistItemsTable,
      WishlistItem,
      $$WishlistItemsTableFilterComposer,
      $$WishlistItemsTableOrderingComposer,
      $$WishlistItemsTableAnnotationComposer,
      $$WishlistItemsTableCreateCompanionBuilder,
      $$WishlistItemsTableUpdateCompanionBuilder,
      (
        WishlistItem,
        BaseReferences<_$BrewLogDatabase, $WishlistItemsTable, WishlistItem>,
      ),
      WishlistItem,
      PrefetchHooks Function()
    >;
typedef $$RoasterEntriesTableCreateCompanionBuilder =
    RoasterEntriesCompanion Function({
      Value<int> id,
      required String name,
      Value<String?> location,
      Value<String?> website,
      Value<double?> rating,
      Value<String?> notes,
      Value<bool> visited,
      required DateTime createdAt,
      required DateTime updatedAt,
    });
typedef $$RoasterEntriesTableUpdateCompanionBuilder =
    RoasterEntriesCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<String?> location,
      Value<String?> website,
      Value<double?> rating,
      Value<String?> notes,
      Value<bool> visited,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });

class $$RoasterEntriesTableFilterComposer
    extends Composer<_$BrewLogDatabase, $RoasterEntriesTable> {
  $$RoasterEntriesTableFilterComposer({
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

  ColumnFilters<String> get location => $composableBuilder(
    column: $table.location,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get website => $composableBuilder(
    column: $table.website,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get rating => $composableBuilder(
    column: $table.rating,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get visited => $composableBuilder(
    column: $table.visited,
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

class $$RoasterEntriesTableOrderingComposer
    extends Composer<_$BrewLogDatabase, $RoasterEntriesTable> {
  $$RoasterEntriesTableOrderingComposer({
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

  ColumnOrderings<String> get location => $composableBuilder(
    column: $table.location,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get website => $composableBuilder(
    column: $table.website,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get rating => $composableBuilder(
    column: $table.rating,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get visited => $composableBuilder(
    column: $table.visited,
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

class $$RoasterEntriesTableAnnotationComposer
    extends Composer<_$BrewLogDatabase, $RoasterEntriesTable> {
  $$RoasterEntriesTableAnnotationComposer({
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

  GeneratedColumn<String> get location =>
      $composableBuilder(column: $table.location, builder: (column) => column);

  GeneratedColumn<String> get website =>
      $composableBuilder(column: $table.website, builder: (column) => column);

  GeneratedColumn<double> get rating =>
      $composableBuilder(column: $table.rating, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<bool> get visited =>
      $composableBuilder(column: $table.visited, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$RoasterEntriesTableTableManager
    extends
        RootTableManager<
          _$BrewLogDatabase,
          $RoasterEntriesTable,
          RoasterEntry,
          $$RoasterEntriesTableFilterComposer,
          $$RoasterEntriesTableOrderingComposer,
          $$RoasterEntriesTableAnnotationComposer,
          $$RoasterEntriesTableCreateCompanionBuilder,
          $$RoasterEntriesTableUpdateCompanionBuilder,
          (
            RoasterEntry,
            BaseReferences<
              _$BrewLogDatabase,
              $RoasterEntriesTable,
              RoasterEntry
            >,
          ),
          RoasterEntry,
          PrefetchHooks Function()
        > {
  $$RoasterEntriesTableTableManager(
    _$BrewLogDatabase db,
    $RoasterEntriesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$RoasterEntriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$RoasterEntriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$RoasterEntriesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String?> location = const Value.absent(),
                Value<String?> website = const Value.absent(),
                Value<double?> rating = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<bool> visited = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => RoasterEntriesCompanion(
                id: id,
                name: name,
                location: location,
                website: website,
                rating: rating,
                notes: notes,
                visited: visited,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                Value<String?> location = const Value.absent(),
                Value<String?> website = const Value.absent(),
                Value<double?> rating = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<bool> visited = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
              }) => RoasterEntriesCompanion.insert(
                id: id,
                name: name,
                location: location,
                website: website,
                rating: rating,
                notes: notes,
                visited: visited,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$RoasterEntriesTable, RoasterEntry>(table),
                  BaseReferences<
                    _$BrewLogDatabase,
                    $RoasterEntriesTable,
                    RoasterEntry
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$RoasterEntriesTableProcessedTableManager =
    ProcessedTableManager<
      _$BrewLogDatabase,
      $RoasterEntriesTable,
      RoasterEntry,
      $$RoasterEntriesTableFilterComposer,
      $$RoasterEntriesTableOrderingComposer,
      $$RoasterEntriesTableAnnotationComposer,
      $$RoasterEntriesTableCreateCompanionBuilder,
      $$RoasterEntriesTableUpdateCompanionBuilder,
      (
        RoasterEntry,
        BaseReferences<_$BrewLogDatabase, $RoasterEntriesTable, RoasterEntry>,
      ),
      RoasterEntry,
      PrefetchHooks Function()
    >;
typedef $$RecipeVersionsTableCreateCompanionBuilder =
    RecipeVersionsCompanion Function({
      Value<int> id,
      required int recipeId,
      required int versionNumber,
      required double doseGrams,
      required double yieldGrams,
      Value<double?> waterTempC,
      Value<String?> grindSetting,
      Value<int?> brewTimeSeconds,
      Value<String?> changeSummary,
      Value<String?> notes,
      required DateTime createdAt,
    });
typedef $$RecipeVersionsTableUpdateCompanionBuilder =
    RecipeVersionsCompanion Function({
      Value<int> id,
      Value<int> recipeId,
      Value<int> versionNumber,
      Value<double> doseGrams,
      Value<double> yieldGrams,
      Value<double?> waterTempC,
      Value<String?> grindSetting,
      Value<int?> brewTimeSeconds,
      Value<String?> changeSummary,
      Value<String?> notes,
      Value<DateTime> createdAt,
    });

final class $$RecipeVersionsTableReferences
    extends
        BaseReferences<_$BrewLogDatabase, $RecipeVersionsTable, RecipeVersion> {
  $$RecipeVersionsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $BrewRecipesTable _recipeIdTable(_$BrewLogDatabase db) => db
      .brewRecipes
      .createAlias('recipe_versions__recipe_id__brew_recipes__id');

  $$BrewRecipesTableProcessedTableManager get recipeId {
    final $_column = $_itemColumn<int>('recipe_id')!;

    final manager = $$BrewRecipesTableTableManager(
      $_db,
      $_db.brewRecipes,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_recipeIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$RecipeVersionsTableFilterComposer
    extends Composer<_$BrewLogDatabase, $RecipeVersionsTable> {
  $$RecipeVersionsTableFilterComposer({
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

  ColumnFilters<int> get versionNumber => $composableBuilder(
    column: $table.versionNumber,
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

  ColumnFilters<String> get changeSummary => $composableBuilder(
    column: $table.changeSummary,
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

  $$BrewRecipesTableFilterComposer get recipeId {
    final $$BrewRecipesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.recipeId,
      referencedTable: $db.brewRecipes,
      getReferencedColumn: (t) => t.id,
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
    return composer;
  }
}

class $$RecipeVersionsTableOrderingComposer
    extends Composer<_$BrewLogDatabase, $RecipeVersionsTable> {
  $$RecipeVersionsTableOrderingComposer({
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

  ColumnOrderings<int> get versionNumber => $composableBuilder(
    column: $table.versionNumber,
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

  ColumnOrderings<String> get changeSummary => $composableBuilder(
    column: $table.changeSummary,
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

  $$BrewRecipesTableOrderingComposer get recipeId {
    final $$BrewRecipesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.recipeId,
      referencedTable: $db.brewRecipes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BrewRecipesTableOrderingComposer(
            $db: $db,
            $table: $db.brewRecipes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$RecipeVersionsTableAnnotationComposer
    extends Composer<_$BrewLogDatabase, $RecipeVersionsTable> {
  $$RecipeVersionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get versionNumber => $composableBuilder(
    column: $table.versionNumber,
    builder: (column) => column,
  );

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

  GeneratedColumn<String> get changeSummary => $composableBuilder(
    column: $table.changeSummary,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$BrewRecipesTableAnnotationComposer get recipeId {
    final $$BrewRecipesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.recipeId,
      referencedTable: $db.brewRecipes,
      getReferencedColumn: (t) => t.id,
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
    return composer;
  }
}

class $$RecipeVersionsTableTableManager
    extends
        RootTableManager<
          _$BrewLogDatabase,
          $RecipeVersionsTable,
          RecipeVersion,
          $$RecipeVersionsTableFilterComposer,
          $$RecipeVersionsTableOrderingComposer,
          $$RecipeVersionsTableAnnotationComposer,
          $$RecipeVersionsTableCreateCompanionBuilder,
          $$RecipeVersionsTableUpdateCompanionBuilder,
          (RecipeVersion, $$RecipeVersionsTableReferences),
          RecipeVersion,
          PrefetchHooks Function({bool recipeId})
        > {
  $$RecipeVersionsTableTableManager(
    _$BrewLogDatabase db,
    $RecipeVersionsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$RecipeVersionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$RecipeVersionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$RecipeVersionsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> recipeId = const Value.absent(),
                Value<int> versionNumber = const Value.absent(),
                Value<double> doseGrams = const Value.absent(),
                Value<double> yieldGrams = const Value.absent(),
                Value<double?> waterTempC = const Value.absent(),
                Value<String?> grindSetting = const Value.absent(),
                Value<int?> brewTimeSeconds = const Value.absent(),
                Value<String?> changeSummary = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => RecipeVersionsCompanion(
                id: id,
                recipeId: recipeId,
                versionNumber: versionNumber,
                doseGrams: doseGrams,
                yieldGrams: yieldGrams,
                waterTempC: waterTempC,
                grindSetting: grindSetting,
                brewTimeSeconds: brewTimeSeconds,
                changeSummary: changeSummary,
                notes: notes,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int recipeId,
                required int versionNumber,
                required double doseGrams,
                required double yieldGrams,
                Value<double?> waterTempC = const Value.absent(),
                Value<String?> grindSetting = const Value.absent(),
                Value<int?> brewTimeSeconds = const Value.absent(),
                Value<String?> changeSummary = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                required DateTime createdAt,
              }) => RecipeVersionsCompanion.insert(
                id: id,
                recipeId: recipeId,
                versionNumber: versionNumber,
                doseGrams: doseGrams,
                yieldGrams: yieldGrams,
                waterTempC: waterTempC,
                grindSetting: grindSetting,
                brewTimeSeconds: brewTimeSeconds,
                changeSummary: changeSummary,
                notes: notes,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$RecipeVersionsTable, RecipeVersion>(table),
                  $$RecipeVersionsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({recipeId = false}) {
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
                    if (recipeId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.recipeId,
                        referencedTable: $$RecipeVersionsTableReferences
                            ._recipeIdTable(db),
                        referencedColumn: $$RecipeVersionsTableReferences
                            ._recipeIdTable(db)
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

typedef $$RecipeVersionsTableProcessedTableManager =
    ProcessedTableManager<
      _$BrewLogDatabase,
      $RecipeVersionsTable,
      RecipeVersion,
      $$RecipeVersionsTableFilterComposer,
      $$RecipeVersionsTableOrderingComposer,
      $$RecipeVersionsTableAnnotationComposer,
      $$RecipeVersionsTableCreateCompanionBuilder,
      $$RecipeVersionsTableUpdateCompanionBuilder,
      (RecipeVersion, $$RecipeVersionsTableReferences),
      RecipeVersion,
      PrefetchHooks Function({bool recipeId})
    >;
typedef $$ExperimentNotesTableCreateCompanionBuilder =
    ExperimentNotesCompanion Function({
      Value<int> id,
      required String name,
      Value<int?> recipeId,
      required String variable,
      Value<String?> hypothesis,
      required String variantA,
      required String variantB,
      Value<String?> resultNotes,
      Value<String?> winner,
      Value<double?> ratingA,
      Value<double?> ratingB,
      required DateTime createdAt,
      required DateTime updatedAt,
    });
typedef $$ExperimentNotesTableUpdateCompanionBuilder =
    ExperimentNotesCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<int?> recipeId,
      Value<String> variable,
      Value<String?> hypothesis,
      Value<String> variantA,
      Value<String> variantB,
      Value<String?> resultNotes,
      Value<String?> winner,
      Value<double?> ratingA,
      Value<double?> ratingB,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });

final class $$ExperimentNotesTableReferences
    extends
        BaseReferences<
          _$BrewLogDatabase,
          $ExperimentNotesTable,
          ExperimentNote
        > {
  $$ExperimentNotesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $BrewRecipesTable _recipeIdTable(_$BrewLogDatabase db) => db
      .brewRecipes
      .createAlias('experiment_notes__recipe_id__brew_recipes__id');

  $$BrewRecipesTableProcessedTableManager? get recipeId {
    final $_column = $_itemColumn<int>('recipe_id');
    if ($_column == null) return null;
    final manager = $$BrewRecipesTableTableManager(
      $_db,
      $_db.brewRecipes,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_recipeIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ExperimentNotesTableFilterComposer
    extends Composer<_$BrewLogDatabase, $ExperimentNotesTable> {
  $$ExperimentNotesTableFilterComposer({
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

  ColumnFilters<String> get variable => $composableBuilder(
    column: $table.variable,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get hypothesis => $composableBuilder(
    column: $table.hypothesis,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get variantA => $composableBuilder(
    column: $table.variantA,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get variantB => $composableBuilder(
    column: $table.variantB,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get resultNotes => $composableBuilder(
    column: $table.resultNotes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get winner => $composableBuilder(
    column: $table.winner,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get ratingA => $composableBuilder(
    column: $table.ratingA,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get ratingB => $composableBuilder(
    column: $table.ratingB,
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

  $$BrewRecipesTableFilterComposer get recipeId {
    final $$BrewRecipesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.recipeId,
      referencedTable: $db.brewRecipes,
      getReferencedColumn: (t) => t.id,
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
    return composer;
  }
}

class $$ExperimentNotesTableOrderingComposer
    extends Composer<_$BrewLogDatabase, $ExperimentNotesTable> {
  $$ExperimentNotesTableOrderingComposer({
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

  ColumnOrderings<String> get variable => $composableBuilder(
    column: $table.variable,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get hypothesis => $composableBuilder(
    column: $table.hypothesis,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get variantA => $composableBuilder(
    column: $table.variantA,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get variantB => $composableBuilder(
    column: $table.variantB,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get resultNotes => $composableBuilder(
    column: $table.resultNotes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get winner => $composableBuilder(
    column: $table.winner,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get ratingA => $composableBuilder(
    column: $table.ratingA,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get ratingB => $composableBuilder(
    column: $table.ratingB,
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

  $$BrewRecipesTableOrderingComposer get recipeId {
    final $$BrewRecipesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.recipeId,
      referencedTable: $db.brewRecipes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BrewRecipesTableOrderingComposer(
            $db: $db,
            $table: $db.brewRecipes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ExperimentNotesTableAnnotationComposer
    extends Composer<_$BrewLogDatabase, $ExperimentNotesTable> {
  $$ExperimentNotesTableAnnotationComposer({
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

  GeneratedColumn<String> get variable =>
      $composableBuilder(column: $table.variable, builder: (column) => column);

  GeneratedColumn<String> get hypothesis => $composableBuilder(
    column: $table.hypothesis,
    builder: (column) => column,
  );

  GeneratedColumn<String> get variantA =>
      $composableBuilder(column: $table.variantA, builder: (column) => column);

  GeneratedColumn<String> get variantB =>
      $composableBuilder(column: $table.variantB, builder: (column) => column);

  GeneratedColumn<String> get resultNotes => $composableBuilder(
    column: $table.resultNotes,
    builder: (column) => column,
  );

  GeneratedColumn<String> get winner =>
      $composableBuilder(column: $table.winner, builder: (column) => column);

  GeneratedColumn<double> get ratingA =>
      $composableBuilder(column: $table.ratingA, builder: (column) => column);

  GeneratedColumn<double> get ratingB =>
      $composableBuilder(column: $table.ratingB, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $$BrewRecipesTableAnnotationComposer get recipeId {
    final $$BrewRecipesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.recipeId,
      referencedTable: $db.brewRecipes,
      getReferencedColumn: (t) => t.id,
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
    return composer;
  }
}

class $$ExperimentNotesTableTableManager
    extends
        RootTableManager<
          _$BrewLogDatabase,
          $ExperimentNotesTable,
          ExperimentNote,
          $$ExperimentNotesTableFilterComposer,
          $$ExperimentNotesTableOrderingComposer,
          $$ExperimentNotesTableAnnotationComposer,
          $$ExperimentNotesTableCreateCompanionBuilder,
          $$ExperimentNotesTableUpdateCompanionBuilder,
          (ExperimentNote, $$ExperimentNotesTableReferences),
          ExperimentNote,
          PrefetchHooks Function({bool recipeId})
        > {
  $$ExperimentNotesTableTableManager(
    _$BrewLogDatabase db,
    $ExperimentNotesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ExperimentNotesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ExperimentNotesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ExperimentNotesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<int?> recipeId = const Value.absent(),
                Value<String> variable = const Value.absent(),
                Value<String?> hypothesis = const Value.absent(),
                Value<String> variantA = const Value.absent(),
                Value<String> variantB = const Value.absent(),
                Value<String?> resultNotes = const Value.absent(),
                Value<String?> winner = const Value.absent(),
                Value<double?> ratingA = const Value.absent(),
                Value<double?> ratingB = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => ExperimentNotesCompanion(
                id: id,
                name: name,
                recipeId: recipeId,
                variable: variable,
                hypothesis: hypothesis,
                variantA: variantA,
                variantB: variantB,
                resultNotes: resultNotes,
                winner: winner,
                ratingA: ratingA,
                ratingB: ratingB,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                Value<int?> recipeId = const Value.absent(),
                required String variable,
                Value<String?> hypothesis = const Value.absent(),
                required String variantA,
                required String variantB,
                Value<String?> resultNotes = const Value.absent(),
                Value<String?> winner = const Value.absent(),
                Value<double?> ratingA = const Value.absent(),
                Value<double?> ratingB = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
              }) => ExperimentNotesCompanion.insert(
                id: id,
                name: name,
                recipeId: recipeId,
                variable: variable,
                hypothesis: hypothesis,
                variantA: variantA,
                variantB: variantB,
                resultNotes: resultNotes,
                winner: winner,
                ratingA: ratingA,
                ratingB: ratingB,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ExperimentNotesTable, ExperimentNote>(table),
                  $$ExperimentNotesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({recipeId = false}) {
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
                    if (recipeId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.recipeId,
                        referencedTable: $$ExperimentNotesTableReferences
                            ._recipeIdTable(db),
                        referencedColumn: $$ExperimentNotesTableReferences
                            ._recipeIdTable(db)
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

typedef $$ExperimentNotesTableProcessedTableManager =
    ProcessedTableManager<
      _$BrewLogDatabase,
      $ExperimentNotesTable,
      ExperimentNote,
      $$ExperimentNotesTableFilterComposer,
      $$ExperimentNotesTableOrderingComposer,
      $$ExperimentNotesTableAnnotationComposer,
      $$ExperimentNotesTableCreateCompanionBuilder,
      $$ExperimentNotesTableUpdateCompanionBuilder,
      (ExperimentNote, $$ExperimentNotesTableReferences),
      ExperimentNote,
      PrefetchHooks Function({bool recipeId})
    >;
typedef $$SavedFiltersTableCreateCompanionBuilder =
    SavedFiltersCompanion Function({
      Value<int> id,
      required String name,
      Value<String> scope,
      Value<String?> queryText,
      Value<double?> minRating,
      Value<bool> favouritesOnly,
      Value<String?> roastLevel,
      Value<String?> freshness,
      Value<String?> sortOrder,
      required DateTime createdAt,
      required DateTime updatedAt,
    });
typedef $$SavedFiltersTableUpdateCompanionBuilder =
    SavedFiltersCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<String> scope,
      Value<String?> queryText,
      Value<double?> minRating,
      Value<bool> favouritesOnly,
      Value<String?> roastLevel,
      Value<String?> freshness,
      Value<String?> sortOrder,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });

class $$SavedFiltersTableFilterComposer
    extends Composer<_$BrewLogDatabase, $SavedFiltersTable> {
  $$SavedFiltersTableFilterComposer({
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

  ColumnFilters<String> get scope => $composableBuilder(
    column: $table.scope,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get queryText => $composableBuilder(
    column: $table.queryText,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get minRating => $composableBuilder(
    column: $table.minRating,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get favouritesOnly => $composableBuilder(
    column: $table.favouritesOnly,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get roastLevel => $composableBuilder(
    column: $table.roastLevel,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get freshness => $composableBuilder(
    column: $table.freshness,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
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

class $$SavedFiltersTableOrderingComposer
    extends Composer<_$BrewLogDatabase, $SavedFiltersTable> {
  $$SavedFiltersTableOrderingComposer({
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

  ColumnOrderings<String> get scope => $composableBuilder(
    column: $table.scope,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get queryText => $composableBuilder(
    column: $table.queryText,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get minRating => $composableBuilder(
    column: $table.minRating,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get favouritesOnly => $composableBuilder(
    column: $table.favouritesOnly,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get roastLevel => $composableBuilder(
    column: $table.roastLevel,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get freshness => $composableBuilder(
    column: $table.freshness,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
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

class $$SavedFiltersTableAnnotationComposer
    extends Composer<_$BrewLogDatabase, $SavedFiltersTable> {
  $$SavedFiltersTableAnnotationComposer({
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

  GeneratedColumn<String> get scope =>
      $composableBuilder(column: $table.scope, builder: (column) => column);

  GeneratedColumn<String> get queryText =>
      $composableBuilder(column: $table.queryText, builder: (column) => column);

  GeneratedColumn<double> get minRating =>
      $composableBuilder(column: $table.minRating, builder: (column) => column);

  GeneratedColumn<bool> get favouritesOnly => $composableBuilder(
    column: $table.favouritesOnly,
    builder: (column) => column,
  );

  GeneratedColumn<String> get roastLevel => $composableBuilder(
    column: $table.roastLevel,
    builder: (column) => column,
  );

  GeneratedColumn<String> get freshness =>
      $composableBuilder(column: $table.freshness, builder: (column) => column);

  GeneratedColumn<String> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$SavedFiltersTableTableManager
    extends
        RootTableManager<
          _$BrewLogDatabase,
          $SavedFiltersTable,
          SavedFilter,
          $$SavedFiltersTableFilterComposer,
          $$SavedFiltersTableOrderingComposer,
          $$SavedFiltersTableAnnotationComposer,
          $$SavedFiltersTableCreateCompanionBuilder,
          $$SavedFiltersTableUpdateCompanionBuilder,
          (
            SavedFilter,
            BaseReferences<_$BrewLogDatabase, $SavedFiltersTable, SavedFilter>,
          ),
          SavedFilter,
          PrefetchHooks Function()
        > {
  $$SavedFiltersTableTableManager(
    _$BrewLogDatabase db,
    $SavedFiltersTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SavedFiltersTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SavedFiltersTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SavedFiltersTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> scope = const Value.absent(),
                Value<String?> queryText = const Value.absent(),
                Value<double?> minRating = const Value.absent(),
                Value<bool> favouritesOnly = const Value.absent(),
                Value<String?> roastLevel = const Value.absent(),
                Value<String?> freshness = const Value.absent(),
                Value<String?> sortOrder = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => SavedFiltersCompanion(
                id: id,
                name: name,
                scope: scope,
                queryText: queryText,
                minRating: minRating,
                favouritesOnly: favouritesOnly,
                roastLevel: roastLevel,
                freshness: freshness,
                sortOrder: sortOrder,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                Value<String> scope = const Value.absent(),
                Value<String?> queryText = const Value.absent(),
                Value<double?> minRating = const Value.absent(),
                Value<bool> favouritesOnly = const Value.absent(),
                Value<String?> roastLevel = const Value.absent(),
                Value<String?> freshness = const Value.absent(),
                Value<String?> sortOrder = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
              }) => SavedFiltersCompanion.insert(
                id: id,
                name: name,
                scope: scope,
                queryText: queryText,
                minRating: minRating,
                favouritesOnly: favouritesOnly,
                roastLevel: roastLevel,
                freshness: freshness,
                sortOrder: sortOrder,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SavedFiltersTable, SavedFilter>(table),
                  BaseReferences<
                    _$BrewLogDatabase,
                    $SavedFiltersTable,
                    SavedFilter
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SavedFiltersTableProcessedTableManager =
    ProcessedTableManager<
      _$BrewLogDatabase,
      $SavedFiltersTable,
      SavedFilter,
      $$SavedFiltersTableFilterComposer,
      $$SavedFiltersTableOrderingComposer,
      $$SavedFiltersTableAnnotationComposer,
      $$SavedFiltersTableCreateCompanionBuilder,
      $$SavedFiltersTableUpdateCompanionBuilder,
      (
        SavedFilter,
        BaseReferences<_$BrewLogDatabase, $SavedFiltersTable, SavedFilter>,
      ),
      SavedFilter,
      PrefetchHooks Function()
    >;
typedef $$BrewPhotosTableCreateCompanionBuilder = BrewPhotosCompanion Function({
  Value<int> id,
  Value<int?> brewId,
  Value<int?> beanId,
  required String photoPath,
  Value<String?> caption,
  required DateTime takenAt,
  required DateTime createdAt,
});
typedef $$BrewPhotosTableUpdateCompanionBuilder = BrewPhotosCompanion Function({
  Value<int> id,
  Value<int?> brewId,
  Value<int?> beanId,
  Value<String> photoPath,
  Value<String?> caption,
  Value<DateTime> takenAt,
  Value<DateTime> createdAt,
});

final class $$BrewPhotosTableReferences
    extends BaseReferences<_$BrewLogDatabase, $BrewPhotosTable, BrewPhoto> {
  $$BrewPhotosTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $BrewSessionsTable _brewIdTable(_$BrewLogDatabase db) =>
      db.brewSessions.createAlias('brew_photos__brew_id__brew_sessions__id');

  $$BrewSessionsTableProcessedTableManager? get brewId {
    final $_column = $_itemColumn<int>('brew_id');
    if ($_column == null) return null;
    final manager = $$BrewSessionsTableTableManager(
      $_db,
      $_db.brewSessions,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_brewIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $CoffeeBeansTable _beanIdTable(_$BrewLogDatabase db) =>
      db.coffeeBeans.createAlias('brew_photos__bean_id__coffee_beans__id');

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
}

class $$BrewPhotosTableFilterComposer
    extends Composer<_$BrewLogDatabase, $BrewPhotosTable> {
  $$BrewPhotosTableFilterComposer({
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

  ColumnFilters<String> get photoPath => $composableBuilder(
    column: $table.photoPath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get caption => $composableBuilder(
    column: $table.caption,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get takenAt => $composableBuilder(
    column: $table.takenAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  $$BrewSessionsTableFilterComposer get brewId {
    final $$BrewSessionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.brewId,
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
}

class $$BrewPhotosTableOrderingComposer
    extends Composer<_$BrewLogDatabase, $BrewPhotosTable> {
  $$BrewPhotosTableOrderingComposer({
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

  ColumnOrderings<String> get photoPath => $composableBuilder(
    column: $table.photoPath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get caption => $composableBuilder(
    column: $table.caption,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get takenAt => $composableBuilder(
    column: $table.takenAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$BrewSessionsTableOrderingComposer get brewId {
    final $$BrewSessionsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.brewId,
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
}

class $$BrewPhotosTableAnnotationComposer
    extends Composer<_$BrewLogDatabase, $BrewPhotosTable> {
  $$BrewPhotosTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get photoPath =>
      $composableBuilder(column: $table.photoPath, builder: (column) => column);

  GeneratedColumn<String> get caption =>
      $composableBuilder(column: $table.caption, builder: (column) => column);

  GeneratedColumn<DateTime> get takenAt =>
      $composableBuilder(column: $table.takenAt, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$BrewSessionsTableAnnotationComposer get brewId {
    final $$BrewSessionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.brewId,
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
}

class $$BrewPhotosTableTableManager
    extends
        RootTableManager<
          _$BrewLogDatabase,
          $BrewPhotosTable,
          BrewPhoto,
          $$BrewPhotosTableFilterComposer,
          $$BrewPhotosTableOrderingComposer,
          $$BrewPhotosTableAnnotationComposer,
          $$BrewPhotosTableCreateCompanionBuilder,
          $$BrewPhotosTableUpdateCompanionBuilder,
          (BrewPhoto, $$BrewPhotosTableReferences),
          BrewPhoto,
          PrefetchHooks Function({bool brewId, bool beanId})
        > {
  $$BrewPhotosTableTableManager(_$BrewLogDatabase db, $BrewPhotosTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$BrewPhotosTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$BrewPhotosTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$BrewPhotosTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int?> brewId = const Value.absent(),
                Value<int?> beanId = const Value.absent(),
                Value<String> photoPath = const Value.absent(),
                Value<String?> caption = const Value.absent(),
                Value<DateTime> takenAt = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => BrewPhotosCompanion(
                id: id,
                brewId: brewId,
                beanId: beanId,
                photoPath: photoPath,
                caption: caption,
                takenAt: takenAt,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int?> brewId = const Value.absent(),
                Value<int?> beanId = const Value.absent(),
                required String photoPath,
                Value<String?> caption = const Value.absent(),
                required DateTime takenAt,
                required DateTime createdAt,
              }) => BrewPhotosCompanion.insert(
                id: id,
                brewId: brewId,
                beanId: beanId,
                photoPath: photoPath,
                caption: caption,
                takenAt: takenAt,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$BrewPhotosTable, BrewPhoto>(table),
                  $$BrewPhotosTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({brewId = false, beanId = false}) {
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
                    if (brewId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.brewId,
                        referencedTable: $$BrewPhotosTableReferences
                            ._brewIdTable(db),
                        referencedColumn: $$BrewPhotosTableReferences
                            ._brewIdTable(db)
                            .id,
                      ) as T;
                    }
                    if (beanId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.beanId,
                        referencedTable: $$BrewPhotosTableReferences
                            ._beanIdTable(db),
                        referencedColumn: $$BrewPhotosTableReferences
                            ._beanIdTable(db)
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

typedef $$BrewPhotosTableProcessedTableManager =
    ProcessedTableManager<
      _$BrewLogDatabase,
      $BrewPhotosTable,
      BrewPhoto,
      $$BrewPhotosTableFilterComposer,
      $$BrewPhotosTableOrderingComposer,
      $$BrewPhotosTableAnnotationComposer,
      $$BrewPhotosTableCreateCompanionBuilder,
      $$BrewPhotosTableUpdateCompanionBuilder,
      (BrewPhoto, $$BrewPhotosTableReferences),
      BrewPhoto,
      PrefetchHooks Function({bool brewId, bool beanId})
    >;
typedef $$BackupSnapshotsTableCreateCompanionBuilder =
    BackupSnapshotsCompanion Function({
      Value<int> id,
      required String label,
      required int schemaVersion,
      required String payloadJson,
      required String checksum,
      required int sizeBytes,
      required DateTime createdAt,
    });
typedef $$BackupSnapshotsTableUpdateCompanionBuilder =
    BackupSnapshotsCompanion Function({
      Value<int> id,
      Value<String> label,
      Value<int> schemaVersion,
      Value<String> payloadJson,
      Value<String> checksum,
      Value<int> sizeBytes,
      Value<DateTime> createdAt,
    });

class $$BackupSnapshotsTableFilterComposer
    extends Composer<_$BrewLogDatabase, $BackupSnapshotsTable> {
  $$BackupSnapshotsTableFilterComposer({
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

  ColumnFilters<String> get label => $composableBuilder(
    column: $table.label,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get schemaVersion => $composableBuilder(
    column: $table.schemaVersion,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get payloadJson => $composableBuilder(
    column: $table.payloadJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get checksum => $composableBuilder(
    column: $table.checksum,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sizeBytes => $composableBuilder(
    column: $table.sizeBytes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$BackupSnapshotsTableOrderingComposer
    extends Composer<_$BrewLogDatabase, $BackupSnapshotsTable> {
  $$BackupSnapshotsTableOrderingComposer({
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

  ColumnOrderings<String> get label => $composableBuilder(
    column: $table.label,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get schemaVersion => $composableBuilder(
    column: $table.schemaVersion,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get payloadJson => $composableBuilder(
    column: $table.payloadJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get checksum => $composableBuilder(
    column: $table.checksum,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sizeBytes => $composableBuilder(
    column: $table.sizeBytes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$BackupSnapshotsTableAnnotationComposer
    extends Composer<_$BrewLogDatabase, $BackupSnapshotsTable> {
  $$BackupSnapshotsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get label =>
      $composableBuilder(column: $table.label, builder: (column) => column);

  GeneratedColumn<int> get schemaVersion => $composableBuilder(
    column: $table.schemaVersion,
    builder: (column) => column,
  );

  GeneratedColumn<String> get payloadJson => $composableBuilder(
    column: $table.payloadJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get checksum =>
      $composableBuilder(column: $table.checksum, builder: (column) => column);

  GeneratedColumn<int> get sizeBytes =>
      $composableBuilder(column: $table.sizeBytes, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$BackupSnapshotsTableTableManager
    extends
        RootTableManager<
          _$BrewLogDatabase,
          $BackupSnapshotsTable,
          BackupSnapshot,
          $$BackupSnapshotsTableFilterComposer,
          $$BackupSnapshotsTableOrderingComposer,
          $$BackupSnapshotsTableAnnotationComposer,
          $$BackupSnapshotsTableCreateCompanionBuilder,
          $$BackupSnapshotsTableUpdateCompanionBuilder,
          (
            BackupSnapshot,
            BaseReferences<
              _$BrewLogDatabase,
              $BackupSnapshotsTable,
              BackupSnapshot
            >,
          ),
          BackupSnapshot,
          PrefetchHooks Function()
        > {
  $$BackupSnapshotsTableTableManager(
    _$BrewLogDatabase db,
    $BackupSnapshotsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$BackupSnapshotsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$BackupSnapshotsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$BackupSnapshotsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> label = const Value.absent(),
                Value<int> schemaVersion = const Value.absent(),
                Value<String> payloadJson = const Value.absent(),
                Value<String> checksum = const Value.absent(),
                Value<int> sizeBytes = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => BackupSnapshotsCompanion(
                id: id,
                label: label,
                schemaVersion: schemaVersion,
                payloadJson: payloadJson,
                checksum: checksum,
                sizeBytes: sizeBytes,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String label,
                required int schemaVersion,
                required String payloadJson,
                required String checksum,
                required int sizeBytes,
                required DateTime createdAt,
              }) => BackupSnapshotsCompanion.insert(
                id: id,
                label: label,
                schemaVersion: schemaVersion,
                payloadJson: payloadJson,
                checksum: checksum,
                sizeBytes: sizeBytes,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$BackupSnapshotsTable, BackupSnapshot>(table),
                  BaseReferences<
                    _$BrewLogDatabase,
                    $BackupSnapshotsTable,
                    BackupSnapshot
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$BackupSnapshotsTableProcessedTableManager =
    ProcessedTableManager<
      _$BrewLogDatabase,
      $BackupSnapshotsTable,
      BackupSnapshot,
      $$BackupSnapshotsTableFilterComposer,
      $$BackupSnapshotsTableOrderingComposer,
      $$BackupSnapshotsTableAnnotationComposer,
      $$BackupSnapshotsTableCreateCompanionBuilder,
      $$BackupSnapshotsTableUpdateCompanionBuilder,
      (
        BackupSnapshot,
        BaseReferences<
          _$BrewLogDatabase,
          $BackupSnapshotsTable,
          BackupSnapshot
        >,
      ),
      BackupSnapshot,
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
  $$ExtractionReadingsTableTableManager get extractionReadings =>
      $$ExtractionReadingsTableTableManager(_db, _db.extractionReadings);
  $$GrinderSettingLogsTableTableManager get grinderSettingLogs =>
      $$GrinderSettingLogsTableTableManager(_db, _db.grinderSettingLogs);
  $$WaterRecipesTableTableManager get waterRecipes =>
      $$WaterRecipesTableTableManager(_db, _db.waterRecipes);
  $$TimerStepsTableTableManager get timerSteps =>
      $$TimerStepsTableTableManager(_db, _db.timerSteps);
  $$TimerLapsTableTableManager get timerLaps =>
      $$TimerLapsTableTableManager(_db, _db.timerLaps);
  $$FlavourEntriesTableTableManager get flavourEntries =>
      $$FlavourEntriesTableTableManager(_db, _db.flavourEntries);
  $$StorageEventsTableTableManager get storageEvents =>
      $$StorageEventsTableTableManager(_db, _db.storageEvents);
  $$MaintenanceTasksTableTableManager get maintenanceTasks =>
      $$MaintenanceTasksTableTableManager(_db, _db.maintenanceTasks);
  $$WishlistItemsTableTableManager get wishlistItems =>
      $$WishlistItemsTableTableManager(_db, _db.wishlistItems);
  $$RoasterEntriesTableTableManager get roasterEntries =>
      $$RoasterEntriesTableTableManager(_db, _db.roasterEntries);
  $$RecipeVersionsTableTableManager get recipeVersions =>
      $$RecipeVersionsTableTableManager(_db, _db.recipeVersions);
  $$ExperimentNotesTableTableManager get experimentNotes =>
      $$ExperimentNotesTableTableManager(_db, _db.experimentNotes);
  $$SavedFiltersTableTableManager get savedFilters =>
      $$SavedFiltersTableTableManager(_db, _db.savedFilters);
  $$BrewPhotosTableTableManager get brewPhotos =>
      $$BrewPhotosTableTableManager(_db, _db.brewPhotos);
  $$BackupSnapshotsTableTableManager get backupSnapshots =>
      $$BackupSnapshotsTableTableManager(_db, _db.backupSnapshots);
}
