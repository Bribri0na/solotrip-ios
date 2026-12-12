import '../main.dart';
import '../models/chat_message.dart';

class MessageRepository {

  Stream<List<ChatMessage>> watch(String shellId) {
    return supabase
        .from('messages')
        .stream(primaryKey: ['id'])                  
        .eq('shell_id', shellId)                    
        .order('created_at', ascending: true)     
        .map((rows) => rows.map((r) => ChatMessage.fromMap(r)).toList());
  }


  Future<void> send({
    required String shellId,
    required String myProfileId,
    required String body,
  }) async {
    await supabase.from('messages').insert({
      'shell_id': shellId,
      'sender_profile': myProfileId,
      'body': body,
    });
  }
}