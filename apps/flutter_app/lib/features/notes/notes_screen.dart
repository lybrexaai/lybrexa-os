import 'package:flutter/material.dart';
import '../../shared/widgets/hud_panel.dart';

class NotesScreen extends StatelessWidget {
  const NotesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const HudPanel(
      title: 'Notes // Vault',
      child: Center(child: Text('Notes coming soon', style: TextStyle(color: Colors.grey))),
    );
  }
}
