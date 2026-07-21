import 'package:flutter/material.dart';
import 'package:islami_app/modules/layout/screens/layout_screen.dart';
import 'package:islami_app/modules/splash/screens/splash_screen.dart';

void main() {
  runApp(QuranApp());
}

class QuranApp extends StatelessWidget {
  const QuranApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      routes: {
        SplashScreen.routeName: (_) => SplashScreen(),
        LayoutScreen.routeName : (_) => LayoutScreen(),
        
      },
    );
  }
}
