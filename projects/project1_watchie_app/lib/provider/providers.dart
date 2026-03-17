import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:watchie_app/data/models/movie_similar.dart';
import 'package:watchie_app/network/network_helper.dart';

final movieDetailsProvider = FutureProvider.family<MovieSimilar, String>((
  ref,
  movieId,
) async {
  final movieDetails = await NetworkHelper.getMovieDetails(movieId);
  final movieSimilar = await NetworkHelper.getSimilarMovie(movieId);

  return MovieSimilar(
    movieDetials: movieDetails,
    movieSimilar: movieSimilar,
  );
});
