import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:wmimo/app/modules/profile_manager.dart';
import 'package:wmimo/i18n/strings.g.dart';
import 'package:wmimo/screens/widgets/profiles_reorder_sheet.dart';

void main() {
  setUp(() {
    LocaleSettings.setLocaleRawSync('en');
    final profiles = ProfileManager.getProfiles();
    profiles.clear();
    profiles.addAll([
      ProfileSetting(id: 'p1', remark: 'Alpha Airport', url: 'https://alpha.example.com/sub'),
      ProfileSetting(id: 'p2', remark: 'Beta Airport', url: 'https://beta.example.com/sub'),
      ProfileSetting(id: 'p3', remark: 'Gamma Airport', url: 'https://gamma.example.com/sub'),
    ]);
  });

  tearDown(() {
    ProfileManager.getProfiles().clear();
  });

  test('ProfileManager.reorder moves items accurately and guards bounds', () {
    // Move p1 (0) after p2 (newIndex=2 -> adjusted to 1)
    ProfileManager.reorder(0, 2);
    expect(ProfileManager.getProfiles().map((e) => e.id).toList(), ['p2', 'p1', 'p3']);

    // Move p3 (2) to top (0)
    ProfileManager.reorder(2, 0);
    expect(ProfileManager.getProfiles().map((e) => e.id).toList(), ['p3', 'p2', 'p1']);

    // Out-of-bounds indices are safely ignored
    ProfileManager.reorder(-1, 0);
    ProfileManager.reorder(0, 99);
    expect(ProfileManager.getProfiles().map((e) => e.id).toList(), ['p3', 'p2', 'p1']);
  });

  testWidgets('ProfilesReorderSheet renders profiles and supports pin-to-top', (tester) async {
    int changedCalls = 0;

    await tester.pumpWidget(
      TranslationProvider(
        child: MaterialApp(
          home: Scaffold(
            body: ProfilesReorderSheet(
              isDialog: true,
              onChanged: () => changedCalls++,
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Alpha Airport'), findsOneWidget);
    expect(find.text('Beta Airport'), findsOneWidget);
    expect(find.text('Gamma Airport'), findsOneWidget);
    expect(find.byIcon(Icons.drag_handle_rounded), findsNWidgets(3));

    // Only index > 0 items show the pin-to-top button (2 buttons for 3 items)
    final pinButtons = find.byIcon(Icons.vertical_align_top_rounded);
    expect(pinButtons, findsNWidgets(2));

    // Tap the second pin button (Gamma Airport at index 2) to move it to top
    await tester.tap(pinButtons.last);
    await tester.pumpAndSettle();

    expect(changedCalls, 1);
    expect(ProfileManager.getProfiles().map((e) => e.id).toList(), ['p3', 'p1', 'p2']);
  });
}
