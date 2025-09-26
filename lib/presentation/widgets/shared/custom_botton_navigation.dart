import 'package:flutter/material.dart';

class CustomBottonNavigation extends StatelessWidget {
  const CustomBottonNavigation({super.key});

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      elevation: 0,
      items: [
        BottomNavigationBarItem(
          label: 'Inicio',
          icon: Icon(Icons.home_max),
        ),
        BottomNavigationBarItem(label: 'Categorias', icon: Icon(Icons.search)),
        BottomNavigationBarItem(
          label: 'Favoritos',
          icon: Icon(Icons.library_add_check_sharp),
        ),
      ],
    );
  }
}
