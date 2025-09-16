import 'package:app_cinema/config/const/environment.dart';
import 'package:flutter/material.dart';


class HomeMovieScreen extends StatelessWidget {
  static const name='home_name';
  const HomeMovieScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Home'),),
      body: Center(child: Text(Environment.lleva),),
    );
  }
}