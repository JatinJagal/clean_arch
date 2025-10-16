import 'package:shoppy_app/core/utils/typedef.dart';
import 'package:shoppy_app/src/features/edit_profile/data/models/edit_response_model.dart';

abstract class EditProfileRemoteDataSource {
  const EditProfileRemoteDataSource();
  ResultFuture<EditResponseModel> editProfile(
      {required int id, required String name, required String email});
}
