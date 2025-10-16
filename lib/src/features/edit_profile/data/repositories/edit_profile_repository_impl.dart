import 'package:either_dart/either.dart';
import 'package:shoppy_app/core/error/failures.dart';
import 'package:shoppy_app/core/utils/typedef.dart';
import 'package:shoppy_app/src/features/edit_profile/data/data_source/edit_profile_remote_data_source.dart';
import 'package:shoppy_app/src/features/edit_profile/data/models/edit_response_model.dart';
import 'package:shoppy_app/src/features/edit_profile/domain/repository/edit_profile_repository.dart';

class EditProfileRepositoryImpl implements EditProfileRepository {
  final EditProfileRemoteDataSource editProfileRemoteDataSource;

  EditProfileRepositoryImpl({
    required this.editProfileRemoteDataSource,
  });
  @override
  ResultFuture<EditResponseModel> editProfile(
      {required int id, required String name, required String email}) async {
    try {
      return editProfileRemoteDataSource.editProfile(
          id: id, name: name, email: email);
    } catch (e) {
      return Left(Failures(message: e.toString()));
    }
  }
}
