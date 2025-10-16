import 'package:shoppy_app/core/utils/typedef.dart';
import 'package:shoppy_app/src/features/profile/data/models/user_profile_model.dart';

abstract class ProfileRemoteDataSource {
  ResultFuture<UserProfileModel> getUserProfile();
}
