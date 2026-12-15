import 'package:flutter/material.dart';

import '../logic/format.dart';
import '../models/profile.dart';
import '../theme/app_theme.dart';
import '../theme/colors.dart';

class ProfileCard extends StatelessWidget {
  final Profile profile;
  const ProfileCard({super.key, required this.profile});

  @override
  Widget build(BuildContext context) {
    final photo = profile.photos.first;
    final photos = profile.photoUrls;

    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        boxShadow: [
          BoxShadow(
            color: ink.withValues(alpha: 0.15),
            blurRadius: 24,
            offset: const Offset(0, 10),
          ),
        ],
      ),

      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          AspectRatio(
            aspectRatio: 4 / 5,
            child: Stack(
              children: [
                Positioned.fill(
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          photo.color,
                          photo.color.withValues(alpha: 0.6),
                        ],
                      ),
                    ),
                  ),
                ),

                if (photos.isNotEmpty)
                  Positioned.fill(
                    child: Image.network(
                      photos.first,
                      fit: BoxFit.cover,
                      errorBuilder: (_, _, _) => const SizedBox(),
                    ),
                  ),

                Positioned.fill(
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          ink.withValues(alpha: 0.6),
                        ],
                        stops: const [0.5, 1.0],
                      ),
                    ),
                  ),
                ),

                Positioned(
                  top: AppSpacing.lg,
                  left: AppSpacing.lg,
                  child: _Chip(
                    icon: Icons.location_on,
                    text: photo.caption,
                    dark: true,
                  ),
                ),

                Positioned(
                  left: AppSpacing.xl,
                  right: AppSpacing.xl,
                  bottom: AppSpacing.xl,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Flexible(
                            child: Text(
                              profile.name,
                              style: AppText.display.copyWith(
                                color: Colors.white,
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          const SizedBox(width: AppSpacing.sm),
                          Semantics(
                            label: switch (profile.gender) {
                              Gender.woman => 'Woman',
                              Gender.man => 'Man',
                              Gender.nonbinary => 'Non-binary',
                            },
                            child: ExcludeSemantics(
                              child: _Chip(
                                text: switch (profile.gender) {
                                  Gender.woman => '♀',
                                  Gender.man => '♂',
                                  Gender.nonbinary => 'NB',
                                },
                                dark: true,
                              ),
                            ),
                          ),
                        ],
                      ),
                      if (profile.baseCity.isNotEmpty)
                        Text(
                          profile.baseCity,
                          style: AppText.bodySmall.copyWith(
                            color: Colors.white.withValues(alpha: 0.9),
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (profile.tagline.isNotEmpty) ...[
                  Text(
                    profile.tagline,
                    style: AppText.body.copyWith(fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: AppSpacing.md),
                ],
                Row(
                  children: [
                    const Icon(Icons.flight, size: 16, color: forest),
                    const SizedBox(width: AppSpacing.sm),
                    Expanded(
                      child: Text(
                        '${profile.trip.city} · ${formatDateRange(profile.trip.startDate, profile.trip.endDate)}',
                        style: AppText.bodySmall.copyWith(color: ink),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.md),
                if (profile.trip.activities.isNotEmpty) ...[
                  Wrap(
                    spacing: AppSpacing.sm,
                    runSpacing: AppSpacing.sm,
                    children: profile.trip.activities
                        .map((a) => _Chip(text: a))
                        .toList(),
                  ),
                  const SizedBox(height: AppSpacing.md),
                ],
                Wrap(
                  spacing: AppSpacing.sm,
                  runSpacing: AppSpacing.sm,
                  children: [
                    if (profile.gender == Gender.man && profile.vouches != null)
                      _Chip(
                        icon: Icons.verified_user,
                        text: 'Vouched by ${profile.vouches} women',
                        dark: true,
                      ),
                    _Chip(
                      icon: Icons.confirmation_number,
                      text: '${profile.verifiedTrips} verified trips',
                      outlined: true,
                    ),
                  ],
                ),
              ],
            ),
          ),

          for (final url in photos.skip(1))
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.lg,
                0,
                AppSpacing.lg,
                AppSpacing.lg,
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(AppRadius.md),
                child: AspectRatio(
                  aspectRatio: 4 / 5,
                  child: Image.network(
                    url,
                    fit: BoxFit.cover,
                    errorBuilder: (_, _, _) => Container(color: mist),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _Chip extends StatelessWidget {
  final IconData? icon;
  final String text;
  final bool dark;
  final bool outlined;
  const _Chip({
    this.icon,
    required this.text,
    this.dark = false,
    this.outlined = false,
  });

  @override
  Widget build(BuildContext context) {
    final Color background = dark
        ? ink.withValues(alpha: 0.6)
        : (outlined ? Colors.white : mist);
    final Color foreground = dark ? Colors.white : (outlined ? forest : ink);

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.xs + 2,
      ),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(AppRadius.pill),
        border: outlined ? Border.all(color: forest, width: 1.2) : null,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 13, color: foreground),
            const SizedBox(width: AppSpacing.xs),
          ],
          Text(text, style: AppText.label.copyWith(color: foreground)),
        ],
      ),
    );
  }
}
