import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shoppy_app/core/common/provider/common_provider.dart';
import 'package:shoppy_app/src/features/main/data/data_source/product_remote_data_source.dart';
import 'package:shoppy_app/src/features/main/data/data_source/product_remote_data_source_impl.dart';
import 'package:shoppy_app/src/features/main/data/repositories/product_repository_impl.dart';
import 'package:shoppy_app/src/features/main/domain/repository/product_repository.dart';
import 'package:shoppy_app/src/features/main/domain/usecases/fetch_products.dart';
import 'package:shoppy_app/src/features/main/presentation/provider/state/product_notifier.dart';
import 'package:shoppy_app/src/features/main/presentation/provider/state/product_state.dart';

final productDataSourceProvider = Provider<ProductRemoteDataSource>((ref) {
  return ProductRemoteDataSourceImpl(
      networkService: ref.watch(networkServiceProvider));
});

final productRepositoryProvider = Provider<ProductRepository>((ref) {
  final productRemoteDataSource = ref.watch(productDataSourceProvider);
  return ProductRepositoryImpl(
      productRemoteDataSource: productRemoteDataSource);
});

final productStateNotifierProvider =
    StateNotifierProvider<ProductNotifier, ProductState>((ref) {
  final fetchProducts =
      FetchProducts(productRepository: ref.watch(productRepositoryProvider));
  return ProductNotifier(fetchProducts: fetchProducts);
});
