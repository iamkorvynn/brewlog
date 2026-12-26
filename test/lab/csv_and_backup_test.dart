import 'package:brewlog/domain/logic/csv_exporter.dart';
import 'package:brewlog/domain/logic/full_backup.dart';
import 'package:brewlog/domain/models/brew_records.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('CsvExporter', () {
    test('escapes commas, quotes, and newlines', () {
      expect(CsvExporter.escapeField('plain'), 'plain');
      expect(CsvExporter.escapeField('a,b'), '"a,b"');
      expect(CsvExporter.escapeField('say "hi"'), '"say ""hi"""');
      expect(CsvExporter.escapeField('line1\nline2'), '"line1\nline2"');
      expect(CsvExporter.escapeField(null), '');
    });
    test('beans CSV has header and rows', () {
      final csv = CsvExporter.beansCsv([
        CoffeeBean(
          id: 1,
          name: 'Huila, Pink Bourbon',
          bagSizeGrams: 250,
          remainingGrams: 180,
          createdAt: DateTime(2026, 12, 1),
          updatedAt: DateTime(2026, 12, 1),
        ),
      ]);
      final lines = csv.split('\r\n');
      expect(lines.first, startsWith('id,name,roaster'));
      expect(lines[1], contains('"Huila, Pink Bourbon"'));
    });
    test('brews CSV resolves bean/method names and ratio', () {
      final bean = CoffeeBean(
        id: 1,
        name: 'Bean',
        bagSizeGrams: 250,
        remainingGrams: 200,
        createdAt: DateTime(2026),
        updatedAt: DateTime(2026),
      );
      final csv = CsvExporter.brewsCsv(
        [
          BrewSession(
            id: 1,
            beanId: 1,
            brewedAt: DateTime(2026, 12, 26),
            doseGrams: 15,
            yieldGrams: 240,
            rating: 4.5,
            flavourTags: const ['citrus', 'honey'],
            createdAt: DateTime(2026),
            updatedAt: DateTime(2026),
          ),
        ],
        beansById: {1: bean},
      );
      expect(csv, contains('Bean'));
      expect(csv, contains('16.00'));
      expect(csv, contains('citrus; honey'));
    });
    test('records CSV from maps, empty safe', () {
      expect(CsvExporter.recordsCsv(const []), '');
      final csv = CsvExporter.recordsCsv([
        {'id': 1, 'name': 'x'},
        {'id': 2, 'name': 'y,z'},
      ]);
      expect(csv.split('\r\n').length, 3);
      expect(csv, contains('"y,z"'));
    });
  });

  group('FullBackup', () {
    test('checksum stable and verifies', () {
      final sum = FullBackup.checksum('brewlog');
      expect(sum.length, 16);
      expect(FullBackup.verifyChecksum('brewlog', sum), isTrue);
      expect(FullBackup.verifyChecksum('brewlog!', sum), isFalse);
    });
    test('encode/decode round-trip', () {
      final encoded = FullBackup.encode(
        corePayloadJson: '{"app":"BrewLog","schemaVersion":1}',
        labTables: {
          'wishlistItems': [
            {'id': 1, 'name': 'Guji'},
          ],
        },
        now: DateTime.utc(2026, 12, 26),
      );
      final decoded = FullBackup.decode(encoded);
      expect(decoded.corePayloadJson, contains('schemaVersion'));
      expect(decoded.labTables['wishlistItems']!.single['name'], 'Guji');
      expect(FullBackup.totalLabRecords(decoded.labTables), 1);
      expect(decoded.exportedAt, DateTime.utc(2026, 12, 26));
    });
    test('decode rejects garbage and foreign backups', () {
      expect(() => FullBackup.decode('not json'), throwsFormatException);
      expect(
        () => FullBackup.decode('{"app":"Other","exportVersion":2}'),
        throwsFormatException,
      );
      expect(
        () =>
            FullBackup.decode('{"app":"BrewLog","exportVersion":99,"core":{}}'),
        throwsFormatException,
      );
    });
  });
}
