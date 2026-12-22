import 'package:flutter_test/flutter_test.dart';
import 'package:wmimo/app/utils/node_delay_cache.dart';

void main() {
  setUp(() {
    NodeDelayCache.clearAllForTest();
  });

  tearDown(() {
    NodeDelayCache.clearAllForTest();
  });

  test('caches delays per profile independently without cross-bleeding', () {
    final now = DateTime(2026, 12, 22, 14, 0);
    NodeDelayCache.put('airport_a', 'HK 01', 42, now: now, persist: false);
    NodeDelayCache.put('airport_a', 'US 01', -1, now: now, persist: false);
    NodeDelayCache.put('airport_b', 'HK 01', 180, now: now, persist: false);

    final a = NodeDelayCache.getForProfile('airport_a', now: now);
    final b = NodeDelayCache.getForProfile('airport_b', now: now);

    expect(a, {'HK 01': 42, 'US 01': -1});
    expect(b, {'HK 01': 180});
  });

  test('ignores zero delays and expires entries past TTL', () {
    final t0 = DateTime(2026, 12, 22, 14, 0);
    NodeDelayCache.put('airport_a', 'ZeroNode', 0, now: t0, persist: false);
    NodeDelayCache.put('airport_a', 'FastNode', 35, now: t0, persist: false);

    expect(NodeDelayCache.getForProfile('airport_a', now: t0), {'FastNode': 35});

    final t29 = t0.add(const Duration(minutes: 29));
    expect(NodeDelayCache.getForProfile('airport_a', now: t29), {'FastNode': 35});

    final t31 = t0.add(const Duration(minutes: 31));
    expect(NodeDelayCache.getForProfile('airport_a', now: t31), isEmpty);
  });

  test('putAll and clearProfile work as expected', () {
    final now = DateTime(2026, 12, 22, 14, 0);
    NodeDelayCache.putAll(
      'airport_a',
      {'JP 01': 68, 'SG 02': 95, 'Empty': 0},
      now: now,
      persist: false,
    );
    expect(
      NodeDelayCache.getForProfile('airport_a', now: now),
      {'JP 01': 68, 'SG 02': 95},
    );

    NodeDelayCache.clearProfile('airport_a', persist: false);
    expect(NodeDelayCache.getForProfile('airport_a', now: now), isEmpty);
  });
}
