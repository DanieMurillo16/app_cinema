import 'package:app_cinema/config/domain/entities/movie.dart';
import 'package:app_cinema/presentacion/providers/movies/movies_repository_provider.dart';
import 'package:flutter_riverpod/legacy.dart';

final nomwPlayingMoviesProvider = StateNotifierProvider((ref) {
  final fetchMoreMovies = ref.watch(movieRespositoryProvider).getNowPlaygin;
  return MoviesNotifier(fectMoreMovies: fetchMoreMovies);
});

typedef MovieCallback = Future<List<Movie>> Function({int page});

class MoviesNotifier extends StateNotifier<List<Movie>> {
  int curretPage = 0;
  MovieCallback fectMoreMovies;
  MoviesNotifier({required this.fectMoreMovies}) : super([]);

  Future<void> loandNextPage() async {
    curretPage++;
    final movies = await fectMoreMovies(page: curretPage);
    state = [...state, ...movies];
  }
}
