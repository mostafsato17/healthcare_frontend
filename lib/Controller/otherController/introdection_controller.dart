import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:good_will/Core/services/servises.dart';
import 'package:good_will/Data/Datasource/static/static.dart';
import 'package:good_will/view/screens/Home/Secend/home_screen.dart';
import 'package:good_will/view/screens/onboarding/onboarding_screen.dart';

abstract class introcontroller extends GetxController {
  Next();
  Skip();
  onPageChange(int index);
}

class introcontrollerimp extends introcontroller {
  late PageController PageControllera;
  int current = 0;
  Myservicec myservicec = Get.find();

  @override
  Next() {
    current++;
    if (current > intropages.length - 1) {
      myservicec.sharedd.setString("step", "1");
      Get.to(
        OnboardingScreen(),
        transition: Transition.fade,
        duration: Duration(milliseconds: 300),
      );
    } else {
      PageControllera.animateToPage(
        current,
        duration: Duration(milliseconds: 900),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  onPageChange(int index) {
    current = index;
    update();
  }

  @override
  void onInit() {
    super.onInit();
    PageControllera = PageController();
  }

  @override
  Skip() {
    myservicec.sharedd.setString("step", "1");
    Get.off(
      OnboardingScreen(),
      transition: Transition.fade,
      duration: Duration(milliseconds: 300),
    );
  }
}
