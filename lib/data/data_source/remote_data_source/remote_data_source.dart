import 'package:flutter_minia_app/core/network/api_result.dart';
import 'package:flutter_minia_app/data/model/category_response.dart';

abstract class RemoteDataSource{
  Future<ApiResult<List<CategoryResponse>>> fetchCategories();
}