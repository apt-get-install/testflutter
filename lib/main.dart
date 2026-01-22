import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'screens/lobby_screen.dart';
import 'screens/game_screen.dart';
import 'screens/result_screen.dart';

void main() {
  runApp(const PoopDodgeApp());
}

class PoopDodgeApp extends StatelessWidget {
  const PoopDodgeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Poop Dodge 2024',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        primaryColor: const Color(0xFF25F46A),
        scaffoldBackgroundColor: const Color(0xFF102216),
        textTheme: GoogleFonts.beVietnamProTextTheme(
          ThemeData.dark().textTheme,
        ).apply(
          bodyColor: Colors.white,
          displayColor: Colors.white,
        ),
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFF25F46A),
          secondary: Color(0xFF25F46A),
          surface: Color(0xFF162A1D),
          background: Color(0xFF102216),
          error: Color(0xFFFF4D4D),
        ),
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const LobbyScreen(),
        '/game': (context) => const GameScreen(),
        '/result': (context) => const ResultScreen(),
      },
    );
  }
}
