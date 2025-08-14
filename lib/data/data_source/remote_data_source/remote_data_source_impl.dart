import 'package:flutter_minia_app/core/network/api_result.dart';
import 'package:flutter_minia_app/core/network/api_service.dart';
import 'package:flutter_minia_app/data/data_source/remote_data_source/remote_data_source.dart';
import 'package:flutter_minia_app/data/model/category_response.dart';

class RemoteDataSourceImpl implements RemoteDataSource {
  @override
  Future<ApiResult<List<CategoryResponse>>> fetchCategories() {
    return ApiService.instance.fetchCategories();
  }

}