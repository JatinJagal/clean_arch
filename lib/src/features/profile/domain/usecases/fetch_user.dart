// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:shoppy_app/core/common/usecase/use_case.dart';
import 'package:shoppy_app/core/utils/typedef.dart';
import 'package:shoppy_app/src/features/profile/data/models/user_profile_model.dart';
import 'package:shoppy_app/src/features/profile/domain/repository/profile_repository.dart';

class FetchUser extends UseCaseWithoutParams {
  final ProfileRepository profileRepository;
  FetchUser({
    required this.profileRepository,
  });

  @override
  ResultFuture<UserProfileModel> call() {
    return profileRepository.getUserProfile();
  }
}
