import 'package:app_cinema/presentacion/screens/movies/home_movie_screen.dart';
import 'package:go_router/go_router.dart';

final appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      name: HomeMovieScreen.name,
      builder: (context, state) => HomeMovieScreen(),
    ),
  ],
);
