import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shoppy_app/core/common/provider/common_provider.dart';
import 'package:shoppy_app/core/shared/data/local/local_storage_service.dart';
import 'package:shoppy_app/src/features/auth/data/data_source/auth_local_data_source_impl.dart';
import 'package:shoppy_app/src/features/auth/data/data_source/auth_remote_data_source_impl.dart';
import 'package:shoppy_app/src/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:shoppy_app/src/features/auth/domain/usecases/login_user.dart'; // <-- Import use case
import 'package:shoppy_app/src/features/auth/presentation/provider/state/auth_notifier.dart';
import 'package:shoppy_app/src/features/auth/presentation/provider/state/auth_state.dart';

// AuthRemoteDataSourceImpl provider
final authRemoteDataSourceProvider = Provider<AuthRemoteDataSourceImpl>((ref) {
  final networkService = ref.watch(networkServiceProvider);
  return AuthRemoteDataSourceImpl(networkService: networkService);
});

// AuthRepositoryImpl provider
final authRepositoryProvider = Provider<AuthRepositoryImpl>((ref) {
  final authRemoteDataSource = ref.watch(authRemoteDataSourceProvider);
  return AuthRepositoryImpl(authRemoteDataSource: authRemoteDataSource);
});

final authStateNotifierProvider =
    StateNotifierProvider<AuthNotifier, AuthState>((ref) {
  final authRepository = ref.watch(authRepositoryProvider);

  final loginUser =
      LoginUser(authRepository: authRepository); // <-- Instantiate use case
  return AuthNotifier(
      loginUserCase: loginUser); // <-- Pass use case to notifier
});

///local
final localStorageProvider = Provider<LocalStorageService>((ref) {
  return LocalStorageService();
});

final authLocalDataSourceProvider = Provider((ref) {
  return AuthLocalDataSourceImpl(storage: ref.watch(localStorageProvider));
});
