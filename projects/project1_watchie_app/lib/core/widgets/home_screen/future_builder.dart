import 'package:flutter/material.dart';
import 'package:watchie_app/core/widgets/home_screen/movie_poster.dart';
import 'package:watchie_app/data/models/movie.dart';

class FutureBuilderWidget extends StatelessWidget {
  const FutureBuilderWidget({
    super.key,
    required this.popularMovies,
    required this.title,
  });

  final Future<Map<String, dynamic>> popularMovies;
  final String title;

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: popularMovies,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Center(
            child: CircularProgressIndicator(),
          );
        } else if (snapshot.hasError) {
          return Center(
            child: Text(
              snapshot.error.toString(),
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.red,
              ),
            ),
          );
        } else if (snapshot.data!.isEmpty ||
            snapshot.data == null ||
            snapshot.data!['results'] == null) {
          return Center(
            child: Text(
              'No data has been found',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.red,
              ),
            ),
          );
        }

        //Convert the Data to Map
        final List<Map<String, dynamic>> popularMoviesMap =
            List<Map<String, dynamic>>.from(snapshot.data!['results']);

        List<Movie> movies = [];

        popularMoviesMap
            .map(
              (movie) => movies.add(
                Movie(
                  id: movie['id'],
                  // title: movie['title'],
                  // image: movie['poster_path'],
                  // backdrop: movie['backdrop_path'],
                ),
              ),
            )
            .toList();

        //return Movie Poster here
        return Column(
          children: [
            MoviePoster(
              movies: movies,
              title: title,
            ),
          ],
        );
      },
    );
  }
}
