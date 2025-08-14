import 'package:flutter_minia_app/core/network/api_result.dart';
import 'package:flutter_minia_app/data/model/category_response.dart';
import 'package:flutter_minia_app/domain/entity/category_entity.dart';
import 'package:flutter_minia_app/domain/repository/repository.dart';

class GetCategoriesUseCase {
  final Repository _repository;

  GetCategoriesUseCase(this._repository);

  Future<ApiResult<List<CategoryEntity>>> call() {
    return _repository.fetchCategories();
  }
}
