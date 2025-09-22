import '../../domain/entities/audio_entity.dart';
import '../../domain/repositories/music_repository.dart';
import '../datasource/music_data.dart';

class MusicRepositoryImpl implements MusicRepository {
  @override
  Future<List<AudioEntity>> fetchMusicList() async {
    return Future.value(musicList);
  }
}
