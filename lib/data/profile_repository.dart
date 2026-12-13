import '../main.dart';
import '../models/profile.dart';

class ProfileRepository {
 
  Future<List<Profile>> fetchFeed() async {
    final rows = await supabase.from('profiles').select();
    final myId = supabase.auth.currentUser?.id;

    return rows
        .map((row) => Profile.fromMap(row))
        .where((p) => p.userId != myId)
        .toList();
  }


  Future<Profile?> fetchMyProfile() async {
    final myId = supabase.auth.currentUser?.id;
    if (myId == null) return null;

    final row = await supabase
        .from('profiles')
        .select()
        .eq('user_id', myId)
        .maybeSingle();

    if (row == null) return null;
    return Profile.fromMap(row);
  }


  Future<void> updateMyVisibility(ProfileVisibility value) async {
    final myId = supabase.auth.currentUser?.id;
    if (myId == null) return;

    await supabase
        .from('profiles')
        .update({'visible_to': value.name})
        .eq('user_id', myId);
  }



  Future<void> createMyProfile({
    required String name,
    required int age,
    required Gender gender,
    required String tripCity,
    required String tripCountry,
    required DateTime tripStart,
    required DateTime tripEnd,
  }) async {
    final myId = supabase.auth.currentUser?.id;
    if (myId == null) return;

    await supabase.from('profiles').insert({
      'user_id': myId,
      'name': name,
      'age': age,
      'gender': gender.name,
     
      'visible_to': gender == Gender.woman ? 'women' : 'everyone',
      'trip_city': tripCity,
      'trip_country': tripCountry,
      'trip_start': tripStart.toIso8601String().substring(0, 10),   
      'trip_end': tripEnd.toIso8601String().substring(0, 10),
      'photo_caption': '$tripCity, $tripCountry',                  
    });
  }
}