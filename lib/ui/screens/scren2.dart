import 'package:flutter/material.dart';
import 'package:space/ui/utils/app_asset.dart';
import 'package:space/ui/utils/colors.dart';
import 'package:space/ui/utils/styles.dart';

class ExploreEarthPage extends StatelessWidget {
  const ExploreEarthPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.black,
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 16),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  _circleButton(Icons.arrow_back),
                  const Spacer(),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 24,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.red,
                      borderRadius: BorderRadius.circular(60),
                    ),
                    child: const Text(
                      'Explore Earth',
                      style: AppStyles.white16bold,
                    ),
                  ),
                  const Spacer(),
                  const SizedBox(width: 40),
                ],
              ),
            ),

            const SizedBox(height: 20),

            const Text('Earth', style: AppStyles.white48black),

            const SizedBox(height: 20),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _circleButton(Icons.arrow_back),
                Image.asset(AppAsset.earth, width: 220),
                _circleButton(Icons.arrow_forward),
              ],
            ),

            const SizedBox(height: 30),

            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 24),
              child: Text(
                'Which planet would you like to explore?',
                textAlign: TextAlign.center,
                style: AppStyles.white16light,
              ),
            ),
          ],
        ),
      ),
    );
  }

  static Widget _circleButton(IconData icon) {
    return Container(
      width: 45,
      height: 45,
      decoration: const BoxDecoration(
        color: AppColors.red,
        shape: BoxShape.circle,
      ),
      child: Icon(icon, color: AppColors.white),
    );
  }
}
