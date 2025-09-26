import 'package:dio/dio.dart';
import 'package:app_cinema/config/const/environment.dart';
import 'package:app_cinema/config/domain/datasource/movies_datasource.dart';
import 'package:app_cinema/config/domain/entities/movie.dart';
import 'package:app_cinema/infrastructure/mappers/movie_mapper.dart';
import 'package:app_cinema/infrastructure/models/moviedb/movie_details.dart';
import 'package:app_cinema/infrastructure/models/moviedb/moviedb_response.dart';

class MovidedbDatasource extends MoviesDatasource {
  final dio = Dio(
    BaseOptions(
      baseUrl: 'https://api.themoviedb.org/3/',
      queryParameters: {'api_key': Environment.llave, 'language': 'es-ES'},
    ),
  );

  List<Movie> jsonResponse(Map<String, dynamic> response) {
    final movideDbResponse = MovideDbResponse.fromJson(response);
    final List<Movie> movies = movideDbResponse.results
        .where((moviedb) => moviedb.posterPath != 'si')
        .map((moviedb) => MovieMapper.movieDBToEntity(moviedb))
        .toList();
    return movies;
  }

  @override
  Future<List<Movie>> getNowPlaygin({int page = 1}) async {
    final response = await dio.get(
      'movie/now_playing',
      queryParameters: {'page': page},
    );
    return jsonResponse(response.data);
  }

  @override
  Future<List<Movie>> getPopular({int page = 1}) async {
    final response = await dio.get(
      'movie/popular',
      queryParameters: {'page': page},
    );
    return jsonResponse(response.data);
  }

  @override
  Future<List<Movie>> getTopRated({int page = 1}) async {
    final response = await dio.get(
      'movie/top_rated',
      queryParameters: {'page': page},
    );
    return jsonResponse(response.data);
  }

  @override
  Future<List<Movie>> getUpComing({int page = 1}) async {
    final response = await dio.get(
      'movie/upcoming',
      queryParameters: {'page': page},
    );
    return jsonResponse(response.data);
  }

  @override
  Future<Movie> getMovieById(String idMovie) async {
    final response = await dio.get('movie/$idMovie');
    if (response.statusCode != 200) throw Exception('Movie id no fount');
    final moviedetail = MovieDetails.fromJson(response.data);
    final Movie movie = MovieMapper.movieDetailsToEntities(moviedetail);
    return movie;
  }

  @override
  Future<List<Movie>> searchMovies(String query) async {
    if (query.isEmpty) return [];
    final response = await dio.get(
      'search/movie',
      queryParameters: {'query': query},
    );
    return jsonResponse(response.data);
  }
}
