import 'package:flutter_minia_app/data/model/category_response.dart';
import 'package:flutter_minia_app/domain/entity/category_entity.dart';

CategoryEntity mapToCategoryEntity(CategoryResponse response) {
  return CategoryEntity(
    name: response.name ?? '',
    image:
        categoryNetworkImages[response.slug] ??
        'https://images.unsplash.com/photo-1506744038136-46273834b3fb?auto=format&fit=crop&w=400&q=80',
  );
}
