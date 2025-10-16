import 'package:either_dart/either.dart';
import 'package:shoppy_app/core/error/failures.dart';
import 'package:shoppy_app/core/shared/data/remote/network_service.dart';
import 'package:shoppy_app/core/utils/typedef.dart';
import 'package:shoppy_app/src/features/main/data/data_source/product_remote_data_source.dart';
import 'package:shoppy_app/src/features/main/data/models/product_data_model.dart';

class ProductRemoteDataSourceImpl implements ProductRemoteDataSource {
  final NetworkService networkService;

  ProductRemoteDataSourceImpl({required this.networkService});

  @override
  ResultFuture<List<ProductDataModel>> getAllProducts() async {
    try {
      final res =
          await networkService.get('products'); //https://fakestoreapi.com/
      if (res.isRight) {
        if (res.right.statusCode == 200) {
          if (res.right.data != null) {
            // final data = List<ProductDataModel>.from(res.right.data);
            final data = (res.right.data as List)
                .map((e) => ProductDataModel.fromJson(e))
                .toList();

            return Right(data);
          } else {
            return Future.error('No data found');
          }
        }
      } else if (res.isLeft) {
        return Future.error(res.left);
      }
      return Future.error('Failed to fetch products');
    } catch (e) {
      return Left(Failures(message: e.toString()));
    }
  }
}
