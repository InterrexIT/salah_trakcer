import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:salah_tracker/app/data/all_colors.dart';
import 'package:salah_tracker/app/data/all_styles.dart';
import 'package:svg_flutter/svg.dart';

import '../controllers/home_controller.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(kToolbarHeight),
        child: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [AllColors.primaryColor, AllColors.secondaryColor],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: AppBar(
            title: Text(
              "Interrex Salat Tracker",
              style: TextStyle(
                fontFamily: 'Cairo',
                color: AllColors.whiteColor,
              ),
            ),
            backgroundColor: Colors.transparent,
            elevation: 0,
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            // 1. Background Header
            Container(
              height: 220.0,
              width: Get.width,
              decoration: BoxDecoration(
                image: const DecorationImage(
                  image: AssetImage('assets/images/mountain.png'),
                  fit: BoxFit.none,
                  alignment: Alignment.bottomCenter,
                ),
                gradient: LinearGradient(
                  begin: Alignment.topRight,
                  end: Alignment.bottomLeft,
                  colors: [
                    AllColors.primaryColor,
                    AllColors.secondaryColor,
                  ],
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'فَاذْكُرُونِي أَذْكُرْكُم',
                      style:
                          AllStyles.headingTextStyle.copyWith(fontSize: 20.0),
                    ),
                    const SizedBox(height: 8.0),
                    Text(
                      'Remember Me, and I will remember you. (Surah Al-Baqarah 2:152)',
                      style: AllStyles.titleTextStyle,
                    ),
                  ],
                ),
              ),
            ),

            // 2. Features Container
            Container(
              margin: const EdgeInsets.only(
                top: 150.0,
                left: 20.0,
                right: 20.0,
                bottom: 30.0,
              ),
              padding: const EdgeInsets.all(14.0),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(5.0),
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.3),
                    spreadRadius: 1.0,
                    blurRadius: 8.0,
                    offset: const Offset(0, 3.0),
                  ),
                ],
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Features',
                    style: AllStyles.titleTextStyle
                        .copyWith(color: AllColors.blackColor),
                  ),
                  Divider(color: AllColors.greyColor.withOpacity(0.3)),

                  // Row 1: Salat Tracker & Dua Collection
                  _buildFeaturesRow(
                    title1: 'Salat Tracker',
                    subtitle1: 'Stay consistent in your prayers',
                    icon1: 'assets/images/salat_tracker.svg',
                    onTap1: () => Get.toNamed('/salat-track'),
                    title2: 'Dua Collection',
                    subtitle2: 'Read, listen, and save your favorite Dua\'s',
                    icon2: 'assets/images/salat_tracker.svg',
                    onTap2: () => Get.toNamed('/dua-collection'),
                  ),
                  Divider(color: AllColors.greyColor.withOpacity(0.3)),

                  // Row 2: Quran Tracking & Qibla Direction
                  _buildFeaturesRow(
                    title1: 'Quran Tracking',
                    subtitle1: 'Follow your Quran journey',
                    icon1: 'assets/images/salat_tracker.svg',
                    onTap1: () => Get.toNamed('/QURAN_TRACKING'),
                    title2: 'Qibla Direction',
                    subtitle2: 'Find the right direction of Qibla',
                    icon2: 'assets/images/salat_tracker.svg',
                    onTap2: () => Get.toNamed('/qibla'),
                  ),
                  Divider(color: AllColors.greyColor.withOpacity(0.3)),

                  // Row 3: Azan Reminder & Ramadan Calendar
                  _buildFeaturesRow(
                    title1: 'Azan Reminder',
                    subtitle1: 'Never miss a prayer with timely alerts',
                    icon1: 'assets/images/salat_tracker.svg',
                    onTap1: () => Get.toNamed('/azan-reminder'),
                    title2: 'Ramadan Calendar',
                    subtitle2: 'Plan your Sahr/Iftar times accurately',
                    icon2: 'assets/images/salat_tracker.svg',
                    onTap2: () => Get.toNamed('/ramadan-calender'),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFeaturesRow({
    required String title1,
    required String subtitle1,
    required String icon1,
    VoidCallback? onTap1,
    required String title2,
    required String subtitle2,
    required String icon2,
    VoidCallback? onTap2,
  }) {
    return SizedBox(
      height: 160.0,
      child: Row(
        children: [
          _buildFeatureItem(
            title: title1,
            subtitle: subtitle1,
            iconPath: icon1,
            onTap: onTap1,
          ),
          Container(
            height: double.infinity,
            color: AllColors.greyColor.withOpacity(0.3),
            width: 1.0,
            margin: const EdgeInsets.symmetric(vertical: 10),
          ),
          _buildFeatureItem(
            title: title2,
            subtitle: subtitle2,
            iconPath: icon2,
            onTap: onTap2,
          ),
        ],
      ),
    );
  }

  Widget _buildFeatureItem({
    required String title,
    required String subtitle,
    required String iconPath,
    VoidCallback? onTap,
  }) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              height: 65.0,
              width: 65.0,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(50.0),
                gradient: LinearGradient(
                  begin: Alignment.topRight,
                  end: Alignment.bottomLeft,
                  colors: [
                    AllColors.secondaryColor,
                    AllColors.primaryColor,
                  ],
                ),
              ),
              child: SvgPicture.asset(iconPath),
            ),
            Text(
              title,
              style: AllStyles.headingTextStyle.copyWith(
                color: AllColors.blackColor,
                fontSize: 20.0,
                fontWeight: FontWeight.normal,
              ),
            ),
            Text(
              subtitle,
              textAlign: TextAlign.center,
              style: AllStyles.titleTextStyle.copyWith(
                color: AllColors.blackColor.withOpacity(0.6),
                fontSize: 15.0,
                fontWeight: FontWeight.normal,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
