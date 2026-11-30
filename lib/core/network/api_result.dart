import 'package:mss_app/core/network/api_exception.dart';

/// The outcome of a network call. Use a `switch` to handle both cases:
///
/// ```dart
/// switch (result) {
///   case Success(:final data): ...
///   case Failure(:final exception): ...
/// }
/// ```
sealed class ApiResult<T> {
  const ApiResult();
}

final class Success<T> extends ApiResult<T> {
  const Success(this.data);

  final T data;
}

final class Failure<T> extends ApiResult<T> {
  const Failure(this.exception);

  final ApiException exception;
}
