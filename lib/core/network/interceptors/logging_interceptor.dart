import 'package:dio/dio.dart';
import 'package:mss_app/core/logger/app_logger.dart';

/// Routes network failures through [AppLogger] in every build mode.
///
/// Full request/response bodies are printed by `PrettyDioLogger`, which
/// `DioClient` only adds in debug mode.
class LoggingInterceptor extends Interceptor {
  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    AppLogger.w(
      '[HTTP ${err.response?.statusCode ?? '-'}] '
      '${err.requestOptions.method} ${err.requestOptions.uri} → ${err.type.name}',
      err.error,
    );
    handler.next(err);
  }
}
