import 'package:either_dart/either.dart';
import 'package:shoppy_app/core/error/failures.dart';
import 'package:shoppy_app/core/shared/data/remote/network_service.dart';
import 'package:shoppy_app/core/utils/typedef.dart';
import 'package:shoppy_app/src/features/profile/data/data_source/profile_remote_data_source.dart';
import 'package:shoppy_app/src/features/profile/data/models/user_profile_model.dart';

class ProfileRemoteDataSourceImpl implements ProfileRemoteDataSource {
  final NetworkService networkService;

  ProfileRemoteDataSourceImpl({required this.networkService});

  @override
  ResultFuture<UserProfileModel> getUserProfile() async {
    try {
      final res = await networkService.get('users/2');
      if (res.isRight) {
        if (res.right.statusCode == 200) {
          if (res.right.data != null) {
            final data = UserProfileModel.fromJson(res.right.data);
            return Right(data);
          } else {
            return Future.error('No data found');
          }
        }
      } else if (res.isLeft) {
        return Future.error(res.left);
      }
      return Future.error('Failed to fetch user');
    } catch (e) {
      return Left(Failures(message: e.toString()));
    }
  }
}
