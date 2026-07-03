cat > lib/main.dart << 'EOF'
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'app/app.dart';
import 'app/theme.dart';

void main() {
  runApp(const ProviderScope(child: LybrexaApp()));
}

class LybrexaApp extends StatelessWidget {
  const LybrexaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Lybrexa OS',
      theme: LybrexaTheme.dark(),
      routerConfig: router,
      debugShowCheckedModeBanner: false,
    );
  }
}
EOF
