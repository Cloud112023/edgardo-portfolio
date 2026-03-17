import 'package:flutter/material.dart';
import 'package:watchie_app/core/widgets/home_screen/movie_poster_item.dart';
import 'package:watchie_app/data/models/movie.dart';
import 'package:watchie_app/core/constant/constant.dart';

class MoviePoster extends StatelessWidget {
  const MoviePoster({super.key, required this.movies, required this.title});

  final List<Movie> movies;
  final String title;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 20),
          child: Text(
            title,
            style: kH2Text,
          ),
        ),
        SizedBox(
          height: 150,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: movies.length,
            itemBuilder: (context, index) =>
                // MoviePoster(movie: dummyData[index]
                MoviePosterItem(movie: movies[index]),
          ),
        ),
      ],
    );
  }
}
