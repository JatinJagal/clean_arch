import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:shoppy_app/core/error/failures.dart';
import 'package:shoppy_app/src/features/profile/data/models/user_profile_model.dart';

part 'profile_state.freezed.dart';

@freezed
abstract class ProfileState with _$ProfileState {
  const factory ProfileState.initial() = Initial;
  const factory ProfileState.loading() = Loading;
  const factory ProfileState.failure(Failures error) = Failure;
  const factory ProfileState.success(UserProfileModel data) = Success;
}
