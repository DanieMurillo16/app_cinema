import 'package:app_cinema/infrastructure/datasources/drisf_datasource.dart';
import 'package:app_cinema/infrastructure/repositories/local_store_reposiroy.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final localStorageRepositoryProvider = Provider((ref) {
  return LocalStoreReposiroyimpl(DrisfDatasource());
});
