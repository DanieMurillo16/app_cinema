import 'package:app_cinema/config/const/environment.dart';
import 'package:app_cinema/config/domain/datasource/actors_datasource.dart';
import 'package:app_cinema/config/domain/entities/actor.dart';
import 'package:app_cinema/infrastructure/mappers/actor_mapper.dart';
import 'package:app_cinema/infrastructure/models/moviedb/credits_response.dart';
import 'package:dio/dio.dart';

class ActorMoviedbsource extends ActorsDatasource {
  final dio = Dio(
    BaseOptions(
      baseUrl: 'https://api.themoviedb.org/3/',
      queryParameters: {'api_key': Environment.llave, 'language': 'es-ES'},
    ),
  );

  @override
  Future<List<Actor>> getActorByMovie(String movieId) async {
    final response = await dio.get('movie/$movieId/credits');
    final actorResponse = CreditsResponse.fromJson(response.data);
    final List<Actor> actors = actorResponse.cast
        .map((infor) => ActorMapper.actorMovieMapper(infor))
        .toList();
    return actors;
  }
}
