import 'package:flutter/material.dart';

import 'screens/home_screen.dart';

void main() {
  runApp(const StellarNotesApp());
}

class StellarNotesApp extends StatelessWidget {
  const StellarNotesApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Stellar Notes',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFF0A0A0A),
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFFFF6B00),
          surface: Color(0xFF1A1A1A),
        ),
        fontFamily: 'monospace',
      ),
      home: const HomeScreen(),
    );
  }
}
