import '../models/brew_records.dart';

/// RFC-4180-style CSV export for beans, brews, and generic lab records.
abstract final class CsvExporter {
  static String escapeField(Object? value) {
    if (value == null) return '';
    final text = value.toString();
    if (text.contains(',') ||
        text.contains('"') ||
        text.contains('\n') ||
        text.contains('\r')) {
      return '"${text.replaceAll('"', '""')}"';
    }
    return text;
  }

  static String row(List<Object?> fields) => fields.map(escapeField).join(',');

  static String table(List<String> headers, List<List<Object?>> rows) {
    return [row(headers), for (final r in rows) row(r)].join('\r\n');
  }

  static String beansCsv(List<CoffeeBean> beans) {
    return table(
      const [
        'id',
        'name',
        'roaster',
        'origin',
        'roastDate',
        'roastLevel',
        'bagSizeGrams',
        'remainingGrams',
        'price',
        'isFinished',
        'isArchived',
        'notes',
      ],
      [
        for (final b in beans)
          [
            b.id,
            b.name,
            b.roaster,
            b.origin,
            b.roastDate?.toIso8601String(),
            b.roastLevel.code,
            b.bagSizeGrams,
            b.remainingGrams,
            b.price,
            b.isFinished,
            b.isArchived,
            b.notes,
          ],
      ],
    );
  }

  static String brewsCsv(
    List<BrewSession> brews, {
    Map<int, CoffeeBean> beansById = const {},
    Map<int, BrewMethod> methodsById = const {},
  }) {
    return table(
      const [
        'id',
        'brewedAt',
        'bean',
        'method',
        'doseGrams',
        'yieldGrams',
        'ratio',
        'waterTempC',
        'grindSetting',
        'brewTimeSeconds',
        'rating',
        'flavourTags',
        'isFavourite',
        'tastingNotes',
      ],
      [
        for (final brew in brews)
          [
            brew.id,
            brew.brewedAt.toIso8601String(),
            beansById[brew.beanId]?.name ?? brew.beanId,
            methodsById[brew.methodId]?.name ?? brew.methodId,
            brew.doseGrams,
            brew.yieldGrams,
            brew.ratio.toStringAsFixed(2),
            brew.waterTempC,
            brew.grindSetting,
            brew.brewTimeSeconds,
            brew.rating,
            brew.flavourTags.join('; '),
            brew.isFavourite,
            brew.tastingNotes,
          ],
      ],
    );
  }

  /// CSV from JSON-like record maps (lab records' toJson), headers from
  /// the first record; empty list yields just a header-less empty string
  /// unless [headers] are supplied.
  static String recordsCsv(
    List<Map<String, Object?>> records, {
    List<String>? headers,
  }) {
    final cols =
        headers ??
        (records.isEmpty ? const <String>[] : records.first.keys.toList());
    if (cols.isEmpty) return '';
    return table(cols, [
      for (final record in records) [for (final col in cols) record[col]],
    ]);
  }

  /// Rough byte size of an export string (UTF-8 upper bound via runes).
  static int byteSize(String text) => text.codeUnits.length;
}
