import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:shoppy_app/core/error/failures.dart';
import 'package:shoppy_app/src/features/main/data/models/product_data_model.dart';

part 'product_state.freezed.dart';

@freezed
abstract class ProductState with _$ProductState {
  const factory ProductState.initial() = Initial;
  const factory ProductState.loading() = Loading;
  const factory ProductState.failure(Failures error) = Failure;
  const factory ProductState.success(List<ProductDataModel> data) = Success;
}
