import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tailor/core/theme/app_colors.dart';
import 'package:tailor/core/textstyle/app_text_styles.dart';
import 'package:tailor/notifier/all_time_fav_notifier.dart';

class AllTimeFavStack extends ConsumerWidget {
  const AllTimeFavStack({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final allTimeFavAsync = ref.watch(allTimeFavNotifierProvider);

    return allTimeFavAsync.when(
      data: (allTimeFav) => _buildAllTimeFavContent(allTimeFav),
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (error, stack) => _buildErrorContent(),
    );
  }

  Widget _buildAllTimeFavContent(allTimeFav) {
    if (allTimeFav == null) return _buildErrorContent();

    return Column(
      children: [
        SizedBox(
          height: 200 + 10,
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              Container(
                width: double.infinity,
                height: 200,
                color: AppColors.purple,
              ),
              Positioned(
                top: -60,
                left: 0,
                right: 0,
                child: SizedBox(
                  height: 241,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: allTimeFav.banners.length,
                    itemBuilder: (context, index) {
                      final banner = allTimeFav.banners[index];
                      return Padding(
                        padding: const EdgeInsets.only(right: 16),
                        child: Container(
                          width: 206,
                          height: 241,
                          decoration: BoxDecoration(
                            color: AppColors.purpleAccent,
                            borderRadius: BorderRadius.circular(12),
                            image: DecorationImage(
                              image: NetworkImage(banner.image),
                              fit: BoxFit.cover,
                              onError: (exception, stackTrace) {},
                            ),
                          ),
                          child: Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12),
                              gradient: LinearGradient(
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter,
                                colors: [
                                  Colors.transparent,
                                  Colors.black.withOpacity(0.7),
                                ],
                              ),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(16),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.end,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    banner.title,
                                    style: AppTextStyles.itemText,
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    banner.subtitle,
                                    style: AppTextStyles.itemText.copyWith(
                                      fontSize: 12,
                                      fontWeight: FontWeight.normal,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildErrorContent() {
    return const Padding(
      padding: EdgeInsets.all(20),
      child: Text(
        'Failed to load all time favorites',
        style: AppTextStyles.itemText,
      ),
    );
  }
}
