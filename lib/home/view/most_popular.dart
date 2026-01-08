import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tailor/core/textstyle/app_text_styles.dart';
import 'package:tailor/notifier/most_popular_notifier.dart';
import 'package:tailor/widgets/common_product_list.dart';
import 'package:tailor/widgets/product_list_shimmer.dart';

class MostPopularSection extends ConsumerWidget {
  const MostPopularSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final mostPopularAsync = ref.watch(mostPopularNotifierProvider);

    return mostPopularAsync.when(
      data: (mostPopular) => _buildMostPopularContent(mostPopular),
      loading: () => const ProductListShimmer(),
      error: (error, stack) => _buildErrorContent(),
    );
  }

  Widget _buildMostPopularContent(mostPopular) {
    if (mostPopular == null) return _buildErrorContent();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Text(
            mostPopular.sectionTitle,
            style: AppTextStyles.sectionTitle,
          ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 257,
          child: ListView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            scrollDirection: Axis.horizontal,
            itemCount: mostPopular.products.length,
            itemBuilder: (context, index) {
              final product = mostPopular.products[index];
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
    );
  }

  Widget _buildErrorContent() {
    return const Padding(
      padding: EdgeInsets.all(20),
      child: Text(
        'Failed to load most popular products',
        style: AppTextStyles.sectionTitle,
      ),
    );
  }
}
