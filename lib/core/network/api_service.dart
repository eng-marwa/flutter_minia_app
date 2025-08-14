import 'package:dio/dio.dart';
import 'package:flutter_minia_app/core/network/api_constants.dart';
import 'package:flutter_minia_app/core/network/api_exception.dart';
import 'package:flutter_minia_app/core/network/api_result.dart';
import 'package:flutter_minia_app/core/network/dio_config.dart';
import 'package:flutter_minia_app/core/network/exception_handler.dart';
import 'package:flutter_minia_app/data/model/category_response.dart';

class ApiService {
  ApiService._();

  static final ApiService instance = ApiService._();

  Future<ApiResult<List<CategoryResponse>>> fetchCategories() async {
    try {
      Response response = await DioConfig.getDio().get(
        ApiConstants.categoryEndpoint,
      );
      if (response.statusCode == 200) {
        List<CategoryResponse> categories = [];
        response.data.forEach(
          (e) => categories.add(CategoryResponse.fromJson(e)),
        );
        return ApiResult.success(categories);
      } else {
        return ApiResult.failure(
          ApiException(
            message: response.statusMessage ?? 'Unable to fetch categories',
            statusCode: response.statusCode,
          ),
        );
      }
    } on DioException catch (e) {
      return ApiResult.failure(handleDioException(e));
    }
  }
}
