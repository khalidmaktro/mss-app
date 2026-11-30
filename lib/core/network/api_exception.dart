import 'dart:io';

import 'package:dio/dio.dart';
import 'package:mss_app/core/localization/l10n/app_localizations.dart';

enum ApiErrorType {
  connectionTimeout,
  sendTimeout,
  receiveTimeout,
  badCertificate,
  badResponse,
  unauthorized,
  forbidden,
  notFound,
  serverError,
  cancelled,
  noConnection,
  parsing,
  unknown,

  // Domain errors returned by the MSS backend.
  invalidCredentials,
  accountExists,
  deviceExists,
}

/// App-level network error. Created from a [DioException] and turned into
/// a user-facing string with [localizedMessage].
class ApiException implements Exception {
  const ApiException({required this.type, this.statusCode, this.details});

  factory ApiException.fromDioException(DioException exception) {
    switch (exception.type) {
      case DioExceptionType.connectionTimeout:
        return const ApiException(type: ApiErrorType.connectionTimeout);
      case DioExceptionType.sendTimeout:
        return const ApiException(type: ApiErrorType.sendTimeout);
      case DioExceptionType.receiveTimeout:
      // Response took too long to decode: same user-facing meaning.
      case DioExceptionType.transformTimeout:
        return const ApiException(type: ApiErrorType.receiveTimeout);
      case DioExceptionType.badCertificate:
        return const ApiException(type: ApiErrorType.badCertificate);
      case DioExceptionType.cancel:
        return const ApiException(type: ApiErrorType.cancelled);
      case DioExceptionType.connectionError:
        return ApiException(
          type: ApiErrorType.noConnection,
          details: exception.message,
        );
      case DioExceptionType.badResponse:
        return ApiException.fromStatusCode(exception.response?.statusCode);
      case DioExceptionType.unknown:
        if (exception.error is SocketException) {
          return ApiException(
            type: ApiErrorType.noConnection,
            details: exception.message,
          );
        }
        return ApiException(
          type: ApiErrorType.unknown,
          details: exception.message ?? exception.error?.toString(),
        );
    }
  }

  factory ApiException.fromStatusCode(int? statusCode) {
    final type = switch (statusCode) {
      401 => ApiErrorType.unauthorized,
      403 => ApiErrorType.forbidden,
      404 => ApiErrorType.notFound,
      final int code when code >= 500 => ApiErrorType.serverError,
      _ => ApiErrorType.badResponse,
    };
    return ApiException(type: type, statusCode: statusCode);
  }

  final ApiErrorType type;
  final int? statusCode;

  /// Technical detail for logs. Never shown to users.
  final String? details;

  String localizedMessage(AppLocalizations l10n) => switch (type) {
    ApiErrorType.connectionTimeout => l10n.errorConnectionTimeout,
    ApiErrorType.sendTimeout => l10n.errorSendTimeout,
    ApiErrorType.receiveTimeout => l10n.errorReceiveTimeout,
    ApiErrorType.badCertificate => l10n.errorBadCertificate,
    ApiErrorType.badResponse => l10n.errorBadResponse(
      statusCode?.toString() ?? '-',
    ),
    ApiErrorType.unauthorized => l10n.errorUnauthorized,
    ApiErrorType.forbidden => l10n.errorForbidden,
    ApiErrorType.notFound => l10n.errorNotFound,
    ApiErrorType.serverError => l10n.errorServer,
    ApiErrorType.cancelled => l10n.errorCancelled,
    ApiErrorType.noConnection => l10n.errorNoConnection,
    ApiErrorType.parsing => l10n.errorParsing,
    ApiErrorType.unknown => l10n.errorUnknown,
    ApiErrorType.invalidCredentials => l10n.errorInvalidCredentials,
    ApiErrorType.accountExists => l10n.errorAccountExists,
    ApiErrorType.deviceExists => l10n.errorDeviceExists,
  };

  @override
  String toString() =>
      'ApiException(type: ${type.name}, statusCode: $statusCode, '
      'details: $details)';
}
