/// Contract for the storage of the current session.
///
/// The session is a sensitive value, so the implementation is expected
/// to keep it in a secure place (Keychain / Keystore).
abstract interface class ISessionStorage {
  /// Returns the saved session or null if nobody is signed in.
  Future<String?> read();

  /// Saves the session of the signed-in user.
  Future<void> save(String session);

  /// Removes the session (sign out).
  Future<void> clear();
}
