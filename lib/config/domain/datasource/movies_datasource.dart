
import 'package:app_cinema/config/domain/entities/movie.dart';

abstract class MoviesDatasource {

  Future<List<Movie>> getNowPlaygin({int page=1});



}