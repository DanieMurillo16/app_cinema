import 'package:flutter/material.dart';
import 'package:app_cinema/presentation/providers/movies/initial_loading_provider.dart';
import 'package:app_cinema/presentation/providers/movies/movies_providers.dart';
import 'package:app_cinema/presentation/providers/movies/movies_slideshow_provider.dart';
import 'package:app_cinema/presentation/widgets/exports_widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class HomeMovieScreen extends StatelessWidget {
  static const name = 'home_name';
  const HomeMovieScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _HomeView(),
      bottomNavigationBar: CustomBottonNavigation(),
    );
  }
}

class _HomeView extends ConsumerStatefulWidget {
  const _HomeView();

  @override
  _HomeViewState createState() => _HomeViewState();
}

class _HomeViewState extends ConsumerState<_HomeView> {
  @override
  void initState() {
    super.initState();
    ref.read(nowPlayingMoviesProvider.notifier).loandNextPage();
    ref.read(nowPopularMoviesProvider.notifier).loandNextPage();
    ref.read(nowTopratedMoviesProvider.notifier).loandNextPage();
    ref.read(nowUpComingMoviesProvider.notifier).loandNextPage();
  }

  @override
  Widget build(BuildContext context) {
    final isLoading = ref.watch(isloadingMoviesProvider);
    if (isLoading) return FullScreenLoader();

    final nowPlayingMovies = ref.watch(nowPlayingMoviesProvider);
    final nowPopularMovies = ref.watch(nowPopularMoviesProvider);
    final nowTopRadeMovies = ref.watch(nowTopratedMoviesProvider);
    final nowUpComingMovies = ref.watch(nowUpComingMoviesProvider);
    final slideShowMovies = ref.watch(moviesSlideshowProvider);
    return CustomScrollView(
      slivers: [
        SliverAppBar(
          floating: true,
          flexibleSpace: FlexibleSpaceBar(title: CustomAppBar()),
        ),
        SliverList(
          delegate: SliverChildBuilderDelegate((context, index) {
            return Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                MoviesSlidesshow(movies: slideShowMovies),
                MoviesHorizontalListview(
                  title: 'En cine',
                  subTitle: 'Lunes 20',
                  movies: nowPlayingMovies,
                  loandNextPage: () {},
                ),
                MoviesHorizontalListview(
                  title: 'Popular',
                  subTitle: 'Este mes',
                  movies: nowPopularMovies,
                  loandNextPage: () {},
                ),
                MoviesHorizontalListview(
                  title: 'Mejor valodara',
                  movies: nowTopRadeMovies,
                  loandNextPage: () {},
                ),
                MoviesHorizontalListview(
                  title: 'Proximamente',
                  subTitle: 'Este mes',
                  movies: nowUpComingMovies,
                  loandNextPage: () {},
                ),
                SizedBox(height: 10),
              ],
            );
          }, childCount: 1),
        ),
      ],
    );
  }
}
