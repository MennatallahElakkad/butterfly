import 'package:audioplayers/audioplayers.dart';

class AudioService {
  final AudioPlayer _player = AudioPlayer();

  Future<void> play(String asset) async {
    await _player.play(AssetSource(asset));
  }

  Future<void> stop() async {
    await _player.stop();
  }
}
