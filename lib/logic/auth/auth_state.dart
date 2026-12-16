import 'package:lab_01/domain/entities/app_user.dart';

sealed class AuthState {
  const AuthState();
}

final class AuthInitial extends AuthState {
  const AuthInitial();
}

final class AuthLoading extends AuthState {
  const AuthLoading();
}

final class AuthSignedOut extends AuthState {
  const AuthSignedOut();
}

final class AuthSuccess extends AuthState {
  const AuthSuccess(this.user);
  final AppUser user;
}

final class AuthFailure extends AuthState {
  const AuthFailure(this.message);
  final String message;
}
