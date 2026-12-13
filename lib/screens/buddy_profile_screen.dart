import 'package:flutter/material.dart';

import '../logic/format.dart';
import '../models/profile.dart';
import '../theme/colors.dart';
import '../widgets/dino_avatar.dart';

class BuddyProfileScreen extends StatelessWidget {
  final Profile profile;
  const BuddyProfileScreen({super.key, required this.profile});

  @override
  Widget build(BuildContext context) {
    final p = profile;

    return Scaffold(
      appBar: AppBar(title: Text(p.name), backgroundColor: Colors.transparent),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Center(child: DinoAvatar(profile: p, size: 96)),
          const SizedBox(height: 12),
          Center(
            child: Text(
              p.name,
              style: const TextStyle(fontSize: 26, fontWeight: FontWeight.w800),
            ),
          ),
          Center(child: Text(p.baseCity)),
          if (p.age != null) Center(child: Text('${p.age} years old')),
          const SizedBox(height: 8),
          const Center(
            child: Text(
              "🎉 You're travel buddies",
              style: TextStyle(color: forest, fontWeight: FontWeight.w700),
            ),
          ),
          const SizedBox(height: 20),

          Text(
            p.tagline,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 20),

          _Section(
            title: 'Trip',
            children: [
              Row(
                children: [
                  const Icon(Icons.flight, size: 18, color: forest),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      '${p.trip.city}, ${p.trip.country}',
                      style: const TextStyle(fontWeight: FontWeight.w700),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              Text(formatDateRange(p.trip.startDate, p.trip.endDate)),
            ],
          ),
          const SizedBox(height: 12),

          _Section(
            title: 'Wants to do',
            children: [
              Wrap(
                spacing: 6,
                runSpacing: 6,
                children: p.trip.activities
                    .map((a) => Chip(label: Text(a)))
                    .toList(),
              ),
            ],
          ),
          const SizedBox(height: 12),

          _Section(
            title: 'Trust',
            children: [
              Text('🎫  ${p.verifiedTrips} verified trips'),
              if (p.gender == Gender.man && p.vouches != null) ...[
                const SizedBox(height: 6),
                Text('🛡️  Vouched by ${p.vouches} women'),
              ],
            ],
          ),
        ],
      ),
    );
  }
}

class _Section extends StatelessWidget {
  final String title;
  final List<Widget> children;
  const _Section({required this.title, required this.children});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(fontWeight: FontWeight.w800, color: forest),
          ),
          const SizedBox(height: 10),
          ...children,
        ],
      ),
    );
  }
}
