
import 'package:app_cinema/config/domain/datasource/movies_datasource.dart';
import 'package:app_cinema/config/domain/entities/movie.dart';
import 'package:app_cinema/config/domain/repositories/movies_repository.dart';

class MovieRepositoryImpl extends MoviesRepository{

  final MoviesDatasource datasource;
  MovieRepositoryImpl(this.datasource);

  @override
  Future<List<Movie>> getNowPlaygin({int page = 1}) {
    return datasource.getNowPlaygin(page: page);
  }
}