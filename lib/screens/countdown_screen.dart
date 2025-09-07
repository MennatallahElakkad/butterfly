import 'dart:async';
import 'package:flutter/material.dart';
import 'package:confetti/confetti.dart';
import 'dart:math';

class AgeScreen extends StatefulWidget {
  const AgeScreen({super.key});

  @override
  State<AgeScreen> createState() => _AgeScreenState();
}

class _AgeScreenState extends State<AgeScreen> with TickerProviderStateMixin {
  late ConfettiController _controller;
  late Timer _timer;
  late AnimationController _rotationController;

  // تاريخ الميلاد
  final DateTime birthDate = DateTime(2004, 9, 9);

  String ageDetails = "";
  String daysCount = "";
  String hoursCount = "";
  String minutesCount = "";
  String secondsCount = "";
  String countdownText = "";

  // القيم المتغيرة
  int laughs = 0;
  int heartBeats = 0;
  int breaths = 0;

  @override
  void initState() {
    super.initState();
    _controller = ConfettiController(duration: const Duration(seconds: 5));
    _controller.play();

    // أنيميشن للفة مستمرة
    _rotationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 10),
    )..repeat();

    _startTimer();
  }

  void _startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      final now = DateTime.now();
      final diff = now.difference(birthDate);

      // حساب العمر
      int years = now.year - birthDate.year;
      int months = now.month - birthDate.month;
      int days = now.day - birthDate.day;

      if (days < 0) {
        months -= 1;
        days += DateTime(now.year, now.month, 0).day;
      }
      if (months < 0) {
        years -= 1;
        months += 12;
      }

      // الإحصائيات
      int totalDays = diff.inDays;

      setState(() {
        ageDetails = "$years سنة و $months شهر و $days يوم";
        daysCount = "$totalDays يوم";
        hoursCount = "${diff.inHours} ساعة";
        minutesCount = "${diff.inMinutes} دقيقة";
        secondsCount = "${diff.inSeconds} ثانية";

        laughs = (totalDays * 15) + (diff.inHours % 24 ~/ 2);
        heartBeats = diff.inMinutes * 80;
        breaths = diff.inMinutes * 12;

        countdownText = timeToNextBirthday();
      });
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    _timer.cancel();
    _rotationController.dispose();
    super.dispose();
  }

  Widget buildCard(String title, String value, IconData icon) {
    return Card(
      color: Colors.white.withOpacity(0.15),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Icon(icon, color: Colors.pinkAccent),
            const SizedBox(width: 10),
            Flexible(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title,
                      style: const TextStyle(
                          color: Colors.white70,
                          fontWeight: FontWeight.bold,
                          fontSize: 14)),
                  Text(value,
                      style: const TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.w600)),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // ✅ أضفنا AppBar مع زر الرجوع للـ Home
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {
            Navigator.pop(context); // يرجع للشاشة السابقة (Home)
          },
        ),
        title: const Text("عمر فراشتي 🦋", style: TextStyle(color: Colors.white)),
        centerTitle: true,
      ),
      extendBodyBehindAppBar: true,
      body: Stack(
        children: [
          // خلفية فراشية
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFFE1BEE7), Color(0xFFF8BBD0), Color(0xFFB3E5FC)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),
          // Confetti بألوان فراشية
          Align(
            alignment: Alignment.topCenter,
            child: ConfettiWidget(
              confettiController: _controller,
              blastDirection: pi / 2,
              emissionFrequency: 0.05,
              numberOfParticles: 20,
              colors: [
                Colors.pinkAccent,
                Colors.purpleAccent,
                Colors.cyanAccent,
                Colors.white
              ],
            ),
          ),
          // المحتوى
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  const SizedBox(height: 20),
                  const Text(
                    "🦋 نورهانتي (فراشتي) 🦋",
                    style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: Colors.white),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    "العمر: $ageDetails",
                    style: const TextStyle(fontSize: 18, color: Colors.white70),
                  ),
                  const SizedBox(height: 30),

                  // العداد الدائري
                  SizedBox(
                    height: 220,
                    width: 220,
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        RotationTransition(
                          turns: _rotationController,
                          child: TweenAnimationBuilder<double>(
                            tween: Tween(begin: 0, end: nowToNextBirthdayProgress()),
                            duration: const Duration(seconds: 2),
                            builder: (context, value, _) => ShaderMask(
                              shaderCallback: (rect) => SweepGradient(
                                startAngle: 0.0,
                                endAngle: 2 * pi,
                                stops: [value, value],
                                center: Alignment.center,
                                colors: [
                                  Colors.pinkAccent,
                                  Colors.transparent,
                                ],
                              ).createShader(rect),
                              child: Container(
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: Colors.white24,
                                ),
                              ),
                            ),
                          ),
                        ),
                        // دائرة خلفية
                        Container(
                          height: 200,
                          width: 200,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(color: Colors.white30, width: 10),
                          ),
                        ),
                        // النص في المنتصف
                        Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Icon(Icons.cake, color: Colors.pinkAccent, size: 40),
                            const SizedBox(height: 10),
                            Text(
                              "🎉 $countdownText 🎉",
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 30),
                  buildCard("📅 تاريخ الميلاد", "2004-09-09", Icons.cake),
                  buildCard("⏳ العمر", " فراشه عندها $ageDetails", Icons.timer),
                  buildCard("📆 بالأيام", " عاشت $daysCount ", Icons.calendar_today),
                  buildCard("⏰ بالساعات", " حلت $hoursCount ", Icons.access_time),
                  buildCard("⌛ بالدقايق", "  و$minutesCount", Icons.timelapse),
                  buildCard("⏳ بالثواني", " و $secondsCount", Icons.av_timer),
                  const SizedBox(height: 20),
                  buildCard("😂 فراشتي ضحكت ", "$laughs مرة ", Icons.emoji_emotions),
                  buildCard("💓 نبضات قلبك", " $heartBeats  نبضة ", Icons.favorite),
                  buildCard("🌬️ مرات تنفست", " $breaths نفس", Icons.air),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// نسبة التقدم لعيد الميلاد الجاي
  double nowToNextBirthdayProgress() {
    final now = DateTime.now();
    var nextBirthday = DateTime(now.year, birthDate.month, birthDate.day);
    if (now.isAfter(nextBirthday)) {
      nextBirthday = DateTime(now.year + 1, birthDate.month, birthDate.day);
    }
    final totalYear =
        nextBirthday.difference(DateTime(now.year, birthDate.month, birthDate.day - 1)).inDays;
    final passed = now.difference(DateTime(now.year, birthDate.month, birthDate.day)).inDays.abs();
    return passed / totalYear;
  }

  /// حساب الوقت المتبقي
  String timeToNextBirthday() {
    final now = DateTime.now();
    var nextBirthday = DateTime(now.year, birthDate.month, birthDate.day);
    if (now.isAfter(nextBirthday)) {
      nextBirthday = DateTime(now.year + 1, birthDate.month, birthDate.day);
    }
    final diff = nextBirthday.difference(now);

    final days = diff.inDays;
    final hours = diff.inHours % 24;
    final minutes = diff.inMinutes % 60;
    final seconds = diff.inSeconds % 60;

    return " باقي $days يوم و $hours ساعة و $minutes دقيقة و $seconds ثانية";
  }
}
