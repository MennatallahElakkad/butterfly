import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'ButterflyEpicReveal.dart';

class ButterflyGameScreen extends StatefulWidget {
  const ButterflyGameScreen({super.key});

  @override
  State<ButterflyGameScreen> createState() => _ButterflyGameScreenState();
}

class _ButterflyGameScreenState extends State<ButterflyGameScreen> {
  final Random _random = Random();
  List<Offset> _butterflies = [];
  int _score = 0;
  final int _targetScore = 10;
  Timer? _spawnTimer;

  @override
  void initState() {
    super.initState();
    _startSpawning();
  }

  void _startSpawning() {
    _spawnTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_butterflies.length < 5) {
        setState(() {
          _butterflies.add(Offset(
            _random.nextDouble() * 300,
            _random.nextDouble() * 600,
          ));
        });
      }
    });
  }

  void _catchButterfly(int index) {
    setState(() {
      _butterflies.removeAt(index);
      _score++;
    });

    if (_score >= _targetScore) {
      _spawnTimer?.cancel();
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const ButterflyEpicReveal()),
      );
    }
  }

  @override
  void dispose() {
    _spawnTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.lightBlue.shade50,
      appBar: AppBar(
        title: Text("🦋 اجمع الفراشات ($_score/$_targetScore)"),
        backgroundColor: Colors.purpleAccent,
        centerTitle: true,
      ),
      body: Stack(
        children: [
          ..._butterflies.asMap().entries.map((entry) {
            final index = entry.key;
            final pos = entry.value;
            return Positioned(
              left: pos.dx,
              top: pos.dy,
              child: GestureDetector(
                onTap: () => _catchButterfly(index),
                child: Image.asset(
                  "assets/butterfly.png",
                  width: 60,
                  height: 60,
                ),
              ),
            );
          }),
        ],
      ),
    );
  }
}
