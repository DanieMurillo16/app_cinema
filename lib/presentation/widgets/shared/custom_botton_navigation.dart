import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class CustomBottonNavigation extends StatelessWidget {
  final int cuttenIndexPage;
  const CustomBottonNavigation({super.key, required this.cuttenIndexPage});

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: cuttenIndexPage,
      onTap: (value) {
        context.go('/home/$value');
      },
      elevation: 0,
      items: [
        BottomNavigationBarItem(label: 'Inicio', icon: Icon(Icons.home_max)),
        BottomNavigationBarItem(label: 'Categorias', icon: Icon(Icons.label_outline)),
        BottomNavigationBarItem(
          label: 'Favoritos',
          icon: Icon(Icons.favorite_outline),
        ),
      ],
    );
  }
}
