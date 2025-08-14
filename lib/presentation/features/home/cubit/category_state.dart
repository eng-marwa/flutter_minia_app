import 'package:flutter_minia_app/data/model/category_response.dart';
import 'package:flutter_minia_app/domain/entity/category_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'category_state.freezed.dart';

@freezed
class CategoryState with _$CategoryState {
  factory CategoryState.initial() = Initial;

  factory CategoryState.loading() = Loading;

  factory CategoryState.success(List<CategoryEntity> categories) = Success;

  factory CategoryState.failure(String message) = Failure;
}
