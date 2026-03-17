import 'package:flutter_riverpod/legacy.dart';
import '../models/cart_model.dart';

class CartNotifier extends StateNotifier<Map<String, CartModel>> {
  CartNotifier() : super({});

  void addProductsToCart({
    required String productName,
    required int productPrice,
    required String categoryName,
    required List imageUrl,
    required int quantity,
    required int instock,
    required String productID,
    required String productSize,
    required int discount,
    required String description,
    required String vendorID,
  }) {
    if (state.containsKey(productID)) {
      state = {
        ...state,
        productID: CartModel(
          productName: state[productID]!.productName,
          productPrice: state[productID]!.productPrice,
          categoryName: state[productID]!.categoryName,
          imageUrl: state[productID]!.imageUrl,
          quantity: state[productID]!.quantity + 1,
          instock: state[productID]!.instock,
          productID: state[productID]!.productID,
          productSize: state[productID]!.productSize,
          discount: state[productID]!.discount,
          description: state[productID]!.description,
          vendorID: state[productID]!.vendorID,
        ),
      };
    } else {
      state = {
        ...state,
        productID: CartModel(
          productName: productName,
          productPrice: productPrice,
          categoryName: categoryName,
          imageUrl: imageUrl,
          quantity: quantity,
          instock: instock,
          productID: productID,
          productSize: productSize,
          discount: discount,
          description: description,
          vendorID: vendorID,
        ),
      };
    }
  }

  void removeItem(String productID) {
    state.remove(productID);
    state = {...state};
  }

  void incrementItem(String productID) {
    if (state.containsKey(productID)) {
      state[productID]!.quantity++;
    }

    state = {...state};
  }

  void decrementItem(String productID) {
    if (state.containsKey(productID)) {
      state[productID]!.quantity--;
    }

    state = {...state};
  }

  double calculateTotalAmount() {
    double totalAmount = 0.0;
    state.forEach((productID, cartItem) {
      totalAmount += cartItem.quantity * cartItem.discount;
    });
    return totalAmount;
  }

  void clearCartData() {
    state.clear();

    state = {...state};
  }
}

final cartProvider =
    StateNotifierProvider<CartNotifier, Map<String, CartModel>>((ref) {
      return CartNotifier();
    });
