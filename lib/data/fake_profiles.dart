import 'package:flutter/material.dart';

import '../models/profile.dart';

final List<Profile> fakeProfiles = [
  Profile(
    id: 'aiko',
    name: 'Aiko',
    age: 29,
    gender: Gender.woman,
    visibleTo: ProfileVisibility.women,
    baseCity: 'Osaka',
    tagline: 'Slow mornings, fast trains, and one more ramen shop.',
    trip: Trip(
      city: 'Seoul',
      country: 'South Korea',
      startDate: DateTime(2026, 11, 12),
      endDate: DateTime(2026, 11, 20),
      activities: ['Cafe Hopping', 'Local Food Tasting', 'City Walk'],
    ),
    photos: [
      Photo(id: 'aiko-1', caption: 'Kyoto, Japan', color: Color(0xFFF4B183)),
      Photo(
        id: 'aiko-2',
        caption: 'Seoul, South Korea',
        color: Color(0xFF8FA3D9),
      ),
    ],
    verifiedTrips: 6,
  ),

  Profile(
    id: 'mateo',
    name: 'Mateo',
    age: 32,
    gender: Gender.man,
    visibleTo: ProfileVisibility.everyone,
    baseCity: 'Buenos Aires',
    tagline: 'Will trade asado tips for your favourite hiking trail.',
    trip: Trip(
      city: 'Torres del Paine',
      country: 'Chile',
      startDate: DateTime(2026, 12, 3),
      endDate: DateTime(2026, 12, 10),
      activities: ['Hiking', 'Kayaking', 'Split Car Rental'],
    ),
    photos: [
      Photo(
        id: 'mateo-1',
        caption: 'Patagonia, Chile',
        color: Color(0xFF9CC3DE),
      ),
      Photo(
        id: 'mateo-2',
        caption: 'Cartagena, Colombia',
        color: Color(0xFFF2C078),
      ),
    ],
    verifiedTrips: 5,
    vouches: 7,
  ),

  // 3. 女性 · 所有人可见
  Profile(
    id: 'lena',
    name: 'Lena',
    age: 27,
    gender: Gender.woman,
    visibleTo: ProfileVisibility.everyone,
    baseCity: 'Berlin',
    tagline: 'Museum by day, techno by night, croissant always.',
    trip: Trip(
      city: 'Tbilisi',
      country: 'Georgia',
      startDate: DateTime(2026, 10, 18),
      endDate: DateTime(2026, 10, 25),
      activities: ['Museum Visit', 'Wine Tasting', 'Live Music'],
    ),
    photos: [
      Photo(
        id: 'lena-1',
        caption: 'Tbilisi, Georgia',
        color: Color(0xFFC9A7D9),
      ),
    ],
    verifiedTrips: 4,
  ),

  Profile(
    id: 'jonas',
    name: 'Jonas',
    age: 19,
    gender: Gender.man,
    visibleTo: ProfileVisibility.everyone,
    baseCity: 'Stockholm',
    tagline: 'First solo trip, looking for someone to split a kayak with.',
    trip: Trip(
      city: 'Lisbon',
      country: 'Portugal',
      startDate: DateTime(2027, 1, 8),
      endDate: DateTime(2027, 1, 15),
      activities: ['Surfing', 'City Walk', 'Kayaking'],
    ),
    photos: [
      Photo(
        id: 'jonas-1',
        caption: 'Lisbon, Portugal',
        color: Color(0xFFE8C07D),
      ),
    ],
    verifiedTrips: 1,
  ),

  // 5. 非二元 · 所有人可见
  Profile(
    id: 'sam',
    name: 'Sam',
    age: 25,
    gender: Gender.nonbinary,
    visibleTo: ProfileVisibility.everyone,
    baseCity: 'Amsterdam',
    tagline: 'Will plan the route if you bring the snacks.',
    trip: Trip(
      city: 'Hanoi',
      country: 'Vietnam',
      startDate: DateTime(2027, 2, 2),
      endDate: DateTime(2027, 2, 12),
      activities: ['Street Food', 'Motorbike Tour', 'Photography Buddy'],
    ),
    photos: [
      Photo(
        id: 'sam-1',
        caption: 'Ha Long Bay, Vietnam',
        color: Color(0xFF8CC7B5),
      ),
    ],
    verifiedTrips: 3,
  ),

  Profile(
    id: 'priya',
    name: 'Priya',
    age: 31,
    gender: Gender.woman,
    visibleTo: ProfileVisibility.women,
    baseCity: 'London',
    tagline: 'Sunrise hikes and long breakfasts, in that order.',
    trip: Trip(
      city: 'Marrakech',
      country: 'Morocco',
      startDate: DateTime(2027, 3, 5),
      endDate: DateTime(2027, 3, 12),
      activities: ['Market Tour', 'Hammam', 'Desert Trip'],
    ),
    photos: [
      Photo(
        id: 'priya-1',
        caption: 'Marrakech, Morocco',
        color: Color(0xFFE0A07A),
      ),
    ],
    verifiedTrips: 7,
    onlySeeWomen: true,
  ),
];
