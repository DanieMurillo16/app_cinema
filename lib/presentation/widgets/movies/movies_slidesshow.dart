import 'package:animate_do/animate_do.dart';
import 'package:card_swiper/card_swiper.dart';
import 'package:flutter/material.dart';
import 'package:app_cinema/config/domain/entities/movie.dart';

class MoviesSlidesshow extends StatelessWidget {
  final List<Movie> movies;
  const MoviesSlidesshow({super.key, required this.movies});

  @override
  Widget build(BuildContext context) {
    final color= Theme.of(context).colorScheme;
    return SizedBox(
      width: double.infinity,
      height: 220,
      child: Swiper(
        itemCount: movies.length,
        viewportFraction: 0.8,
        scale: 0.9,
        autoplay: true,
        pagination: SwiperPagination(
          margin: EdgeInsets.only(top: 0),
          builder: DotSwiperPaginationBuilder(
            activeColor: color.primary,
            color: color.secondary
          )
        ),
        itemBuilder: (context, index) {
          final movie = movies[index];
          return _Slide(movie);
        },
      ),
    );
  }
}

class _Slide extends StatelessWidget {
  final Movie movie;
  const _Slide(this.movie);

  @override
  Widget build(BuildContext context) {
    var boxDecoration = BoxDecoration(
      borderRadius: BorderRadius.circular(20),
      boxShadow: [
        BoxShadow(color: Colors.black45, blurRadius: 10, offset: Offset(0, 10)),
      ],
    );
    return Padding(
      padding: EdgeInsets.only(bottom: 30),
      child: DecoratedBox(
        decoration: boxDecoration,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: movie.backdropPath == 'si'
              ? Image.asset('assets/images/nofound.jpg')
              : ImagenCardSlide(movie: movie),
        ),
      ),
    );
  }
}

class ImagenCardSlide extends StatelessWidget {
  const ImagenCardSlide({super.key, required this.movie});

  final Movie movie;

  @override
  Widget build(BuildContext context) {
    return Image.network(
      movie.backdropPath,
      fit: BoxFit.cover,
      loadingBuilder: (context, child, loadingProgress) {
        if (loadingProgress == null) {
          return FadeIn(child: child);
        }
        return CircularProgressIndicator();
      },
    );
  }
}
