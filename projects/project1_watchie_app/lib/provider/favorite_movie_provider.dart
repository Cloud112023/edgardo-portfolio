import 'package:flutter_riverpod/legacy.dart';
import 'package:watchie_app/network/firebase.dart';

class FavoriteMovieNotifier extends StateNotifier<List<int>> {
  FavoriteMovieNotifier() : super([]) {
    //load when this clas is created
    _loadFavorites();
  }

  void _loadFavorites() async {
    final data = await FirebaseNetWork.getData();

    state = data;
  }

  bool checkFavoriteMovie(int id) {
    final containMovie = state.any((movieId) => movieId == id);

    if (containMovie) {
      state = state.where((movieId) => movieId != id).toList();

      //Remove data in firebase
      FirebaseNetWork.removeItem(id);
      return false;
    } else {
      state = [...state, id];
      //add data in firebase
      FirebaseNetWork.passData(id);
      return true;
    }
  }

  void insertIndexAt(int id, int index) {
    final newState = [...state];
    if (index == -1) {
      throw Exception('Invalid Index');
    }
    newState.insert(index, id);

    state = newState;
  }
}

final favoriteMovieProvider =
    StateNotifierProvider<FavoriteMovieNotifier, List<int>>((ref) {
      return FavoriteMovieNotifier();
    });
