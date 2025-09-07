import 'package:flutter/material.dart';
import 'package:confetti/confetti.dart';

class ConfettiBackground extends StatefulWidget {
  const ConfettiBackground({super.key});

  @override
  State<ConfettiBackground> createState() => _ConfettiBackgroundState();
}

class _ConfettiBackgroundState extends State<ConfettiBackground> {
  late ConfettiController _controller;

  @override
  void initState() {
    super.initState();
    _controller =
    ConfettiController(duration: const Duration(seconds: 10))..play();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.topCenter,
      child: ConfettiWidget(
        confettiController: _controller,
        blastDirectionality: BlastDirectionality.explosive,
        shouldLoop: true,
        colors: const [Colors.purple, Colors.pink, Colors.yellow, Colors.blue],
      ),
    );
  }
}
