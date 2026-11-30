import 'package:dio/dio.dart';
import 'package:mss_app/core/logger/app_logger.dart';
import 'package:mss_app/core/storage/local_storage.dart';

/// Adds `Authorization: Bearer <token>` to every request and handles 401s.
class AuthInterceptor extends Interceptor {
  AuthInterceptor(this._storage);

  final LocalStorage _storage;

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    final token = _storage.token;
    if (token != null && token.isNotEmpty) {
      options.headers['Authorization'] = 'Bearer $token';
    }
    handler.next(options);
  }

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    if (err.response?.statusCode == 401) {
      AppLogger.w(
        '401 Unauthorized on ${err.requestOptions.path}: '
        'clearing stored token',
      );
      await _storage.clearToken();

      // ───────────────────────── REFRESH TOKEN HOOK ─────────────────────────
      // To add refresh-token support:
      //   1. Switch this class to extend `QueuedInterceptor` so parallel 401s
      //      wait for a single refresh.
      //   2. Call your refresh endpoint with a *separate* Dio instance
      //      (to avoid re-entering this interceptor).
      //   3. On success: save the new token, retry the original request with
      //      `dio.fetch(err.requestOptions)` and `handler.resolve(response)`.
      //   4. On failure: clear the token, route to login, `handler.next(err)`.
      // ──────────────────────────────────────────────────────────────────────
    }
    handler.next(err);
  }
}
