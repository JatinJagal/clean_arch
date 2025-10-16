import 'package:shoppy_app/core/common/usecase/use_case.dart';
import 'package:shoppy_app/core/utils/typedef.dart';
import 'package:shoppy_app/src/features/auth/domain/repository/auth_repositorie.dart';

class LoginUser extends UseCaseWithParams<void, LoginParams> {
  final AuthRepository authRepository;

  const LoginUser({required this.authRepository});

  @override
  ResultFuture call(LoginParams params) async {
    return authRepository.loginUser(
        userName: params.email, password: params.password);
  }
}

class LoginParams {
  final String email;
  final String password;

  LoginParams({required this.email, required this.password});
}
