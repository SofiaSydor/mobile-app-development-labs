import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:lab_01/domain/repositories/session_storage.dart';

/// Keeps the session in the secure storage of the device.
class SecureSessionStorage implements ISessionStorage {
  /// Creates the storage.
  const SecureSessionStorage(this._storage);

  static const String _key = 'session';

  final FlutterSecureStorage _storage;

  @override
  Future<String?> read() => _storage.read(key: _key);

  @override
  Future<void> save(String session) =>
      _storage.write(key: _key, value: session);

  @override
  Future<void> clear() => _storage.delete(key: _key);
}
