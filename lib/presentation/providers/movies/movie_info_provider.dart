import 'package:app_cinema/config/domain/entities/movie.dart';
import 'package:app_cinema/presentation/providers/movies/movies_repository_provider.dart';
import 'package:flutter_riverpod/legacy.dart';

final movieInfoProvider= StateNotifierProvider<MovieMapNotifier,Map<String,dynamic>>((ref) {
  final fechMovieDetailt= ref.watch(movieRespositoryProvider).getMovieById;
  return MovieMapNotifier(getMovie: fechMovieDetailt);
  
},);


typedef GetMovieCallback = Future<Movie> Function(String movieid);

class MovieMapNotifier extends StateNotifier<Map<String, Movie>> {
  final GetMovieCallback getMovie;
  MovieMapNotifier({required this.getMovie}) : super({});

  Future<void> loandMovie(String movieid) async {
    if (state[movieid] != null) return;
    final movie = await getMovie(movieid);
    state = {...state, movieid: movie};
  }
}
