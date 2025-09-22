import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:meditation_app/data/repository/audio_repository_impl.dart';
import 'package:meditation_app/domain/usecases/seek_audio_usecase.dart';

import '../../../domain/usecases/play_audio_usecase.dart';
import '../../../domain/usecases/pause_audio_usecase.dart';

final audioRepositoryProvider = Provider((ref) => AudioRepositoryImpl());

final playAudioUseCaseProvider = Provider(
  (ref) => PlayAudioUseCase(ref.read(audioRepositoryProvider)),
);
final pauseAudioUseCaseProvider = Provider(
  (ref) => PauseAudioUseCase(ref.read(audioRepositoryProvider)),
);
final seekAudioUseCaseProvider = Provider(
  (ref) => SeekAudioUseCase(ref.read(audioRepositoryProvider)),
);


final audioPositionProvider = StreamProvider(
  (ref) => ref.read(audioRepositoryProvider).positionStream,
);

final audioDurationProvider = StreamProvider(
  (ref) => ref.read(audioRepositoryProvider).durationStream,
);

final audioPlayingProvider = StreamProvider(
  (ref) => ref.read(audioRepositoryProvider).playingStream,
);
