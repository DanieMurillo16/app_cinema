import 'package:app_cinema/config/domain/entities/movie.dart';
import 'package:app_cinema/config/domain/repositories/local_storage_repository.dart';
import 'package:app_cinema/presentation/providers/storage/local_storage_providers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/legacy.dart';

final favoriteMoviesProvider = StateNotifierProvider((ref) {
  final localStorageRepository = ref.watch(localStorageRepositoryProvider);
  return StorageMoviesNotifier(localStorageRepository: localStorageRepository);
});

class StorageMoviesNotifier extends StateNotifier<Map<int, Movie>> {
  int page = 0;
  final LocalStorageRepository localStorageRepository;
  StorageMoviesNotifier({required this.localStorageRepository}) : super({});

  Future<List<Movie>> loadNextPage() async {
    final movies = await localStorageRepository.loadFavoriteMovie(
      limit: 10,
      offset: page * 10,
    );
    page++;
    final temMovies = <int, Movie>{};
    for (var movie in movies) {
      temMovies[movie.id] = movie;
    }
    state = {...state, ...temMovies};

    debugPrint(
      '📥 Cargadas desde storage: ${movies.map((m) => m.title).toList()}',
    );

    return movies;
  }

  Future<void> toggleFavoriteMovie(Movie movie) async {
    final isFavorite = await localStorageRepository.isFavoriteMovie(movie.id);
    await localStorageRepository.toogleFavoriteMovie(movie);
    if (isFavorite) {
      state.remove(movie.id);
      state = {...state};
      return;
    }
    state = {...state, movie.id: movie};

    debugPrint('✅ Agregada a favoritos: ${movie.title} (${movie.id})');
  }
}
