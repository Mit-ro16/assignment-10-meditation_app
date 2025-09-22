import 'package:just_audio/just_audio.dart';
import '../../domain/entities/audio_entity.dart';
import '../../domain/repositories/audio_repository.dart';

class AudioRepositoryImpl implements AudioRepository {
  final AudioPlayer player = AudioPlayer();

  @override
  Future<void> play(AudioEntity audio) async {
    await player.setUrl(audio.url);
    await player.play();
  }

  @override
  Future<void> pause() async {
    await player.pause();
  }

  @override
  Future<void> seek(Duration position) async {
    await player.seek(position);
  }

  @override
  Stream<Duration> get positionStream => player.positionStream;

  @override
  Stream<Duration?> get durationStream => player.durationStream;

  @override
  Stream<bool> get playingStream => player.playingStream;
}
