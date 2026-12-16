import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;
import 'package:lab_01/domain/exceptions/network_exception.dart';

/// Thin wrapper over the http package: timeout, JSON and error mapping.
///
/// Every failure becomes a [NetworkException] with a clear message.
class ApiClient {
  /// Creates the client for one [baseUrl].
  ApiClient({
    required this.baseUrl,
    http.Client? client,
    this.timeout = const Duration(seconds: 10),
  }) : _client = client ?? http.Client();

  /// Address of the server without the trailing slash.
  final String baseUrl;

  /// How long to wait for the answer.
  final Duration timeout;

  final http.Client _client;

  /// GET request, returns the decoded JSON.
  Future<Object?> get(String path) => _send('GET', path);

  /// POST request with a JSON [body].
  Future<Object?> post(String path, Map<String, dynamic> body) {
    return _send('POST', path, body: body);
  }

  /// PUT request with a JSON [body].
  Future<Object?> put(String path, Map<String, dynamic> body) {
    return _send('PUT', path, body: body);
  }

  /// DELETE request.
  Future<Object?> delete(String path) => _send('DELETE', path);

  Future<Object?> _send(
    String method,
    String path, {
    Map<String, dynamic>? body,
  }) async {
    final http.Request request = http.Request(
      method,
      Uri.parse('$baseUrl/$path'),
    )..headers['content-type'] = 'application/json';
    if (body != null) {
      request.body = jsonEncode(body);
    }
    try {
      final http.StreamedResponse streamed = await _client
          .send(request)
          .timeout(timeout);
      final http.Response response = await http.Response.fromStream(streamed);
      if (response.statusCode < 200 || response.statusCode >= 300) {
        throw NetworkException(
          _messageFor(response.statusCode),
          statusCode: response.statusCode,
        );
      }
      if (response.body.isEmpty) {
        return null;
      }
      return jsonDecode(utf8.decode(response.bodyBytes));
    } on NetworkException {
      rethrow;
    } on TimeoutException {
      throw const NetworkException('Сервер не відповів вчасно.');
    } on SocketException {
      throw const NetworkException('Немає підключення до інтернету.');
    } on http.ClientException {
      throw const NetworkException('Немає підключення до інтернету.');
    } on FormatException {
      throw const NetworkException('Сервер надіслав некоректну відповідь.');
    }
  }

  static String _messageFor(int status) {
    return switch (status) {
      400 => 'Некоректний запит (400).',
      401 => 'Потрібна авторизація (401).',
      403 => 'Доступ заборонено (403).',
      404 => 'Дані не знайдено (404).',
      >= 500 => 'Помилка сервера ($status). Спробуйте пізніше.',
      _ => 'Не вдалося виконати запит ($status).',
    };
  }
}
