import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:meditation_app/domain/entities/audio_entity.dart';
import 'package:meditation_app/presentation/features/audio/audio_controller.dart';
import 'package:auto_route/auto_route.dart';

@RoutePage()
class AudioPlayerScreen extends ConsumerWidget {
  final AudioEntity audio;

  const AudioPlayerScreen({super.key, required this.audio});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final position = ref.watch(audioPositionProvider).value ?? Duration.zero;
    final duration = ref.watch(audioDurationProvider).value ?? Duration.zero;
    final isPlaying = ref.watch(audioPlayingProvider).value ?? false;

    String formatTime(Duration d) =>
        "${d.inMinutes.toString().padLeft(2, '0')}:${(d.inSeconds % 60).toString().padLeft(2, '0')}";

    return Scaffold(
      backgroundColor: Color.fromRGBO(242, 237, 228, 1),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const SizedBox(height: 40),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.close),
                  ),
                  const Icon(Icons.favorite_border),
                  const Icon(Icons.download),
                ],
              ),
              const SizedBox(height: 80),
              Text(
                audio.title,
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Text(audio.subtitle, style: const TextStyle(color: Colors.grey)),
              const Spacer(),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  IconButton(
                    icon: const Icon(Icons.replay_10),
                    onPressed: () {
                      ref.read(seekAudioUseCaseProvider)(
                        position - const Duration(seconds: 15),
                      );
                    },
                  ),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      shape: const CircleBorder(),
                      padding: const EdgeInsets.all(20),
                    ),
                    onPressed: () {
                      if (isPlaying) {
                        ref.read(pauseAudioUseCaseProvider)();
                      } else {
                        ref.read(playAudioUseCaseProvider)(audio);
                      }
                    },
                    child: Icon(
                      isPlaying ? Icons.pause : Icons.play_arrow,
                      size: 40,
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.forward_10),
                    onPressed: () {
                      ref.read(seekAudioUseCaseProvider)(
                        position + const Duration(seconds: 15),
                      );
                    },
                  ),
                ],
              ),
              Slider(
                value: position.inSeconds.toDouble(),
                min: 0,
                max: duration.inSeconds.toDouble(),
                onChanged: (value) {
                  ref.read(seekAudioUseCaseProvider)(
                    Duration(seconds: value.toInt()),
                  );
                },
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(formatTime(position)),
                    Text(formatTime(duration)),
                  ],
                ),
              ),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }
}
