import 'package:flutter/material.dart';
import 'package:tailor/core/theme/app_colors.dart';
import 'package:tailor/core/textstyle/app_text_styles.dart';

class CommonButtonContainer extends StatelessWidget {
  final String text;
  final double width;
  final double height;
  final double borderRadius;
  final Color backgroundColor;
  final Color textColor;

  const CommonButtonContainer({
    super.key,
    required this.text,
    this.width = 145,
    this.height = 39,
    this.borderRadius = 30,
    this.backgroundColor = AppColors.white,
    this.textColor = AppColors.darkGray,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(borderRadius),
      ),
      alignment: Alignment.center,
      child: Text(
        text,
        style: AppTextStyles.buttonText.copyWith(color: textColor),
      ),
    );
  }
}
