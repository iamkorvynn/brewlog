import 'package:brewlog/domain/logic/grinder_log_analyzer.dart';
import 'package:brewlog/domain/models/lab_records.dart';
import 'package:flutter_test/flutter_test.dart';

GrinderSettingLog makeLog({
  int id = 1,
  int? beanId,
  int? methodId,
  int? equipmentId,
  String settingLabel = '18.5',
  double? settingValue,
  bool dialedIn = false,
  double? rating,
  String? notes,
  DateTime? loggedAt,
}) {
  final at = loggedAt ?? DateTime(2026, 12, 26, 8);
  return GrinderSettingLog(
    id: id,
    beanId: beanId,
    methodId: methodId,
    equipmentId: equipmentId,
    settingLabel: settingLabel,
    settingValue: settingValue,
    dialedIn: dialedIn,
    rating: rating,
    notes: notes,
    loggedAt: at,
    createdAt: at,
    updatedAt: at,
  );
}

void main() {
  group('parseSettingValue', () {
    test('parses plain decimals and comma decimals', () {
      expect(GrinderLogAnalyzer.parseSettingValue('18.5'), closeTo(18.5, 1e-6));
      expect(GrinderLogAnalyzer.parseSettingValue('18,5'), closeTo(18.5, 1e-6));
      expect(GrinderLogAnalyzer.parseSettingValue('20'), closeTo(20, 1e-6));
    });

    test('parses annotated numeric labels', () {
      expect(
        GrinderLogAnalyzer.parseSettingValue('22 clicks'),
        closeTo(22, 1e-6),
      );
      expect(
        GrinderLogAnalyzer.parseSettingValue('setting 3.2'),
        closeTo(3.2, 1e-6),
      );
      expect(GrinderLogAnalyzer.parseSettingValue('#14'), closeTo(14, 1e-6));
    });

    test('parses rotation + click notation with default and custom steps', () {
      expect(
        GrinderLogAnalyzer.parseSettingValue('2+3 clicks'),
        closeTo(23, 1e-6),
      );
      expect(
        GrinderLogAnalyzer.parseSettingValue('1 + 4.5'),
        closeTo(14.5, 1e-6),
      );
      expect(
        GrinderLogAnalyzer.parseSettingValue('2r+3', clicksPerRotation: 12),
        closeTo(27, 1e-6),
      );
    });

    test('rejects blank, non-numeric, negative, and invalid rotation size', () {
      expect(GrinderLogAnalyzer.parseSettingValue(''), isNull);
      expect(GrinderLogAnalyzer.parseSettingValue('   '), isNull);
      expect(GrinderLogAnalyzer.parseSettingValue('fine'), isNull);
      expect(GrinderLogAnalyzer.parseSettingValue('-2'), isNull);
      expect(
        GrinderLogAnalyzer.parseSettingValue('2+3', clicksPerRotation: 0),
        isNull,
      );
    });
  });

  group('effectiveSettingValue', () {
    test('prefers explicit non-negative finite settingValue', () {
      final log = makeLog(settingLabel: '2+3 clicks', settingValue: 19.25);
      expect(
        GrinderLogAnalyzer.effectiveSettingValue(log),
        closeTo(19.25, 1e-6),
      );
    });

    test(
      'falls back to parsing label when explicit value is missing or bad',
      () {
        expect(
          GrinderLogAnalyzer.effectiveSettingValue(
            makeLog(settingLabel: '16.5'),
          ),
          closeTo(16.5, 1e-6),
        );
        expect(
          GrinderLogAnalyzer.effectiveSettingValue(
            makeLog(settingLabel: '16.5', settingValue: double.nan),
          ),
          closeTo(16.5, 1e-6),
        );
        expect(
          GrinderLogAnalyzer.effectiveSettingValue(
            makeLog(settingLabel: 'medium', settingValue: -1),
          ),
          isNull,
        );
      },
    );
  });

  group('bestSetting and grouping', () {
    test('prefers dialedIn over higher non-dialed rating', () {
      final a = makeLog(id: 1, settingLabel: '18', rating: 5.0);
      final b = makeLog(id: 2, settingLabel: '19', rating: 3.5, dialedIn: true);
      expect(GrinderLogAnalyzer.bestSetting([a, b])?.id, 2);
    });

    test('breaks ties by higher rating then recency', () {
      final oldRated = makeLog(
        id: 1,
        settingLabel: '18',
        rating: 4.5,
        loggedAt: DateTime(2026, 12, 20),
      );
      final newRated = makeLog(
        id: 2,
        settingLabel: '18.5',
        rating: 4.5,
        loggedAt: DateTime(2026, 12, 25),
      );
      final unrated = makeLog(
        id: 3,
        settingLabel: '19',
        loggedAt: DateTime(2026, 12, 26),
      );
      expect(
        GrinderLogAnalyzer.bestSetting([oldRated, newRated, unrated])?.id,
        2,
      );
    });

    test('filters bestSetting by bean, method, and equipment', () {
      final logs = [
        makeLog(id: 1, beanId: 1, methodId: 10, equipmentId: 100, rating: 5),
        makeLog(
          id: 2,
          beanId: 1,
          methodId: 20,
          equipmentId: 100,
          rating: 4,
          dialedIn: true,
        ),
        makeLog(id: 3, beanId: 2, methodId: 10, equipmentId: 200, rating: 3),
      ];
      expect(
        GrinderLogAnalyzer.bestSetting(logs, beanId: 1, methodId: 10)?.id,
        1,
      );
      expect(GrinderLogAnalyzer.bestSetting(logs, equipmentId: 200)?.id, 3);
      expect(GrinderLogAnalyzer.bestSetting(logs, beanId: 99), isNull);
    });

    test('bestSettingsByBean omits unlinked logs', () {
      final logs = [
        makeLog(id: 1, beanId: 1, settingLabel: '18', rating: 3),
        makeLog(id: 2, beanId: 1, settingLabel: '17.5', dialedIn: true),
        makeLog(id: 3, beanId: null, settingLabel: '20', dialedIn: true),
      ];
      final map = GrinderLogAnalyzer.bestSettingsByBean(logs);
      expect(map.keys, [1]);
      expect(map[1]?.id, 2);
    });

    test('bestSettingsByBeanAndMethod sorts dialed-in groups first', () {
      final logs = [
        makeLog(
          id: 1,
          beanId: 1,
          methodId: 10,
          rating: 4,
          loggedAt: DateTime(2026, 12, 26),
        ),
        makeLog(
          id: 2,
          beanId: 2,
          methodId: 10,
          dialedIn: true,
          loggedAt: DateTime(2026, 12, 20),
        ),
        makeLog(id: 3, beanId: 2, methodId: 10, rating: 3),
        makeLog(id: 4, beanId: null, methodId: null, rating: 5),
      ];
      final groups = GrinderLogAnalyzer.bestSettingsByBeanAndMethod(logs);
      expect(groups, hasLength(2));
      expect(groups.first.beanId, 2);
      expect(groups.first.best.id, 2);
      expect(groups.first.count, 2);
    });
  });

  group('summary metrics and validation', () {
    test('dialedInShare and averageRating handle empty and mixed logs', () {
      expect(GrinderLogAnalyzer.dialedInShare(const []), 0);
      expect(GrinderLogAnalyzer.averageRating(const []), isNull);
      final logs = [
        makeLog(id: 1, dialedIn: true, rating: 4.5),
        makeLog(id: 2, dialedIn: false, rating: 3.5),
        makeLog(id: 3, dialedIn: true, rating: null),
        makeLog(id: 4, dialedIn: false, rating: null),
      ];
      expect(GrinderLogAnalyzer.dialedInShare(logs), closeTo(0.5, 1e-6));
      expect(GrinderLogAnalyzer.averageRating(logs), closeTo(4.0, 1e-6));
    });

    test('validate checks label, numeric value, and rating bounds', () {
      expect(GrinderLogAnalyzer.validate(settingLabel: '   '), isNotNull);
      expect(GrinderLogAnalyzer.validate(settingLabel: 'a' * 61), isNotNull);
      expect(
        GrinderLogAnalyzer.validate(settingLabel: '18', rawSettingValue: '-3'),
        isNotNull,
      );
      expect(
        GrinderLogAnalyzer.validate(settingLabel: '18', rawSettingValue: 'abc'),
        isNotNull,
      );
      expect(
        GrinderLogAnalyzer.validate(settingLabel: '18', rating: 0.5),
        isNotNull,
      );
      expect(
        GrinderLogAnalyzer.validate(settingLabel: '18', rating: 5.5),
        isNotNull,
      );
      expect(
        GrinderLogAnalyzer.validate(
          settingLabel: '2+3 clicks',
          rawSettingValue: '23',
          rating: 4.5,
        ),
        isNull,
      );
    });
  });
}
