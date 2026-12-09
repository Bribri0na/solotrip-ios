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
      Photo(id: 'aiko-2', caption: 'Seoul, South Korea', color: Color(0xFF8FA3D9)),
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
      Photo(id: 'mateo-1', caption: 'Patagonia, Chile', color: Color(0xFF9CC3DE)),
      Photo(id: 'mateo-2', caption: 'Cartagena, Colombia', color: Color(0xFFF2C078)),
    ],
    verifiedTrips: 5,
    vouches: 7,                               
  ),
]; 