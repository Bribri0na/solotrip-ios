import 'package:flutter/material.dart';
import 'data/fake_profiles.dart';
import 'widgets/profile_card.dart';
import 'theme/colors.dart';




void main() {
  runApp(const SoloMateApp());
}


class SoloMateApp extends StatelessWidget {
  const SoloMateApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: cream,


        body: SafeArea(
          child:Padding(
            padding:const EdgeInsets.all(16),
            child: ProfileCard(profile:fakeProfiles[1]),
          ),
        ),
      ),
    );
  }
}
