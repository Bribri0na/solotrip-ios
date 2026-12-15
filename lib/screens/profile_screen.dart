import 'package:flutter/material.dart';

import '../data/profile_repository.dart';
import '../main.dart';
import '../models/profile.dart';
import '../theme/app_theme.dart';
import '../theme/colors.dart';
import '../widgets/app_card.dart';
import '../widgets/dino_avatar.dart';

import 'package:image_picker/image_picker.dart';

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
  bool uploading = false;

  @override
  void initState() {
    super.initState();
    load();
  }

  Future<void> changePhoto() async {
    final file = await ImagePicker().pickImage(
      source: ImageSource.gallery,
      maxWidth: 1080,
      imageQuality: 80,
    );
    if (file == null) return;

    setState(() => uploading = true);
    try {
      await repo.uploadMyPhoto(file);
    } catch (e) {
      debugPrint('Upload error: $e');
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Could not upload your photo. Please try again.'),
          ),
        );
      }
    } finally {
      if (mounted) setState(() => uploading = false);
    }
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

  Future<void> setOnlySeeWomen(bool value) async {
    await repo.updateOnlySeeWomen(value);
    await load();
    widget.onVisibilityChanged(); // 通知 Discover 重新读取
  }

  Future<void> addCardPhoto() async {
    final file = await ImagePicker().pickImage(
      source: ImageSource.gallery,
      maxWidth: 1440,
      imageQuality: 80,
    );
    if (file == null || me == null) return;

    setState(() => uploading = true);
    try {
      await repo.addCardPhoto(file, me!.photoUrls);
      await load();
    } catch (e) {
      debugPrint('Card photo error: $e');
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Could not upload your photo. Please try again.'),
          ),
        );
      }
    } finally {
      if (mounted) setState(() => uploading = false);
    }
  }

  Future<void> removeCardPhoto(String url) async {
    if (me == null) return;
    await repo.removeCardPhoto(url, me!.photoUrls);
    await load();
  }

  @override
  Widget build(BuildContext context) {
    if (loading) return const Center(child: CircularProgressIndicator());

    if (me == null) {
      return const Center(
        child: Text("You don't have a profile yet.", style: AppText.body),
      );
    }

    final p = me!;
    return ListView(
      padding: const EdgeInsets.all(AppSpacing.xl),
      children: [
        Row(
          children: [
            GestureDetector(
              onTap: uploading ? null : changePhoto,
              child: Stack(
                children: [
                  DinoAvatar(profile: p, size: 72),

                  Positioned(
                    right: 0,
                    bottom: 0,
                    child: Container(
                      padding: const EdgeInsets.all(AppSpacing.xs),
                      decoration: const BoxDecoration(
                        color: forest,
                        shape: BoxShape.circle,
                      ),
                      child: uploading
                          ? const SizedBox(
                              width: 14,
                              height: 14,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: Colors.white,
                              ),
                            )
                          : const Icon(
                              Icons.camera_alt,
                              size: 14,
                              color: Colors.white,
                            ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: AppSpacing.lg),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(p.name, style: AppText.pageTitle),
                  if (p.baseCity.isNotEmpty)
                    Text(p.baseCity, style: AppText.bodySmall),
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

        // 我的照片
        AppCard(
          title: 'MY PHOTOS  (${p.photoUrls.length}/6)',
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              GridView.count(
                crossAxisCount: 3,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                mainAxisSpacing: AppSpacing.sm,
                crossAxisSpacing: AppSpacing.sm,
                childAspectRatio: 3 / 4,
                children: [
                  for (final url in p.photoUrls)
                    Stack(
                      children: [
                        Positioned.fill(
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(AppRadius.sm),
                            child: Image.network(url, fit: BoxFit.cover),
                          ),
                        ),

                        Positioned(
                          top: AppSpacing.xs,
                          right: AppSpacing.xs,
                          child: GestureDetector(
                            onTap: () => removeCardPhoto(url),
                            child: Container(
                              padding: const EdgeInsets.all(2),
                              decoration: const BoxDecoration(
                                color: Colors.black54,
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(
                                Icons.close,
                                size: 16,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),

                  if (p.photoUrls.length < 6)
                    GestureDetector(
                      onTap: uploading ? null : addCardPhoto,
                      child: Container(
                        decoration: BoxDecoration(
                          color: mist,
                          borderRadius: BorderRadius.circular(AppRadius.sm),
                        ),
                        alignment: Alignment.center,
                        child: uploading
                            ? const CircularProgressIndicator(strokeWidth: 2)
                            : const Icon(Icons.add, color: forest, size: 28),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: AppSpacing.sm),
              const Text(
                'Optional. The first photo is shown on your card.',
                style: AppText.bodySmall,
              ),
            ],
          ),
        ),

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
                    child: Text(
                      '${p.trip.city}, ${p.trip.country}',
                      style: AppText.title,
                    ),
                  ),
                ],
              ),
              if (p.trip.activities.isNotEmpty) ...[
                const SizedBox(height: AppSpacing.md),
                Wrap(
                  spacing: AppSpacing.sm,
                  runSpacing: AppSpacing.sm,
                  children: p.trip.activities
                      .map((a) => Chip(label: Text(a)))
                      .toList(),
                ),
              ],
            ],
          ),
        ),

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
                  subtitle: Text(
                    'Only women can see you, and you only see women.',
                    style: AppText.bodySmall,
                  ),
                ),
                RadioListTile<ProfileVisibility>(
                  value: ProfileVisibility.everyone,
                  contentPadding: EdgeInsets.zero,
                  title: Text('Everyone', style: AppText.title),
                  subtitle: Text(
                    'Anyone can see you, and you can see everyone.',
                    style: AppText.bodySmall,
                  ),
                ),
              ],
            ),
          ),
        ),

        // 只有女性用户才有这个选项
        if (p.gender == Gender.woman)
          AppCard(
            title: 'WHO I SEE',
            child: SwitchListTile(
              value: p.onlySeeWomen,
              onChanged: setOnlySeeWomen,
              contentPadding: EdgeInsets.zero,
              title: const Text('Only show me women', style: AppText.title),
              subtitle: const Text(
                'Turn off to also see men and non-binary travellers. This does not change who can see you.',
                style: AppText.bodySmall,
              ),
            ),
          ),
        const SizedBox(height: AppSpacing.md),

        OutlinedButton.icon(
          onPressed: () => supabase.auth.signOut(),
          icon: const Icon(Icons.logout),
          label: const Text('Log out'),
        ),
      ],
    );
  }
}
