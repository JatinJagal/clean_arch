import 'package:shoppy_app/core/shared/data/local/local_storage_service.dart';
import 'package:shoppy_app/src/features/auth/data/data_source/auth_local_data_source.dart';

class AuthLocalDataSourceImpl implements AuthLocalDataSource {
  final LocalStorageService storage;

  AuthLocalDataSourceImpl({LocalStorageService? storage})
      : storage = storage ?? LocalStorageService();

  static const _tokenKey = 'token';

  @override
  Future<void> saveToken(String token) async {
    await storage.set(_tokenKey, token);
  }

  @override
  Future<String?> getToken() async {
    // print("This is ${await storage.get(_tokenKey)}");
    return await storage.get(_tokenKey);
  }

  @override
  Future<void> deleteToken() async {
    await storage.remove(_tokenKey);
  }

  // Implement user data methods similarly...
}
