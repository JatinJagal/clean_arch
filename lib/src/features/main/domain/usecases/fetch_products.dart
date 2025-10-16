// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:shoppy_app/core/common/usecase/use_case.dart';
import 'package:shoppy_app/core/utils/typedef.dart';
import 'package:shoppy_app/src/features/main/data/models/product_data_model.dart';
import 'package:shoppy_app/src/features/main/domain/repository/product_repository.dart';

class FetchProducts extends UseCaseWithoutParams {
  final ProductRepository productRepository;
  FetchProducts({
    required this.productRepository,
  });

  @override
  ResultFuture<List<ProductDataModel>> call() {
    return productRepository.getAllProducts();
  }
}
