import 'package:flutter/material.dart';
import 'butterfly_trivia.dart';
import 'butterfly_memory.dart';

class GameMenu extends StatelessWidget {
  const GameMenu({super.key});

  @override
  Widget build(BuildContext context) {
    final games = [
      {
        "title": "🦋اسئله تحدي",
        "subtitle": "لما نشوف تعرفينا قد اي",
        "widget": const ButterflyTrivia(),
      },
      {
        "title": "🧠 لعبتنا",
        "subtitle": "جمعي كل صوره باللي شبهها",
        "widget": const ButterflyMemory(),
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text("🎮 ألعاب نورهانتي"),
        backgroundColor: Colors.purple,
        centerTitle: true,
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Colors.pinkAccent,
              Colors.purpleAccent,
              Colors.cyanAccent,
              Colors.white,
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: ListView.builder(
          itemCount: games.length,
          itemBuilder: (context, index) {
            final game = games[index];
            return Card(
              margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              elevation: 4,
              child: ListTile(
                contentPadding: const EdgeInsets.all(16),
                leading: CircleAvatar(
                  backgroundColor: Colors.purple.shade100,
                  child: Text(
                    game["title"].toString().substring(0, 2),
                    style: const TextStyle(fontSize: 20),
                  ),
                ),
                title: Text(
                  game["title"].toString(),
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Text(game["subtitle"].toString()),
                trailing: const Icon(Icons.arrow_forward_ios),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => game["widget"] as Widget),
                  );
                },
              ),
            );
          },
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.white,
        child: const Icon(Icons.home),
        onPressed: () {
          Navigator.pushNamedAndRemoveUntil(
            context,
            '/home',
                (route) => false,
          );
        },
      ),
    );
  }
}
