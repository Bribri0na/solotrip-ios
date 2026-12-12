import 'package:flutter/material.dart';
import '../data/message_repository.dart';
import '../data/profile_repository.dart';
import '../models/chat_message.dart';
import '../models/incoming_shell.dart';
import '../theme/colors.dart';
import '../widgets/dino_avatar.dart';
import 'buddy_profile_screen.dart';

class ChatScreen extends StatefulWidget {
  final IncomingShell shell;  
  const ChatScreen({super.key, required this.shell});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final repo = MessageRepository();
  final textController = TextEditingController();  
  late final Stream<List<ChatMessage>> messages;    
  String? myProfileId;                            
  bool sending = false;

  @override
  void initState() {
    super.initState();
    messages = repo.watch(widget.shell.id);   
    loadMe();
  }

  Future<void> loadMe() async {
    final me = await ProfileRepository().fetchMyProfile();
    if (!mounted) return;
    setState(() => myProfileId = me?.id);
  }

  @override
  void dispose() {
    textController.dispose(); 
    super.dispose();
  }

  Future<void> send() async {
    final text = textController.text.trim();       
    if (text.isEmpty || myProfileId == null || sending) return;

    setState(() => sending = true);
    textController.clear();                       
    try {
      await repo.send(shellId: widget.shell.id, myProfileId: myProfileId!, body: text);
    } catch (e) {

      textController.text = text;
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Could not send. Please try again.')),
        );
      }
    } finally {
      if (mounted) setState(() => sending = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final buddy = widget.shell.from;

    return Scaffold(
    
      appBar: AppBar(
        titleSpacing: 0,
        title: GestureDetector(
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => BuddyProfileScreen(profile: buddy)),
          ),
          child: Row(children: [
            DinoAvatar(profile: buddy, size: 36),
            const SizedBox(width: 10),
            Text(buddy.name, style: const TextStyle(fontWeight: FontWeight.w800)),
          ]),
        ),
      ),

      body: Column(
        children: [
     
          Expanded(
            child: StreamBuilder<List<ChatMessage>>(
              stream: messages,
              builder: (context, snapshot) {
                if (snapshot.hasError) {
                  return Center(child: Text('Error: ${snapshot.error}'));
                }
                final list = snapshot.data ?? [];  

                return ListView(
                  reverse: true,  
                  padding: const EdgeInsets.all(16),
                  children: [

                    ...list.reversed.map((m) => _Bubble(
                          text: m.body,
                          isMe: m.senderProfileId == myProfileId,
                        )),
                  
                    _Bubble(text: '🐚 ${widget.shell.message}', isMe: false, isShell: true),
                  ],
                );
              },
            ),
          ),


          SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(12, 8, 12, 8),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: textController,
                      maxLength: 500,                     
                      minLines: 1,
                      maxLines: 4,                     
                      textInputAction: TextInputAction.send,
                      onSubmitted: (_) => send(),       
                      decoration: InputDecoration(
                        hintText: 'Type a message...',
                        counterText: '',                  
                        filled: true,
                        fillColor: Colors.white,
                        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(24),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  IconButton.filled(
                    onPressed: sending ? null : send,
                    icon: const Icon(Icons.send),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}


class _Bubble extends StatelessWidget {
  final String text;
  final bool isMe;      
  final bool isShell;   
  const _Bubble({required this.text, required this.isMe, this.isShell = false});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: isMe ? Alignment.centerRight : Alignment.centerLeft,  
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 4),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        constraints: const BoxConstraints(maxWidth: 280),             
        decoration: BoxDecoration(
          color: isShell ? mist : (isMe ? forest : Colors.white),
          borderRadius: BorderRadius.circular(18),
        ),
        child: Text(
          text,
          style: TextStyle(
            color: isMe ? Colors.white : ink,
            fontStyle: isShell ? FontStyle.italic : FontStyle.normal,
          ),
        ),
      ),
    );
  }
}