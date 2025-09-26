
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
  
  @override
  Future<List<Movie>> getPopular({int page = 1}) {
    return datasource.getPopular(page: page);

  }
  
  @override
  Future<List<Movie>> getTopRated({int page = 1}) {
    return datasource.getTopRated(page: page);

  }
  
  @override
  Future<List<Movie>> getUpComing({int page = 1}) {
    return datasource.getUpComing(page: page);

  }
  
  @override
  Future<Movie> getMovieById(String idMovie) {
    return datasource.getMovieById(idMovie);
  }
  
  @override
  Future<List<Movie>> searchMovies(String query) {
    return datasource.searchMovies(query);
  }
  
  
}