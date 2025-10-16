import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shoppy_app/core/error/failures.dart';
import 'package:shoppy_app/src/features/edit_profile/domain/usecases/edit_profile.dart';
import 'package:shoppy_app/src/features/edit_profile/presentation/provider/state/edit_profile_state.dart';

class EditProfileNotifier extends StateNotifier<EditProfileState> {
  // final EditProfileRepository editProfileRepository;
  final EditProfile editProfileUseCase;

  EditProfileNotifier({required this.editProfileUseCase})
      : super(const EditProfileState.initial());

  Future<void> editProfile(
      {required int id, required String name, required String email}) async {
    EditProfileParams params =
        EditProfileParams(id: id, name: name, email: email);
    state = const EditProfileState.loading();

    final result = await editProfileUseCase.call(params);
    if (result.isRight) {
      state = EditProfileState.success(result.right);
    } else {
      state = EditProfileState.failure(Failures(message: result.left.message));
    }
  }
}
