import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:solomate_app/data/fake_profiles.dart';
import 'package:solomate_app/widgets/profile_card.dart';

void main() {
  testWidgets('ProfileCard shows name and vouch badge for Mateo', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(body: ProfileCard(profile: fakeProfiles[1])),
      ),
    );

    expect(find.text('Mateo'), findsOneWidget);

    await tester.scrollUntilVisible(find.text('Vouched by 7 women'), 200);
    expect(find.text('Vouched by 7 women'), findsOneWidget);
  });

  testWidgets('ProfileCard does not show a vouch badge for women', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(body: ProfileCard(profile: fakeProfiles[0])),
      ),
    );

    await tester.scrollUntilVisible(find.textContaining('verified trips'), 200);
    expect(find.textContaining('Vouched'), findsNothing);
  });
}
