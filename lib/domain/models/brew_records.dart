import 'app_preferences.dart';
import 'equipment_type.dart';
import 'roast_level.dart';

/// Coffee bean bag inventory record.
class CoffeeBean {
  const CoffeeBean({
    required this.id,
    required this.name,
    this.roaster,
    this.origin,
    this.roastDate,
    this.roastLevel = RoastLevel.medium,
    required this.bagSizeGrams,
    required this.remainingGrams,
    this.price,
    this.notes,
    this.photoPath,
    this.isFinished = false,
    this.isArchived = false,
    required this.createdAt,
    required this.updatedAt,
  });

  final int id;
  final String name;
  final String? roaster;
  final String? origin;
  final DateTime? roastDate;
  final RoastLevel roastLevel;
  final double bagSizeGrams;
  final double remainingGrams;
  final double? price;
  final String? notes;
  final String? photoPath;
  final bool isFinished;
  final bool isArchived;
  final DateTime createdAt;
  final DateTime updatedAt;

  /// Fraction of the bag still remaining in `[0.0, 1.0]`.
  double get remainingRatio {
    if (bagSizeGrams <= 0) return 0;
    return (remainingGrams / bagSizeGrams).clamp(0.0, 1.0);
  }

  /// Active means neither finished nor archived.
  bool get isActive => !isFinished && !isArchived;

  /// Cost per gram if price and bag size are both valid positive values.
  double? get pricePerGram {
    if (price == null || bagSizeGrams <= 0) return null;
    return price! / bagSizeGrams;
  }

