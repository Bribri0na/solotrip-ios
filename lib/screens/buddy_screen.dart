import 'package:flutter/material.dart';
import '../data/shell_repository.dart';
import '../models/incoming_shell.dart';
import '../theme/colors.dart';

class BuddyScreen extends StatefulWidget {
  const BuddyScreen({super.key});

  @override
  State<BuddyScreen> createState() => _BuddyScreenState();
}

class _BuddyScreenState extends State<BuddyScreen> {
  final repo = ShellRepository();
  List<IncomingShell> inbox = [];
  bool loading = true;

  @override
  void initState() {
    super.initState();
    load();
  }

  Future<void> load() async {
    final result = await repo.fetchInbox();
    if (!mounted) return;
    setState(() {
      inbox = result;
      loading = false;
    });
  }

  Future<void> respond(IncomingShell shell, String status) async {
    await repo.respond(shell.id, status);   // 写进数据库
    await load();                           // 重新读取，画面跟着更新
  }

  @override
  Widget build(BuildContext context) {
    if (loading) return const Center(child: CircularProgressIndicator());

    return RefreshIndicator(               // 往下拉可以刷新，像真正的 App
      onRefresh: load,
      child: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text('Buddy', style: TextStyle(fontSize: 28, fontWeight: FontWeight.w800)),
          const SizedBox(height: 4),
          const Text('Travellers who sent you a shell'),
          const SizedBox(height: 20),

          if (inbox.isEmpty)
            const Padding(
              padding: EdgeInsets.only(top: 80),
              child: Column(children: [
                Text('🐚', style: TextStyle(fontSize: 48)),
                SizedBox(height: 12),
                Text('No shells yet', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
              ]),
            ),

       
          ...inbox.map((s) => _ShellTile(
                shell: s,
                onAccept: () => respond(s, 'accepted'),
                onDecline: () => respond(s, 'declined'),
              )),
        ],
      ),
    );
  }
}


class _ShellTile extends StatelessWidget {
  final IncomingShell shell;
  final VoidCallback onAccept;
  final VoidCallback onDecline;
  const _ShellTile({required this.shell, required this.onAccept, required this.onDecline});

  @override
  Widget build(BuildContext context) {
    final p = shell.from;
    final accepted = shell.status == 'accepted';

    return Container(
      margin: const EdgeInsets.only(bottom: 12),   // 卡片之间的间距
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          
          Row(children: [
            CircleAvatar(
              backgroundColor: p.photos.first.color,
              child: Text(p.name[0], style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w800)),
            ),
            const SizedBox(width: 12),
            Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(p.name, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 16)),
              Text('Going to ${p.trip.city}'),
            ]),
          ]),
          const SizedBox(height: 12),

          Text('"${shell.message}"', style: const TextStyle(fontStyle: FontStyle.italic)),
          const SizedBox(height: 12),

        
          if (accepted)
            const Text("🎉 You're travel buddies!",
                style: TextStyle(color: forest, fontWeight: FontWeight.w800))
          else
            Row(
              mainAxisAlignment: MainAxisAlignment.end,   // 按钮靠右
              children: [
                TextButton(onPressed: onDecline, child: const Text('Decline')),
                const SizedBox(width: 8),
                FilledButton(onPressed: onAccept, child: const Text('Accept')),
              ],
            ),
        ],
      ),
    );
  }
}