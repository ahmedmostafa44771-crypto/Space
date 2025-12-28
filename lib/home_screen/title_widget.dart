import 'package:flutter/material.dart';
import 'package:space/ui/utils/app_asset.dart';
import 'package:space/ui/utils/app_string.dart';
import 'package:space/ui/utils/colors.dart';
import 'package:space/ui/utils/styles.dart';

class TitleWidget extends StatelessWidget {
  const TitleWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return  Stack(
      children: [
        Image.asset(AppAsset.frame2),
        Positioned.fill(
          child: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.transparent,
                  AppColors.black.withValues(alpha: 0.6),
                  AppColors.black,
                ],
              ),
            ),
            child: SafeArea(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(AppString.explore, style: AppStyles.white24bold),
                  Row(
                    children: [
                      Text(
                        AppString.homeTitle,
                        style: AppStyles.white24bold,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
