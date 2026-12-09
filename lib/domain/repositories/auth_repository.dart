import 'package:lab_01/domain/entities/app_user.dart';

/// Contract for registration and authorization.
///
/// The UI knows only this class, so the local storage can be replaced
/// with a REST API without changing any screen.
abstract interface class IAuthRepository {
  /// Creates a new user and signs them in.
  ///
  /// Throws AuthException if the e-mail is already registered.
  Future<AppUser> register({
    required String name,
    required String email,
    required String password,
  });

  /// Checks the e-mail and the password and signs the user in.
  ///
  /// Throws AuthException if the data is wrong.
  Future<AppUser> login({required String email, required String password});

  /// Returns the signed-in user or null.
  Future<AppUser?> currentUser();

  /// Signs the user out.
  Future<void> logout();
}