  CoffeeBean copyWith({
    int? id,
    String? name,
    Object? roaster = _sentinel,
    Object? origin = _sentinel,
    Object? roastDate = _sentinel,
    RoastLevel? roastLevel,
    double? bagSizeGrams,
    double? remainingGrams,
    Object? price = _sentinel,
    Object? notes = _sentinel,
    Object? photoPath = _sentinel,
    bool? isFinished,
    bool? isArchived,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return CoffeeBean(
      id: id ?? this.id,
      name: name ?? this.name,
      roaster: roaster == _sentinel ? this.roaster : roaster as String?,
      origin: origin == _sentinel ? this.origin : origin as String?,
      roastDate:
          roastDate == _sentinel ? this.roastDate : roastDate as DateTime?,
      roastLevel: roastLevel ?? this.roastLevel,
      bagSizeGrams: bagSizeGrams ?? this.bagSizeGrams,
      remainingGrams: remainingGrams ?? this.remainingGrams,
      price: price == _sentinel ? this.price : price as double?,
      notes: notes == _sentinel ? this.notes : notes as String?,
      photoPath:
          photoPath == _sentinel ? this.photoPath : photoPath as String?,
      isFinished: isFinished ?? this.isFinished,
      isArchived: isArchived ?? this.isArchived,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

/// User-created brew method record. Never seeded by default.
///
/// When a method is deleted, existing brews keep their history with
/// `methodId = null` (foreign key `ON DELETE SET NULL`).
class BrewMethod {
  const BrewMethod({
    required this.id,
    required this.name,
    this.notes,
    this.defaultRatio,
    this.defaultTempC,
    required this.createdAt,
    required this.updatedAt,
  });

  final int id;
  final String name;
  final String? notes;

  /// Optional default ratio X (representing 1:X, e.g., 16.0 for 1:16).
  final double? defaultRatio;

  /// Optional default water temperature stored in Celsius.
  final double? defaultTempC;
  final DateTime createdAt;
  final DateTime updatedAt;

  BrewMethod copyWith({
    int? id,
    String? name,
    Object? notes = _sentinel,
    Object? defaultRatio = _sentinel,
    Object? defaultTempC = _sentinel,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return BrewMethod(
      id: id ?? this.id,
      name: name ?? this.name,
      notes: notes == _sentinel ? this.notes : notes as String?,
      defaultRatio: defaultRatio == _sentinel
          ? this.defaultRatio
          : defaultRatio as double?,
      defaultTempC: defaultTempC == _sentinel
          ? this.defaultTempC
          : defaultTempC as double?,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

/// Logged brew session record.
///
/// Dose and yield are stored internally in grams; waterTempC is stored in °C.
/// Ratio is derived as `yieldGrams / doseGrams` (never stale).
class BrewSession {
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
    this.flavourTags = const [],
    this.isFavourite = false,
    required this.createdAt,
    required this.updatedAt,
  });

  final int id;
  final int? beanId;
  final int? methodId;
  final DateTime brewedAt;
  final double doseGrams;
  final double yieldGrams;
  final double? waterTempC;
  final String? grindSetting;
  final int? brewTimeSeconds;

  /// Rating from 1.0 to 5.0 (half-star increments allowed), or null if unrated.
  final double? rating;
  final String? tastingNotes;
  final List<String> flavourTags;
  final bool isFavourite;
  final DateTime createdAt;
  final DateTime updatedAt;

  /// Yield divided by dose (e.g. `16.0` for `1:16`), or `0` if dose is invalid.
  double get ratio => doseGrams > 0 ? yieldGrams / doseGrams : 0;

  BrewSession copyWith({
    int? id,
    Object? beanId = _sentinel,
    Object? methodId = _sentinel,
    DateTime? brewedAt,
    double? doseGrams,
    double? yieldGrams,
    Object? waterTempC = _sentinel,
    Object? grindSetting = _sentinel,
    Object? brewTimeSeconds = _sentinel,
    Object? rating = _sentinel,
    Object? tastingNotes = _sentinel,
    List<String>? flavourTags,
    bool? isFavourite,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return BrewSession(
      id: id ?? this.id,
      beanId: beanId == _sentinel ? this.beanId : beanId as int?,
      methodId: methodId == _sentinel ? this.methodId : methodId as int?,
      brewedAt: brewedAt ?? this.brewedAt,
      doseGrams: doseGrams ?? this.doseGrams,
      yieldGrams: yieldGrams ?? this.yieldGrams,
      waterTempC:
          waterTempC == _sentinel ? this.waterTempC : waterTempC as double?,
      grindSetting: grindSetting == _sentinel
          ? this.grindSetting
          : grindSetting as String?,
      brewTimeSeconds: brewTimeSeconds == _sentinel
          ? this.brewTimeSeconds
          : brewTimeSeconds as int?,
      rating: rating == _sentinel ? this.rating : rating as double?,
      tastingNotes: tastingNotes == _sentinel
          ? this.tastingNotes
          : tastingNotes as String?,
      flavourTags: flavourTags ?? this.flavourTags,
      isFavourite: isFavourite ?? this.isFavourite,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

/// Saved favourite recipe with reusable brew parameters.
class BrewRecipe {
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

  double get ratio => doseGrams > 0 ? yieldGrams / doseGrams : 0;

  BrewRecipe copyWith({
    int? id,
    String? name,
    Object? methodId = _sentinel,
    double? doseGrams,
    double? yieldGrams,
    Object? waterTempC = _sentinel,
    Object? grindSetting = _sentinel,
    Object? brewTimeSeconds = _sentinel,
    Object? notes = _sentinel,
    Object? sourceBrewId = _sentinel,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return BrewRecipe(
      id: id ?? this.id,
      name: name ?? this.name,
      methodId: methodId == _sentinel ? this.methodId : methodId as int?,
      doseGrams: doseGrams ?? this.doseGrams,
      yieldGrams: yieldGrams ?? this.yieldGrams,
      waterTempC:
          waterTempC == _sentinel ? this.waterTempC : waterTempC as double?,
      grindSetting: grindSetting == _sentinel
          ? this.grindSetting
          : grindSetting as String?,
      brewTimeSeconds: brewTimeSeconds == _sentinel
          ? this.brewTimeSeconds
          : brewTimeSeconds as int?,
      notes: notes == _sentinel ? this.notes : notes as String?,
      sourceBrewId: sourceBrewId == _sentinel
          ? this.sourceBrewId
          : sourceBrewId as int?,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

/// Standalone brewing equipment record (kept decoupled from brews).
class EquipmentItem {
  const EquipmentItem({
    required this.id,
    required this.name,
    this.type = EquipmentType.other,
    this.brandModel,
    this.notes,
    required this.createdAt,
    required this.updatedAt,
  });

  final int id;
  final String name;
  final EquipmentType type;
  final String? brandModel;
  final String? notes;
  final DateTime createdAt;
  final DateTime updatedAt;

  EquipmentItem copyWith({
    int? id,
    String? name,
    EquipmentType? type,
    Object? brandModel = _sentinel,
    Object? notes = _sentinel,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return EquipmentItem(
      id: id ?? this.id,
      name: name ?? this.name,
      type: type ?? this.type,
      brandModel:
          brandModel == _sentinel ? this.brandModel : brandModel as String?,
      notes: notes == _sentinel ? this.notes : notes as String?,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

/// Full portable backup payload for JSON export and import.
class BackupPayload {
  const BackupPayload({
    required this.schemaVersion,
    required this.exportedAt,
    required this.preferences,
    required this.beans,
    required this.methods,
    required this.brews,
    required this.recipes,
    required this.equipment,
  });

  final int schemaVersion;
  final DateTime exportedAt;
  final AppPreferences preferences;
  final List<CoffeeBean> beans;
  final List<BrewMethod> methods;
  final List<BrewSession> brews;
  final List<BrewRecipe> recipes;
  final List<EquipmentItem> equipment;

  bool get isEmpty =>
      beans.isEmpty &&
      methods.isEmpty &&
      brews.isEmpty &&
      recipes.isEmpty &&
      equipment.isEmpty;
}

const Object _sentinel = Object();
