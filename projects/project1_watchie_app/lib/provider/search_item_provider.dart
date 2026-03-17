import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:watchie_app/network/network_helper.dart';

final searchMoviesDetailsProvider =
    FutureProvider.family<List<Map<String, dynamic>>, String>((
      ref,
      movieName,
    ) async {
      if (movieName.trim().isEmpty) return [];
      final searchResult = await NetworkHelper.getSearchMovie(movieName);

      List<int> newListID = searchResult.map(((e) => e['id'] as int)).toList();

      return NetworkHelper.getFavoriteMovies(newListID);
    });
