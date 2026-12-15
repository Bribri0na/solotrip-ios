import '../main.dart';
import '../models/profile.dart';

import 'package:image_picker/image_picker.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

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

  Future<void> updateOnlySeeWomen(bool value) async {
    final myId = supabase.auth.currentUser?.id;
    if (myId == null) return;
    await supabase
        .from('profiles')
        .update({'only_see_women': value})
        .eq('user_id', myId);
  }

  Future<void> createMyProfile({
    required String name,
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
      'is_adult': true,
      'gender': gender.name,
      'visible_to': gender == Gender.woman ? 'women' : 'everyone',
      'trip_city': tripCity,
      'trip_country': tripCountry,
      'trip_start': tripStart.toIso8601String().substring(0, 10),
      'trip_end': tripEnd.toIso8601String().substring(0, 10),
      'photo_caption': '$tripCity, $tripCountry',
    });
  }

  Future<void> uploadMyPhoto(XFile file) async {
    final myId = supabase.auth.currentUser?.id;
    if (myId == null) return;

    final bytes = await file.readAsBytes();
    final path = '$myId/profile.jpg';

    await supabase.storage
        .from('photos')
        .uploadBinary(
          path,
          bytes,
          fileOptions: const FileOptions(
            upsert: true,
            contentType: 'image/jpeg',
          ),
        );
    final url = supabase.storage.from('photos').getPublicUrl(path);
    await supabase
        .from('profiles')
        .update({
          'photo_url': '$url?v=${DateTime.now().millisecondsSinceEpoch}',
        })
        .eq('user_id', myId);
  }

  Future<void> addCardPhoto(XFile file, List<String> current) async {
    final myId = supabase.auth.currentUser?.id;
    if (myId == null || current.length >= 6) return;

    final bytes = await file.readAsBytes();
    final path = '$myId/cards/${DateTime.now().millisecondsSinceEpoch}.jpg'; // 每张用时间命名，不会覆盖

    await supabase.storage
        .from('photos')
        .uploadBinary(
          path,
          bytes,
          fileOptions: const FileOptions(contentType: 'image/jpeg'),
        );
    final url = supabase.storage.from('photos').getPublicUrl(path);

    await supabase
        .from('profiles')
        .update({
          'photo_urls': [...current, url],
        })
        .eq('user_id', myId);
  }

  Future<void> removeCardPhoto(String url, List<String> current) async {
    final myId = supabase.auth.currentUser?.id;
    if (myId == null) return;

    final updated = current.where((u) => u != url).toList();
    await supabase
        .from('profiles')
        .update({'photo_urls': updated})
        .eq('user_id', myId);

    final path = url.split('/photos/').last.split('?').first;
    await supabase.storage.from('photos').remove([path]);
  }
}
