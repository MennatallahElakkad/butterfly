import 'dart:async';
import 'dart:math';
import 'package:confetti/confetti.dart';
import 'package:flutter/material.dart';
import '../widgets/custom_button.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final DateTime birthDate = DateTime(2004, 9, 9);
  late ConfettiController _confettiController;
  late Timer _colorTimer;
  Color _bgColor1 = Colors.purple;
  Color _bgColor2 = Colors.pink;

  @override
  void initState() {
    super.initState();
    _confettiController =
        ConfettiController(duration: const Duration(seconds: 10));
    _confettiController.play();

    _colorTimer = Timer.periodic(const Duration(seconds: 3), (_) {
      setState(() {
        _bgColor1 = Colors.primaries[Random().nextInt(Colors.primaries.length)];
        _bgColor2 = Colors.primaries[Random().nextInt(Colors.primaries.length)];
      });
    });
  }

  @override
  void dispose() {
    _confettiController.dispose();
    _colorTimer.cancel();
    super.dispose();
  }

  int getCurrentAge() {
    final now = DateTime.now();
    int years = now.year - birthDate.year;
    if (now.month < birthDate.month ||
        (now.month == birthDate.month && now.day < birthDate.day)) {
      years--;
    }
    return years;
  }

  bool isBirthdayToday() {
    final now = DateTime.now();
    return now.month == birthDate.month && now.day == birthDate.day;
  }

  @override
  Widget build(BuildContext context) {
    final age = getCurrentAge();
    final showBirthdayAge = isBirthdayToday();

    return Scaffold(
      body: Stack(
        children: [
          // 🖼️ صورة الخلفية
          Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage("assets/home.jpg"), // حطي صورتك هنا
                fit: BoxFit.cover,
              ),
            ),
          ),

          // 🌈 فلتر شفاف فوق الصورة (اختياري)
          AnimatedContainer(
            duration: const Duration(seconds: 3),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  _bgColor1.withOpacity(0.4),
                  _bgColor2.withOpacity(0.4),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),

          // 🎊 الكونفيتي
          Align(
            alignment: Alignment.topCenter,
            child: ConfettiWidget(
              confettiController: _confettiController,
              blastDirection: pi / 2,
              emissionFrequency: 0.05,
              numberOfParticles: 30,
              colors: [
                Colors.pinkAccent,
                Colors.purpleAccent,
                Colors.cyanAccent,
                Colors.white
              ],
            ),
          ),

          // 🎂 المحتوى
          Center(
            child: SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    "🎉 فراشتي🎂",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                        color: Colors.white),
                  ),
                  const SizedBox(height: 20),
                  if (showBirthdayAge)
                    Text(
                      "وأحلى $age سنة 🦋💜",
                      style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.w600,
                          color: Colors.yellowAccent),
                    ),
                  const SizedBox(height: 40),
                  CustomButton(
                    text: "⏳ حياة فراشتي",
                    onPressed: () => Navigator.pushNamed(context, '/countdown'),
                  ),
                  const SizedBox(height: 10),
                  CustomButton(
                    text: "ذكرياتنا",
                    onPressed: () => Navigator.pushNamed(context, '/album'),
                  ),
                  const SizedBox(height: 10),
                  CustomButton(
                    text: "حاجه مش مهمه",
                    onPressed: () => Navigator.pushNamed(context, '/wishes'),
                  ),
                  const SizedBox(height: 10),
                  CustomButton(
                    text: "هتتفاجئي 🎁",
                    onPressed: () => Navigator.pushNamed(context, '/game'),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
