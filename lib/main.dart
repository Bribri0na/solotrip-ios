import 'package:flutter/material.dart';
import 'data/fake_profiles.dart';
import 'theme/colors.dart';
import 'widgets/swipe_deck.dart';


void main() {
  runApp(const SoloMateApp());
}


class SoloMateApp extends StatelessWidget {
  const SoloMateApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: forest),
        scaffoldBackgroundColor: cream,
      ),
      home: Scaffold(
        backgroundColor: cream,


        body: SafeArea(
          child:Padding(
            padding:const EdgeInsets.all(16),
            child:SwipeDeck(profiles: fakeProfiles)
          ),
        ),
      ),
    );
  }
}
