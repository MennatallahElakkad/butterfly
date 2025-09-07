import 'dart:math';
import 'package:flutter/material.dart';
import 'package:confetti/confetti.dart';

class WishesScreen extends StatefulWidget {
  const WishesScreen({super.key});

  @override
  State<WishesScreen> createState() => _WishesScreenState();
}

class _WishesScreenState extends State<WishesScreen> {
  final DateTime birthDate = DateTime(2004, 9, 9);
  late ConfettiController _controller;

  // 🎂 رسائل مخصصة حسب العمر
  final Map<int, String> ageMessages = {
    21: "خليكي فاكره انك كنز ومفيش فراشه غاليه كده زيك ♥ ",
    22: """احم احم هااااااااابي بيرز دااااي علي احلي 22 سنه في الدنيا ♥ 
علي اساس حساباتي و تقديراتي فا الرساله دي هتظهرلك سنه 2026 يوم عيد ميلادك 🥹 
اتمني تكوني بخير ساعتها يارب و هنكون اتخرجنااااا يا نورهانتي 💃🏻 الله اعلم هكون فين ساعتها
افضلي فرحانه علطول يا فراشتي و اضحكي دايما ♥♥""",
    23: """طيب علي حسب تقديراتي برضو 😂 فا احنا دلوقتي في 2027 صح 🥹
كل سنه و انتي قمر دايما يا فراشتي يارب و احلي 23 سنه في الدنيا كلها ياااااه رقم كبير اوي 😂♥♥
انا متأكده انك دلوقتي حققتي و لو جزء صغير من احلامك خلاص بقالنا سنه متخرجين اهو 🥹 
و كل واحده شافت طريقها و حياتها و الله اعلم يمكن تكون واحده فينا متجوزه دلوقتي 😂""",
    24: """سلاااااااامو عليكم 😂 
عايزه اقولك انك كل الكلام دا بكتبه في نفس الدقيقه و انتي بتشوفيه علي سنين 🥹♥
احلي 24 سنه يا ام منة 🥰
بهزر بهزر 😂😂 هااااابي بيرز داي يا قلبي
مش عارفه هي الدنيا دي هتفضل موجوده لسنه 2028 ولا لا""",
    25: """هاااااااي فراشتي 🥹 عامله اي وحشتيييييييني اوي اوي
مش عارفه ليه حسيت ان عايزه اقولك كده 😂 بس سنه 2029 معرفش هنكون سوا دلوقتي ولا لا يمكن هيكون بينا بلاااااد 🥹
كل سنه و انتي طيبه يا نورهانتي يارب ♥ احلي 15 سنه مش 25 لا 😂""",
    26: """يااااااااااه وصلنا ل 2030 السنين عدت هوا 😂😂 
هي عدت في دقايق فعلا
بكلمك من 2025 و انتي عندك 21 سنه و دلوقتي بعد خمس سنين و انتي عندك 26 سنه ♥ 
عايزه اقولك و انا متأكده ان دا اللي حصل انك دلوقتي شغاله في اكتر مكان كنتي بتحلمي بيه 
و اكتر كمان و بقيتي اشطر فراشه في الدنيا 🥹 و بقيتي مااااااااامي ان شاء الله يارب ♥ 
سلميلي علي مسك بقا بالمره تقريبا لسه بتصيح من الكليه بس و هي دكتوره بقا""",
    27: """يانهااااااااار 2031 رقم كبير اوي عليا 🙂 و انا لسه في 2025 الله اعلم هيكون حصل فينا اي 
بس انا متأكده اننا لسه اخواااااات و مع بعض دايما 🥹 
عايزه اقولك خبر وحش 😔 مفيش السنه الجايه رساله خلاص كان نفسي افضل اكتبلك طول عمري 
بس خلاص بقا هبقي ادخل اكتبلك انا بنفسي 😂♥  

عايزه في اخر رساله ليا هنا افكرك بحاجه 🥹 
سنه 2025 اللي انا فيها دي دلوقتي اللي هي من 6 سنين و انا بكتب الكلام دا مكنتش طايقاكي 🙄 
بس كنت بكتبلك كل كلمه من قلبي بجد و نفسي يكون الابليكشن دا اشتغل عدل و بيظهر الرسايل فعلا 
لان لو لا هيحصلي حاجه

و اخيرا يا نورهانتي كل سنه و انتي طيبه يا روحي 
و خليكي عارفه ان حتي لو مفيش رسايل تانيه او مبقتش موجوده هفضل علطول بحبك ♥"""
  };

