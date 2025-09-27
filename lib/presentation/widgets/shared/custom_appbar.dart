import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:app_cinema/presentation/delegates/search_movie_delegate.dart';
import 'package:app_cinema/presentation/providers/search/search_movies_providers.dart';
import 'package:app_cinema/config/domain/entities/movie.dart';

class CustomAppBar extends ConsumerWidget {
  const CustomAppBar({super.key});

  @override
  Widget build(BuildContext context, ref) {
    final colort = Theme.of(context).colorScheme.primary;
    final test = Theme.of(context).textTheme.titleMedium;
    return SafeArea(
      bottom: false,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 10),
        child: SizedBox(
          width: double.infinity,
          child: Row(
            children: [
              Icon(Icons.movie_creation_outlined, color: colort),
              SizedBox(width: 10),
              Text('Cinemapedia', style: test),
              Spacer(),
              IconButton(
                onPressed: () {
                  final searchMovies = ref.read(searchMovieProvider);
                  final searchMovie = ref.read(searchQueryProvider);
                  showSearch<Movie?>(
                    query: searchMovie,
                    context: context,
                    delegate: SearchMovieDelegate(
                      initalMovies: searchMovies,
                      searcMovie: ref.read(searchMovieProvider.notifier).searchMovieByQuery,
                    ),
                  ).then((movie) {
                    if (movie == null) return;
                    if (!context.mounted) return;
                    context.push('/home/0/movie/${movie.id}');
                  });
                },
                icon: Icon(Icons.search),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
