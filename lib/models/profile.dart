import 'package:flutter/material.dart';

enum Gender { woman, man, nonbinary }

enum ProfileVisibility { women, everyone }

class Photo {
  final String id;
  final String caption;
  final Color color;

  const Photo({required this.id, required this.caption, required this.color});
}

class Trip {
  final String city;
  final String country;
  final DateTime startDate;
  final DateTime endDate;
  final List<String> activities;

  const Trip({
    required this.city,
    required this.country,
    required this.startDate,
    required this.endDate,
    required this.activities,
  });
}

class Profile {
  final String id;
  final String? userId;
  final String name;
  final int? age;
  final Gender gender;
  final ProfileVisibility visibleTo;
  final String baseCity;
  final String tagline;
  final Trip trip;

  final List<Photo> photos;
  final String? photoUrl;
  final List<String> photoUrls;
  final int verifiedTrips;
  final int? vouches;
  final bool onlySeeWomen;

  const Profile({
    required this.id,
    this.userId,
    required this.name,
    required this.age,
    required this.gender,
    required this.visibleTo,
    required this.baseCity,
    required this.tagline,
    required this.trip,
    required this.photos,
    this.photoUrl,
    this.photoUrls = const [],
    required this.verifiedTrips,
    this.vouches,
    this.onlySeeWomen = false,
  });

  factory Profile.fromMap(Map<String, dynamic> map) {
    return Profile(
      id: map['id'] as String,
      userId: map['user_id'] as String?,
      name: map['name'] as String,
      age: map['age'] as int?,
      gender: Gender.values.byName(map['gender'] as String),
      visibleTo: ProfileVisibility.values.byName(map['visible_to'] as String),
      baseCity: map['base_city'] as String,
      tagline: map['tagline'] as String,
      trip: Trip(
        city: map['trip_city'] as String,
        country: map['trip_country'] as String,
        startDate: DateTime.parse(map['trip_start'] as String),
        endDate: DateTime.parse(map['trip_end'] as String),
        activities: List<String>.from(map['activities'] as List),
      ),
      photos: [
        Photo(
          id: '${map['id']}-1',
          caption: map['photo_caption'] as String,
          color: Color(int.parse('FF${map['photo_color']}', radix: 16)),
        ),
      ],
      photoUrl: map['photo_url'] as String?,
      photoUrls: List<String>.from((map['photo_urls'] as List?) ?? []),
      verifiedTrips: map['verified_trips'] as int,
      vouches: map['vouches'] as int?,
      onlySeeWomen: (map['only_see_women'] as bool?) ?? false,
    );
  }
}
