import 'package:flutter/material.dart';

import 'ui/screens/scren1.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      routes: {login.routeName: (context) => const login()},
      initialRoute: login.routeName,
    );
  }
}
