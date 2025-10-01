import 'package:app_cinema/config/database/database.dart';
import 'package:app_cinema/config/domain/datasource/local_store_datasource.dart';
import 'package:app_cinema/config/domain/entities/movie.dart';

class DrisfDatasource extends LocalStoreDatasource {
  final AppDatabase database;

  DrisfDatasource([AppDatabase? databaseTouse])
    : database = databaseTouse ?? db;

  @override
  Future<bool> isFavoriteMovie(int movie) async {
    //contruir la consulta
    final query = database.select(database.favoritesMovies)
      ..where((tbl) => tbl.movieId.equals(movie));
    //ejecutar el query
    final favoriteMovie = await query.getSingleOrNull();

    return favoriteMovie != null;
  }

  @override
  Future<List<Movie>> loadFavoriteMovie({
    int limit = 10,
    int offset = 0,
  }) async {
    final query = database.select(database.favoritesMovies)
      ..limit(limit, offset: offset);
    //ejecutar query
    final favoriteMovieRows = await query.get();
    //mapear respuesta a una lista de movies, ya que favoriteMoviesRows es una list de favorites no de movies
    final movies = favoriteMovieRows
        .map(
          (movie) => Movie(
            adult: false,
            backdropPath: movie.backdropPath,
            id: movie.id,
            originalLanguage: '',
            originalTitle: '',
            overview: '',
            popularity: 0.0,
            posterPath: movie.posterPath,
            releaseDate: DateTime.now(),
            title: movie.title,
            video: false,
            voteAverage: movie.voteAverage,
            voteCount: 0,
          ),
        )
        .toList();

    return movies;
  }

  @override
  Future<void> toogleFavoriteMovie(Movie movie) async {
    final isFavorite = await isFavoriteMovie(movie.id);
    if (isFavorite) {
      final deletQuery = database.delete(database.favoritesMovies)
        ..where((tbl) => tbl.movieId.equals(movie.id));
      await deletQuery.go();
      return;
    }
    await database
        .into(database.favoritesMovies)
        .insert(
          FavoritesMoviesCompanion.insert(
            movieId: movie.id,
            backdropPath: movie.backdropPath,
            originalTitle: movie.originalTitle,
            posterPath: movie.posterPath,
            title: movie.title,
          ),
        );
  }
}
