import 'package:app_cinema/config/domain/entities/movie.dart';

abstract class LocalStorageRepository {
  Future<void> toogleFavoriteMovie(Movie movie);
  Future<bool> isFavoriteMovie(int movie);
  Future<List<Movie>> loadFavoriteMovie({int limit = 10, int offset = 0});
}
