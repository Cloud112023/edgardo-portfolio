import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:watchie_app/core/widgets/details_screen/movie_details.dart';
import 'package:watchie_app/data/models/movie.dart';
import 'package:watchie_app/provider/providers.dart';

class MoviePosterItem extends ConsumerWidget {
  const MoviePosterItem({
    super.key,
    required this.movie,
  });

  final Movie movie;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final movieDetails = ref.watch(movieDetailsProvider(movie.id.toString()));

    return movieDetails.when(
      loading: () {
        return Center(
          child: CircularProgressIndicator(),
        );
      },

      error: (error, stackTrace) => Text('Error $error'),
      data: (data) {
        final posterPath = data.movieDetials['poster_path'];
        return Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 10,
            vertical: 10,
          ),
          child: GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (ctx) => MovieDetails(
                    movie: movie,
                  ),
                ),
              );
            },
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
              ),
              clipBehavior: Clip.hardEdge,
              child: posterPath == null
                  ? Container(
                      height: 150,
                      color: Colors.grey.shade800,
                      child: const Icon(Icons.movie, size: 40),
                    )
                  : Image.network(
                      movie.getImage(data.movieDetials['poster_path']),
                      height: 150,
                      fit: BoxFit.cover,
                    ),
            ),
          ),
        );
      },
    );
  }
}
