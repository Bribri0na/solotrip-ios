import 'package:flutter/material.dart';
import 'data/fake_profiles.dart';



void main() {
  runApp(const SoloMateApp());
}

const forest = Color(0xFF3F6E2F);
const cream = Color(0xFFFAFBF6);
const ink = Color(0xFF1E2A18);

class SoloMateApp extends StatelessWidget {
  const SoloMateApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: cream,


        body: ListView(
        children:fakeProfiles
        .map((p) => ListTile(
        title:Text(p.name),
        subtitle:Text('${p.trip.city}· ${p.baseCity}'),
      ))
  .toList()
)
      ),
    );
  }
}