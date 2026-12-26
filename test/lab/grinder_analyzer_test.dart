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

  group('trend', () {
    test('returns insufficient when fewer than two numeric logs exist', () {
      expect(
        GrinderLogAnalyzer.trend(const []).direction,
        GrindTrendDirection.insufficient,
      );
      expect(
        GrinderLogAnalyzer.trend([
          makeLog(id: 1, settingLabel: '18'),
          makeLog(id: 2, settingLabel: 'medium'),
        ]).direction,
        GrindTrendDirection.insufficient,
      );
    });

    test('detects finer trend regardless of input order', () {
      final logs = [
        makeLog(id: 2, settingLabel: '18', loggedAt: DateTime(2026, 12, 24)),
        makeLog(id: 1, settingLabel: '20', loggedAt: DateTime(2026, 12, 20)),
      ];
      final res = GrinderLogAnalyzer.trend(logs);
      expect(res.direction, GrindTrendDirection.finer);
      expect(res.delta, closeTo(-2, 1e-6));
      expect(res.startValue, closeTo(20, 1e-6));
      expect(res.endValue, closeTo(18, 1e-6));
    });

    test('detects coarser trend across odd sample counts', () {
      final logs = [
        makeLog(id: 1, settingLabel: '15', loggedAt: DateTime(2026, 12, 20)),
        makeLog(id: 2, settingLabel: '16', loggedAt: DateTime(2026, 12, 22)),
        makeLog(id: 3, settingLabel: '18', loggedAt: DateTime(2026, 12, 24)),
      ];
      final res = GrinderLogAnalyzer.trend(logs);
      expect(res.direction, GrindTrendDirection.coarser);
      expect(res.delta, closeTo(3, 1e-6));
      expect(res.sampleCount, 3);
    });

    test('treats small variation as steady', () {
      final logs = [
        makeLog(id: 1, settingLabel: '18.0', loggedAt: DateTime(2026, 12, 20)),
        makeLog(id: 2, settingLabel: '18.2', loggedAt: DateTime(2026, 12, 22)),
      ];
      expect(
        GrinderLogAnalyzer.trend(logs).direction,
        GrindTrendDirection.steady,
      );
    });

    test('scopes trend calculation by beanId and methodId', () {
      final logs = [
        makeLog(
          id: 1,
          beanId: 1,
          methodId: 10,
          settingLabel: '20',
          loggedAt: DateTime(2026, 12, 20),
        ),
        makeLog(
          id: 2,
          beanId: 1,
          methodId: 10,
          settingLabel: '17',
          loggedAt: DateTime(2026, 12, 22),
        ),
        makeLog(
          id: 3,
          beanId: 2,
          methodId: 10,
          settingLabel: '30',
          loggedAt: DateTime(2026, 12, 24),
        ),
      ];
      final res = GrinderLogAnalyzer.trend(logs, beanId: 1, methodId: 10);
      expect(res.direction, GrindTrendDirection.finer);
      expect(res.sampleCount, 2);
    });
  });

  group('ratingByBucket', () {
    test('aggregates counts, dialed-in counts, and average ratings', () {
      final logs = [
        makeLog(id: 1, settingLabel: '18.1', rating: 3.0),
        makeLog(id: 2, settingLabel: '18.9', rating: 5.0, dialedIn: true),
        makeLog(id: 3, settingLabel: '20.2', rating: null),
        makeLog(id: 4, settingLabel: 'coarse', rating: 4.0),
      ];
      final buckets = GrinderLogAnalyzer.ratingByBucket(logs);
      expect(buckets, hasLength(2));
      expect(buckets[0].label, '18–19');
      expect(buckets[0].count, 2);
      expect(buckets[0].dialedInCount, 1);
      expect(buckets[0].averageRating, closeTo(4.0, 1e-6));
      expect(buckets[1].label, '20–21');
      expect(buckets[1].count, 1);
      expect(buckets[1].averageRating, isNull);
    });

    test('returns empty for invalid bucket size or empty logs', () {
      expect(
        GrinderLogAnalyzer.ratingByBucket([makeLog()], bucketSize: 0),
        isEmpty,
      );
      expect(GrinderLogAnalyzer.ratingByBucket(const []), isEmpty);
    });
  });

  group('recommend and serialization', () {
    test('recommends starting fresh when no matching logs exist', () {
      final text = GrinderLogAnalyzer.recommend(
        const [],
        beanName: 'Ethiopia',
        methodName: 'V60',
      );
      expect(text, contains('No grinder logs yet'));
      expect(text, contains('Ethiopia · V60'));
    });

    test('recommends dialed-in anchor with trend context', () {
      final logs = [
        makeLog(
          id: 1,
          beanId: 1,
          methodId: 2,
          settingLabel: '20',
          rating: 3.5,
          loggedAt: DateTime(2026, 12, 20),
        ),
        makeLog(
          id: 2,
          beanId: 1,
          methodId: 2,
          settingLabel: '18.5',
          rating: 4.5,
          dialedIn: true,
          loggedAt: DateTime(2026, 12, 24),
        ),
      ];
      final text = GrinderLogAnalyzer.recommend(
        logs,
        beanId: 1,
        methodId: 2,
        beanName: 'Kenya',
      );
      expect(text, contains('Dialed in at 18.5'));
      expect(text, contains('4.5/5'));
      expect(text, contains('trend finer'));
    });

    test('recommends adjusting when best log is not dialed in', () {
      final high = makeLog(id: 1, settingLabel: '17', rating: 4.0);
      final low = makeLog(id: 2, settingLabel: '22', rating: 2.5);
      expect(
        GrinderLogAnalyzer.recommend([high]),
        contains('mark it dialed in once repeatable'),
      );
      expect(
        GrinderLogAnalyzer.recommend([low]),
        contains('adjust one step finer or coarser'),
      );
    });

    test('GrinderSettingLog JSON round-trips cleanly', () {
      final original = makeLog(
        id: 7,
        beanId: 2,
        methodId: 3,
        equipmentId: 4,
        settingLabel: '2+3 clicks',
        settingValue: 23,
        dialedIn: true,
        rating: 4.5,
        notes: 'Sweet finish',
      );
      final restored = GrinderSettingLog.fromJson(original.toJson());
      expect(restored.id, 7);
      expect(restored.beanId, 2);
      expect(restored.methodId, 3);
      expect(restored.equipmentId, 4);
      expect(restored.settingLabel, '2+3 clicks');
      expect(restored.settingValue, 23);
      expect(restored.dialedIn, isTrue);
      expect(restored.rating, 4.5);
      expect(restored.notes, 'Sweet finish');
    });
  });
}
