import 'package:shoppy_app/core/utils/typedef.dart';
import 'package:shoppy_app/src/features/auth/data/models/login_response.dart';

abstract class AuthRemoteDataSource {

  ResultFuture<LoginResponse> loginUserWithUserName({required String userName, required String password});

}