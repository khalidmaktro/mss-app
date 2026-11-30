import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mss_app/core/localization/l10n/app_localizations.dart';
import 'package:mss_app/core/network/api_exception.dart';

void main() {
  final options = RequestOptions(path: '/posts');

  DioException dioError(
    DioExceptionType type, {
    int? statusCode,
    Object? error,
  }) => DioException(
    requestOptions: options,
    type: type,
    error: error,
    response: statusCode == null
        ? null
        : Response<Object?>(requestOptions: options, statusCode: statusCode),
  );

  group('ApiException.fromDioException', () {
    final cases = <DioExceptionType, ApiErrorType>{
      DioExceptionType.connectionTimeout: ApiErrorType.connectionTimeout,
      DioExceptionType.sendTimeout: ApiErrorType.sendTimeout,
      DioExceptionType.receiveTimeout: ApiErrorType.receiveTimeout,
      DioExceptionType.transformTimeout: ApiErrorType.receiveTimeout,
      DioExceptionType.badCertificate: ApiErrorType.badCertificate,
      DioExceptionType.cancel: ApiErrorType.cancelled,
      DioExceptionType.connectionError: ApiErrorType.noConnection,
      DioExceptionType.unknown: ApiErrorType.unknown,
    };

    for (final entry in cases.entries) {
      test('${entry.key.name} → ${entry.value.name}', () {
        expect(
          ApiException.fromDioException(dioError(entry.key)).type,
          entry.value,
        );
      });
    }

    test('every DioExceptionType is mapped', () {
      for (final type in DioExceptionType.values) {
        expect(
          () => ApiException.fromDioException(dioError(type, statusCode: 400)),
          returnsNormally,
        );
      }
    });

    test('unknown with SocketException → noConnection', () {
      final e = ApiException.fromDioException(
        dioError(
          DioExceptionType.unknown,
          error: const SocketException('Failed host lookup'),
        ),
      );
      expect(e.type, ApiErrorType.noConnection);
    });

    final statusCases = <int, ApiErrorType>{
      400: ApiErrorType.badResponse,
      401: ApiErrorType.unauthorized,
      403: ApiErrorType.forbidden,
      404: ApiErrorType.notFound,
      422: ApiErrorType.badResponse,
      500: ApiErrorType.serverError,
      503: ApiErrorType.serverError,
    };

    for (final entry in statusCases.entries) {
      test('badResponse ${entry.key} → ${entry.value.name}', () {
        final e = ApiException.fromDioException(
          dioError(DioExceptionType.badResponse, statusCode: entry.key),
        );
        expect(e.type, entry.value);
        expect(e.statusCode, entry.key);
      });
    }
  });

  group('localizedMessage', () {
    final en = lookupAppLocalizations(const Locale('en'));
    final bn = lookupAppLocalizations(const Locale('bn'));
    final zh = lookupAppLocalizations(const Locale('zh'));

    test('every error type has a translated message in en, bn and zh', () {
      for (final type in ApiErrorType.values) {
        final e = ApiException(type: type, statusCode: 418);
        final messages = <String>{
          e.localizedMessage(en),
          e.localizedMessage(bn),
          e.localizedMessage(zh),
        };
        expect(messages.every((m) => m.isNotEmpty), isTrue);
        expect(messages, hasLength(3), reason: '${type.name} not translated');
      }
    });

    test('badResponse includes the status code', () {
      const e = ApiException(type: ApiErrorType.badResponse, statusCode: 418);
      expect(e.localizedMessage(en), contains('418'));
    });
  });
}
