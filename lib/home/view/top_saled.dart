import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tailor/core/theme/app_colors.dart';
import 'package:tailor/core/textstyle/app_text_styles.dart';
import 'package:tailor/notifier/top_saled_notifier.dart';
import 'package:tailor/widgets/common_product_list.dart';

class TopSaled extends ConsumerWidget {
  const TopSaled({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final topSaledAsync = ref.watch(topSaledNotifierProvider);

    return topSaledAsync.when(
      data: (topSaled) => _buildTopSaledContent(topSaled),
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (error, stack) => _buildErrorContent(),
    );
  }

  Widget _buildTopSaledContent(topSaled) {
    if (topSaled == null) return _buildErrorContent();

    return Container(
      width: double.infinity,
      height: 350,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color(0xFFFFFFFF),
            AppColors.purple,
          ],
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Text(
              topSaled.sectionTitle,
              style: AppTextStyles.sectionTitle,
            ),
          ),
          SizedBox(
            height: 257,
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              scrollDirection: Axis.horizontal,
              itemCount: topSaled.products.length,
              itemBuilder: (context, index) {
                final product = topSaled.products[index];
                return Padding(
                  padding: const EdgeInsets.only(right: 16),
                  child: SizedBox(
                    width: 167,
                    child: ProductCard(
                      imageUrl: product.image,
                      rating: product.rating,
                      ratingCount: product.reviewsCount,
                      title: product.name,
                      subtitle: product.description,
                      price: '${product.currency}${product.price}',
                      originalPrice: '${product.currency}${product.originalPrice}',
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildErrorContent() {
    return const Padding(
      padding: EdgeInsets.all(20),
      child: Text(
        'Failed to load top saled products',
        style: AppTextStyles.sectionTitle,
      ),
    );
  }
}
