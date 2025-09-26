import 'package:app_cinema/config/domain/entities/movie.dart';
import 'package:app_cinema/presentation/providers/movies/movies_repository_provider.dart';
import 'package:flutter_riverpod/legacy.dart';

final nowPlayingMoviesProvider = StateNotifierProvider((ref) {
  final fetchMoreMovies = ref.watch(movieRespositoryProvider).getNowPlaygin;
  return MoviesNotifier(fectMoreMovies: fetchMoreMovies);
});

final nowPopularMoviesProvider = StateNotifierProvider((ref) {
  final fetchMoreMovies = ref.watch(movieRespositoryProvider).getPopular;
  return MoviesNotifier(fectMoreMovies: fetchMoreMovies);
});
final nowTopratedMoviesProvider = StateNotifierProvider((ref) {
  final fetchMoreMovies = ref.watch(movieRespositoryProvider).getTopRated;
  return MoviesNotifier(fectMoreMovies: fetchMoreMovies);
});
final nowUpComingMoviesProvider = StateNotifierProvider((ref) {
  final fetchMoreMovies = ref.watch(movieRespositoryProvider).getUpComing;
  return MoviesNotifier(fectMoreMovies: fetchMoreMovies);
});

typedef MovieCallback = Future<List<Movie>> Function({int page});

class MoviesNotifier extends StateNotifier<List<Movie>> {
  int curretPage = 0;
  MovieCallback fectMoreMovies;
  bool isLoagind = false;
  MoviesNotifier({required this.fectMoreMovies}) : super([]);

  Future<void> loandNextPage() async {
    if (isLoagind) return;
    isLoagind = true;
    curretPage++;
    final movies = await fectMoreMovies(page: curretPage);
    state = [...state, ...movies];
    await Future.delayed(
      Duration(milliseconds: 300),
    ); //se le da una pequena espera extra
    isLoagind = false;
  }
}
