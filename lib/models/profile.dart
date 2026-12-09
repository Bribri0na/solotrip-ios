import 'package:flutter/material.dart';

enum Gender { woman, man, nonbinary }
enum Visibility { women, everyone }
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
  final String name;
  final int age;
  final Gender gender;
  final Visibility visibleTo;
  final ProfileVisibility visibleTo;

  final String baseCity;
  final String tagline;
  final Trip trip;
  final List<Photo> photos;
  final int verifiedTrips;
  final int? vouches;

  const Profile({
    required this.id,
    required this.name,
    required this.age,
    required this.gender,
    required this.visibleTo,
    required this.baseCity,
    required this.tagline,
    required this.trip,
    required this.photos,
    required this.verifiedTrips,
    this.vouches,
  });
}