import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:shimmer/shimmer.dart';
import 'package:tailor/core/theme/app_colors.dart';
import 'package:tailor/core/textstyle/app_text_styles.dart';

class ProductCard extends StatelessWidget {
  final String imageUrl;
  final double rating;
  final String ratingCount;
  final String title;
  final String subtitle;
  final String price;
  final String originalPrice;

  const ProductCard({
    super.key,
    required this.imageUrl,
    required this.rating,
    required this.ratingCount,
    required this.title,
    required this.subtitle,
    required this.price,
    required this.originalPrice,
  });

  @override
  Widget build(BuildContext context) {
    return Container(decoration: ShapeDecoration(
      color: AppColors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(11),),),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
      
          // Image with Favorite Icon
          Stack(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.network(
                  imageUrl,
                  height: 152,
                  width: 167,
                  fit: BoxFit.cover,
                  loadingBuilder: (context, child, loadingProgress) {
                    if (loadingProgress == null) return child;
                    return Shimmer.fromColors(
                      baseColor: Colors.grey[300]!,
                      highlightColor: Colors.grey[100]!,
                      child: Container(
                        height: 152,
                        width: 167,
                        color: Colors.white,
                      ),
                    );
                  },
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      height: 152,
                      width: 167,
                      color: Colors.grey[200],
                      child: const Icon(
                        Icons.image_not_supported,
                        size: 50,
                        color: Colors.grey,
                      ),
                    );
                  },
                ),
              ),
      
              Positioned(
                top: 8,
                right: 8,
                child: Container(
                  width: 20.98,
                  height: 20.98,
                  decoration: const BoxDecoration(
                    color: AppColors.white,
                    shape: BoxShape.circle,
                  ),
                  child: const Center(
                    child: Icon(
                      Icons.favorite_border,
                      size: 14,
                      color: AppColors.iconColor,
                    ),
                  ),
                ),
              ),
            ],
          ),
      
          const SizedBox(height: 6),
      
      Padding(
        padding: const EdgeInsets.only(left: 7, right: 3),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
             Row(
              children: [
                RatingBarIndicator(
                  rating: rating,
                  itemBuilder: (context, index) => const Icon(
                    Icons.star,
                    color: AppColors.amber,
                  ),
                  itemCount: 5,
                  itemSize: 14,
                ),
                const SizedBox(width: 4),
                Text(
                  rating.toString(),
                  style: AppTextStyles.productRating,
                ),
                const SizedBox(width: 4),
                Text(
                  '($ratingCount)',
                  style: AppTextStyles.productRating,
                ),
              ],
            ),
        
            const SizedBox(height: 8),
        
            // Title
            Text(
              title,
              style: AppTextStyles.productTitle,
            ),
        
            const SizedBox(height: 4),
        
            // Subtitle
            Text(
              subtitle,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppTextStyles.productSubtitle,
            ),
        
            const SizedBox(height: 6),
        
            // Price Row
            Row(
              children: [
                Text(
                  price,
                  style: AppTextStyles.productPrice,
                ),
                const SizedBox(width: 6),
                Text(
                  originalPrice,
                  style: AppTextStyles.productOriginalPrice,
                ),
              ],
            ),
        
        ],),
      )
          // Rating Row
     
        ],
      ),
    );
  }
}
