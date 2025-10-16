import 'package:either_dart/either.dart';
import 'package:shoppy_app/core/error/failures.dart';
import 'package:shoppy_app/core/utils/typedef.dart';
import 'package:shoppy_app/src/features/profile/data/data_source/profile_remote_data_source.dart';
import 'package:shoppy_app/src/features/profile/data/models/user_profile_model.dart';
import 'package:shoppy_app/src/features/profile/domain/repository/profile_repository.dart';

class ProfileRepositoryImpl implements ProfileRepository {
  final ProfileRemoteDataSource profileRemoteDataSource;

  ProfileRepositoryImpl({required this.profileRemoteDataSource});

  @override
  ResultFuture<UserProfileModel> getUserProfile() async {
    try {
      return await profileRemoteDataSource.getUserProfile();
    } catch (e) {
      return Left(Failures(message: e.toString()));
    }
  }
}
