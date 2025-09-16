import 'package:flutter_dotenv/flutter_dotenv.dart';

class Environment {
  static String llave = dotenv.env['the_movie_key'] ?? 'no hay apikey';
}
