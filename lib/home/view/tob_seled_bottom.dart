import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tailor/core/textstyle/app_text_styles.dart';
import 'package:tailor/notifier/top_saled_bottom_notifier.dart';
import 'package:tailor/widgets/common_product_list.dart';

class TopSaledBottom extends ConsumerWidget {
  const TopSaledBottom({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final topSaledBottomAsync = ref.watch(topSaledBottomNotifierProvider);

    return topSaledBottomAsync.when(
      data: (topSaledBottom) => _buildTopSaledBottomContent(topSaledBottom),
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (error, stack) => _buildErrorContent(),
    );
  }

  Widget _buildTopSaledBottomContent(topSaledBottom) {
    if (topSaledBottom == null) return _buildErrorContent();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Text(
            topSaledBottom.sectionTitle,
            style: AppTextStyles.sectionTitle,
          ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 257,
          child: ListView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            scrollDirection: Axis.horizontal,
            itemCount: topSaledBottom.products.length,
            itemBuilder: (context, index) {
              final product = topSaledBottom.products[index];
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
        'Failed to load top saled bottom products',
        style: AppTextStyles.sectionTitle,
      ),
    );
  }
}
