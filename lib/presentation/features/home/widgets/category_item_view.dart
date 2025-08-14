import 'package:flutter/material.dart';
import 'package:flutter_minia_app/domain/entity/category_entity.dart';
import 'package:flutter_minia_app/presentation/resources/text_styles.dart';

class CategoryItemView extends StatelessWidget {
  const CategoryItemView({required this.category, super.key});

  final CategoryEntity category;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          CircleAvatar(
            radius: 35,
            backgroundImage: NetworkImage(
              category.image ??
                  'https://images.unsplash.com/photo-1506744038136-46273834b3fb?auto=format&fit=crop&w=400&q=80',
            ),
          ),
          Text(category.name ?? '', style: TextStyles.darkBlue21Color18Regular),
        ],
      ),
    );
  }
}
