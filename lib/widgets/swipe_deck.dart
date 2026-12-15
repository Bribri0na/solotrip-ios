import 'package:flutter/material.dart';

import '../models/profile.dart';
import '../theme/colors.dart';
import 'profile_card.dart';
import '../logic/shells.dart';
import 'shell_sheet.dart';
import '../data/shell_repository.dart';

class SwipeDeck extends StatefulWidget {
  final List<Profile> profiles;
  const SwipeDeck({super.key, required this.profiles});

  @override
  State<SwipeDeck> createState() => _SwipeDeckState();
}

class _SwipeDeckState extends State<SwipeDeck> {
  int index = 0;
  double dragX = 0;
  bool isDragging = false;
  bool flyingOut = false;
  final List<SentShell> sent = [];

  void next() {
    setState(() {
      index++;
      dragX = 0;
      isDragging = true;
      flyingOut = false;
    });
  }

  Future<void> swipe(int direction) async {
    setState(() {
      isDragging = false;
      flyingOut = true;
      dragX = direction * 600.0;
    });
    await Future.delayed(const Duration(milliseconds: 300));
    if (!mounted) return;
    next();
  }

  Future<void> requestShell() async {
    final profile = widget.profiles[index];

    setState(() {
      isDragging = false;
      dragX = 0;
    });

    final shell = await showModalBottomSheet<SentShell>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (_) => ShellSheet(profile: profile),
    );

    if (!mounted) return;
    if (shell == null) return;

    setState(() => sent.add(shell));
    ShellRepository().send(toProfileId: profile.id, message: shell.message);
    swipe(1);
  }

  void release() {
    if (dragX > 110) {
      requestShell();
    } else if (dragX < -110) {
      swipe(-1);
    } else {
      setState(() {
        isDragging = false;
        dragX = 0;
      });
    }
  }

  void restart() {
    setState(() {
      index = 0;
      dragX = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (index >= widget.profiles.length) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('🦕', style: TextStyle(fontSize: 48)),
            const SizedBox(height: 12),
            const Text(
              "You've seen everyone for now",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 16),
            OutlinedButton(
              onPressed: restart,
              child: const Text('Show them again'),
            ),
          ],
        ),
      );
    }

    final current = widget.profiles[index];

    final shellOpacity = (dragX / 110).clamp(0.0, 1.0);
    final nextOpacity = (-dragX / 110).clamp(0.0, 1.0);

    return Column(
      children: [
        Expanded(
          child: GestureDetector(
            onHorizontalDragStart: (_) => setState(() => isDragging = true),
            onHorizontalDragUpdate: (details) {
              setState(() => dragX += details.delta.dx);
            },
            onHorizontalDragEnd: (_) => release(),
            child: AnimatedContainer(
              duration: isDragging
                  ? Duration.zero
                  : flyingOut
                  ? const Duration(milliseconds: 300)
                  : const Duration(milliseconds: 700),
              curve: flyingOut ? Curves.easeOut : Curves.elasticOut,
              transformAlignment: Alignment.center,
              transform: Matrix4.translationValues(dragX, 0, 0)
                ..rotateZ(dragX / 1000),

              child: Stack(
                children: [
                  ProfileCard(key: ValueKey(current.id), profile: current),

                  Positioned(
                    top: 56,
                    left: 20,
                    child: Opacity(
                      opacity: shellOpacity,
                      child: Transform.rotate(
                        angle: -0.2,
                        child: const _Stamp(text: 'SHELL', color: forest),
                      ),
                    ),
                  ),

                  Positioned(
                    top: 56,
                    right: 20,
                    child: Opacity(
                      opacity: nextOpacity,
                      child: Transform.rotate(
                        angle: 0.2,
                        child: const _Stamp(text: 'NEXT', color: sunset),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(height: 16),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            OutlinedButton(
              onPressed: () => swipe(-1),
              child: const Text('Next'),
            ),
            FilledButton(
              onPressed: requestShell,
              child: const Text('🐚', style: TextStyle(fontSize: 22)),
            ),
          ],
        ),
      ],
    );
  }
}

class _Stamp extends StatelessWidget {
  final String text;
  final Color color;
  const _Stamp({required this.text, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.9),
        border: Border.all(color: color, width: 3),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: color,
          fontSize: 22,
          fontWeight: FontWeight.w800,
          letterSpacing: 2,
        ),
      ),
    );
  }
}
