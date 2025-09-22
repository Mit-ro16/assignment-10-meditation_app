import '../repositories/audio_repository.dart';

class SeekAudioUseCase {
  final AudioRepository repository;
  SeekAudioUseCase(this.repository);

  Future<void> call(Duration position) {
    return repository.seek(position);
  }
}
