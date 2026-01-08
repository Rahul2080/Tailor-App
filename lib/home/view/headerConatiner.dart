import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shimmer/shimmer.dart';
import 'package:tailor/core/theme/app_colors.dart';
import 'package:tailor/core/textstyle/app_text_styles.dart';
import 'package:tailor/notifier/profile_notifier.dart';
import 'package:tailor/widgets/common_circleAvatar.dart';
import 'package:tailor/widgets/common_conatiner.dart';

class HeaderContainer extends ConsumerWidget {
  const HeaderContainer({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profileAsync = ref.watch(profileNotifierProvider);

    return Container(
      height: 272 + MediaQuery.of(context).padding.top,
      width: double.infinity,
      padding: EdgeInsets.only(top: MediaQuery.of(context).padding.top),
      decoration: const BoxDecoration(
        color: AppColors.black,
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(20),
          bottomRight: Radius.circular(20),
        ),
      ),
      child: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(
            'assets/images/shade_img.png',
            fit: BoxFit.cover,
            frameBuilder: (context, child, frame, wasSynchronouslyLoaded) {
              if (wasSynchronouslyLoaded) return child;
              return AnimatedOpacity(
                opacity: frame == null ? 0 : 1,
                duration: const Duration(seconds: 1),
                curve: Curves.easeOut,
                child: child,
              );
            },
          ),
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: Image.asset(
              'assets/images/design_pattern.png',
              fit: BoxFit.cover,
              height: 170,
              frameBuilder: (context, child, frame, wasSynchronouslyLoaded) {
                if (wasSynchronouslyLoaded) return child;
                return AnimatedOpacity(
                  opacity: frame == null ? 0 : 1,
                  duration: const Duration(seconds: 1),
                  curve: Curves.easeOut,
                  child: child,
                );
              },
            ),
          ),
          Column(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              profileAsync.when(
                data: (profile) => _buildProfileContent(profile),
                loading: () => _buildShimmerContent(),
                error: (error, stack) {
                  print('Profile error: $error');
                  return _buildErrorContent(error.toString());
                },
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildProfileContent(profile) {
    print('Building profile content for: ${profile?.name}');
    if (profile == null) return _buildErrorContent('Profile is null');
    
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 20, right: 20, ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              CommonCircleAvatar(
                size: 85,
                imageUrl: profile.image,
              ),
              CommonButtonContainer(
                text: 'Follow',
                width: 145,
                height: 39,
                borderRadius: 30,
                backgroundColor: AppColors.white,
                textColor: AppColors.darkGray,
              ),
             Row(children: [
   CommonCircleAvatar(
                size: 35,
                imageUrl: 'assets/images/fav_img.png',
              ),
              SizedBox(width: 16),
              CommonCircleAvatar(
                size: 35,
                imageUrl: 'assets/images/share_img.png',
              ),
             ],) 
           
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(bottom: 20, left: 20, right: 20, top: 10),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    profile.name,
                    style: AppTextStyles.heading,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    profile.designation,
                    style: AppTextStyles.subtitle,
                  ),
                ],
              ),
              const Text(
                'View More',
                style: AppTextStyles.button,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildShimmerContent() {
    return Shimmer.fromColors(
      baseColor: Colors.grey[800]!,
      highlightColor: Colors.grey[600]!,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Container(
                width: 85,
                height: 85,
                decoration: const BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                ),
              ),
              Container(
                width: 145,
                height: 39,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
              Container(
                width: 35,
                height: 35,
                decoration: const BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                ),
              ),
              Container(
                width: 35,
                height: 35,
                decoration: const BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                ),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.only(bottom: 20, left: 20, right: 20, top: 10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 120,
                      height: 18,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Container(
                      width: 100,
                      height: 12,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                  ],
                ),
                Container(
                  width: 80,
                  height: 14,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildErrorContent([String? error]) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          const Text(
            'Failed to load profile',
            style: AppTextStyles.heading,
          ),
          if (error != null)
            Text(
              error,
              style: AppTextStyles.subtitle,
              textAlign: TextAlign.center,
            ),
        ],
      ),
    );
  }
}
