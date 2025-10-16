import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shoppy_app/src/features/main/data/models/product_data_model.dart';

class ProductDetailNotifier extends StateNotifier<List<ProductDataModel>> {
  ProductDetailNotifier() : super([]);

  void addToFavourites(ProductDataModel product) {
    state = [...state, product];
  }

  void removeFromFavourites(ProductDataModel product) {
    state = state.where((p) => p != product).toList();
  }

  void clearFavourites() {
    state = [];
  }
}
