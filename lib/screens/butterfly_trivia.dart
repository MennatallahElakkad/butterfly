import 'package:flutter/material.dart';
import 'package:flutter/services.dart'; // للهزاز HapticFeedback
import 'ButterflyEpicReveal.dart';

class ButterflyTrivia extends StatefulWidget {
  const ButterflyTrivia({super.key});

  @override
  State<ButterflyTrivia> createState() => _ButterflyTriviaState();
}

class _ButterflyTriviaState extends State<ButterflyTrivia> {
  int currentQuestion = 0;
  int score = 0;

  final List<Map<String, dynamic>> questions = [
    {
      "q": "افتكري كدا هنا كنا قاعدين عند رصيف مين مش دا السؤال بقا انا يومها كنت زهقت من نوع ساندوتش معين جبت اي بقا غيره؟",
      "img": "assets/2.jpg",
      "options": ["بطاطس سوري", "سجق سوري", "مونزاريلا استيك"],
      "answer": "سجق سوري",
      "hint": "لا ما هو مش من اولها عااايزه هنت ",
    },
    {
      "q": "شغلي ذاكرتك بقا و قوليلي هنا كنا في درس مين؟",
      "img": "assets/1.jpg",
      "options": ["سعد", "المجيدي", "الانجلش"],
      "answer": "سعد",
      "hint": "اول يوم العيد اخص",
    },
    {
      "q": "هنا بقا في اليوم دا انا كنت متعصبه جااامد اوي يا تري ليييه بالرغم انه كان اسعد يوم في حياتنا ؟",
      "img": "assets/3.jpg",
      "options": ["بسببك", "بسبب مسك", "بسبب حد تاني"],
      "answer": "بسبب حد تاني",
      "hint": "اخر يوم اييييي",
    },
    {
      "q": "كنت بنقل اسايمنت مين في درس مين ؟",
      "img": "assets/4.jpg",
      "options": ["اسايمنت الغرباوي في درس المجيدي", "اسايمنت الغرباوي في درس سعد", "اسايمنت المجيدي في درس سعد"],
      "answer": "اسايمنت المجيدي في درس سعد",
      "hint": "اكتر مدرس بتكرهييه",
    },
    {
      "q": "اليوم دا لو تفتكريييييه يعني اكلنا اي يومها ؟",
      "img": "assets/5.jpg",
      "options": ["مكرونه", "بيتزا", "برجر"],
      "answer": "بيتزا",
      "hint": "عيب والله متعرفيش",
    },
    {
      "q": "انتم عيال نادله و خاينين عشان ؟",
      "img": "assets/6.jpg",
      "options": ["اتصورتو من غيري", "عشان الاهتمام مبيطلبش و اتصورتو من غيري", "عشان الاهتمام مبيطلبش و اتصورتو من غيري و كنتو بتضحكو من غيري"],
      "answer": "عشان الاهتمام مبيطلبش و اتصورتو من غيري و كنتو بتضحكو من غيري",
      "hint": "مش مستاهله يعني",
    },
    {
      "q": "يا تري كنا بنعمل اي ؟",
      "img": "assets/7.jpg",
      "options": ["بنلعب", "بوريكي حاجه", "بتوريني حاجه"],
      "answer": "بتوريني حاجه",
      "hint": "فيه احدهم كده 🫣",
    },
    {
      "q": "كنا فين ؟",
      "img": "assets/8.jpg",
      "options": ["في بيتك ", "في بيت نورهانتي", "في بيت فراشتي"],
      "answer": "في بيت فراشتي",
      "hint": "يوم عيد ميلاد مييييين ",
    },
    {
      "q": "السلسله دي لو فاكراها طبعا كان ليها ناحيتين انهي ناحيه كانت احلي ؟",
      "img": "assets/9.jpg",
      "options": ["الناحيه اللي انا فيها طبعا", "الناحيه اللي انا و انتي فيها بس", "الناحيه الوحشه"],
      "answer": "الناحيه اللي انا فيها طبعا",
      "hint": "انتي شايفه اي 😒",
    },
    {
      "q": "اي الحاجه اللي جت في دماغك اول ما شوفتي الصوره دي  ؟",
      "img": "assets/10.jpg",
      "options": ["جمالي", "حلاوتي", "المرايه"],
      "answer": "المرايه",
      "hint": "مش جمالي لان انا كده كده جميله",
    },
    {
      "q": "ليه الصوره دي مميزه عندي ؟",
      "img": "assets/11.jpg",
      "options": ["عشان دي صورتك", "عشان انا اللي مصوراكي طبعا", "هو كده و خلاص"],
      "answer": "هو كده و خلاص",
      "hint": "حطاااااها فين انا ",
    },
    {
      "q": "الصوره دي كانت في راس سنه كام ؟",
      "img": "assets/12.jpg",
      "options": ["سنه 2024", "السنه اللي كرهتكم فيها", "السنه اللي قبل سنه 2025"],
      "answer": "السنه اللي كرهتكم فيها",
      "hint": "2023",
    },
  ];

