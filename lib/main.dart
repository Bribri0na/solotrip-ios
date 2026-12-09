import 'package:flutter/material.dart';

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
        body: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: const [
              Text('🦕', style: TextStyle(fontSize: 64)),
              SizedBox(height: 12),
              Text(
                'SoloMate',
                style: TextStyle(fontSize: 32, fontWeight: FontWeight.w800, color: forest),
              ),
              Text('Find a buddy for a moment', style: TextStyle(color: ink)),
            ],
          ),
        ),
      ),
    );
  }
}