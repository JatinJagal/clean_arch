import 'package:either_dart/either.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shoppy_app/core/error/failures.dart';
import 'package:shoppy_app/core/utils/typedef.dart';
import 'package:shoppy_app/src/features/auth/data/models/login_response.dart';
import 'package:shoppy_app/src/features/auth/domain/repository/auth_repositorie.dart';
import 'package:shoppy_app/src/features/auth/domain/usecases/login_user.dart';
import 'package:shoppy_app/src/features/auth/presentation/provider/state/auth_notifier.dart';
import 'package:shoppy_app/src/features/auth/presentation/provider/state/auth_state.dart';

class FakeAuthRepository implements AuthRepository {
  Either<Failures, LoginResponse>? result;

  @override
  ResultFuture<LoginResponse> loginUser(
      {required String userName, required String password}) async {
    return result!;
  }
}

void main() {
  late FakeAuthRepository fakeAuthRepository;
  late LoginUser loginUser;
  late AuthNotifier authNotifier;

  setUp(() {
    fakeAuthRepository = FakeAuthRepository();
    loginUser = LoginUser(authRepository: fakeAuthRepository);
    authNotifier = AuthNotifier(loginUserCase: loginUser);
  });

  test('initial state should be Initial', () {
    expect(authNotifier.state, const AuthState.initial());
  });

  test('loginUser should set state to success on successful login', () async {
    // Arrange
    const username = 'johnd';
    const password = 'm38rmF\$';
    final loginResponse = LoginResponse(token: 'test_token');
    fakeAuthRepository.result = Right(loginResponse);

    // Act
    await authNotifier.loginUser(username, password);

    // Assert
    expect(authNotifier.state,
        AuthState.success(loginResponse)); // //failure(error)
  });

  test('loginUser should set state to failure on failed login', () async {
    // Arrange
    const username = 'johnddd';
    const password = 'm38rmF\$';
    const failure = Failures(message: 'Unauthenticated');
    fakeAuthRepository.result = const Left(failure);

    // Act
    await authNotifier.loginUser(username, password);
    // Assert
    expect(authNotifier.state, const AuthState.failure(failure));
  });
}
