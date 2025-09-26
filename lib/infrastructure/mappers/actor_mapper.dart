import 'package:app_cinema/config/domain/entities/actor.dart';
import 'package:app_cinema/infrastructure/models/moviedb/credits_response.dart';

class ActorMapper {
  static Actor actorMovieMapper(Cast actorResponse) => Actor(
    id: actorResponse.id,
    name: actorResponse.name,
    profilePath: (actorResponse.profilePath != '')
        ? 'https://image.tmdb.org/t/p/w500/${actorResponse.profilePath}'
        : 'si',
    character: actorResponse.character!.replaceAll('voice', 'Voz'),
  );
}
