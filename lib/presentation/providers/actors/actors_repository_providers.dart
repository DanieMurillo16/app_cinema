
import 'package:app_cinema/infrastructure/datasources/actor_moviedbsource.dart';
import 'package:app_cinema/infrastructure/repositories/actor_repository_impl.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final actorRespositoryProvider = Provider((ref) {
  return ActorRepositoryImpl(ActorMoviedbsource());
},);