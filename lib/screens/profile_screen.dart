import 'package:flutter/material.dart';

import '../data/profile_repository.dart';
import '../main.dart';
import '../models/profile.dart';
import '../theme/app_theme.dart';
import '../theme/colors.dart';
import '../widgets/app_card.dart';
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
      return const Center(child: Text("You don't have a profile yet.", style: AppText.body));
    }

    final p = me!;
    return ListView(
      padding: const EdgeInsets.all(AppSpacing.xl),
      children: [
        // ① 头像 + 名字
        Row(
          children: [
            DinoAvatar(profile: p, size: 64),
            const SizedBox(width: AppSpacing.lg),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(p.name, style: AppText.pageTitle),
                  if (p.baseCity.isNotEmpty) Text(p.baseCity, style: AppText.bodySmall),
                  if (p.age != null) Text('${p.age} years old', style: AppText.bodySmall),
                ],
              ),
            ),
          ],
        ),
        if (p.tagline.isNotEmpty) ...[
          const SizedBox(height: AppSpacing.md),
          Text(p.tagline, style: AppText.body),
        ],
        const SizedBox(height: AppSpacing.xl),

        // ② 我的行程
        AppCard(
          title: 'MY TRIP',
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Icon(Icons.flight, size: 18, color: forest),
                  const SizedBox(width: AppSpacing.sm),
                  Expanded(
                    child: Text('${p.trip.city}, ${p.trip.country}', style: AppText.title),
                  ),
                ],
              ),
              if (p.trip.activities.isNotEmpty) ...[
                const SizedBox(height: AppSpacing.md),
                Wrap(
                  spacing: AppSpacing.sm,
                  runSpacing: AppSpacing.sm,
                  children: p.trip.activities.map((a) => Chip(label: Text(a))).toList(),
                ),
              ],
            ],
          ),
        ),

        // ③ 安全设置
        AppCard(
          title: 'WHO CAN SEE ME',
          child: RadioGroup<ProfileVisibility>(
            groupValue: p.visibleTo,
            onChanged: (v) {
              if (v != null) choose(v);
            },
            child: const Column(
              children: [
                RadioListTile<ProfileVisibility>(
                  value: ProfileVisibility.women,
                  contentPadding: EdgeInsets.zero,
                  title: Text('Women only', style: AppText.title),
                  subtitle: Text('Only women can see you, and you only see women.',
                      style: AppText.bodySmall),
                ),
                RadioListTile<ProfileVisibility>(
                  value: ProfileVisibility.everyone,
                  contentPadding: EdgeInsets.zero,
                  title: Text('Everyone', style: AppText.title),
                  subtitle: Text('Anyone can see you, and you can see everyone.',
                      style: AppText.bodySmall),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.md),

        // ④ 退出
        OutlinedButton.icon(
          onPressed: () => supabase.auth.signOut(),
          icon: const Icon(Icons.logout),
          label: const Text('Log out'),
        ),
      ],
    );
  }
}