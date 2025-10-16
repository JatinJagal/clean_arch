import 'package:either_dart/either.dart';
import 'package:shoppy_app/core/error/failures.dart';
import 'package:shoppy_app/core/utils/typedef.dart';
import 'package:shoppy_app/src/features/auth/data/data_source/auth_remote_data_source.dart';
import 'package:shoppy_app/src/features/auth/data/models/login_response.dart';
import 'package:shoppy_app/src/features/auth/domain/repository/auth_repositorie.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource authRemoteDataSource;

  AuthRepositoryImpl({required this.authRemoteDataSource});

  @override
  ResultFuture<LoginResponse> loginUser(
      {required String userName, required String password}) async {
    try {
      // Simulate a network call
      return await authRemoteDataSource.loginUserWithUserName(
          userName: userName, password: password);
    } catch (e) {
      return Left(Failures(message: e.toString()));
    }
  }
}
