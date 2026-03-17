import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:watchie_app/network/network_helper.dart';

final showFavoritesProvider =
    FutureProvider.family<List<Map<String, dynamic>>, List<int>>((
      ref,
      movieId,
    ) async {
      return NetworkHelper.getFavoriteMovies(movieId);
    });
