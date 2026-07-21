import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:islami_app/core/app_color.dart';
import 'package:islami_app/modules/layout/screens/layout_screen.dart';

class SplashScreen extends StatefulWidget {
    const SplashScreen({super.key});
  static const String routeName = '/';

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}


class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(Duration(seconds: 4), () {
      if (!mounted) return;
      Navigator.pushNamedAndRemoveUntil(
        context,
        LayoutScreen.routeName,
        (route) => false,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.black,
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Expanded(
              child: ZoomIn(
                delay: Duration(milliseconds: 600),
                child: Center(child: Image.asset('assets/logo/logoapp.png')),
              ),
            ),
            FadeInUp(
              delay: Duration(milliseconds: 600),
              child: Center(
                child: Image.asset(
                  'assets/logo/logoroute.png',
                  width: MediaQuery.of(context).size.width * 0.5,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
