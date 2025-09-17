import 'package:app_cinema/config/const/environment.dart';
import 'package:app_cinema/config/domain/datasource/movies_datasource.dart';
import 'package:app_cinema/config/domain/entities/movie.dart';
import 'package:app_cinema/infrastructure/mappers/movie_mapper.dart';
import 'package:app_cinema/infrastructure/models/moviedb.dart';
import 'package:dio/dio.dart';

class MovidedbDatasource extends MoviesDatasource {
  final dio = Dio(
    BaseOptions(
      baseUrl: 'https://api.themoviedb.org/3/',
      queryParameters: {'api_key': Environment.llave, 'language': 'es-ES'},
    ),
  );

  @override
  Future<List<Movie>> getNowPlaygin({int page = 1}) async {
    final response = await dio.get('movie/now_playing');
    final movideDbResponse = MovideDbResponse.fromJson(response.data);
    final List<Movie> movies = movideDbResponse.results
        .where((moviedb) => moviedb.posterPath != 'si')
        .map((moviedb) => MovieMapper.movieDBToEntity(moviedb))
        .toList();
    return movies;
  }
}
