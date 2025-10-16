import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shoppy_app/core/error/failures.dart';
import 'package:shoppy_app/src/features/main/domain/usecases/fetch_products.dart';
import 'package:shoppy_app/src/features/main/presentation/provider/state/product_state.dart';

class ProductNotifier extends StateNotifier<ProductState> {
  final FetchProducts fetchProducts;

  ProductNotifier({required this.fetchProducts})
      : super(const ProductState.initial());

  Future<void> getProducts() async {
    state = const ProductState.loading();
    final result = await fetchProducts.call();
    if (result.isRight) {
      state = ProductState.success(result.right);
    } else {
      state = ProductState.failure(Failures(message: result.left.message));
    }
  }
}
