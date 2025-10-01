import 'package:app_cinema/config/domain/entities/actor.dart';
import 'package:app_cinema/config/domain/entities/movie.dart';
import 'package:app_cinema/presentation/providers/actors/actor_by_movie_provider.dart';
import 'package:app_cinema/presentation/providers/movies/movie_info_provider.dart';
import 'package:app_cinema/presentation/providers/storage/favorite_movies_providers.dart';
import 'package:app_cinema/presentation/providers/storage/is_favorite_movie_provider.dart';
import 'package:app_cinema/presentation/widgets/shared/full_screen_loader.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class MovieScreen extends ConsumerStatefulWidget {
  static const name = 'moviescreen_name';
  final String movieID;
  const MovieScreen({super.key, required this.movieID});

  @override
  MovieScreenState createState() => MovieScreenState();
}

class MovieScreenState extends ConsumerState<MovieScreen> {
  @override
  void initState() {
    super.initState();
    ref.read(movieInfoProvider.notifier).loandMovie(widget.movieID);
    ref.read(actorMovieProvider.notifier).loandActors(widget.movieID);
  }

  @override
  Widget build(BuildContext context) {
    final movie = ref.watch(movieInfoProvider)[widget.movieID];
    final actor = ref.watch(actorMovieProvider)[widget.movieID];
    if (movie == null || actor == null) {
      return Scaffold(body: FullScreenLoader());
    }
    return Scaffold(
      body: CustomScrollView(
        physics: ClampingScrollPhysics(),
        slivers: [
          _CustomSliverAppBar(movie),
          SliverList(
            delegate: SliverChildBuilderDelegate(
              (context, index) => _MovideDetails(movie: movie, actors: actor),
              childCount: 1,
            ),
          ),
        ],
      ),
    );
  }
}

class _MovideDetails extends StatelessWidget {
  final Movie movie;
  final List<Actor> actors;
  const _MovideDetails({required this.movie, required this.actors});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final textstyle = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        spacing: 5,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            spacing: 5,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Image.network(
                  movie.posterPath,
                  width: size.width * 0.3,
                  fit: BoxFit.cover,
                ),
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 5,
                  children: [
                    Text(movie.title, style: textstyle.titleLarge),
                    Text(
                      movie.overview,
                      maxLines: 4,
                      style: TextStyle(overflow: TextOverflow.ellipsis),
                    ),
                  ],
                ),
              ),
            ],
          ),
          Padding(
            padding: EdgeInsets.all(8),
            child: Wrap(
              children: [
                ...movie.genreIds!.map(
                  (gender) => Container(
                    margin: EdgeInsets.only(right: 10),
                    child: Chip(
                      label: Text(gender),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 300, child: CustomActorList(actor: actors)),
          SizedBox(height: 60),
        ],
      ),
    );
  }
}

class CustomActorList extends StatelessWidget {
  final List<Actor> actor;
  const CustomActorList({super.key, required this.actor});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: actor.length,
      scrollDirection: Axis.horizontal,
      itemBuilder: (context, index) {
        final actors = actor[index];
        return Container(
          padding: EdgeInsets.all(9),
          width: 130,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 5,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: actors.profilePath == 'si'
                    ? Image.asset(
                        'assets/images/nofound.jpg',
                        fit: BoxFit.cover,
                      )
                    : Image.network(actors.profilePath!, fit: BoxFit.cover),
              ),
              Text(actors.name, maxLines: 2),
              Text(
                actors.character ?? '',
                maxLines: 2,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _CustomSliverAppBar extends ConsumerWidget {
  final Movie movie;
  const _CustomSliverAppBar(this.movie);

  @override
  Widget build(BuildContext context, ref) {
    final size = MediaQuery.of(context).size;
    final isFavorite = ref.watch(favoriteMoviesProvider).containsKey(movie.id);

    return SliverAppBar(
      backgroundColor: Colors.black,
      floating: true,
      actions: [
        IconButton(
          onPressed: () {
            ref
                .read(favoriteMoviesProvider.notifier)
                .toggleFavoriteMovie(movie);
          },
          icon: isFavorite
              ? Icon(Icons.favorite, color: Colors.red)
              : Icon(Icons.favorite_border),
        ),
      ],
      foregroundColor: Colors.white,
      expandedHeight: size.height * 0.6,
      flexibleSpace: FlexibleSpaceBar(
        background: Stack(
          children: [
            SizedBox.expand(
              child: Image.network(movie.posterPath, fit: BoxFit.cover),
            ),
            CustomGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              stops: [0.7, 1.0],
              colors: [Colors.transparent, Colors.black87],
            ),
            CustomGradient(
              begin: Alignment.topLeft,
              stops: [0.0, 0.3],
              colors: [Colors.black87, Colors.transparent],
            ),
            //Sombras del icono favorito
            CustomGradient(
              begin: Alignment.topRight,
              end: Alignment.bottomLeft,
              stops: [0.0, 0.4],
              colors: [Colors.black87, Colors.transparent],
            ),
          ],
        ),
        title: Text(
          movie.title,
          textAlign: TextAlign.start,
          style: TextStyle(color: Colors.white),
        ),
      ),
    );
  }
}

class CustomGradient extends StatelessWidget {
  final AlignmentGeometry begin, end;
  final List<double> stops;
  final List<Color> colors;
  const CustomGradient({
    super.key,
    this.begin = Alignment.centerLeft,
    this.end = Alignment.centerRight,
    required this.stops,
    required this.colors,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox.expand(
      child: DecoratedBox(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: begin,
            end: end,
            stops: stops,
            colors: colors,
          ),
        ),
      ),
    );
  }
}
