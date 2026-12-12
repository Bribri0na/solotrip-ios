import 'package:flutter/material.dart';

import '../widgets/swipe_deck.dart';
import '../data/profile_repository.dart';
import '../models/profile.dart';
import 'profile_screen.dart';
import 'buddy_screen.dart';
import '../data/shell_repository.dart';
import 'messages_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int tab = 0;

  late Future<List<Profile>> feedFuture;
  int pending = 0;
  int version = 0;

  @override
  void initState() {
    super.initState();
    feedFuture = ProfileRepository().fetchFeed();
    loadPending();
  }

  void onBuddyChanged() {
    loadPending();
    setState(() => version++);
  }

  Future<void> loadPending() async {
    final inbox = await ShellRepository().fetchInbox();
    if (!mounted) return;
    setState(() {
      pending = inbox.where((s) => s.status == 'pending').length;
    });
  }

  void refreshFeed() {
    setState(() {
      feedFuture = ProfileRepository().fetchFeed();
    });
    loadPending();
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
            BuddyScreen(onChanged: onBuddyChanged),
            MessagesScreen(key: ValueKey(version)),
            ProfileScreen(onVisibilityChanged: refreshFeed),
          ],
        ),
      ),

      bottomNavigationBar: NavigationBar(
        selectedIndex: tab,
        onDestinationSelected: (i) => setState(() => tab = i),
        indicatorColor: Colors.transparent, // 去掉选中时背后的绿色胶囊，和旧版一样
        destinations: [
          const NavigationDestination(
            icon: _NavEmoji('🦕'),
            selectedIcon: _NavEmoji('🦕', selected: true),
            label: 'Discover',
          ),
          NavigationDestination(
            icon: Badge(
              // Badge = 右上角的小圆点
              isLabelVisible: pending > 0, // 数字大于 0 才显示
              label: Text('$pending'),
              child: const _NavEmoji('🐚'),
            ),
            selectedIcon: Badge(
              isLabelVisible: pending > 0,
              label: Text('$pending'),
              child: const _NavEmoji('🐚', selected: true),
            ),
            label: 'Buddy',
          ),
          const NavigationDestination(
            icon: _NavEmoji('💬'),
            selectedIcon: _NavEmoji('💬', selected: true),
            label: 'Messages',
          ),
          const NavigationDestination(
            icon: _NavEmoji('🧳'),
            selectedIcon: _NavEmoji('🧳', selected: true),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}

// 底部导航里的 emoji 图标
class _NavEmoji extends StatelessWidget {
  final String emoji;
  final bool selected;
  const _NavEmoji(this.emoji, {this.selected = false});

  @override
  Widget build(BuildContext context) {
    return Opacity(
      opacity: selected ? 1.0 : 0.45, // 选中：清楚；没选中：半透明
      child: Text(
        emoji,
        style: TextStyle(fontSize: selected ? 28 : 24),
      ), // 选中：大一点
    );
  }
}
