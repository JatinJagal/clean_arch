import 'package:shoppy_app/core/utils/typedef.dart';
import 'package:shoppy_app/src/features/auth/data/models/login_response.dart';

abstract class AuthRepository {
  const AuthRepository();

  ResultFuture<LoginResponse> loginUser(
      {required String userName, required String password});
}
