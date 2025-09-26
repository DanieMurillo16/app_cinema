
import 'package:app_cinema/config/domain/entities/movie.dart';

abstract class MoviesRepository {

  Future<List<Movie>> getNowPlaygin({int page=1});
  Future<List<Movie>> getPopular({int page=1});
  Future<List<Movie>> getTopRated({int page=1});
  Future<List<Movie>> getUpComing({int page=1});
  Future<Movie> getMovieById(String idMovie);
  Future<List<Movie>> searchMovies(String query);


}