import 'package:mss_app/core/logger/app_logger.dart';
import 'package:mss_app/core/network/api_exception.dart';
import 'package:mss_app/core/network/api_result.dart';

/// Runs [call] and converts thrown errors into [Failure]s.
Future<ApiResult<T>> guard<T>(Future<T> Function() call) async {
  try {
    return Success<T>(await call());
  } on ApiException catch (e) {
    return Failure<T>(e);
  } on Object catch (e, st) {
    AppLogger.e('Repository call failed', e, st);
    return Failure<T>(
      ApiException(type: ApiErrorType.unknown, details: e.toString()),
    );
  }
}
