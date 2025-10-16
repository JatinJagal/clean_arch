// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shoppy_app/core/error/failures.dart';
import 'package:shoppy_app/core/utils/global.dart';
import 'package:shoppy_app/src/features/profile/domain/usecases/fetch_user.dart';
import 'package:shoppy_app/src/features/profile/presentation/providers/state/profile_state.dart';

class ProfileNotifier extends StateNotifier<ProfileState> {
  final FetchUser fetchUser;
  ProfileNotifier({
    required this.fetchUser,
  }) : super(const ProfileState.initial());

  Future<void> getUserProfile() async {
    state = const ProfileState.loading();
    final result = await fetchUser.call();
    if (result.isRight) {
      state = ProfileState.success(result.right);
      userProfile = result.right;
    } else {
      state = ProfileState.failure(Failures(message: result.left.message));
    }
  }
}
