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
}