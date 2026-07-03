cat > lib/shared/widgets/hud_panel.dart << 'EOF'
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../app/theme.dart';

class HudPanel extends StatelessWidget {
  final String title;
  final Widget child;
  final List<Widget>? actions;

  const HudPanel({super.key, required this.title, required this.child, this.actions});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: LybrexaTheme.panel,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: LybrexaTheme.purpleDim.withOpacity(0.6)),
        boxShadow: [
          BoxShadow(color: LybrexaTheme.purple.withOpacity(0.15), blurRadius: 24, spreadRadius: -4),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: const BoxDecoration(border: Border(bottom: BorderSide(color: Color(0xFF2A1A4A), width: 1))),
            child: Row(
              children: [
                Container(
                  width: 8, height: 8,
                  decoration: const BoxDecoration(color: LybrexaTheme.accent, shape: BoxShape.circle),
                ).animate(onPlay: (c) => c.repeat()).fade(begin: 0.4, end: 1.0, duration: 1200.ms),
                const SizedBox(width: 10),
                Text(title.toUpperCase(), style: const TextStyle(letterSpacing: 2, fontSize: 12, color: LybrexaTheme.silver)),
                const Spacer(),
                if (actions != null) ...actions!,
              ],
            ),
          ),
          Expanded(child: child),
        ],
      ),
    );
  }
}
EOF
