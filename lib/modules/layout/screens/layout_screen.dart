import 'package:flutter/material.dart';
import 'package:islami_app/core/app_color.dart';
import 'package:islami_app/modules/layout/screens/hadeth_screen.dart';
import 'package:islami_app/modules/layout/screens/quran_screen.dart';
import 'package:islami_app/modules/layout/screens/radio_screen.dart';
import 'package:islami_app/modules/layout/screens/sala_screen.dart';
import 'package:islami_app/modules/layout/screens/sepha_screen.dart';

class LayoutScreen extends StatefulWidget {
  const LayoutScreen({super.key});
  static const String routeName = '/layout';

  @override
  State<LayoutScreen> createState() => _LayoutScreenState();
}

class _LayoutScreenState extends State<LayoutScreen> {
  int index = 0;
  List<Widget> screens = [
    QuranScreen(),
    SephaScreen(),
    HadethScreen(),
    SalaScreen(),
    RadioScreen(),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: screens[index],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: index,
        onTap: (value) {
          index = value;
          setState(() {});
        },
        backgroundColor: AppColor.gold,
        type: BottomNavigationBarType.fixed,
        fixedColor: AppColor.white,
        showSelectedLabels: true,
        showUnselectedLabels: false,
        selectedIconTheme: IconThemeData(color: AppColor.white),
        selectedLabelStyle: TextStyle(color: Colors.white),
        items: [
          getItemNav(lable: 'Quran', image: 'assets/icons/ic_quran.png'),
          getItemNav(lable: 'Hadeth', image: 'assets/icons/ic_hadeth.png'),
          getItemNav(lable: 'Sepha', image: 'assets/icons/ic_sepha.png'),
          getItemNav(lable: 'Radio', image: 'assets/icons/ic_radio.png'),
          getItemNav(lable: 'Sala', image: 'assets/icons/ic_time.png'),
        ],
      ),
    );
  }

  BottomNavigationBarItem getItemNav({
    required String lable,
    required String image,
  }) {
    return BottomNavigationBarItem(
      icon: Image.asset(image, width: 40),
      label: lable,
      activeIcon: Container(
        padding: EdgeInsets.symmetric(horizontal: 12, vertical: 3),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24),
          color: AppColor.black.withValues(alpha: 0.6),
        ),
        child: Image.asset(image, width: 35, color: AppColor.white),
      ),
    );
  }
}
