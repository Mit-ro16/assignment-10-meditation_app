import '../entities/audio_entity.dart';
import '../repositories/audio_repository.dart';

class PlayAudioUseCase {
  final AudioRepository repository;
  PlayAudioUseCase(this.repository);

  Future<void> call(AudioEntity audio) {
    return repository.play(audio);
  }
}
