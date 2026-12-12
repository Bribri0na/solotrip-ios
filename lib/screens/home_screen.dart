import 'package:flutter/material.dart';

import '../widgets/swipe_deck.dart';
import '../main.dart';
import '../data/profile_repository.dart';
import '../models/profile.dart';
import 'profile_screen.dart';
import 'buddy_screen.dart';


class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int tab = 0;

  late Future<List<Profile>> feedFuture;

  @override
  void initState() {
    super.initState();
    feedFuture = ProfileRepository().fetchFeed();
  }

  void refreshFeed() {
    setState(() {
      feedFuture = ProfileRepository().fetchFeed(); // 重新向数据库请求
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: IndexedStack(
          index: tab,
          children: [
            FutureBuilder<List<Profile>>(
              future: feedFuture,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (snapshot.hasError) {
                  return Center(child: Text('Error: ${snapshot.error}'));
                }

                return Padding(
                  padding: const EdgeInsets.all(16),
                  child: SwipeDeck(profiles: snapshot.data!),
                );
              },
            ),
            const BuddyScreen(),
            const Center(child: Text('Messages')),
            ProfileScreen(onVisibilityChanged: refreshFeed),
          ],
        ),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: tab,
        onDestinationSelected: (i) => setState(() => tab = i),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.explore_outlined),
            label: 'Discover',
          ),
          NavigationDestination(
            icon: Icon(Icons.people_outline),
            label: 'Buddy',
          ),
          NavigationDestination(
            icon: Icon(Icons.chat_bubble_outline),
            label: 'Messages',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}
