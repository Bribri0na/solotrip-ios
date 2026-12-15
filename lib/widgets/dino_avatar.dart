import 'package:flutter/material.dart';
import '../models/profile.dart';


const _dinoEmojis = ['🦕', '🦖', '🐢', '🦎', '🐊', '🐉', '🦈', '🐙', '🦑', '🦀', '🐌', '🐲'];


const _dinoColors = [
  Color(0xFFDDEFD2), 
  Color(0xFFFCE3C8), 
  Color(0xFFE3DCF5), 
  Color(0xFFD5EAF2), 
  Color(0xFFF8D9DC), 
  Color(0xFFF5EBC4), 
];

class DinoAvatar extends StatelessWidget {
  final Profile profile;
  final double size;
  final VoidCallback? onTap;  

  const DinoAvatar({super.key, required this.profile, this.size = 48, this.onTap});

  int get _seed => profile.id.codeUnits.fold(0, (sum, c) => sum + c);

  @override
  Widget build(BuildContext context) {
    final emoji = _dinoEmojis[_seed % _dinoEmojis.length];
    final color = _dinoColors[(_seed ~/ 7) % _dinoColors.length];

    final dino = Container(
      width: size,
      height: size,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
      alignment: Alignment.center,
      child: Text(emoji, style: TextStyle(fontSize: size * 0.55)),
    );

    final url = profile.photoUrl;

    return GestureDetector(
      onTap: onTap,
      child: url == null
          ? dino
          : ClipOval(                                    
              child: Image.network(
                url,
                width: size,
                height: size,
                fit: BoxFit.cover,                      
                errorBuilder: (_, __, ___) => dino,     
              ),
            ),
    );
  }
 }