import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shoppy_app/core/common/provider/common_provider.dart';
import 'package:shoppy_app/src/features/profile/data/data_source/profile_remote_data_source.dart';
import 'package:shoppy_app/src/features/profile/data/data_source/profile_remote_data_source_impl.dart';
import 'package:shoppy_app/src/features/profile/data/repositories/profile_repository_impl.dart';
import 'package:shoppy_app/src/features/profile/domain/repository/profile_repository.dart';
import 'package:shoppy_app/src/features/profile/domain/usecases/fetch_user.dart';
import 'package:shoppy_app/src/features/profile/presentation/providers/state/profile_notifier.dart';
import 'package:shoppy_app/src/features/profile/presentation/providers/state/profile_state.dart';

final profileRemoteDataSourceProvider =
    Provider<ProfileRemoteDataSource>((ref) {
  final networkService = ref.watch(networkServiceProvider);
  return ProfileRemoteDataSourceImpl(networkService: networkService);
});

final profileRepositoryProvider = Provider<ProfileRepository>((ref) {
  final profileRemoteDataSource = ref.watch(profileRemoteDataSourceProvider);
  return ProfileRepositoryImpl(
      profileRemoteDataSource: profileRemoteDataSource);
});

final profileStateNotifierProvider =
    StateNotifierProvider<ProfileNotifier, ProfileState>((ref) {
  final fetchUser =
      FetchUser(profileRepository: ref.watch(profileRepositoryProvider));
  return ProfileNotifier(fetchUser: fetchUser);
});
