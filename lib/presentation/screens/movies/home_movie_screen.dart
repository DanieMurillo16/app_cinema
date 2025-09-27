import 'package:app_cinema/presentation/views/movies/categoris_view.dart';
import 'package:app_cinema/presentation/views/movies/favorites_view.dart';
import 'package:flutter/material.dart';
import 'package:app_cinema/presentation/views/movies/home_view.dart';
import 'package:app_cinema/presentation/widgets/exports_widgets.dart';

class HomeScreen extends StatelessWidget {
  static const name = 'home_name';
  final int pageIndex;
  HomeScreen({super.key, required this.pageIndex});

  final viewRoutes = <Widget>[HomeView(), CategorisView(), FavoritesView()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: pageIndex, children: viewRoutes),
      bottomNavigationBar: CustomBottonNavigation(cuttenIndexPage: pageIndex),
    );
  }
}
