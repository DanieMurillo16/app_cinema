import 'package:go_router/go_router.dart';
import 'package:app_cinema/presentation/screens/exports_screen.dart';

final appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      name: HomeMovieScreen.name,
      builder: (context, state) => HomeMovieScreen(),
    ),
    GoRoute(
      path: '/movie/:id',
      name: MovieScreen.name,
      builder: (context, state) {
        final movieId= state.pathParameters['id']??'no-id';
        return MovieScreen(movieID: movieId);
      },
    ),
  ],
);
