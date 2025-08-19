// import 'package:good_will/Core/Middleware/Mymiddleware.dart';
import 'package:good_will/Core/Constant/approutes.dart';
import 'package:good_will/Core/Middleware/Mymiddleware.dart';
import 'package:get/get.dart';
import 'package:good_will/view/screens/Home/Secend/home_screen.dart';
import 'package:good_will/view/screens/onboarding/introdection.dart';
import 'package:good_will/view/screens/onboarding/onboarding_screen.dart';

List<GetPage<dynamic>>? getroutes = [
  GetPage(
    name: "/",
    page: () => Introdectionpage(), 
    middlewares: [Mymiddleware()],
  ),
  GetPage(name: Approutes.Homescreen, page: () => Homescreen()),
  GetPage(name: Approutes.onboarding, page: () => OnboardingScreen()),
  GetPage(name: Approutes.intro, page: () => Introdectionpage()),
];