  @override
  void initState() {
    super.initState();
    _controller = ConfettiController(duration: const Duration(seconds: 5));
    _controller.play();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  // 🔹 الأمنيات الحالية
  List<String> generateWishes() {
    final now = DateTime.now();
    int years = now.year - birthDate.year;
    if (now.month < birthDate.month ||
        (now.month == birthDate.month && now.day < birthDate.day)) {
      years--;
    }

    List<String> wishes = [
      "🎂 كل سنة وانتي طيبة يا نورهانتي!",
      "💖 أتمنى لكِ سنة مليانة حب وسعادة",
      "🦋 فراشتي الجميلة، ربنا يحققلك كل أحلامك",
      """نورهانتي و فراشتي اغلي فراشه في الدنيا 😂♥ 
كل سنين العمر و انتي بخير يا قلبي و انتي منوره حياتنا كده يارب
عايزه اقولك انك بجد مهما لفيت و روحت و جيت انتي مااااي بست فريند فور ايفر 🥹 
عارفه اللي هو العيل اللي مهما لف بيرجع لحضن امه 😂😂
بجد مهما حصل ما بينا و مهما هيحصل هتفضلي فراشتي و خالة عيالي ♥""",
      """خليكي فاكره انك اشطر واحده عرفتها بجد و اكتر واحده شوفتها بتحاول و بتسعي 
ساعات اه بتفقدي الشغف فجأه عادي زينا كلنا 
بس المهم انك بتحاولي و تكملي 
ربنا يسعدك يا نورهاااااانتي يارب و يخليكي ليا افضل اصيحلك علطول""",
    ];

    if (now.month == 9 && now.day == 9) {
      wishes.insert(0, "🎉 عيد ميلاد سعيد ${years} يا نورهانتي 🦋💜");
      if (ageMessages.containsKey(years)) {
        wishes.insert(1, ageMessages[years]!);
      }
    }

    return wishes;
  }

  // 🔹 الذكريات القديمة
  List<String> generateMemories() {
    final now = DateTime.now();
    int years = now.year - birthDate.year;
    if (now.month < birthDate.month ||
        (now.month == birthDate.month && now.day < birthDate.day)) {
      years--;
    }

    List<String> memories = [];
    ageMessages.forEach((age, msg) {
      if (age < years) memories.add("📌 [عُمر $age] $msg");
    });
    return memories;
  }

  @override
  Widget build(BuildContext context) {
    final wishes = generateWishes();
    final memories = generateMemories();

    return Scaffold(
      appBar: AppBar(
        title: const Text("💌 من قلبي"),
        backgroundColor: Colors.pinkAccent,
      ),
      body: Stack(
        children: [
          // 🌈 الخلفية
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Colors.pinkAccent,
                  Colors.purpleAccent,
                  Colors.cyanAccent,
                  Colors.white
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),
          // 🎊 Confetti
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
          // 📜 الأمنيات + الذكريات
          ListView(
            padding: const EdgeInsets.all(10),
            children: [
              // 🔹 الأمنيات الحالية
              ...wishes.map((wish) => Card(
                color: Colors.purple.shade100.withOpacity(0.7),
                margin:
                const EdgeInsets.symmetric(vertical: 8, horizontal: 10),
                child: ListTile(
                  title: Text(
                    wish,
                    style: const TextStyle(fontSize: 18, color: Colors.black),
                  ),
                ),
              )),
              // 🔹 عنوان الذكريات
              if (memories.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  child: Text(
                    "📖 ذكريات السنين اللي فاتت",
                    style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.deepPurple),
                  ),
                ),
              // 🔹 قائمة الذكريات
              ...memories.map((memory) => Card(
                color: Colors.white.withOpacity(0.8),
                margin:
                const EdgeInsets.symmetric(vertical: 6, horizontal: 10),
                child: ListTile(
                  title: Text(
                    memory,
                    style: const TextStyle(
                        fontSize: 16, fontStyle: FontStyle.italic),
                  ),
                ),
              )),
            ],
          ),
        ],
      ),
    );
  }
}
