/// Immutable domain records for the BrewLog Lab modules (schema v2).
///
/// These mirror the Drift tables in `brewlog_database.dart` one-to-one and
/// carry JSON round-trips for CSV/backup export. All collections start
/// empty; nothing here is seeded.
library;

/// Sentinel distinguishing "leave unchanged" from "set to null" in copyWith.
const Object labSentinel = Object();

/// Refractometer TDS reading for a brew, used for extraction-yield math.
class ExtractionReading {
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

  ExtractionReading copyWith({
    int? id,
    Object? brewId = labSentinel,
    Object? beanId = labSentinel,
    DateTime? measuredAt,
    double? doseGrams,
    double? yieldGrams,
    double? tdsPercent,
    Object? waterTempC = labSentinel,
    Object? grindSetting = labSentinel,
    Object? notes = labSentinel,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return ExtractionReading(
      id: id ?? this.id,
      brewId: brewId == labSentinel ? this.brewId : brewId as int?,
      beanId: beanId == labSentinel ? this.beanId : beanId as int?,
      measuredAt: measuredAt ?? this.measuredAt,
      doseGrams: doseGrams ?? this.doseGrams,
      yieldGrams: yieldGrams ?? this.yieldGrams,
      tdsPercent: tdsPercent ?? this.tdsPercent,
      waterTempC: waterTempC == labSentinel
          ? this.waterTempC
          : waterTempC as double?,
      grindSetting: grindSetting == labSentinel
          ? this.grindSetting
          : grindSetting as String?,
      notes: notes == labSentinel ? this.notes : notes as String?,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  Map<String, Object?> toJson() => {
    'id': id,
    'brewId': brewId,
    'beanId': beanId,
    'measuredAt': measuredAt.toIso8601String(),
    'doseGrams': doseGrams,
    'yieldGrams': yieldGrams,
    'tdsPercent': tdsPercent,
    'waterTempC': waterTempC,
    'grindSetting': grindSetting,
    'notes': notes,
    'createdAt': createdAt.toIso8601String(),
    'updatedAt': updatedAt.toIso8601String(),
  };

  factory ExtractionReading.fromJson(Map<String, Object?> json) {
    return ExtractionReading(
      id: json['id']! as int,
      brewId: json['brewId'] as int?,
      beanId: json['beanId'] as int?,
      measuredAt: DateTime.parse(json['measuredAt']! as String),
      doseGrams: (json['doseGrams']! as num).toDouble(),
      yieldGrams: (json['yieldGrams']! as num).toDouble(),
      tdsPercent: (json['tdsPercent']! as num).toDouble(),
      waterTempC: (json['waterTempC'] as num?)?.toDouble(),
      grindSetting: json['grindSetting'] as String?,
      notes: json['notes'] as String?,
      createdAt: DateTime.parse(json['createdAt']! as String),
      updatedAt: DateTime.parse(json['updatedAt']! as String),
    );
  }
}

/// One grinder dial-in observation for a bean/method/equipment combo.
class GrinderSettingLog {
  const GrinderSettingLog({
    required this.id,
    this.beanId,
    this.methodId,
    this.equipmentId,
    required this.settingLabel,
    this.settingValue,
    this.dialedIn = false,
    this.rating,
    this.notes,
    required this.loggedAt,
    required this.createdAt,
    required this.updatedAt,
  });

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

  GrinderSettingLog copyWith({
    int? id,
    Object? beanId = labSentinel,
    Object? methodId = labSentinel,
    Object? equipmentId = labSentinel,
    String? settingLabel,
    Object? settingValue = labSentinel,
    bool? dialedIn,
    Object? rating = labSentinel,
    Object? notes = labSentinel,
    DateTime? loggedAt,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return GrinderSettingLog(
      id: id ?? this.id,
      beanId: beanId == labSentinel ? this.beanId : beanId as int?,
      methodId: methodId == labSentinel ? this.methodId : methodId as int?,
      equipmentId: equipmentId == labSentinel
          ? this.equipmentId
          : equipmentId as int?,
      settingLabel: settingLabel ?? this.settingLabel,
      settingValue: settingValue == labSentinel
          ? this.settingValue
          : settingValue as double?,
      dialedIn: dialedIn ?? this.dialedIn,
      rating: rating == labSentinel ? this.rating : rating as double?,
      notes: notes == labSentinel ? this.notes : notes as String?,
      loggedAt: loggedAt ?? this.loggedAt,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  Map<String, Object?> toJson() => {
    'id': id,
    'beanId': beanId,
    'methodId': methodId,
    'equipmentId': equipmentId,
    'settingLabel': settingLabel,
    'settingValue': settingValue,
    'dialedIn': dialedIn,
    'rating': rating,
    'notes': notes,
    'loggedAt': loggedAt.toIso8601String(),
    'createdAt': createdAt.toIso8601String(),
    'updatedAt': updatedAt.toIso8601String(),
  };

  factory GrinderSettingLog.fromJson(Map<String, Object?> json) {
    return GrinderSettingLog(
      id: json['id']! as int,
      beanId: json['beanId'] as int?,
      methodId: json['methodId'] as int?,
      equipmentId: json['equipmentId'] as int?,
      settingLabel: json['settingLabel']! as String,
      settingValue: (json['settingValue'] as num?)?.toDouble(),
      dialedIn: json['dialedIn'] as bool? ?? false,
      rating: (json['rating'] as num?)?.toDouble(),
      notes: json['notes'] as String?,
      loggedAt: DateTime.parse(json['loggedAt']! as String),
      createdAt: DateTime.parse(json['createdAt']! as String),
      updatedAt: DateTime.parse(json['updatedAt']! as String),
    );
  }
}

/// Mineral water recipe: grams of each salt per batch volume.
class WaterRecipe {
  const WaterRecipe({
    required this.id,
    required this.name,
    this.volumeMl = 1000,
    this.epsomGrams = 0,
    this.gypsumGrams = 0,
    this.bakingSodaGrams = 0,
    this.calciumChlorideGrams = 0,
    this.magnesiumChlorideGrams = 0,
    this.potassiumBicarbonateGrams = 0,
    this.notes,
    required this.createdAt,
    required this.updatedAt,
  });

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
    Object? notes = labSentinel,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return WaterRecipe(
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
      notes: notes == labSentinel ? this.notes : notes as String?,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  Map<String, Object?> toJson() => {
    'id': id,
    'name': name,
    'volumeMl': volumeMl,
    'epsomGrams': epsomGrams,
    'gypsumGrams': gypsumGrams,
    'bakingSodaGrams': bakingSodaGrams,
    'calciumChlorideGrams': calciumChlorideGrams,
    'magnesiumChlorideGrams': magnesiumChlorideGrams,
    'potassiumBicarbonateGrams': potassiumBicarbonateGrams,
    'notes': notes,
    'createdAt': createdAt.toIso8601String(),
    'updatedAt': updatedAt.toIso8601String(),
  };

  factory WaterRecipe.fromJson(Map<String, Object?> json) {
    return WaterRecipe(
      id: json['id']! as int,
      name: json['name']! as String,
      volumeMl: (json['volumeMl'] as num?)?.toDouble() ?? 1000,
      epsomGrams: (json['epsomGrams'] as num?)?.toDouble() ?? 0,
      gypsumGrams: (json['gypsumGrams'] as num?)?.toDouble() ?? 0,
      bakingSodaGrams: (json['bakingSodaGrams'] as num?)?.toDouble() ?? 0,
      calciumChlorideGrams:
          (json['calciumChlorideGrams'] as num?)?.toDouble() ?? 0,
      magnesiumChlorideGrams:
          (json['magnesiumChlorideGrams'] as num?)?.toDouble() ?? 0,
      potassiumBicarbonateGrams:
          (json['potassiumBicarbonateGrams'] as num?)?.toDouble() ?? 0,
      notes: json['notes'] as String?,
      createdAt: DateTime.parse(json['createdAt']! as String),
      updatedAt: DateTime.parse(json['updatedAt']! as String),
    );
  }
}

/// One step of a user-built guided brew timer sequence.
class TimerStep {
  const TimerStep({
    required this.id,
    this.methodId,
    this.recipeId,
    required this.title,
    this.instruction,
    required this.durationSeconds,
    this.targetWaterGrams,
    this.sortOrder = 0,
    required this.createdAt,
    required this.updatedAt,
  });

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

  TimerStep copyWith({
    int? id,
    Object? methodId = labSentinel,
    Object? recipeId = labSentinel,
    String? title,
    Object? instruction = labSentinel,
    int? durationSeconds,
    Object? targetWaterGrams = labSentinel,
    int? sortOrder,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return TimerStep(
      id: id ?? this.id,
      methodId: methodId == labSentinel ? this.methodId : methodId as int?,
      recipeId: recipeId == labSentinel ? this.recipeId : recipeId as int?,
      title: title ?? this.title,
      instruction: instruction == labSentinel
          ? this.instruction
          : instruction as String?,
      durationSeconds: durationSeconds ?? this.durationSeconds,
      targetWaterGrams: targetWaterGrams == labSentinel
          ? this.targetWaterGrams
          : targetWaterGrams as double?,
      sortOrder: sortOrder ?? this.sortOrder,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  Map<String, Object?> toJson() => {
    'id': id,
    'methodId': methodId,
    'recipeId': recipeId,
    'title': title,
    'instruction': instruction,
    'durationSeconds': durationSeconds,
    'targetWaterGrams': targetWaterGrams,
    'sortOrder': sortOrder,
    'createdAt': createdAt.toIso8601String(),
    'updatedAt': updatedAt.toIso8601String(),
  };

  factory TimerStep.fromJson(Map<String, Object?> json) {
    return TimerStep(
      id: json['id']! as int,
      methodId: json['methodId'] as int?,
      recipeId: json['recipeId'] as int?,
      title: json['title']! as String,
      instruction: json['instruction'] as String?,
      durationSeconds: json['durationSeconds']! as int,
      targetWaterGrams: (json['targetWaterGrams'] as num?)?.toDouble(),
      sortOrder: json['sortOrder'] as int? ?? 0,
      createdAt: DateTime.parse(json['createdAt']! as String),
      updatedAt: DateTime.parse(json['updatedAt']! as String),
    );
  }
}

/// Recorded lap split from a guided timer run.
class TimerLap {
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

  final int id;
  final int? brewId;
  final String sessionLabel;
  final String stepTitle;
  final int splitSeconds;
  final int totalSeconds;
  final DateTime recordedAt;
  final DateTime createdAt;

  TimerLap copyWith({
    int? id,
    Object? brewId = labSentinel,
    String? sessionLabel,
    String? stepTitle,
    int? splitSeconds,
    int? totalSeconds,
    DateTime? recordedAt,
    DateTime? createdAt,
  }) {
    return TimerLap(
      id: id ?? this.id,
      brewId: brewId == labSentinel ? this.brewId : brewId as int?,
      sessionLabel: sessionLabel ?? this.sessionLabel,
      stepTitle: stepTitle ?? this.stepTitle,
      splitSeconds: splitSeconds ?? this.splitSeconds,
      totalSeconds: totalSeconds ?? this.totalSeconds,
      recordedAt: recordedAt ?? this.recordedAt,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  Map<String, Object?> toJson() => {
    'id': id,
    'brewId': brewId,
    'sessionLabel': sessionLabel,
    'stepTitle': stepTitle,
    'splitSeconds': splitSeconds,
    'totalSeconds': totalSeconds,
    'recordedAt': recordedAt.toIso8601String(),
    'createdAt': createdAt.toIso8601String(),
  };

  factory TimerLap.fromJson(Map<String, Object?> json) {
    return TimerLap(
      id: json['id']! as int,
      brewId: json['brewId'] as int?,
      sessionLabel: json['sessionLabel']! as String,
      stepTitle: json['stepTitle']! as String,
      splitSeconds: json['splitSeconds']! as int,
      totalSeconds: json['totalSeconds']! as int,
      recordedAt: DateTime.parse(json['recordedAt']! as String),
      createdAt: DateTime.parse(json['createdAt']! as String),
    );
  }
}

/// One tasted flavour descriptor with intensity, from the lexicon.
class FlavourEntry {
  const FlavourEntry({
    required this.id,
    this.brewId,
    this.beanId,
    required this.category,
    required this.descriptor,
    this.intensity = 3,
    this.notes,
    required this.tastedAt,
    required this.createdAt,
    required this.updatedAt,
  });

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

  FlavourEntry copyWith({
    int? id,
    Object? brewId = labSentinel,
    Object? beanId = labSentinel,
    String? category,
    String? descriptor,
    double? intensity,
    Object? notes = labSentinel,
    DateTime? tastedAt,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return FlavourEntry(
      id: id ?? this.id,
      brewId: brewId == labSentinel ? this.brewId : brewId as int?,
      beanId: beanId == labSentinel ? this.beanId : beanId as int?,
      category: category ?? this.category,
      descriptor: descriptor ?? this.descriptor,
      intensity: intensity ?? this.intensity,
      notes: notes == labSentinel ? this.notes : notes as String?,
      tastedAt: tastedAt ?? this.tastedAt,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  Map<String, Object?> toJson() => {
    'id': id,
    'brewId': brewId,
    'beanId': beanId,
    'category': category,
    'descriptor': descriptor,
    'intensity': intensity,
    'notes': notes,
    'tastedAt': tastedAt.toIso8601String(),
    'createdAt': createdAt.toIso8601String(),
    'updatedAt': updatedAt.toIso8601String(),
  };

  factory FlavourEntry.fromJson(Map<String, Object?> json) {
    return FlavourEntry(
      id: json['id']! as int,
      brewId: json['brewId'] as int?,
      beanId: json['beanId'] as int?,
      category: json['category']! as String,
      descriptor: json['descriptor']! as String,
      intensity: (json['intensity'] as num?)?.toDouble() ?? 3,
      notes: json['notes'] as String?,
      tastedAt: DateTime.parse(json['tastedAt']! as String),
      createdAt: DateTime.parse(json['createdAt']! as String),
      updatedAt: DateTime.parse(json['updatedAt']! as String),
    );
  }
}

/// Bean storage event: opened, frozen, thawed, degassing note, etc.
class StorageEvent {
  const StorageEvent({
    required this.id,
    required this.beanId,
    required this.eventType,
    required this.occurredAt,
    this.grams,
    this.notes,
    required this.createdAt,
  });

  final int id;
  final int beanId;
  final String eventType;
  final DateTime occurredAt;
  final double? grams;
  final String? notes;
  final DateTime createdAt;

  StorageEvent copyWith({
    int? id,
    int? beanId,
    String? eventType,
    DateTime? occurredAt,
    Object? grams = labSentinel,
    Object? notes = labSentinel,
    DateTime? createdAt,
  }) {
    return StorageEvent(
      id: id ?? this.id,
      beanId: beanId ?? this.beanId,
      eventType: eventType ?? this.eventType,
      occurredAt: occurredAt ?? this.occurredAt,
      grams: grams == labSentinel ? this.grams : grams as double?,
      notes: notes == labSentinel ? this.notes : notes as String?,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  Map<String, Object?> toJson() => {
    'id': id,
    'beanId': beanId,
    'eventType': eventType,
    'occurredAt': occurredAt.toIso8601String(),
    'grams': grams,
    'notes': notes,
    'createdAt': createdAt.toIso8601String(),
  };

  factory StorageEvent.fromJson(Map<String, Object?> json) {
    return StorageEvent(
      id: json['id']! as int,
      beanId: json['beanId']! as int,
      eventType: json['eventType']! as String,
      occurredAt: DateTime.parse(json['occurredAt']! as String),
      grams: (json['grams'] as num?)?.toDouble(),
      notes: json['notes'] as String?,
      createdAt: DateTime.parse(json['createdAt']! as String),
    );
  }
}

/// Recurring equipment care task (descale, clean, burr check...).
class MaintenanceTask {
  const MaintenanceTask({
    required this.id,
    this.equipmentId,
    required this.title,
    this.taskType = 'clean',
    this.intervalDays = 30,
    this.lastDoneAt,
    required this.nextDueAt,
    this.completionCount = 0,
    this.notes,
    this.isActive = true,
    required this.createdAt,
    required this.updatedAt,
  });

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

  MaintenanceTask copyWith({
    int? id,
    Object? equipmentId = labSentinel,
    String? title,
    String? taskType,
    int? intervalDays,
    Object? lastDoneAt = labSentinel,
    DateTime? nextDueAt,
    int? completionCount,
    Object? notes = labSentinel,
    bool? isActive,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return MaintenanceTask(
      id: id ?? this.id,
      equipmentId: equipmentId == labSentinel
          ? this.equipmentId
          : equipmentId as int?,
      title: title ?? this.title,
      taskType: taskType ?? this.taskType,
      intervalDays: intervalDays ?? this.intervalDays,
      lastDoneAt: lastDoneAt == labSentinel
          ? this.lastDoneAt
          : lastDoneAt as DateTime?,
      nextDueAt: nextDueAt ?? this.nextDueAt,
      completionCount: completionCount ?? this.completionCount,
      notes: notes == labSentinel ? this.notes : notes as String?,
      isActive: isActive ?? this.isActive,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  Map<String, Object?> toJson() => {
    'id': id,
    'equipmentId': equipmentId,
    'title': title,
    'taskType': taskType,
    'intervalDays': intervalDays,
    'lastDoneAt': lastDoneAt?.toIso8601String(),
    'nextDueAt': nextDueAt.toIso8601String(),
    'completionCount': completionCount,
    'notes': notes,
    'isActive': isActive,
    'createdAt': createdAt.toIso8601String(),
    'updatedAt': updatedAt.toIso8601String(),
  };

  factory MaintenanceTask.fromJson(Map<String, Object?> json) {
    return MaintenanceTask(
      id: json['id']! as int,
      equipmentId: json['equipmentId'] as int?,
      title: json['title']! as String,
      taskType: json['taskType'] as String? ?? 'clean',
      intervalDays: json['intervalDays'] as int? ?? 30,
      lastDoneAt: json['lastDoneAt'] == null
          ? null
          : DateTime.parse(json['lastDoneAt']! as String),
      nextDueAt: DateTime.parse(json['nextDueAt']! as String),
      completionCount: json['completionCount'] as int? ?? 0,
      notes: json['notes'] as String?,
      isActive: json['isActive'] as bool? ?? true,
      createdAt: DateTime.parse(json['createdAt']! as String),
      updatedAt: DateTime.parse(json['updatedAt']! as String),
    );
  }
}

/// Cafe, beans, or gear the user wants to try or buy.
class WishlistItem {
  const WishlistItem({
    required this.id,
    required this.name,
    this.kind = 'beans',
    this.roaster,
    this.location,
    this.priority = 3,
    this.estimatedPrice,
    this.notes,
    this.isDone = false,
    required this.createdAt,
    required this.updatedAt,
  });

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

  WishlistItem copyWith({
    int? id,
    String? name,
    String? kind,
    Object? roaster = labSentinel,
    Object? location = labSentinel,
    int? priority,
    Object? estimatedPrice = labSentinel,
    Object? notes = labSentinel,
    bool? isDone,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return WishlistItem(
      id: id ?? this.id,
      name: name ?? this.name,
      kind: kind ?? this.kind,
      roaster: roaster == labSentinel ? this.roaster : roaster as String?,
      location: location == labSentinel ? this.location : location as String?,
      priority: priority ?? this.priority,
      estimatedPrice: estimatedPrice == labSentinel
          ? this.estimatedPrice
          : estimatedPrice as double?,
      notes: notes == labSentinel ? this.notes : notes as String?,
      isDone: isDone ?? this.isDone,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  Map<String, Object?> toJson() => {
    'id': id,
    'name': name,
    'kind': kind,
    'roaster': roaster,
    'location': location,
    'priority': priority,
    'estimatedPrice': estimatedPrice,
    'notes': notes,
    'isDone': isDone,
    'createdAt': createdAt.toIso8601String(),
    'updatedAt': updatedAt.toIso8601String(),
  };

  factory WishlistItem.fromJson(Map<String, Object?> json) {
    return WishlistItem(
      id: json['id']! as int,
      name: json['name']! as String,
      kind: json['kind'] as String? ?? 'beans',
      roaster: json['roaster'] as String?,
      location: json['location'] as String?,
      priority: json['priority'] as int? ?? 3,
      estimatedPrice: (json['estimatedPrice'] as num?)?.toDouble(),
      notes: json['notes'] as String?,
      isDone: json['isDone'] as bool? ?? false,
      createdAt: DateTime.parse(json['createdAt']! as String),
      updatedAt: DateTime.parse(json['updatedAt']! as String),
    );
  }
}

/// Roaster directory entry with visit/rating notes.
class RoasterEntry {
  const RoasterEntry({
    required this.id,
    required this.name,
    this.location,
    this.website,
    this.rating,
    this.notes,
    this.visited = false,
    required this.createdAt,
    required this.updatedAt,
  });

  final int id;
  final String name;
  final String? location;
  final String? website;
  final double? rating;
  final String? notes;
  final bool visited;
  final DateTime createdAt;
  final DateTime updatedAt;

  RoasterEntry copyWith({
    int? id,
    String? name,
    Object? location = labSentinel,
    Object? website = labSentinel,
    Object? rating = labSentinel,
    Object? notes = labSentinel,
    bool? visited,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return RoasterEntry(
      id: id ?? this.id,
      name: name ?? this.name,
      location: location == labSentinel ? this.location : location as String?,
      website: website == labSentinel ? this.website : website as String?,
      rating: rating == labSentinel ? this.rating : rating as double?,
      notes: notes == labSentinel ? this.notes : notes as String?,
      visited: visited ?? this.visited,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  Map<String, Object?> toJson() => {
    'id': id,
    'name': name,
    'location': location,
    'website': website,
    'rating': rating,
    'notes': notes,
    'visited': visited,
    'createdAt': createdAt.toIso8601String(),
    'updatedAt': updatedAt.toIso8601String(),
  };

  factory RoasterEntry.fromJson(Map<String, Object?> json) {
    return RoasterEntry(
      id: json['id']! as int,
      name: json['name']! as String,
      location: json['location'] as String?,
      website: json['website'] as String?,
      rating: (json['rating'] as num?)?.toDouble(),
      notes: json['notes'] as String?,
      visited: json['visited'] as bool? ?? false,
      createdAt: DateTime.parse(json['createdAt']! as String),
      updatedAt: DateTime.parse(json['updatedAt']! as String),
    );
  }
}
