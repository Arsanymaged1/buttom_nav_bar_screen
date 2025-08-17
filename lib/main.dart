import 'package:flutter/material.dart';

import 'buttom_nav_bar/buttom_nav_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      home: ButtomNavPage(),
    );
  }
}
