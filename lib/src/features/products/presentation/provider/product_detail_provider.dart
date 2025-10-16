import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shoppy_app/src/features/main/data/models/product_data_model.dart';
import 'package:shoppy_app/src/features/products/presentation/provider/state/product_detail_notifier.dart';

final productDetailNotifierProvider =
    StateNotifierProvider<ProductDetailNotifier, List<ProductDataModel>>(
        (ref) => ProductDetailNotifier());