  void answer(String choice) {
    final correct = questions[currentQuestion]["answer"] as String;

    if (choice == correct) {
      HapticFeedback.lightImpact();
      setState(() => score++);

      if (currentQuestion == questions.length - 1) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const ButterflyEpicReveal()),
        );
      } else {
        setState(() => currentQuestion++);
      }
    } else {
      HapticFeedback.heavyImpact();
      ScaffoldMessenger.of(context).clearSnackBars();
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("غلط يا هاااانم!"),
          behavior: SnackBarBehavior.floating,
          duration: Duration(seconds: 1),
        ),
      );
    }
  }

  void showHint(String hint) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: Colors.deepPurple.shade100,
        title: const Text("💡 Hint", style: TextStyle(color: Colors.purple)),
        content: Text(hint, style: const TextStyle(color: Colors.black)),
        actions: [
          TextButton(
            child: const Text("تمام", style: TextStyle(color: Colors.purple)),
            onPressed: () => Navigator.pop(context),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final q = questions[currentQuestion];

    return Scaffold(
      appBar: AppBar(
        title: Text(
          "❓ سؤال ${currentQuestion + 1} / ${questions.length} • ⭐ $score",
        ),
        backgroundColor: Colors.pinkAccent,
        centerTitle: true,
      ),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.purple.shade400, Colors.blue.shade300],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SingleChildScrollView(
          child: ConstrainedBox(
            constraints: BoxConstraints(
              minHeight: MediaQuery.of(context).size.height,
            ),
            child: IntrinsicHeight(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // 🖼️ صورة السؤال
                    ClipRRect(
                      borderRadius: BorderRadius.circular(16),
                      child: SizedBox(
                        height: MediaQuery.of(context).size.height * 0.35,
                        width: double.infinity,
                        child: Image.asset(
                          q["img"],
                          fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) => Container(
                            color: Colors.black12,
                            alignment: Alignment.center,
                            child: const Text("📷 ارفعي الصورة"),
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 16),

                    // نص السؤال
                    Text(
                      q["q"],
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 20),

                    // زرار Hint
                    ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.orange,
                        minimumSize: const Size(double.infinity, 45),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                      icon: const Icon(Icons.lightbulb, color: Colors.white),
                      label: const Text(
                        "Hint",
                        style: TextStyle(color: Colors.black),
                      ),
                      onPressed: () => showHint(q["hint"] as String),
                    ),
                    const SizedBox(height: 20),

                    // الاختيارات
                    ...List<Widget>.from(
                      (q["options"] as List<dynamic>).asMap().entries.map((entry) {
                        final idx = entry.key;
                        final opt = entry.value as String;
                        final colors = [Colors.green, Colors.pink, Colors.blue];
                        return Padding(
                          padding: const EdgeInsets.symmetric(vertical: 6),
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: colors[idx % colors.length],
                              minimumSize: const Size(double.infinity, 50),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(14),
                              ),
                            ),
                            onPressed: () => answer(opt),
                            child: Text(
                              opt,
                              style: const TextStyle(
                                  fontSize: 18, color: Colors.white),
                            ),
                          ),
                        );
                      }),
                    ),

                    const Spacer(), // ✅ يخلي المحتوى يتمدد وياخد الصفحة كلها
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
