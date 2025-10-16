import 'package:shoppy_app/core/utils/typedef.dart';
import 'package:shoppy_app/src/features/main/data/data_source/product_remote_data_source.dart';
import 'package:shoppy_app/src/features/main/data/models/product_data_model.dart';
import 'package:shoppy_app/src/features/main/domain/repository/product_repository.dart';

class ProductRepositoryImpl implements ProductRepository {
  final ProductRemoteDataSource productRemoteDataSource;

  ProductRepositoryImpl({required this.productRemoteDataSource});

  @override
  ResultFuture<List<ProductDataModel>> getAllProducts() async {
    // try {
    return await productRemoteDataSource.getAllProducts();
    // } catch (e) {
    //   return Left(Failures(message: e.toString()));
    // }
  }
}
