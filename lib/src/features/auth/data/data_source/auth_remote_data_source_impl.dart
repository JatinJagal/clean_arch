import 'package:either_dart/either.dart';
import 'package:shoppy_app/core/shared/data/remote/network_service.dart';
import 'package:shoppy_app/core/utils/typedef.dart';
import 'package:shoppy_app/src/features/auth/data/data_source/auth_remote_data_source.dart';
import 'package:shoppy_app/src/features/auth/data/models/login_response.dart';

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final NetworkService networkService;

  AuthRemoteDataSourceImpl({required this.networkService});

  @override
  ResultFuture<LoginResponse> loginUserWithUserName(
      {required String userName, required String password}) async {
    try {
      final res = await networkService
          .post('auth/login', {'username': userName, 'password': password});

      if (res.isRight) {
        if (res.right.statusCode == 201) {
          if (res.right.data != null) {
            return Right(LoginResponse.fromMap(res.right.data));
          } else {
            return Future.error('No data found');
          }
        }
      } else if (res.isLeft) {
        return Future.error(res.left);
      }
      return Future.error('Login failed');
    } catch (e) {
      return Future.error(e);
    }
  }
}
