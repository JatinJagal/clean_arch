import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shoppy_app/src/features/auth/domain/usecases/login_user.dart';
import 'package:shoppy_app/src/features/auth/presentation/provider/state/auth_state.dart';

class AuthNotifier extends StateNotifier<AuthState> {
  final LoginUser loginUserCase;

  AuthNotifier({required this.loginUserCase})
      : super(const AuthState.initial());

  Future<void> loginUser(String userName, String password) async {
    LoginParams params = LoginParams(email: userName, password: password);

    state = const AuthState.loading();
    final result = await loginUserCase.call(params);
    if (result.isRight) {
      state = AuthState.success(result.right);
    } else {
      state = AuthState.failure(result.left);
    }
  }
}
