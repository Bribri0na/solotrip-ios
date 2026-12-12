import 'package:flutter/material.dart';
import '../data/shell_repository.dart';
import '../models/incoming_shell.dart';
import '../widgets/dino_avatar.dart';
import 'chat_screen.dart';

class MessagesScreen extends StatefulWidget {
  const MessagesScreen({super.key});

  @override
  State<MessagesScreen> createState() => _MessagesScreenState();
}

class _MessagesScreenState extends State<MessagesScreen> {
  List<IncomingShell> chats = [];
  bool loading = true;

  @override
  void initState() {
    super.initState();
    load();
  }

  Future<void> load() async {
    final inbox = await ShellRepository().fetchInbox();
    if (!mounted) return;
    setState(() {
      chats = inbox.where((s) => s.status == 'accepted').toList();  
      loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (loading) return const Center(child: CircularProgressIndicator());

    return RefreshIndicator(
      onRefresh: load,
      child: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text('Messages', style: TextStyle(fontSize: 28, fontWeight: FontWeight.w800)),
          const SizedBox(height: 16),

      
          if (chats.isEmpty)
            const Padding(
              padding: EdgeInsets.only(top: 80),
              child: Column(children: [
                Text('💬', style: TextStyle(fontSize: 48)),
                SizedBox(height: 12),
                Text('No chats yet', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
                SizedBox(height: 4),
                Text('Say hi to a shell in Buddy and your chat will show up here.',
                    textAlign: TextAlign.center),
              ]),
            ),


          ...chats.map((c) => ListTile(
                contentPadding: const EdgeInsets.symmetric(vertical: 4),
                leading: DinoAvatar(profile: c.from),                 
                title: Text(c.from.name,                             
                    style: const TextStyle(fontWeight: FontWeight.w800)),
                subtitle: Text(c.message,                            
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis),
                trailing: const Icon(Icons.chevron_right),            
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => ChatScreen(shell:c)),
                ),
              )),
        ],
      ),
    );
  }
}