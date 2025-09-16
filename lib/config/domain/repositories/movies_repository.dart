
import 'package:app_cinema/config/domain/entities/movie.dart';

abstract class MoviesRepository {

  Future<List<Movie>> getNowPlaygin({int page=1});

}