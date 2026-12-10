import 'package:flutter/material.dart';
import '../models/profile.dart';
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
        borderRadius: BorderRadius.circular(28),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.15), blurRadius: 24, offset: const Offset(0, 10)),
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
                        colors: [photo.color, photo.color.withOpacity(0.6)],
                      ),
                    ),
                  ),
                ),
                
                Positioned(
                  top: 16,
                  left: 16,
                  child: _Chip(icon: Icons.location_on, text: photo.caption, dark: true),
                ),
             
                Positioned(
                  left: 20,
                  bottom: 20,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start, 
                    children: [
                      Text(
                        '${profile.name}  ${profile.age}',
                        style: const TextStyle(color: Colors.white, fontSize: 30, fontWeight: FontWeight.w800),
                      ),
                      Text(profile.baseCity, style: const TextStyle(color: Colors.white70)),
                    ],
                  ),
                ),
              ],
            ),
          ),

         
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(profile.tagline, style: const TextStyle(fontWeight: FontWeight.w600)),
                const SizedBox(height: 12),
                Row(
                  children: [
                    const Icon(Icons.flight, size: 16, color: forest),
                    const SizedBox(width: 8),
                    Text(profile.trip.city),
                  ],
                ),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: profile.trip.activities
                      .take(3) // = slice(0, 3)
                      .map((a) => _Chip(text: a))
                      .toList(),
                ),
                const SizedBox(height: 12),
                Wrap(
                    spacing:8,
                    children:[
                        if (profile.gender == Gender.man && profile.vouches != null)
                        _Chip(icon: Icons.verified_user, text:'Vouched by ${profile.vouches} women'),
                        _Chip(icon: Icons.confirmation_number, text: '${profile.verifiedTrips} verified trips')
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
  const _Chip({this.icon, required this.text, this.dark = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: dark ? Colors.black54 : mist,
        borderRadius: BorderRadius.circular(999), // = rounded-full
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min, 
        children: [
          if (icon != null) ...[ 
            Icon(icon, size: 12, color: dark ? Colors.white : ink),
            const SizedBox(width: 4),
          ],
          Text(text, style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: dark ? Colors.white : ink)),
        ],
      ),
    );
  }
}