
class ChatMessage {
  final String id;
  final String senderProfileId;  
  final String body;              
  final DateTime createdAt;       

  const ChatMessage({
    required this.id,
    required this.senderProfileId,
    required this.body,
    required this.createdAt,
  });


  factory ChatMessage.fromMap(Map<String, dynamic> map) {
    return ChatMessage(
      id: map['id'] as String,
      senderProfileId: map['sender_profile'] as String,
      body: map['body'] as String,
      createdAt: DateTime.parse(map['created_at'] as String),
    );
  }
}