import 'package:edgardo_store_app/models/favorite_models.dart';
import 'package:flutter_riverpod/legacy.dart';

class FavoriteNotifier extends StateNotifier<Map<String, FavoriteModels>> {
  FavoriteNotifier() : super({});

  void addProductToFavorite({
    required String productName,
    required String productID,
    required List<dynamic> imageurls,
    required int productPrice,
  }) {
    state[productID] = FavoriteModels(
      productName: productName,
      productID: productID,
      imageurls: imageurls,
      productPrice: productPrice,
    );

    state = {...state};
  }

  void removeAllItem() {
    state.clear();

    state = {...state};
  }

  void removeItem(String productID) {
    state.remove(productID);

    state = {...state};
  }
}

final favoriteProvider =
    StateNotifierProvider<FavoriteNotifier, Map<String, FavoriteModels>>((ref) {
      return FavoriteNotifier();
    });
