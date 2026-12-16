import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lab_01/domain/entities/app_user.dart';
import 'package:lab_01/domain/exceptions/auth_exception.dart';
import 'package:lab_01/domain/repositories/auth_repository.dart';
import 'package:lab_01/domain/services/network_service.dart';
import 'package:lab_01/logic/auth/auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit(this._repository, this._network) : super(const AuthInitial());

  final IAuthRepository _repository;
  final INetworkService _network;

  Future<void> login(String email, String password) async {
    emit(const AuthLoading());
    if (!await _network.isOnline()) {
      emit(
        const AuthFailure('Немає підключення до інтернету. Вхід неможливий.'),
      );
      return;
    }
    await _enter(() => _repository.login(email: email, password: password));
  }

  Future<void> register(String name, String email, String password) async {
    emit(const AuthLoading());
    await _enter(
      () => _repository.register(name: name, email: email, password: password),
    );
  }

  Future<void> loadUser() async {
    final AppUser? user = await _repository.currentUser();
    if (!isClosed) {
      emit(user == null ? const AuthSignedOut() : AuthSuccess(user));
    }
  }

  Future<void> logout() async {
    await _repository.logout();
    emit(const AuthSignedOut());
  }

  Future<void> _enter(Future<AppUser> Function() action) async {
    try {
      emit(AuthSuccess(await action()));
    } on AuthException catch (error) {
      emit(AuthFailure(error.message));
    }
  }
}
