import 'package:app_cinema/config/domain/datasource/local_store_datasource.dart';
import 'package:app_cinema/config/domain/entities/movie.dart';
import 'package:app_cinema/config/domain/repositories/local_storage_repository.dart';

class LocalStoreReposiroyimpl extends LocalStorageRepository {
  final LocalStoreDatasource datasource;

  LocalStoreReposiroyimpl(this.datasource);

  @override
  Future<bool> isFavoriteMovie(int movie) {
    return datasource.isFavoriteMovie(movie);
  }

  @override
  Future<List<Movie>> loadFavoriteMovie({int limit = 10, int offset = 0}) {
    return datasource.loadFavoriteMovie(limit: limit, offset: offset);
  }

  @override
  Future<void> toogleFavoriteMovie(Movie movie) {
    return datasource.toogleFavoriteMovie(movie);
  }
}
