import 'package:flutter/material.dart';

import 'theme/colors.dart';
import 'screens/home_screen.dart';
import 'screens/login_screen.dart';
import 'package:supabase_flutter/supabase_flutter.dart';


Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Supabase.initialize(
    url: const String.fromEnvironment('SUPABASE_URL'),
    publishableKey: const String.fromEnvironment('SUPABASE_ANON_KEY'),

  );

  runApp(const SoloMateApp());
}


final supabase = Supabase.instance.client;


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
      home: StreamBuilder<AuthState> (
        stream: supabase.auth.onAuthStateChange,
        builder: (context, snapshot){
          final session = supabase.auth.currentSession;
          return session == null ? const LoginScreen() : const HomeScreen();
        },
      ),
     
    );
  }
}
