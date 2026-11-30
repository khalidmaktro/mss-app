import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:mss_app/core/config/app_constants.dart';
import 'package:mss_app/core/logger/app_logger.dart';
import 'package:mss_app/core/network/api_exception.dart';
import 'package:mss_app/core/network/api_result.dart';
import 'package:mss_app/core/network/interceptors/auth_interceptor.dart';
import 'package:mss_app/core/network/interceptors/logging_interceptor.dart';
import 'package:mss_app/core/storage/local_storage.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

/// Converts raw response data (`List`, `Map`, ...) into a typed value.
typedef ResponseParser<T> = T Function(Object? data);

/// Thin wrapper around [Dio] that never throws: every call returns an
/// [ApiResult].
class DioClient {
  DioClient({required String baseUrl, required LocalStorage storage, Dio? dio})
    : _dio = dio ?? Dio() {
    _dio.options = BaseOptions(
      baseUrl: baseUrl,
      connectTimeout: AppConstants.connectTimeout,
      receiveTimeout: AppConstants.receiveTimeout,
      sendTimeout: AppConstants.sendTimeout,
      contentType: Headers.jsonContentType,
      responseType: ResponseType.json,
      headers: <String, Object>{Headers.acceptHeader: Headers.jsonContentType},
    );
    _dio.interceptors.addAll(<Interceptor>[
      AuthInterceptor(storage),
      LoggingInterceptor(),
      if (kDebugMode)
        PrettyDioLogger(requestHeader: true, requestBody: true, compact: true),
    ]);
  }

  final Dio _dio;

  Future<ApiResult<T>> get<T>(
    String path, {
    required ResponseParser<T> parser,
    Map<String, Object?>? queryParameters,
    CancelToken? cancelToken,
  }) => _request(
    () => _dio.get<Object?>(
      path,
      queryParameters: queryParameters,
      cancelToken: cancelToken,
    ),
    parser,
  );

  Future<ApiResult<T>> post<T>(
    String path, {
    required ResponseParser<T> parser,
    Object? data,
    Map<String, Object?>? queryParameters,
    CancelToken? cancelToken,
  }) => _request(
    () => _dio.post<Object?>(
      path,
      data: data,
      queryParameters: queryParameters,
      cancelToken: cancelToken,
    ),
    parser,
  );

  Future<ApiResult<T>> put<T>(
    String path, {
    required ResponseParser<T> parser,
    Object? data,
    Map<String, Object?>? queryParameters,
    CancelToken? cancelToken,
  }) => _request(
    () => _dio.put<Object?>(
      path,
      data: data,
      queryParameters: queryParameters,
      cancelToken: cancelToken,
    ),
    parser,
  );

  Future<ApiResult<T>> patch<T>(
    String path, {
    required ResponseParser<T> parser,
    Object? data,
    Map<String, Object?>? queryParameters,
    CancelToken? cancelToken,
  }) => _request(
    () => _dio.patch<Object?>(
      path,
      data: data,
      queryParameters: queryParameters,
      cancelToken: cancelToken,
    ),
    parser,
  );

  Future<ApiResult<T>> delete<T>(
    String path, {
    required ResponseParser<T> parser,
    Object? data,
    Map<String, Object?>? queryParameters,
    CancelToken? cancelToken,
  }) => _request(
    () => _dio.delete<Object?>(
      path,
      data: data,
      queryParameters: queryParameters,
      cancelToken: cancelToken,
    ),
    parser,
  );

  Future<ApiResult<T>> _request<T>(
    Future<Response<Object?>> Function() call,
    ResponseParser<T> parser,
  ) async {
    try {
      final response = await call();
      return Success<T>(parser(response.data));
    } on DioException catch (e) {
      return Failure<T>(ApiException.fromDioException(e));
    } on Object catch (e, st) {
      // Parsing/type errors in [parser].
      AppLogger.e('Failed to parse response', e, st);
      return Failure<T>(
        ApiException(type: ApiErrorType.parsing, details: e.toString()),
      );
    }
  }
}
