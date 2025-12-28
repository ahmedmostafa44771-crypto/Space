import 'package:flutter/material.dart';
import 'package:space/home_screen/scren2.dart';
import 'package:space/details/scren3.dart';
import 'package:space/ui/utils/app_routes.dart';
import 'package:space/ui/utils/colors.dart';

import 'ui/screens/scren1.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      themeMode: ThemeMode.dark,
      darkTheme: ThemeData(scaffoldBackgroundColor: AppColors.black,
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            padding: EdgeInsets.all(16),
            backgroundColor: AppColors.red,
            foregroundColor: AppColors.white,
            iconColor: AppColors.white,
            iconSize: 22,
          )
        )
      ),
      initialRoute: AppRoutes.loginRoute,
      routes: {
        AppRoutes.loginRoute: (context) => const login(),
        AppRoutes.homeRoute: (context) => HomeScreen(),
        AppRoutes.planetDetailsRoute :(context)=>PlanetDetails(),
      },

    );
  }
}
