import 'package:app_cinema/presentation/providers/movies/movies_providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final isloadingMoviesProvider = Provider<bool>((ref) {
  final setp1 = ref.watch(nowPlayingMoviesProvider).isEmpty;
  final setp2 = ref.watch(nowPopularMoviesProvider).isEmpty;
  final setp3 = ref.watch(nowTopratedMoviesProvider).isEmpty;
  final setp4 = ref.watch(nowUpComingMoviesProvider).isEmpty;

  if (setp1 || setp2 || setp3 || setp4) return true;

  return false;
});
