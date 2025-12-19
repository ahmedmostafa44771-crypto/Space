import 'package:flutter/material.dart';
import 'package:space/ui/utils/app_asset.dart';
import 'package:space/ui/utils/colors.dart';
import 'package:space/ui/utils/styles.dart';

class ExplorePage extends StatelessWidget {
  static const routeName = 'login';

  const ExplorePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.black,
      body: Container(
        child: Stack(
          children: [
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              child: Image.asset(AppAsset.frame2, fit: BoxFit.cover),
            ),
            Positioned(
              top: 40,
              left: 0,
              right: 0,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text('Explore', style: AppStyles.white24bold),
                  const SizedBox(height: 90), // مسافة بين الكلمتين
                  Text(
                    'Which planet'
                    ' would you like to explore?',
                    style: AppStyles.white24bold,
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
