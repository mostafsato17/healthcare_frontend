import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:good_will/view/screens/Home/Main/home_page.dart';
import 'package:good_will/view/screens/Home/Main/notification_screen.dart';
import 'package:good_will/view/screens/Home/Profile/profile_screen.dart';
import 'package:good_will/view/screens/Home/Main/reports_screen.dart';

abstract class BottomappbarController extends GetxController {
  changepage(int value);
}

class BottomappbarControllertemp extends BottomappbarController { 
  int current = 0;

  List<Widget> pages = [
    const HomePage(),
    ReportsScreen(),
    NotificationScreen(),
    ProfileScreen(),
  ];

  List<String> pagesName = const ['Home', 'Reports', 'Notification', 'Profile'];

  List<String> pageicons_Active = const [
    'assets/images/Home_blue.svg',
    'assets/images/reports_blue.svg',
    'assets/images/notification_blue.svg',
    'assets/images/Profile_blue.svg',
  ];
  List<String> pageicons_disActive = const [
    'assets/images/Home.svg',
    'assets/images/reports.svg',
    'assets/images/notification.svg',
    'assets/images/Profile.svg',
  ];

  @override
  changepage(int value) {
    current = value;
    update();
  }
}
