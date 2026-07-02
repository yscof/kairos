import 'package:flutter/material.dart';

import 'screens/feed_screen.dart';

void main() {
  runApp(const KairosApp());
}

class KairosApp extends StatelessWidget {
  const KairosApp({super.key});

  @override
  Widget build(BuildContext context) {
    const seed = Color(0xFF4F8CFF);

    return MaterialApp(
      title: 'KAIROS — AI 투자 브리핑',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: seed),
        useMaterial3: true,
      ),
      darkTheme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: seed,
          brightness: Brightness.dark,
          surface: const Color(0xFF14171C),
        ),
        scaffoldBackgroundColor: const Color(0xFF0E1114),
        cardTheme: const CardThemeData(
          elevation: 0,
          color: Color(0xFF1A1E24),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(14)),
          ),
        ),
        useMaterial3: true,
      ),
      themeMode: ThemeMode.dark,
      home: const FeedScreen(),
    );
  }
}
