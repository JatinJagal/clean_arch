import 'package:either_dart/either.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shoppy_app/core/error/failures.dart';
import 'package:shoppy_app/core/utils/typedef.dart';
import 'package:shoppy_app/src/features/edit_profile/data/models/edit_response_model.dart';
import 'package:shoppy_app/src/features/edit_profile/domain/repository/edit_profile_repository.dart';
import 'package:shoppy_app/src/features/edit_profile/domain/usecases/edit_profile.dart';
import 'package:shoppy_app/src/features/edit_profile/presentation/provider/state/edit_profile_notifier.dart';
import 'package:shoppy_app/src/features/edit_profile/presentation/provider/state/edit_profile_state.dart';

class FakeEditProfileNotifier implements EditProfileRepository {
  Either<Failures, EditResponseModel>? result;

  @override
  ResultFuture<EditResponseModel> editProfile(
      {required int id, required String name, required String email}) async {
    return result!;
  }
}

void main() {
  late FakeEditProfileNotifier fakeEditProfileNotifier;
  late EditProfile editProfile;
  late EditProfileNotifier editProfileNotifier;

  setUp(() {
    fakeEditProfileNotifier = FakeEditProfileNotifier();
    editProfile = EditProfile(editProfileRepository: fakeEditProfileNotifier);
    editProfileNotifier = EditProfileNotifier(editProfileUseCase: editProfile);
  });

  test(
    "intial state should initialized",
    () {
      expect(editProfileNotifier.state, const EditProfileState.initial());
    },
  );

  test(
    "EditUser should set state to successes on edit success",
    () {
      // Arrange
      // const id = 1;
      const name = "John Doe";
      const email = "johnd@gmail.com";
      final editResponse =
          EditResponseModel(username: name, email: email); //id: id,
      fakeEditProfileNotifier.result = Right(editResponse);

      // Act
      editProfileNotifier.editProfile(id: 2, name: name, email: email);

      // Assert
      expect(editProfileNotifier.state, EditProfileState.loading());
      expect(editProfileNotifier.state, EditProfileState.success(editResponse));
    },
  );
}
