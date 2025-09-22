import '../entities/audio_entity.dart';

abstract class AudioRepository {
  Future<void> play(AudioEntity audio);
  Future<void> pause();
  Future<void> seek(Duration position);
  Stream<Duration> get positionStream;
  Stream<Duration?> get durationStream;
  Stream<bool> get playingStream;
}
