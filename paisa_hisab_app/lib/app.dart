import 'package:flutter/material.dart';
import 'package:paisa_hisab_app/pages/splash_page.dart';
import 'package:paisa_hisab_app/theme/theme_data.dart';

class my_widget extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: getApplicationTheme(),
      home: SplashPage(),
    );
  }
}