import 'package:flutter/material.dart';
import 'ButterflyEpicReveal.dart';

class ButterflyMemory extends StatefulWidget {
  const ButterflyMemory({super.key});

  @override
  State<ButterflyMemory> createState() => _ButterflyMemoryState();
}

class _ButterflyMemoryState extends State<ButterflyMemory> {
  List<String> images = [
    "assets/home.jpg",
    "assets/5.jpg",
    "assets/8.jpg",
    "assets/login.jpg",
    "assets/1.jpg",
    "assets/2.jpg",
    "assets/3.jpg",
    "assets/4.jpg",
    "assets/6.jpg",
    "assets/7.jpg",
    "assets/9.jpg",
    "assets/10.jpg",
    "assets/11.jpg",
    "assets/12.jpg",

  ];
  List<bool> revealed = [];
  List<int> selected = [];

  @override
  void initState() {
    super.initState();
    images = [...images, ...images]..shuffle();
    revealed = List.filled(images.length, false);
  }

  void selectCard(int index) {
    if (revealed[index] || selected.length == 2) return;

    setState(() {
      selected.add(index);
    });

    if (selected.length == 2) {
      Future.delayed(const Duration(seconds: 1), () {
        setState(() {
          if (images[selected[0]] == images[selected[1]]) {
            revealed[selected[0]] = true;
            revealed[selected[1]] = true;
          }
          selected.clear();

          if (revealed.every((e) => e)) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (_) => const ButterflyEpicReveal()),
            );
          }
        });
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("🎴لعبتنا")),
      body: GridView.builder(
        padding: const EdgeInsets.all(16),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 4,
          crossAxisSpacing: 8,
          mainAxisSpacing: 8,
        ),
        itemCount: images.length,
        itemBuilder: (context, index) {
          bool show = revealed[index] || selected.contains(index);
          return GestureDetector(
            onTap: () => selectCard(index),
            child: Container(
              color: Colors.purpleAccent,
              child: Center(
                child: show
                    ? Image.asset(images[index], width: 50)
                    : const Icon(Icons.help, color: Colors.white, size: 40),
              ),
            ),
          );
        },
      ),
    );
  }
}
