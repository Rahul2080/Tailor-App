import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class AppTextStyles {
  static const TextStyle heading = TextStyle(
    fontFamily: 'SF Pro Text',
    fontWeight: FontWeight.w700,
    fontSize: 18,
    height: 1.0,
    letterSpacing: 0,
    color: AppColors.lightText,
  );

  static const TextStyle subtitle = TextStyle(
    fontFamily: 'SF Pro Text',
    fontWeight: FontWeight.w500,
    fontSize: 12,
    height: 1.0,
    letterSpacing: 0,
    color: AppColors.lightGray,
  );

  static const TextStyle button = TextStyle(
    fontFamily: 'SF Pro Text',
    fontWeight: FontWeight.w600,
    fontSize: 14,
    height: 1.0,
    letterSpacing: 0,
    color: AppColors.lightText,
  );

  static const TextStyle itemText = TextStyle(
    color: AppColors.white,
    fontWeight: FontWeight.bold,
    fontSize: 18,
  );

  static const TextStyle listItem = TextStyle(
    color: AppColors.black,
    fontSize: 16,
  );

  static const TextStyle mainHeading = TextStyle(
    fontFamily: 'SF Pro Text',
    fontWeight: FontWeight.w300,
    fontSize: 32,
    height: 1.0,
    letterSpacing: 0,
    color: AppColors.darkText,
  );

  static const TextStyle sectionTitle = TextStyle(
    fontFamily: 'SF Pro Text',
    fontSize: 18,
    fontWeight: FontWeight.w700,
    height: 1.0,
    letterSpacing: 0,
    color: AppColors.mediumText,
  );

  static const TextStyle categoryText = TextStyle(
    fontFamily: 'SF Pro Display',
    fontWeight: FontWeight.w600,
    fontSize: 11.06,
    color: AppColors.black,
  );

  static const TextStyle buttonText = TextStyle(
    fontFamily: 'SF Pro Text',
    fontWeight: FontWeight.w500,
    fontSize: 12,
    height: 1.0,
    letterSpacing: 0,
    color: AppColors.darkGray,
  );

  static const TextStyle productRating = TextStyle(
    fontFamily: 'Inter',
    fontSize: 10,
    fontWeight: FontWeight.w400,
    color: AppColors.productText,
  );

  static const TextStyle productTitle = TextStyle(
    fontFamily: 'SF Pro Text',
    fontSize: 14,
    fontWeight: FontWeight.w500,
    color: AppColors.productTitle,
  );

  static const TextStyle productSubtitle = TextStyle(
    fontFamily: 'SF Pro Text',
    fontSize: 12,
    fontWeight: FontWeight.w400,
    color: AppColors.productSubtitle,
  );

  static const TextStyle productPrice = TextStyle(
    fontFamily: 'Roboto',
    fontSize: 15,
    fontWeight: FontWeight.w700,
    color: AppColors.productPrice,
  );

  static const TextStyle productOriginalPrice = TextStyle(
    fontFamily: 'Aktiv Grotesk',
    fontSize: 10.06,
    fontWeight: FontWeight.w400,
    decoration: TextDecoration.lineThrough,
    color: AppColors.productOriginalPrice,
  );
    static const TextStyle maincategoryText =  TextStyle(
    fontFamily: 'SF Pro Text',
    fontSize: 18,
    fontWeight: FontWeight.w700, // Bold
    height: 1.0, // line-height 100%
    letterSpacing: 0,
    color: AppColors.ctaogeryblack,
  );
}