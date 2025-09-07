import 'package:flutter/material.dart';
import '../widgets/custom_button.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _controller = TextEditingController();
  final String _password = "فراشتي"; // أول حرف من اسمها

  void _checkPassword() {
    if (_controller.text.trim().toLowerCase() == _password) {
      Navigator.pushReplacementNamed(context, '/home');
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("❌ حاولى تاني")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // 🌄 الخلفية
          Positioned.fill(
            child: Image.asset(
              "assets/login.jpg", // صورتك
              fit: BoxFit.cover,
            ),
          ),

          // 🖼️ Overlay عشان الكلام يبان فوق الصورة
          Container(
            color: Colors.black.withOpacity(0.4),
          ),

          // 🎉 المحتوى فوق الخلفية
          Center(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    "مخصوص لفراشتي 🎂🦋\n"
                        "افتحيه كل عيد ميلاد ليكي كل سنه ❤️",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.white, // عشان يبان على الخلفية
                    ),
                  ),
                  const SizedBox(height: 30),

                  const Text(
                    "شو الاخبار ",
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 20),

                  // 📌 خانة إدخال الباسورد
                  TextField(
                    controller: _controller,
                    textAlign: TextAlign.center,
                    style: const TextStyle(color: Colors.white),
                    decoration: InputDecoration(
                      hintText: "اسمك",
                      hintStyle: const TextStyle(color: Colors.white70),
                      filled: true,
                      fillColor: Colors.black.withOpacity(0.3),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),

                  // 🔘 زر الدخول
                  CustomButton(text: "اتفضلي", onPressed: _checkPassword),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
