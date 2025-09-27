import 'package:animate_do/animate_do.dart';
import 'package:app_cinema/config/domain/entities/movie.dart';
import 'package:app_cinema/config/helpers/human_formast.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class MoviesHorizontalListview extends StatefulWidget {
  final List<Movie> movies;
  final String? title, subTitle;
  final VoidCallback? loandNextPage;
  final Color? color;

  const MoviesHorizontalListview({
    super.key,
    required this.movies,
    this.title,
    this.subTitle,
    this.loandNextPage,
    this.color,
  });

  @override
  State<MoviesHorizontalListview> createState() =>
      _MoviesHorizontalListviewState();
}

class _MoviesHorizontalListviewState extends State<MoviesHorizontalListview> {
  final scrollControlle = ScrollController();

  @override
  void initState() {
    super.initState();
    scrollControlle.addListener(() {
      debugPrint('${scrollControlle.position.pixels}');
      if (widget.loandNextPage == null) return;
      if ((scrollControlle.position.pixels + 200) >=
          scrollControlle.position.maxScrollExtent) {
        widget.loandNextPage!();
      }
    });
  }

  @override
  void dispose() {
    scrollControlle.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 350,
      child: Column(
        children: [
          _Title(title: widget.title, subTitle: widget.subTitle),
          Expanded(
            child: ListView.builder(
              controller: scrollControlle,
              itemCount: widget.movies.length,
              scrollDirection: Axis.horizontal,
              itemBuilder: (context, index) {
                return FadeInRight(
                  child: GestureDetector(
                    onTap: () =>
                        context.push('/home/0/movie/${widget.movies[index].id}'),
                    child: _Slide(movie: widget.movies[index]),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _Slide extends StatelessWidget {
  final Movie movie;
  const _Slide({required this.movie});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          //Imagen
          SizedBox(
            width: 150,
            height: 200,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: Image.network(
                width: 150,
                fit: BoxFit.cover,
                movie.backdropPath,
              ),
            ),
          ),
          //Titulo
          SizedBox(height: 5),
          SizedBox(width: 150, child: Text(movie.title, maxLines: 2)),
          //Rating
          Row(
            children: [
              Icon(Icons.star_half_rounded, color: Colors.amber),
              Text('${movie.voteAverage}'),
              SizedBox(width: 10),
              Text(HumanFormast.number(movie.popularity)),
            ],
          ),
        ],
      ),
    );
  }
}

class _Title extends StatelessWidget {
  final String? title, subTitle;
  const _Title({this.title, this.subTitle});

  @override
  Widget build(BuildContext context) {
    final textStyle = Theme.of(context).textTheme.titleLarge;
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      child: Row(
        children: [
          if (title != null) Text(title!, style: textStyle),
          Spacer(),
          if (subTitle != null)
            FilledButton(onPressed: () {}, child: Text(subTitle!)),
        ],
      ),
    );
  }
}
