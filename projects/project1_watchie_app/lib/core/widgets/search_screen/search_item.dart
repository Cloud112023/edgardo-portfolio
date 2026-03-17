import 'package:flutter/material.dart';
import 'package:watchie_app/core/constant/constant.dart';
import 'package:watchie_app/core/widgets/details_screen/movie_details.dart';
import 'package:watchie_app/data/models/movie.dart';

class SearchItem extends StatelessWidget {
  const SearchItem({
    super.key,
    required this.movieID,
    required this.movieTitle,
    this.posterPath = '',
    required this.overview,
  });

  final int movieID;
  final String movieTitle;
  final String? posterPath;
  final String overview;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 5),
      child: GestureDetector(
        onTap: () {
          final newMovie = Movie(id: movieID);
          Navigator.push(
            context,
            MaterialPageRoute(builder: (ctx) => MovieDetails(movie: newMovie)),
          );
        },
        child: Card(
          color: const Color.fromARGB(145, 121, 87, 54),
          child: Row(
            children: [
              posterPath == null
                  ? Padding(
                      padding: const EdgeInsets.only(left: 10),
                      child: Icon(
                        Icons.movie,
                        size: 100,
                        color: Colors.white,
                      ),
                    )
                  : Padding(
                      padding: const EdgeInsets.symmetric(
                        vertical: 3,
                        horizontal: 5,
                      ),
                      child: Image.network(
                        'https://image.tmdb.org/t/p/w500$posterPath',
                        fit: BoxFit.cover,
                        height: 100,
                        width: 100,
                      ),
                    ),
              SizedBox(width: 10),
              Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    width: 200,
                    child: Text(
                      overflow: TextOverflow.ellipsis,
                      maxLines: 1,
                      movieTitle,
                      style: kH3Text,
                    ),
                  ),

                  SizedBox(
                    width: 270,
                    child: Text(
                      overflow: TextOverflow.ellipsis,
                      maxLines: 4,
                      overview,
                      style: kMovieDescriptionText,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
