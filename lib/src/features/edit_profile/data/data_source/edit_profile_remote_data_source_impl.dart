import 'package:either_dart/either.dart';
import 'package:shoppy_app/core/error/failures.dart';
import 'package:shoppy_app/core/shared/data/remote/network_service.dart';
import 'package:shoppy_app/core/utils/typedef.dart';
import 'package:shoppy_app/src/features/edit_profile/data/data_source/edit_profile_remote_data_source.dart';
import 'package:shoppy_app/src/features/edit_profile/data/models/edit_response_model.dart';

class EditProfileRemoteDataSourceImpl implements EditProfileRemoteDataSource {
  final NetworkService networkService;

  EditProfileRemoteDataSourceImpl({required this.networkService});

  @override
  ResultFuture<EditResponseModel> editProfile(
      {required int id, required String name, required String email}) async {
    try {
      final res = await networkService.put('users/$id',
          {"id": id, "username": name, "email": email, "password": "123456"});

      if (res.isRight) {
        if (res.right.statusCode == 200) {
          if (res.right.data != null) {
            print(res.right.data);
            // return Right(EditResponseModel.fromJson(res.right.data));
            final data = EditResponseModel.fromJson(res.right.data);
            print(data);
            return Right(data);
          }
        }
      } else if (res.isLeft) {
        return Left(Failures(message: res.left));
      }

      return const Left(Failures(message: "Something went wrong"));
    } catch (e) {
      return Left(Failures(message: e.toString()));
    }
  }
}
