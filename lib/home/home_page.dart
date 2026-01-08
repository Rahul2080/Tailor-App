import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tailor/core/theme/app_colors.dart';
import 'package:tailor/home/view/all_time_fav.dart';
import 'package:tailor/home/view/catogery_page.dart';
import 'package:tailor/home/view/headerConatiner.dart';
import 'package:tailor/home/view/most_popular.dart';
import 'package:tailor/home/view/tob_seled_bottom.dart';
import 'package:tailor/home/view/top_saled.dart';
import 'package:tailor/widgets/custom_image_banner.dart';

class HomePage extends ConsumerWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          children: [
            AnnotatedRegion<SystemUiOverlayStyle>(
              value: SystemUiOverlayStyle(
                statusBarColor: AppColors.black,
                statusBarIconBrightness: Brightness.light,
              ),
              child: HeaderContainer(),
            ),
            Column(
              children: [
                SizedBox(height: 18,),
                CategorySection(),
                SizedBox(height: 18,),
                MostPopularSection(),
                  SizedBox(height: 82,),
                AllTimeFavStack(),
                  SizedBox(height: 18,),
                CustomImageBanner(bannerType: BannerType.lehenga),
                 SizedBox(height: 18,),
                TopSaled(),
                  SizedBox(height: 18,),
                CustomImageBanner(
                  bannerType: BannerType.breezyCotton,
                  height: 341,
                ),
                SizedBox(height: 18,),
                TopSaledBottom(),
                  SizedBox(height: 18,),
                CustomImageBanner(
                  bannerType: BannerType.friendlyFloral,
                  height: 341,
                ),
              ],
            ),
          ],
        ),
      )
        );
  }
}