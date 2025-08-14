import 'package:flutter_minia_app/core/mapper/category_mapper.dart';
import 'package:flutter_minia_app/core/network/api_result.dart';
import 'package:flutter_minia_app/data/data_source/remote_data_source/remote_data_source.dart';
import 'package:flutter_minia_app/data/model/category_response.dart';
import 'package:flutter_minia_app/domain/entity/category_entity.dart';

abstract class Repository {
  Future<ApiResult<List<CategoryEntity>>> fetchCategories();
  // Future<DbResult<List<CategoryEntity>>> fetchLocalCategories();
}

class RepositoryImpl implements Repository {
  final RemoteDataSource _remoteDataSource;

  // final LocalDataSource _localDataSource;

  RepositoryImpl(this._remoteDataSource);

  @override
  Future<ApiResult<List<CategoryEntity>>> fetchCategories() async {
    final result = await _remoteDataSource.fetchCategories();

    return result.when(
      success: (data) {
        final entities = data.map((e) => mapToCategoryEntity(e),).toList();
        return ApiResult.success(entities);
      },
      failure: (exception) => ApiResult.failure(exception),
    );
  }
}
