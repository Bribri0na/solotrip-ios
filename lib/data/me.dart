import 'package:flutter/material.dart';   // 为了用 Color
import '../models/profile.dart';          // 为了用 Profile、Gender、ProfileVisibility、Trip、Photo

final Profile me = Profile(
  id: 'me',
  name: 'Brianna',
  age: 30,
  gender: Gender.woman,
  visibleTo: ProfileVisibility.everyone,
  baseCity: 'Stockholm',
  tagline: 'Surf in the morning, coffee all day.',
  trip: Trip(
    city: 'Lisbon',
    country: 'Portugal',
    startDate: DateTime(2027, 1, 10),
    endDate: DateTime(2027, 1, 17),
    activities: ['Surfing', 'Cafe Hopping', 'City Walk'],
  ),
  photos: [
    Photo(id: 'me-1', caption: 'Stockholm, Sweden', color: Color(0xFFA3BD8E)),
  ],
  verifiedTrips: 3,
);   