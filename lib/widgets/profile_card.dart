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

    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(AppRadius.lg), // 28 → lg
        boxShadow: [
          BoxShadow(
            color: ink.withValues(alpha: 0.15), // withOpacity → withValues
            blurRadius: 24,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        children: [
         
          Expanded(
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

                Positioned(
                  left: 0,
                  right: 0,
                  bottom: 0,
                  height: 120,
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.bottomCenter,
                        end: Alignment.topCenter,
                        colors: [
                          ink.withValues(alpha: 0.6),
                          Colors.transparent,
                        ],
                      ),
                    ),
                  ),
                ),

                
                Positioned(
                  top: AppSpacing.lg, // 16 → lg
                  left: AppSpacing.lg,
                  child: _Chip(
                    icon: Icons.location_on,
                    text: photo.caption,
                    dark: true,
                  ),
                ),

                
                Positioned(
                  left: AppSpacing.xl, // 20 → xl
                  right: AppSpacing.xl,
                  bottom: AppSpacing.xl,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text.rich(
                       
                        TextSpan(
                          children: [
                            TextSpan(text: profile.name),
                            TextSpan(
                              text: '  ${profile.age}',
                              style: const TextStyle(
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                        style: AppText.display.copyWith(
                          color: Colors.white,
                        ), // fontSize 30 → display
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
            padding: const EdgeInsets.all(AppSpacing.lg), // 16 → lg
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
                    const SizedBox(width: AppSpacing.sm), // 8 → sm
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
                    spacing: AppSpacing.sm, // 6 → sm
                    runSpacing: AppSpacing.sm,
                    children: profile.trip.activities
                        .take(3)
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
        borderRadius: BorderRadius.circular(AppRadius.pill), // 999 → pill
        border: outlined ? Border.all(color: forest, width: 1.2) : null,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 13, color: foreground),
            const SizedBox(width: AppSpacing.xs),
          ],
          Text(
            text,
            style: AppText.label.copyWith(color: foreground),
          ), // 12 / w600 → label
        ],
      ),
    );
  }
}
