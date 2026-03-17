import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:watchie_app/core/constant/constant.dart';

const movieURL = 'https://api.themoviedb.org/3/movie/';

class NetworkHelper {
  static Future<Map<String, dynamic>> getMovieByCategory(
    String movieCategory,
  ) async {
    final String key = await ApiKey.getApiKey();
    final url = Uri.parse(
      '$movieURL$movieCategory?api_key=$key',
    );

    final response = await http.get(url);
    if (response.statusCode >= 400) {
      throw Exception('Failed to load movies: ${response.statusCode}');
    }
    final data = jsonDecode(response.body);

    return data;
  }

  //Get movie Detials
  static Future<Map<String, dynamic>> getMovieDetails(
    String movieId,
  ) async {
    final String key = await ApiKey.getApiKey();
    final url = Uri.parse(
      'https://api.themoviedb.org/3/movie/$movieId?api_key=$key',
    );

    final response = await http.get(url);
    if (response.statusCode >= 400) {
      throw Exception('Failed to load Movie Details: ${response.statusCode}');
    }
    final data = jsonDecode(response.body);

    return data;
  }

  static Future<Map<String, dynamic>> getSimilarMovie(
    String movieId,
  ) async {
    final String key = await ApiKey.getApiKey();
    final url = Uri.parse(
      'https://api.themoviedb.org/3/movie/$movieId/similar?api_key=$key',
    );

    final response = await http.get(url);
    if (response.statusCode >= 400) {
      throw Exception('Failed to load Movie Details: ${response.statusCode}');
    }
    final data = jsonDecode(response.body);

    return data;
  }

  //This needs a optimization. Use FUTURE.WAIT
  static Future<List<Map<String, dynamic>>> getFavoriteMovies(
    List<int> movieIds,
  ) async {
    final String key = await ApiKey.getApiKey();

    final futures = movieIds.map((id) async {
      final url = Uri.parse(
        'https://api.themoviedb.org/3/movie/$id?api_key=$key',
      );
      final response = await http.get(url);

      if (response.statusCode >= 400) {
        throw Exception('Failed to load Movie Details: ${response.statusCode}');
      }

      return jsonDecode(response.body) as Map<String, dynamic>;
    }).toList();

    return Future.wait(futures);
  }

  static Future<List<Map<String, dynamic>>> getSearchMovie(
    String movieName,
  ) async {
    final String key = await ApiKey.getApiKey();
    final url = Uri.https(
      'api.themoviedb.org',
      '/3/search/movie',
      {
        'api_key': key,
        'query': movieName,
      },
    );

    final response = await http.get(url);
    if (response.statusCode >= 400) {
      throw Exception('No item search ${response.statusCode}');
    }

    final data = jsonDecode(response.body);
    if (data == null) {
      return [];
    }
    final result = data['results'] as List<dynamic>;

    return result.map((e) => e as Map<String, dynamic>).toList();
  }
}
