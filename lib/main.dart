import 'package:flutter/material.dart';
import 'screens/login_screen.dart';
import 'screens/home_screen.dart';
import 'screens/countdown_screen.dart';
import 'screens/album_screen.dart';
import 'screens/wishes_screen.dart';

// 🦋 مراحل اللعبة
import 'screens/butterfly_flappy.dart';
import 'screens/butterfly_memory.dart';
import 'screens/butterfly_trivia.dart';
import 'screens/ButterflyEpicReveal.dart';

void main() {
  runApp(const BirthdayApp());
}

class BirthdayApp extends StatelessWidget {
  const BirthdayApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "🎁 Birthday Gift",
      theme: ThemeData(
        primarySwatch: Colors.purple,
        scaffoldBackgroundColor: Colors.black,
        textTheme: const TextTheme(
          bodyMedium: TextStyle(color: Colors.white),
        ),
      ),
      debugShowCheckedModeBanner: false,
      initialRoute: '/login',
      routes: {
        '/login': (context) => const LoginScreen(),
        '/home': (context) => const HomeScreen(),
        '/countdown': (context) => const AgeScreen(),
        '/album': (context) => const AlbumScreen(),
        '/wishes': (context) => WishesScreen(),

        // 🦋 اللعبة كلها تبدأ من مرحلة الفلابي (Flappy)
        '/game': (context) => const GameMenu(),

        // باقي المراحل
        '/memory': (context) => const ButterflyMemory(),
        '/trivia': (context) => const ButterflyTrivia(),
        '/epic': (context) => const ButterflyEpicReveal(),
      },
    );
  }
}
