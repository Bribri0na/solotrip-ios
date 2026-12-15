import 'package:flutter/material.dart';

import '../logic/format.dart';
import '../models/profile.dart';
import '../theme/app_theme.dart';
import '../theme/colors.dart';
import '../widgets/app_card.dart';
import '../widgets/dino_avatar.dart';

class BuddyProfileScreen extends StatelessWidget {
  final Profile profile;
  const BuddyProfileScreen({super.key, required this.profile});

  @override
  Widget build(BuildContext context) {
    final p = profile;

    return Scaffold(
      appBar: AppBar(title: Text(p.name)),
      body: ListView(
        padding: const EdgeInsets.all(AppSpacing.xl),
        children: [
          Center(child: DinoAvatar(profile: p, size: 96)),
          const SizedBox(height: AppSpacing.md),
          Center(child: Text(p.name, style: AppText.pageTitle)),
          if (p.baseCity.isNotEmpty)
            Center(child: Text(p.baseCity, style: AppText.bodySmall)),
          if (p.age != null)
            Center(child: Text('${p.age} years old', style: AppText.bodySmall)),
          const SizedBox(height: AppSpacing.sm),
          Center(
            child: Text(
              "🎉 You're travel buddies",
              style: AppText.label.copyWith(color: forest),
            ),
          ),

          if (p.photoUrls.isNotEmpty) ...[
            const SizedBox(height: AppSpacing.xl),
            SizedBox(
              height: 200,
              child: ListView.separated(
                scrollDirection: Axis.horizontal, // 横着滚动
                itemCount: p.photoUrls.length,
                separatorBuilder: (_, __) =>
                    const SizedBox(width: AppSpacing.sm),
                itemBuilder: (_, i) => ClipRRect(
                  borderRadius: BorderRadius.circular(AppRadius.sm),
                  child: Image.network(
                    p.photoUrls[i],
                    width: 150,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),
          ],
          if (p.tagline.isNotEmpty) ...[
            const SizedBox(height: AppSpacing.xl),
            Text(p.tagline, textAlign: TextAlign.center, style: AppText.body),
          ],
          const SizedBox(height: AppSpacing.xl),

          AppCard(
            title: 'TRIP',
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
                const SizedBox(height: AppSpacing.xs),
                Text(
                  formatDateRange(p.trip.startDate, p.trip.endDate),
                  style: AppText.bodySmall,
                ),
              ],
            ),
          ),

          if (p.trip.activities.isNotEmpty)
            AppCard(
              title: 'WANTS TO DO',
              child: Wrap(
                spacing: AppSpacing.sm,
                runSpacing: AppSpacing.sm,
                children: p.trip.activities
                    .map((a) => Chip(label: Text(a)))
                    .toList(),
              ),
            ),

          AppCard(
            title: 'TRUST',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '🎫  ${p.verifiedTrips} verified trips',
                  style: AppText.body,
                ),
                if (p.gender == Gender.man && p.vouches != null) ...[
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    '🛡️  Vouched by ${p.vouches} women',
                    style: AppText.body,
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
