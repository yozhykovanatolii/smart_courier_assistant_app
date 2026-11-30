import 'dart:async';
import 'package:dio/dio.dart';
import 'package:smart_courier_assistant_app/data/datasource/local/secure_storage.dart';
import 'package:smart_courier_assistant_app/data/manager/session_manager.dart';

class AuthInterceptor extends QueuedInterceptor {
  final Dio _dio;
  final SecureStorage _secureStorage;
  final SessionManager _sessionManager;

  AuthInterceptor(
    this._dio,
    this._secureStorage,
    this._sessionManager,
  );

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    if (_isAuthRequest(options)) {
      return handler.next(options);
    }

    final accessToken = await _secureStorage.getToken('access');
    if (accessToken != null) {
      options.headers['Authorization'] = 'Bearer $accessToken';
    }

    return handler.next(options);
  }

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    if (err.response?.statusCode != 401) {
      return handler.next(err);
    }

    final request = err.requestOptions;

    if (request.extra['retried'] == true || _isRefreshRequest(request)) {
      await _logout();
      return handler.reject(err);
    }

    final refreshToken = await _secureStorage.getToken('refresh');
    if (refreshToken == null) {
      await _logout();
      return handler.reject(err);
    }

    try {
      final currentAccessToken = await _secureStorage.getToken('access');
      final requestToken = request.headers['Authorization']
          ?.toString()
          .replaceFirst('Bearer ', '');

      final String tokenToUse;
      if (currentAccessToken != null && currentAccessToken != requestToken) {
        tokenToUse = currentAccessToken;
      } else {
        tokenToUse = await _updateToken(refreshToken);
      }

      final response = await _retryRequest(request, tokenToUse);
      return handler.resolve(response);
    } catch (e) {
      await _logout();
      return handler.reject(err);
    }
  }

  Future<String> _updateToken(String refreshToken) async {
    final refreshDio = Dio(
      BaseOptions(baseUrl: _dio.options.baseUrl),
    );

    final response = await refreshDio.post(
      '/auth/refresh',
      queryParameters: {'token': refreshToken},
    );

    final data = response.data as Map<String, dynamic>;
    final newAccessToken = data['access_token'] as String;

    await _secureStorage.saveToken('access', newAccessToken);
    return newAccessToken;
  }

  Future<Response<dynamic>> _retryRequest(
    RequestOptions request,
    String accessToken,
  ) async {
    final options = request.copyWith(
      headers: {
        ...request.headers,
        'Authorization': 'Bearer $accessToken',
      },
      extra: {
        ...request.extra,
        'retried': true,
      },
    );

    return _dio.fetch(options);
  }

  bool _isAuthRequest(RequestOptions options) {
    return options.path.contains('/auth/login') ||
        options.path.contains('/auth/register');
  }

  bool _isRefreshRequest(RequestOptions options) {
    return options.path.contains('/auth/refresh');
  }

  Future<void> _logout() async {
    await Future.wait([
      _secureStorage.deleteToken('access'),
      _secureStorage.deleteToken('refresh'),
    ]);
    _sessionManager.update(null);
  }
}
