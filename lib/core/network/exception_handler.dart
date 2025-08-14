import 'package:dio/dio.dart';
import 'package:flutter_minia_app/core/network/api_exception.dart';

ApiException handleDioException(DioException exception) {
  switch (exception.type) {
    case DioExceptionType.connectionTimeout:
      return ApiException(
        message: 'Connection timeout. Please try again later.',
        statusCode: exception.response?.statusCode ?? 408,
      );
    case DioExceptionType.sendTimeout:
      return ApiException(
        message: 'Send timeout. Please try again later.',
        statusCode: exception.response?.statusCode ?? 408,
      );
    case DioExceptionType.receiveTimeout:
      return ApiException(
        message: 'Receive timeout. Please try again later.',
        statusCode: exception.response?.statusCode ?? 408,
      );
    case DioExceptionType.badResponse:
      return ApiException(
        message:
            exception.response?.statusMessage ?? 'Bad response from server.',
        statusCode: exception.response?.statusCode ?? 500,
      );
    case DioExceptionType.cancel:
      return ApiException(
        message: 'Request cancelled.',
        statusCode: exception.response?.statusCode ?? 499,
      );
    case DioExceptionType.unknown:
    default:
      return ApiException(
        message: 'An unexpected error occurred.',
        statusCode: exception.response?.statusCode ?? 500,
      );
  }
}
