import 'package:dio/dio.dart';
import 'package:flutter_minia_app/core/network/api_constants.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

class DioConfig {
  DioConfig._();

  static final timeout = const Duration(seconds: 20);
  static Dio getDio() {
    Dio dio = Dio()
      ..options.baseUrl = ApiConstants.baseUrl
      ..options.connectTimeout = timeout
      ..options.receiveTimeout = timeout
      ..options.headers = {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      }
      ..options.responseType = ResponseType.json
      ..interceptors.add(
        PrettyDioLogger(responseBody: true, requestHeader: true, error: true),
      );
    return dio;
  }
}
