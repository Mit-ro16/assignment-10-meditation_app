import '../entities/audio_entity.dart';
import '../repositories/music_repository.dart';

class GetMusicListUseCase {
  final MusicRepository repository;

  GetMusicListUseCase(this.repository);

  Future<List<AudioEntity>> call() {
    return repository.fetchMusicList();
  }
}
