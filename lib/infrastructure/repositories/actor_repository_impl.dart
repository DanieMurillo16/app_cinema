import 'package:app_cinema/config/domain/datasource/actors_datasource.dart';
import 'package:app_cinema/config/domain/entities/actor.dart';
import 'package:app_cinema/config/domain/repositories/actors_repository.dart';

class ActorRepositoryImpl extends ActorsRepository {
  final ActorsDatasource datasource;

  ActorRepositoryImpl(this.datasource);

  @override
  Future<List<Actor>> getActorByMovie(String movieId) {
    return datasource.getActorByMovie(movieId);
  }
}
