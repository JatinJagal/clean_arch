import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:shoppy_app/core/error/failures.dart';
import 'package:shoppy_app/src/features/auth/data/models/login_response.dart';

part 'auth_state.freezed.dart';

@freezed
abstract class AuthState with _$AuthState {
  const factory AuthState.initial() = Initial;
  const factory AuthState.loading() = Loading;
  const factory AuthState.failure(Failures error) = Failure;
  const factory AuthState.success(LoginResponse data) = Success;
}
