import 'package:material_ui/material_ui.dart';

import 'app_colors.dart';

class AppTextStyles {
  AppTextStyles._();

  static const String fontFamily = 'inter'; // Matches pubspec.yaml family name

  static const TextStyle headingWhite = TextStyle(
    fontFamily: fontFamily,
    fontSize: 16.0,
    fontWeight: FontWeight.bold,
    color: AppColors.textWhite,
  );

  static const TextStyle subtitleWhite = TextStyle(
    fontFamily: fontFamily,
    fontSize: 12.0,
    fontWeight: FontWeight.normal,
    color: Color.fromARGB(255, 234, 230, 230),
  );
  static const TextStyle headingBlack = TextStyle(
    fontFamily: fontFamily,
    fontSize: 16.0,
    fontWeight: FontWeight.bold,
    color: AppColors.textBlack,
  );
  static const TextStyle headingGray = TextStyle(
    fontFamily: fontFamily,
    fontSize: 16.0,
    fontWeight: FontWeight.bold,
    color: AppColors.textDarkGray,
  );
  static const TextStyle headingyellow = TextStyle(
    fontFamily: fontFamily,
    fontSize: 16.0,
    fontWeight: FontWeight.bold,
    color: AppColors.textYellow,
  );

  static const TextStyle subtitleBlack = TextStyle(
    fontFamily: fontFamily,
    fontSize: 12.0,
    fontWeight: FontWeight.normal,
    color: AppColors.textDarkGray,
  );
}
