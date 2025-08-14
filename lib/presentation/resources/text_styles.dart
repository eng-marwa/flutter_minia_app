import 'package:flutter/material.dart';
import 'package:flutter_minia_app/presentation/resources/color_manager.dart';

class TextStyles {
  TextStyles._();

  static TextStyle get blackColor24ExtraBold => const TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.w800,
    color: ColorManager.blackColor,
  );

  static TextStyle get greyA8Color14SemiBold => const TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w600,
    color: ColorManager.greyA8Color,
  );

  static TextStyle get blackColor18SemiBold => const TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.w600,
    color: ColorManager.blackColor,
  );
  static TextStyle get greyA0Color18SemiBold => const TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.w600,
    color: ColorManager.greyA0Color,
  );

  static TextStyle get pink83Color18SemiBold => const TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.w600,
    color: ColorManager.pink83Color,
  );

  static TextStyle get darkBlue21Color18Regular => const TextStyle(
    fontSize: 10,
    fontWeight: FontWeight.normal,
    color: ColorManager.darkBlue21Color,
  );
}
