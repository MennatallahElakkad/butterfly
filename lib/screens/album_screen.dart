import 'dart:math';
import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
import 'package:confetti/confetti.dart';

class AlbumScreen extends StatefulWidget {
  const AlbumScreen({Key? key}) : super(key: key);

  @override
  _AlbumScreenState createState() => _AlbumScreenState();
}

class _AlbumScreenState extends State<AlbumScreen> {
  final PageController _pageController = PageController(viewportFraction: 0.85);
  int _currentPage = 0;

  final List<String> videos = [
    'assets/nora4.mp4',
    'assets/nora3.mp4',
    'assets/nora2.mp4',
    'assets/nora5.mp4'
  ];

  late List<VideoPlayerController> _videoControllers;
  late ConfettiController _confettiController;

  @override
  void initState() {
    super.initState();

    _confettiController = ConfettiController(duration: const Duration(seconds: 5));
    _confettiController.play();

    _videoControllers = [];

    for (var video in videos) {
      late VideoPlayerController controller;
      controller = VideoPlayerController.asset(video)
        ..initialize().then((_) {
          setState(() {});
          if (videos.indexOf(video) == _currentPage) {
            controller.play();
          }
        })
        ..setLooping(true);
      _videoControllers.add(controller);
    }
  }

  void _playCurrentVideo(int index) {
    for (int i = 0; i < _videoControllers.length; i++) {
      if (i == index) {
        _videoControllers[i].play();
      } else {
        _videoControllers[i].pause();
      }
    }
  }

  @override
  void dispose() {
    _pageController.dispose();
    _confettiController.dispose();
    for (var controller in _videoControllers) {
      controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("ذكرياتنا")),
      body: Stack(
        children: [
          // 🌈 الخلفية المتدرجة
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.pinkAccent, Colors.purpleAccent, Colors.cyanAccent, Colors.white],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),
          // 🎊 Confetti
          Align(
            alignment: Alignment.topCenter,
            child: ConfettiWidget(
              confettiController: _confettiController,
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
          // محتوى الفيديوهات
          Column(
            children: [
              Expanded(
                child: PageView.builder(
                  controller: _pageController,
                  itemCount: videos.length,
                  onPageChanged: (index) {
                    setState(() {
                      _currentPage = index;
                      _playCurrentVideo(index);
                    });
                  },
                  itemBuilder: (context, index) {
                    final controller = _videoControllers[index];
                    return AnimatedBuilder(
                      animation: _pageController,
                      builder: (context, child) {
                        return Container(
                          margin: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(16),
                            boxShadow: [
                              BoxShadow(
                                  color: Colors.black26,
                                  blurRadius: 8,
                                  offset: Offset(0, 4))
                            ],
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(16),
                            child: controller.value.isInitialized
                                ? GestureDetector(
                              onTap: () {
                                setState(() {
                                  if (controller.value.isPlaying) {
                                    controller.pause();
                                  } else {
                                    controller.play();
                                  }
                                });
                              },
                              child: AspectRatio(
                                aspectRatio: controller.value.aspectRatio,
                                child: VideoPlayer(controller),
                              ),
                            )
                                : const Center(
                              child: CircularProgressIndicator(),
                            ),
                          ),
                        );
                      },
                    );
                  },
                ),
              ),
              const SizedBox(height: 12),
              // مؤشرات الـ PageView
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(videos.length, (index) {
                  return AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    margin: const EdgeInsets.symmetric(horizontal: 5),
                    width: _currentPage == index ? 16 : 10,
                    height: _currentPage == index ? 16 : 10,
                    decoration: BoxDecoration(
                      color: _currentPage == index ? Colors.blueAccent : Colors.grey,
                      shape: BoxShape.circle,
                    ),
                  );
                }),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ],
      ),
    );
  }
}
