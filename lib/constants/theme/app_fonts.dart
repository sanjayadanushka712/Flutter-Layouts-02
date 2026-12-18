import 'package:material_ui/material_ui.dart';

import 'app_colors.dart';

class AppTextStyles {
  AppTextStyles._();

  // Register a font family in pubspec.yaml to use a custom font; until then
  // Flutter falls back to the platform default typeface.
  static const String fontFamily = 'inter';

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
    color: AppColors.subtitleLight,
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

  static const TextStyle headingYellow = TextStyle(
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

  // Section titles (Product Information, Price List, Categories, ...)
  static const TextStyle sectionTitle = TextStyle(
    fontFamily: fontFamily,
    fontSize: 18.0,
    fontWeight: FontWeight.bold,
    color: AppColors.textBlack,
  );

  static const TextStyle screenTitle = TextStyle(
    fontFamily: fontFamily,
    fontSize: 20.0,
    fontWeight: FontWeight.bold,
    color: AppColors.textBlack,
  );

  static const TextStyle largeTitle = TextStyle(
    fontFamily: fontFamily,
    fontSize: 24.0,
    fontWeight: FontWeight.bold,
    color: AppColors.textBlack,
  );

  // Long body copy
  static const TextStyle bodyText = TextStyle(
    fontFamily: fontFamily,
    fontSize: 14.0,
    height: 1.4,
    color: AppColors.textBlack54,
  );

  static const TextStyle listItemText = TextStyle(
    fontFamily: fontFamily,
    fontSize: 15.0,
    height: 1.4,
  );

  // Price list
  static const TextStyle priceItemName = TextStyle(
    fontFamily: fontFamily,
    fontSize: 15.0,
    color: AppColors.textBlack87,
  );

  static const TextStyle badgeNumber = TextStyle(
    fontFamily: fontFamily,
    fontSize: 13.0,
    fontWeight: FontWeight.bold,
    color: AppColors.textBlack,
  );

  static const TextStyle weightText = TextStyle(
    fontFamily: fontFamily,
    fontSize: 14.0,
    color: AppColors.textBlack54,
  );

  static const TextStyle totalLabel = TextStyle(
    fontFamily: fontFamily,
    fontSize: 16.0,
    fontWeight: FontWeight.bold,
    color: AppColors.textBlack,
  );

  static const TextStyle totalAmount = TextStyle(
    fontFamily: fontFamily,
    fontSize: 22.0,
    fontWeight: FontWeight.bold,
    color: AppColors.magentaPurple,
  );

  static const TextStyle buttonLabel = TextStyle(
    fontFamily: fontFamily,
    fontSize: 16.0,
    fontWeight: FontWeight.w600,
    color: AppColors.textBlack,
  );

  // Cards / lists
  static const TextStyle cardHeading = TextStyle(
    fontFamily: fontFamily,
    fontSize: 14.0,
    fontWeight: FontWeight.w500,
    color: AppColors.textBlack,
  );

  static const TextStyle cardSubtext = TextStyle(
    fontFamily: fontFamily,
    fontSize: 11.0,
    color: AppColors.textDarkGray,
  );

  static const TextStyle numberBadge = TextStyle(
    fontFamily: fontFamily,
    fontSize: 14.0,
    fontWeight: FontWeight.bold,
  );
}
