import 'package:app_cinema/presentation/providers/movies/movies_repository_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:app_cinema/config/domain/entities/movie.dart';

final searchQueryProvider = StateProvider((ref) => '');

final searchMovieProvider =
    StateNotifierProvider<SearchMoviesNotifier, List<Movie>>((ref) {
      final movieRepository = ref.read(movieRespositoryProvider);

      return SearchMoviesNotifier(
        searchMovie: movieRepository.searchMovies,
        ref: ref,
      );
    });

typedef SearchMovieCallbarck = Future<List<Movie>> Function(String quer);

class SearchMoviesNotifier extends StateNotifier<List<Movie>> {
  SearchMovieCallbarck searchMovie;
  final Ref ref;
  SearchMoviesNotifier({required this.searchMovie, required this.ref})
    : super([]);

  Future<List<Movie>> searchMovieByQuery(String query) async {
    final movies = await searchMovie(query);
    ref.read(searchQueryProvider.notifier).update((state) => query,);
    state = movies;
    return movies;
  }
}
