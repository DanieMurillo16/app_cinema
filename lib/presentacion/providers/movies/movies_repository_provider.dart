
import 'package:app_cinema/infrastructure/datasources/movidedb_datasource.dart';
import 'package:app_cinema/infrastructure/repositories/movie_repository_impl.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final movieRespositoryProvider = Provider((ref) {
  return MovieRepositoryImpl(MovidedbDatasource());
},);