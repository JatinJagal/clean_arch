import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shoppy_app/src/features/cart/presentation/providers/state/cart_notifier.dart';
import 'package:shoppy_app/src/features/main/data/models/product_data_model.dart';

final cartNotifierProvider =
    StateNotifierProvider<CartNotifier, List<ProductDataModel>>(
        (ref) => CartNotifier());
