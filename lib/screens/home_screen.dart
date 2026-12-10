
import 'package:flutter/material.dart';
import '../data/fake_profiles.dart';
import '../data/me.dart';
import '../logic/visibility.dart';
import '../widgets/swipe_deck.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int tab = 0;  

  @override
  Widget build(BuildContext context) {
    final feed = getFeed(me, fakeProfiles); 

    return Scaffold(
      body: SafeArea(
        child: IndexedStack(
          index: tab,
          children: [
            Padding(padding: const EdgeInsets.all(16), child: SwipeDeck(profiles: feed)),
            const Center(child: Text('Buddy')),
            const Center(child: Text('Messages')),
            const Center(child: Text('Profile')),
          ],
        ),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: tab,
        onDestinationSelected: (i) => setState(() => tab = i),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.explore_outlined), label: 'Discover'),
          NavigationDestination(icon: Icon(Icons.people_outline), label: 'Buddy'),
          NavigationDestination(icon: Icon(Icons.chat_bubble_outline), label: 'Messages'),
          NavigationDestination(icon: Icon(Icons.person_outline), label: 'Profile'),
        ],
      ),
    );
  }
}