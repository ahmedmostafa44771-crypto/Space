import 'package:flutter/material.dart';
import 'package:space/ui/screens/scren2.dart';
import 'package:space/ui/utils/app_asset.dart';
import 'package:space/ui/utils/colors.dart';
import 'package:space/ui/utils/styles.dart';

class login extends StatelessWidget {
  static const routeName = 'login';

  const login({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.black,
      body: Container(
        child: Stack(
          children: [
            Image.asset(
              AppAsset.frame1,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
            Column(
              children: [
                SizedBox(height: 265),

                universeText(),

                SizedBox(height: 340),
                Container(
                  width: double.infinity,
                  margin: EdgeInsets.symmetric(horizontal: 49),
                  padding: EdgeInsets.symmetric(vertical: 20, horizontal: 24),
                  decoration: BoxDecoration(
                    color: AppColors.red,
                    borderRadius: BorderRadius.circular(60),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Explore', style: AppStyles.white20semiBold),
                      InkWell(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const ExploreEarthPage(),
                            ),
                          );
                        },
                        child: const Icon(
                          Icons.arrow_forward,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  universeText() => Container(
    child: Text(
      'Explore '
      'The '
      'Universe',
      style: AppStyles.white48black,
    ),
  );
}
