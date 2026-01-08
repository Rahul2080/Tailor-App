import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import 'package:tailor/core/theme/app_colors.dart';

class CommonCircleAvatar extends StatelessWidget {
  final double size; 
  final String imageUrl; 
  final Color backgroundColor;

  const CommonCircleAvatar({
    super.key,
    required this.imageUrl,
    this.size = 81, 
    this.backgroundColor = AppColors.white,
  });

  @override
  Widget build(BuildContext context) {
    if (imageUrl.startsWith('http')) {
      return SizedBox(
        width: size,
        height: size,
        child: CircleAvatar(
          radius: size / 2,
          backgroundColor: backgroundColor,
          child: ClipOval(
            child: Image.network(
              imageUrl,
              width: size,
              height: size,
              fit: BoxFit.cover,
              loadingBuilder: (context, child, loadingProgress) {
                if (loadingProgress == null) return child;
                return Shimmer.fromColors(
                  baseColor: Colors.grey[300]!,
                  highlightColor: Colors.grey[100]!,
                  child: Container(
                    width: size,
                    height: size,
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                    ),
                  ),
                );
              },
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  width: size,
                  height: size,
                  decoration: const BoxDecoration(
                    color: Colors.grey,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.person,
                    color: Colors.white,
                    size: 30,
                  ),
                );
              },
            ),
          ),
        ),
      );
    } else {
      return Container(
        width: size,
        height: size,
        padding: const EdgeInsets.all(10),
        decoration: const BoxDecoration(
         shape: BoxShape.circle, color: AppColors.white,
        ),
        child: Image.asset( imageUrl, fit: BoxFit.contain),
      );
    }
  }

}
