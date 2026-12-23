import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:wmimo/app/utils/holiday_logo_utils.dart';

void main() {
  group('HolidayLogoUtils Tests', () {
    test('All 8 holiday asset PNGs and Windows ICOs exist on disk', () {
      expect(HolidayLogoUtils.holidayAssets.length, 8);
      for (final entry in HolidayLogoUtils.holidayAssets.entries) {
        expect(File(entry.value).existsSync(), isTrue, reason: 'Missing ${entry.value}');
        final icoPath = 'assets/images/holidays/${entry.key}.ico';
        expect(File(icoPath).existsSync(), isTrue, reason: 'Missing $icoPath');
      }
      expect(
        HolidayLogoUtils.currentTrayIconAsset(isWindows: true, now: DateTime(2026, 12, 25)),
        'assets/images/holidays/christmas.ico',
      );
      expect(
        HolidayLogoUtils.currentTrayIconAsset(isWindows: false, now: DateTime(2026, 12, 25)),
        'assets/images/holidays/christmas.png',
      );
      expect(
        HolidayLogoUtils.currentTrayIconAsset(isWindows: true, now: DateTime(2026, 12, 16)),
        isNull,
      );
      HolidayLogoUtils.enabled = false;
      expect(
        HolidayLogoUtils.currentAppIconAsset(now: DateTime(2026, 12, 25)),
        HolidayLogoUtils.defaultIconAsset,
      );
      expect(
        HolidayLogoUtils.currentTrayIconAsset(isWindows: true, now: DateTime(2026, 12, 25)),
        isNull,
      );
      HolidayLogoUtils.enabled = true;
    });

    test('Resolves fixed-date holidays accurately', () {
      expect(HolidayLogoUtils.activeHolidayId(now: DateTime(2026, 12, 31)), 'new_year');
      expect(HolidayLogoUtils.activeHolidayId(now: DateTime(2027, 1, 1)), 'new_year');
      expect(HolidayLogoUtils.activeHolidayId(now: DateTime(2027, 1, 3)), 'new_year');
      expect(HolidayLogoUtils.activeHolidayId(now: DateTime(2027, 2, 14)), 'valentine');
      expect(HolidayLogoUtils.activeHolidayId(now: DateTime(2027, 3, 17)), 'st_patrick');
      expect(HolidayLogoUtils.activeHolidayId(now: DateTime(2027, 7, 4)), 'independence');
      expect(HolidayLogoUtils.activeHolidayId(now: DateTime(2026, 10, 31)), 'halloween');
      expect(HolidayLogoUtils.activeHolidayId(now: DateTime(2026, 11, 1)), 'halloween');
      expect(HolidayLogoUtils.activeHolidayId(now: DateTime(2026, 12, 25)), 'christmas');
      expect(
        HolidayLogoUtils.currentAppIconAsset(now: DateTime(2026, 12, 25)),
        'assets/images/holidays/christmas.png',
      );
    });

    test('Computes dynamic Easter & Thanksgiving dates accurately', () {
      // Easter Sunday: 2026-04-05, 2027-03-28
      expect(HolidayLogoUtils.easterSunday(2026), DateTime(2026, 4, 5));
      expect(HolidayLogoUtils.easterSunday(2027), DateTime(2027, 3, 28));
      expect(HolidayLogoUtils.activeHolidayId(now: DateTime(2026, 4, 5)), 'easter');
      expect(HolidayLogoUtils.activeHolidayId(now: DateTime(2027, 3, 28)), 'easter');

      // Thanksgiving (4th Thursday of November): 2026-11-26, 2027-11-25
      expect(HolidayLogoUtils.thanksgivingDay(2026), DateTime(2026, 11, 26));
      expect(HolidayLogoUtils.thanksgivingDay(2027), DateTime(2027, 11, 25));
      expect(HolidayLogoUtils.activeHolidayId(now: DateTime(2026, 11, 26)), 'thanksgiving');
      expect(HolidayLogoUtils.activeHolidayId(now: DateTime(2027, 11, 25)), 'thanksgiving');
    });

    test('Returns default icon asset outside holiday windows', () {
      expect(HolidayLogoUtils.activeHolidayId(now: DateTime(2026, 12, 16)), isNull);
      expect(
        HolidayLogoUtils.currentAppIconAsset(now: DateTime(2026, 12, 16)),
        HolidayLogoUtils.defaultIconAsset,
      );
      expect(
        HolidayLogoUtils.currentAppIconAsset(
          now: DateTime(2026, 6, 10),
          fallback: 'assets/images/app_icon_128.png',
        ),
        'assets/images/app_icon_128.png',
      );
    });
  });
}
