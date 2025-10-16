import 'package:shoppy_app/core/utils/typedef.dart';
import 'package:shoppy_app/src/features/main/data/models/product_data_model.dart';

abstract class ProductRepository {
  ResultFuture<List<ProductDataModel>> getAllProducts();
}
