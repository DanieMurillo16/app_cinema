import 'package:app_cinema/presentation/providers/storage/favorite_movies_providers.dart';
import 'package:app_cinema/presentation/widgets/movies/movie_masonry.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class FavoritesView extends ConsumerStatefulWidget {
  const FavoritesView({super.key});

  @override
  ConsumerState<FavoritesView> createState() => _FavoritesViewState();
}

class _FavoritesViewState extends ConsumerState<FavoritesView> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      ref.read(favoriteMoviesProvider.notifier).loadNextPage();
    });
  }

  @override
  Widget build(BuildContext context) {
    final moviesFavorites = ref.watch(favoriteMoviesProvider);
    final lisMoviesFavorites = moviesFavorites.values.toList();

    if (lisMoviesFavorites.isEmpty) {
      return const Center(child: Text("No tienes películas favoritas"));
    }

    return Scaffold(
      body: MovieMasonry(
        movies: lisMoviesFavorites,
        loandNextPage: () =>
            ref.read(favoriteMoviesProvider.notifier).loadNextPage(),
      ),
    );
  }
}
