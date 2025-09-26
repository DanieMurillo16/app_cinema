import 'package:app_cinema/config/domain/entities/actor.dart';
import 'package:app_cinema/presentation/providers/actors/actors_repository_providers.dart';
import 'package:flutter_riverpod/legacy.dart';

final actorMovieProvider =
    StateNotifierProvider<ActorMapNotifier, Map<String, List<Actor>>>((ref) {
      final fechActorMovieId = ref
          .watch(actorRespositoryProvider)
          .getActorByMovie;
      return ActorMapNotifier(getActors: fechActorMovieId);
    });

typedef GetMovieCallback = Future<List<Actor>> Function(String movieid);

class ActorMapNotifier extends StateNotifier<Map<String, List<Actor>>> {
  final GetMovieCallback getActors;
  ActorMapNotifier({required this.getActors}) : super({});

  Future<void> loandActors(String actorMovieId) async {
    if (state[actorMovieId] != null) return;
    final actores = await getActors(actorMovieId);
    state = {...state, actorMovieId: actores};
  }
}
