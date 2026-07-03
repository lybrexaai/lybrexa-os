import 'package:flutter/material.dart';
import '../../app/theme.dart';

class AvatarWidget extends StatelessWidget {
  final String state;
  final double size;

  const AvatarWidget({super.key, required this.state, this.size = 200});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: LybrexaTheme.purple.withOpacity(0.2),
        border: Border.all(color: LybrexaTheme.purple, width: 3),
        boxShadow: [
          BoxShadow(
            color: LybrexaTheme.purple.withOpacity(0.5),
            blurRadius: 20,
            spreadRadius: 5,
          ),
        ],
      ),
      child: const Center(
        child: Icon(
          Icons.smart_toy,
          size: 80,
          color: LybrexaTheme.accent,
        ),
      ),
    );
  }
}
