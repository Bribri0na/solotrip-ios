import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:solomate_app/data/fake_profiles.dart';
import 'package:solomate_app/widgets/profile_card.dart';

void main() {
  testWidgets('ProfileCard shows name and vouch badge for Mateo', (tester) async {
  
    await tester.pumpWidget(
      MaterialApp(home: Scaffold(body: ProfileCard(profile: fakeProfiles[1]))),
    );


    expect(find.text('Buenos Aires'), findsOneWidget);
    expect(find.text('Vouched by 7 women'), findsOneWidget);
    expect(find.text('5 verified trips'), findsOneWidget);
  });
}