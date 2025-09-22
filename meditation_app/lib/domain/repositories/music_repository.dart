import '../entities/audio_entity.dart';

abstract class MusicRepository {
  Future<List<AudioEntity>> fetchMusicList();
}
