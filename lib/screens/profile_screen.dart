import 'package:flutter/material.dart';

import '../data/profile_repository.dart';
import '../main.dart';
import '../models/profile.dart';
import '../theme/colors.dart';
import '../widgets/dino_avatar.dart';

class ProfileScreen extends StatefulWidget {
  final VoidCallback onVisibilityChanged;
  const ProfileScreen({super.key, required this.onVisibilityChanged});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final repo = ProfileRepository();
  Profile? me;
  bool loading = true;

  @override
  void initState() {
    super.initState();
    load();
  }

  Future<void> load() async {
    final result = await repo.fetchMyProfile();
    if (!mounted) return;
    setState(() {
      me = result;
      loading = false;
    });
  }

  Future<void> choose(ProfileVisibility value) async {
    if (me == null || value == me!.visibleTo) return;

    if (value == ProfileVisibility.everyone) {
      final ok = await showDialog<bool>(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('Show your profile to everyone?'),
          content: const Text(
            'Men and non-binary travellers will be able to see you, and you will see them too.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(context, true),
              child: const Text('Show to everyone'),
            ),
          ],
        ),
      );
      if (ok != true) return;
    }

    await repo.updateMyVisibility(value);
    await load();
    widget.onVisibilityChanged();
  }

  @override
  Widget build(BuildContext context) {
    if (loading) return const Center(child: CircularProgressIndicator());

    if (me == null) {
      return const Center(child: Text("You don't have a profile yet."));
    }

    final p = me!;
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Row(
          children: [
            DinoAvatar(profile: p, size: 64),
            const SizedBox(width: 16),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  p.name,
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                Text(p.baseCity),
                if (p.age != null) Text('${p.age} years old'),
              ],
            ),
          ],
        ),
        const SizedBox(height: 12),
        Text(p.tagline, style: const TextStyle(fontWeight: FontWeight.w600)),
        const SizedBox(height: 20),

        _Section(
          children: [
            Row(
              children: [
                const Icon(Icons.flight, size: 18, color: forest),
                const SizedBox(width: 8),
                Text(
                  '${p.trip.city}, ${p.trip.country}',
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 6,
              runSpacing: 6,
              children: p.trip.activities
                  .map((a) => Chip(label: Text(a)))
                  .toList(),
            ),
          ],
        ),
        const SizedBox(height: 16),

        _Section(
          children: [
            const Row(
              children: [
                Icon(Icons.lock_outline, size: 18, color: forest),
                SizedBox(width: 8),
                Text(
                  'Who can see me',
                  style: TextStyle(fontWeight: FontWeight.w700),
                ),
              ],
            ),
            const SizedBox(height: 8),
            RadioListTile<ProfileVisibility>(
              value: ProfileVisibility.women,
              groupValue: p.visibleTo,
              onChanged: (v) => choose(v!),
              title: const Text('Women only'),
              subtitle: const Text(
                'Only women can see you, and you only see women.',
              ),
            ),
            RadioListTile<ProfileVisibility>(
              value: ProfileVisibility.everyone,
              groupValue: p.visibleTo,
              onChanged: (v) => choose(v!),
              title: const Text('Everyone'),
              subtitle: const Text(
                'Anyone can see you, and you can see everyone.',
              ),
            ),
          ],
        ),
        const SizedBox(height: 24),

        OutlinedButton.icon(
          onPressed: () => supabase.auth.signOut(),
          icon: const Icon(Icons.logout),
          label: const Text('Log out'),
        ),
      ],
    );
  }
}

class _Section extends StatelessWidget {
  final List<Widget> children;
  const _Section({required this.children});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(20),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: children,
        ),
      ),
    );
  }
}
