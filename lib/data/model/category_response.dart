import 'package:json_annotation/json_annotation.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
part 'category_response.g.dart';
part 'category_response.freezed.dart';
@freezed
@JsonSerializable()
class CategoryResponse with _$CategoryResponse {
  final String? slug;
  final String? name;
  final String? url;

  CategoryResponse({
     this.slug,
     this.name,
     this.url,
  });

  factory CategoryResponse.fromJson(Map<String, dynamic> json) =>
      _$CategoryResponseFromJson(json);


}