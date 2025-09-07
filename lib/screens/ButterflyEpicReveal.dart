import 'dart:math';
import 'package:flutter/material.dart';
import 'package:confetti/confetti.dart';
import 'home_screen.dart';

class ButterflyEpicReveal extends StatefulWidget {
  const ButterflyEpicReveal({super.key});

  @override
  State<ButterflyEpicReveal> createState() => _ButterflyEpicRevealState();
}

class _ButterflyEpicRevealState extends State<ButterflyEpicReveal>
    with TickerProviderStateMixin {
  late AnimationController _revealController;
  late AnimationController _wingController;
  late ConfettiController _confettiControllerCenter;
  late ConfettiController _confettiControllerAll;

  @override
  void initState() {
    super.initState();

    _confettiControllerCenter =
        ConfettiController(duration: const Duration(seconds: 5));
    _confettiControllerAll =
        ConfettiController(duration: const Duration(seconds: 5));

    // أنيميشن ظهور الفراشة
    _revealController =
    AnimationController(vsync: this, duration: const Duration(seconds: 3))
      ..addStatusListener((status) {
        if (status == AnimationStatus.completed) {
          _confettiControllerCenter.play();
          _confettiControllerAll.play();
        }
      })
      ..forward();

    // رفرفة الأجنحة
    _wingController =
    AnimationController(vsync: this, duration: const Duration(seconds: 2))
      ..repeat(reverse: true);
  }

  @override
  void dispose() {
    _revealController.dispose();
    _wingController.dispose();
    _confettiControllerCenter.dispose();
    _confettiControllerAll.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final curvedReveal =
    CurvedAnimation(parent: _revealController, curve: Curves.easeOutBack);

    return Scaffold(
      backgroundColor: Colors.black,
      body: Center(
        child: AnimatedBuilder(
          animation: Listenable.merge([_wingController, _revealController]),
          builder: (context, child) {
            final wingFlap = 0.05 * sin(_wingController.value * 2 * pi);

            return Stack(
              alignment: Alignment.center,
              children: [
                // 🎊 كونفيتي من المركز
                ConfettiWidget(
                  confettiController: _confettiControllerCenter,
                  blastDirectionality: BlastDirectionality.explosive,
                  emissionFrequency: 0.1,
                  numberOfParticles: 40,
                  maxBlastForce: 30,
                  minBlastForce: 10,
                  colors: [
                    Colors.pinkAccent,
                    Colors.purpleAccent,
                    Colors.cyanAccent,
                    Colors.yellow,
                    Colors.white,
                  ],
                ),

                // 🎊 كونفيتي من كل الاتجاهات
                Align(
                  alignment: Alignment.center,
                  child: ConfettiWidget(
                    confettiController: _confettiControllerAll,
                    blastDirectionality: BlastDirectionality.explosive,
                    emissionFrequency: 0.2,
                    numberOfParticles: 20,
                    maxBlastForce: 20,
                    minBlastForce: 5,
                    colors: [
                      Colors.red,
                      Colors.green,
                      Colors.blue,
                      Colors.orange,
                      Colors.purple,
                    ],
                  ),
                ),

                // 🦋 الفراشة
                Transform(
                  transform: Matrix4.identity()
                    ..scale(1 + wingFlap, 1 - wingFlap, 1)
                    ..rotateZ(wingFlap)
                    ..rotateZ(0.1 * (1 - curvedReveal.value)), // لفة بسيطة
                  alignment: Alignment.center,
                  child: Opacity(
                    opacity: curvedReveal.value.clamp(0.0, 1.0),
                    child: Transform.scale(
                      scale: curvedReveal.value,
                      child: Image.asset(
                        "assets/butterfly.png",
                        width: 280,
                        height: 280,
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),
                ),

                // 🎉 الجملة الأساسية
                Positioned(
                  top: 100,
                  child: ShaderMask(
                    shaderCallback: (bounds) => const LinearGradient(
                      colors: [Colors.pink, Colors.purple, Colors.cyan],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ).createShader(bounds),
                    child: const Text(
                      "🎉 Happy Birthday Nourhanty 🎂",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                        shadows: [
                          Shadow(color: Colors.black, blurRadius: 5),
                        ],
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),

                // 💜 الجملة الإضافية
                Positioned(
                  bottom: 100,
                  child: Text(
                    "شطووووووره يا نورهانتي 🦋",
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w600,
                      color: Colors.pinkAccent.shade100,
                      shadows: [
                        Shadow(
                          color: Colors.purpleAccent.withOpacity(0.8),
                          blurRadius: 12,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),

      // ✨ زر الرجوع
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.purpleAccent,
        child: const Icon(Icons.arrow_back, color: Colors.white),
        onPressed: () {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (_) => const HomeScreen()),
          );
        },
      ),
    );
  }
}
