// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:shoppy_app/core/common/usecase/use_case.dart';
import 'package:shoppy_app/core/utils/typedef.dart';
import 'package:shoppy_app/src/features/edit_profile/data/models/edit_response_model.dart';
import 'package:shoppy_app/src/features/edit_profile/domain/repository/edit_profile_repository.dart';

class EditProfile extends UseCaseWithParams<void, EditProfileParams> {
  final EditProfileRepository editProfileRepository;
  EditProfile({
    required this.editProfileRepository,
  });
  @override
  ResultFuture<EditResponseModel> call(EditProfileParams params) {
    return editProfileRepository.editProfile(
        id: params.id, name: params.name, email: params.email);
  }
}

class EditProfileParams {
  final int id;
  final String name;
  final String email;

  EditProfileParams(
      {required this.id, required this.name, required this.email});
}
