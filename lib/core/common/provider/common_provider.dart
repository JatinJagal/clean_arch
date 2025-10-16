import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shoppy_app/core/shared/data/local/local_storage_service.dart';
import 'package:shoppy_app/core/shared/data/local/storage_service.dart';
import 'package:shoppy_app/core/shared/data/remote/network_service.dart';

final networkServiceProvider = Provider<NetworkService>((ref) {
  return NetworkService();
});

final storageServiceProvider = Provider<StorageService>((ref) {
  return LocalStorageService();
});
