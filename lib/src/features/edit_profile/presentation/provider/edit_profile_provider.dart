import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shoppy_app/core/common/provider/common_provider.dart';
import 'package:shoppy_app/src/features/edit_profile/data/data_source/edit_profile_remote_data_source_impl.dart';
import 'package:shoppy_app/src/features/edit_profile/data/repositories/edit_profile_repository_impl.dart';
import 'package:shoppy_app/src/features/edit_profile/domain/usecases/edit_profile.dart';
import 'package:shoppy_app/src/features/edit_profile/presentation/provider/state/edit_profile_notifier.dart';
import 'package:shoppy_app/src/features/edit_profile/presentation/provider/state/edit_profile_state.dart';

final editRemoteDataSourceProvider =
    Provider<EditProfileRemoteDataSourceImpl>((ref) {
  final networkService = ref.watch(networkServiceProvider);
  return EditProfileRemoteDataSourceImpl(networkService: networkService);
});

final editProfileRepositoryProvider =
    Provider<EditProfileRepositoryImpl>((ref) {
  final editRemoteDataSource = ref.watch(editRemoteDataSourceProvider);
  return EditProfileRepositoryImpl(
      editProfileRemoteDataSource: editRemoteDataSource);
});

final editProfileStateNotifierProvider =
    StateNotifierProvider<EditProfileNotifier, EditProfileState>((ref) {
  final editProfileRepository = ref.watch(editProfileRepositoryProvider);

  final editProfileUseCase = EditProfile(
    editProfileRepository: editProfileRepository,
  );

  return EditProfileNotifier(editProfileUseCase: editProfileUseCase);
});
