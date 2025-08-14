import 'package:flutter/material.dart';
import 'package:flutter_minia_app/presentation/resources/color_manager.dart';
import 'package:flutter_minia_app/presentation/resources/image_manager.dart';
import 'package:flutter_svg/flutter_svg.dart';

class SearchView extends StatelessWidget {
  const SearchView({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: ColorManager.whiteColor,
        borderRadius: BorderRadius.all(Radius.circular(6)),
      ),
      child: Row(
        children: [
          SvgPicture.asset(ImageManager.search, width: 24, height: 24),
          SizedBox(width: 16),
          Expanded(
            child: TextField(
              decoration: InputDecoration(
                border: InputBorder.none,
                hintText: 'Search any Product..',
                contentPadding: EdgeInsets.zero,
                fillColor: ColorManager.whiteColor,
                filled: true,
              ),
            ),
          ),
          SizedBox(width: 16),
          SvgPicture.asset(ImageManager.mic, width: 24, height: 24),
        ],
      ),
    );
  }
}
