import '../repositories/audio_repository.dart';

class PauseAudioUseCase {
  final AudioRepository repository;
  PauseAudioUseCase(this.repository);

  Future<void> call() {
    return repository.pause();
  }
}
