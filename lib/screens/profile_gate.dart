import 'package:flutter/material.dart';
import '../data/profile_repository.dart';
import '../models/profile.dart';
import 'home_screen.dart';
import 'onboarding_screen.dart';



class ProfileGate extends StatefulWidget {
  const ProfileGate({super.key});

  @override
  State<ProfileGate> createState() => _ProfileGateState();
}

class _ProfileGateState extends State<ProfileGate> {
  late Future<Profile?> myProfile;

  @override
  void initState() {
    super.initState();
    myProfile = ProfileRepository().fetchMyProfile();
  }

  void recheck() {
    setState(() {
      myProfile = ProfileRepository().fetchMyProfile();
      });
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<Profile?>(
      future: myProfile,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(body: Center(child: CircularProgressIndicator()));
        }
        if (snapshot.data == null) {
          return OnboardingScreen(onDone: recheck);   // 没资料 → 去建立
        }
        return const HomeScreen();                     // 有资料 → 主页
      },
    );
  }
}