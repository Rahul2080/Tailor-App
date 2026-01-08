import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shimmer/shimmer.dart';
import '../notifier/lehenga_notifier.dart';
import '../notifier/breezy_cotton_notifier.dart';
import '../notifier/friendly_floral_notifier.dart';
import 'banner_shimmer.dart';

enum BannerType { lehenga, breezyCotton, friendlyFloral }

class CustomImageBanner extends ConsumerWidget {
  final BannerType bannerType;
  final double? width;
  final double? height;

  const CustomImageBanner({
    super.key,
    required this.bannerType,
    this.width,
    this.height,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bannerAsync = _getBannerProvider(ref);

    return bannerAsync.when(
      data: (bannerData) => _buildBannerContent(bannerData),
      loading: () => BannerShimmer(
        width: width,
        height: height,
      ),
      error: (error, stack) => _buildErrorContent(),
    );
  }

  AsyncValue _getBannerProvider(WidgetRef ref) {
    switch (bannerType) {
      case BannerType.lehenga:
        return ref.watch(lehengaNotifierProvider);
      case BannerType.breezyCotton:
        return ref.watch(breezyCottonNotifierProvider);
      case BannerType.friendlyFloral:
        return ref.watch(friendlyFloralNotifierProvider);
    }
  }

  Widget _buildBannerContent(bannerData) {
    if (bannerData == null) return _buildErrorContent();

    final banner = bannerData.banner;
    
    // ignore: sized_box_for_whitespace
    return Container(
      width: width ?? double.infinity,
      height: height ?? 229,
      child:
          Image.network(
            banner.image,
            fit: BoxFit.cover,
            loadingBuilder: (context, child, loadingProgress) {
              if (loadingProgress == null) return child;
              return Shimmer.fromColors(
                baseColor: Colors.grey[300]!,
                highlightColor: Colors.grey[100]!,
                child: Container(
                  width: double.infinity,
                  height: double.infinity,
                  color: Colors.white,
                ),
              );
            },
            errorBuilder: (context, error, stackTrace) {
              return Container(
                width: double.infinity,
                height: double.infinity,
                color: Colors.grey[300],
                child: const Icon(
                  Icons.image_not_supported,
                  size: 50,
                  color: Colors.grey,
                ),
              );
            },
          ),
    );
  }

  Widget _buildErrorContent() {
    return Container(
      width: width ?? double.infinity,
      height: height ?? 229,
      color: Colors.grey[300],
      child: const Center(
        child: Text('Failed to load banner'),
      ),
    );
  }
}
