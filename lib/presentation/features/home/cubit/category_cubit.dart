import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_minia_app/core/network/api_result.dart';
import 'package:flutter_minia_app/data/model/category_response.dart';
import 'package:flutter_minia_app/domain/entity/category_entity.dart';
import 'package:flutter_minia_app/domain/use_cases/get_categories_use_case.dart';
import 'package:flutter_minia_app/presentation/features/home/cubit/category_state.dart';

class CategoryCubit extends Cubit<CategoryState> {
  CategoryCubit(this._categoriesUseCase) : super(CategoryState.initial());
  final GetCategoriesUseCase _categoriesUseCase;

  Future<void> getCategories() async {
    emit(CategoryState.loading());
    ApiResult<List<CategoryEntity>> result = await _categoriesUseCase.call();
    result.when(
      success: (data) {
        emit(CategoryState.success(data));
      },
      failure: (exception) {
        emit(CategoryState.failure(exception.message));
      },
    );
  }
}
