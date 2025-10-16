import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:shoppy_app/core/error/failures.dart';
import 'package:shoppy_app/src/features/edit_profile/data/models/edit_response_model.dart';

part 'edit_profile_state.freezed.dart';

@freezed
class EditProfileState with _$EditProfileState {
  const factory EditProfileState.initial() = Initial;
  const factory EditProfileState.loading() = Loading;
  const factory EditProfileState.failure(Failures error) = Failure;
  const factory EditProfileState.success(EditResponseModel data) = Success;
}
