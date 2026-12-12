import '../main.dart';
import '../models/incoming_shell.dart';
import '../models/profile.dart';
import 'profile_repository.dart';

class ShellRepository {
  final profiles = ProfileRepository();


  Future<void> send({required String toProfileId, required String message}) async {
    final me = await profiles.fetchMyProfile();   // 先找到"我"的资料
    if (me == null) return;                       // 我没有资料，就送不了

    await supabase.from('shells').insert({
      'from_profile': me.id,
      'to_profile': toProfileId,
      'message': message,
    });
  }

  Future<List<IncomingShell>> fetchInbox() async {
    final me = await profiles.fetchMyProfile();
    if (me == null) return [];

    final rows = await supabase
        .from('shells')
        .select()
        .eq('to_profile', me.id)            // 收件人是我
        .neq('status', 'declined')          // neq = not equal（不等于）：排除已拒绝的
        .order('created_at', ascending: false);   // 最新的排在最前面

    if (rows.isEmpty) return [];

    // 第二步：把这些贝壳的寄件人资料一次性查出来
    final senderIds = rows.map((r) => r['from_profile'] as String).toList();
    final senderRows = await supabase.from('profiles').select().inFilter('id', senderIds);
    final senders = senderRows.map((r) => Profile.fromMap(r)).toList();


    final result = <IncomingShell>[];
    for (final row in rows) {
      final matches = senders.where((p) => p.id == row['from_profile']);
      if (matches.isEmpty) continue;        // 找不到寄件人 → 跳过（见下面的解释）
      result.add(IncomingShell(
        id: row['id'] as String,
        from: matches.first,
        message: row['message'] as String,
        status: row['status'] as String,
      ));
    }
    return result;
  }

  Future<void> respond(String shellId, String status) async {
    await supabase.from('shells').update({'status': status}).eq('id', shellId);
  }
}