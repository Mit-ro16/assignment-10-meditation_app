import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:meditation_app/core/navigation/router/app_router.gr.dart';
import 'package:meditation_app/data/repository/music_repository.impl.dart';
import 'package:meditation_app/domain/usecases/get_music_list.dart';

import '../../../domain/entities/audio_entity.dart';

import 'package:auto_route/auto_route.dart';

final musicRepositoryProvider = Provider((ref) => MusicRepositoryImpl());
final getMusicListProvider =
    Provider((ref) => GetMusicListUseCase(ref.read(musicRepositoryProvider)));

final musicListFutureProvider =
    FutureProvider<List<AudioEntity>>((ref) async {
  return ref.read(getMusicListProvider)();
});

class MusicListScreen extends ConsumerWidget {
  const MusicListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final musicList = ref.watch(musicListFutureProvider);

    return Scaffold(
      appBar: AppBar(title: const Text("Daily Thoughts")),
      body: musicList.when(
        data: (list) => ListView.builder(
          itemCount: list.length,
          itemBuilder: (context, index) {
            final audio = list[index];
            return ListTile(
              title: Text(audio.title),
              subtitle: Text(audio.subtitle),
              trailing: const Icon(Icons.play_arrow),
              onTap: () {
                
                context.router.push(AudioPlayerRoute(audio: audio));
              },
            );
          },
        ),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text("Error: $e")),
      ),
    );
  }
}
