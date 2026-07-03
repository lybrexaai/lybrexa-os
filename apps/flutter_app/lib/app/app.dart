import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../features/chat/chat_screen.dart';
import '../features/notes/notes_screen.dart';
import 'theme.dart';

final router = GoRouter(
  initialLocation: '/chat',
  routes: [
    ShellRoute(
      builder: (context, state, child) => AppShell(child: child),
      routes: [
        GoRoute(path: '/chat', builder: (_, __) => const ChatScreen()),
        GoRoute(path: '/notes', builder: (_, __) => const NotesScreen()),
      ],
    ),
  ],
);

class AppShell extends StatelessWidget {
  final Widget child;
  const AppShell({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        children: [
          NavigationRail(
            backgroundColor: LybrexaTheme.bg,
            selectedIndex: _index(context),
            onDestinationSelected: (i) => _go(context, i),
            destinations: const [
              NavigationRailDestination(icon: Icon(Icons.chat_bubble_outline), label: Text('Chat')),
              NavigationRailDestination(icon: Icon(Icons.note_outlined), label: Text('Notes')),
            ],
          ),
          const VerticalDivider(width: 1),
          Expanded(child: child),
        ],
      ),
    );
  }

  int _index(BuildContext context) {
    final loc = GoRouterState.of(context).uri.path;
    const map = ['/chat', '/notes'];
    return map.indexOf(loc).clamp(0, map.length - 1);
  }

  void _go(BuildContext context, int i) {
    const map = ['/chat', '/notes'];
    context.go(map[i]);
  }
}
