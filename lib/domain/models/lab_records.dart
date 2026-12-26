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
