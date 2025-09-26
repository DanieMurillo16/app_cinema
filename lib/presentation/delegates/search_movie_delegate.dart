import 'dart:async';

import 'package:flutter/material.dart';
import 'package:animate_do/animate_do.dart';
import 'package:app_cinema/config/domain/entities/movie.dart';

typedef SearchMovieCallbarck = Future<List<Movie>> Function(String query);

class SearchMovieDelegate extends SearchDelegate<Movie?> {
  final SearchMovieCallbarck searcMovie;
  StreamController<List<Movie>> debounceMovies = StreamController.broadcast();
  StreamController<bool> loadingstream = StreamController.broadcast();
  Timer? debounceTimer;
  List<Movie> initalMovies;

  void clearStreams() {
    debounceTimer?.cancel();
    debounceMovies.close();
  }

  void onQeryChange(String query) {
    loadingstream.add(true);
    if (debounceTimer?.isActive ?? false) {
      debounceTimer!.cancel();
    }
    debounceTimer = Timer(Durations.long4, () async {
      final movies = await searcMovie(query);
      if (!debounceMovies.isClosed) {
        initalMovies = movies;
        debounceMovies.add(movies);
        loadingstream.add(false);
      }
    });
  }

  SearchMovieDelegate({required this.searcMovie, required this.initalMovies});

  @override
  String get searchFieldLabel => 'Buscar Pelicula';

  @override
  List<Widget>? buildActions(BuildContext context) {
    return [
      if (query.isEmpty)
        FadeIn(
          child: IconButton(onPressed: () {}, icon: Icon(Icons.search)),
        ),
      if (query.isNotEmpty)
        StreamBuilder(
          initialData: false,
          stream: loadingstream.stream,
          builder: (context, snapshot) {
            if (snapshot.data ?? false) {
              return SpinPerfect(
                duration: Duration(seconds: 5),
                spins: 10,
                infinite: true,
                child: IconButton(
                  onPressed: () => query = '',
                  icon: Icon(Icons.refresh_outlined),
                ),
              );
            }
            return FadeIn(
              child: IconButton(
                onPressed: () => query = '',
                icon: Icon(Icons.clear),
              ),
            );
          },
        ),
    ];
  }

  @override
  Widget? buildLeading(BuildContext context) {
    return IconButton(
      onPressed: () {
        clearStreams();
        close(context, null);
      },
      icon: Icon(Icons.arrow_back_ios),
    );
  }

  StreamBuilder<List<Movie>> buildResultAndSuggestion() {
    return StreamBuilder(
      initialData: initalMovies,
      stream: debounceMovies.stream,
      builder: (context, snapshot) {
        final movies = snapshot.data ?? [];
        return ListView.builder(
          itemCount: movies.length,
          itemBuilder: (context, index) {
            final movie = movies[index];
            return MovieItem(
              movie: movie,
              onMovieSelec: (context, movie) {
                clearStreams();
                close(context, movie);
              },
            );
          },
        );
      },
    );
  }

  @override
  Widget buildResults(BuildContext context) {
    //la informacion que se muestra aca es cuando se presiona la tecla enter
    return buildResultAndSuggestion();
  }

  @override
  Widget buildSuggestions(BuildContext context) {
    //La informacion que se muestra aca es cuando presiona tecla por tecla
    onQeryChange(query);
    if (query.isEmpty) {
      return Center(child: Text('Escriba el nombre de la pelicula a buscar'));
    }
    return buildResultAndSuggestion();
  }
}

class MovieItem extends StatelessWidget {
  const MovieItem({super.key, required this.movie, required this.onMovieSelec});

  final Movie movie;
  final Function onMovieSelec;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final text = Theme.of(context).textTheme;
    return GestureDetector(
      onTap: () {
        onMovieSelec(context, movie);
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
        child: Row(
          spacing: 10,
          children: [
            //Imagen
            SizedBox(
              width: size.width * 0.2,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: (movie.posterPath == 'si')
                    ? Image.asset('assets/images/nofound.jpg')
                    : Image.network(movie.posterPath),
              ),
            ),
            //Descripcion
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(movie.title, style: text.titleMedium),
                  Text(
                    movie.overview,
                    maxLines: 3,
                    style: TextStyle(overflow: TextOverflow.ellipsis),
                  ),
                  Row(
                    spacing: 5,
                    children: [
                      Icon(Icons.star_half_rounded, color: Colors.amber),
                      Text(
                        movie.voteAverage.toString(),
                        style: text.bodyMedium,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
