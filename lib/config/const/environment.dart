import 'package:flutter_dotenv/flutter_dotenv.dart';

class Environment {
  static String lleva = dotenv.env['the_movie_key'] ?? 'no hay apikey';
}
