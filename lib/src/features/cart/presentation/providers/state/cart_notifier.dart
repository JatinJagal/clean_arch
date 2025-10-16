import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shoppy_app/src/features/main/data/models/product_data_model.dart';

class CartNotifier extends StateNotifier<List<ProductDataModel>> {
  CartNotifier() : super([]);

  void addToCart(ProductDataModel product) {
    state = [...state, product];
  }

  void removeFromCart(ProductDataModel product) {
    state = state.where((p) => p != product).toList();
  }

  void clearCart() {
    state = [];
  }
}
