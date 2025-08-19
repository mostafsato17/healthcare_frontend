import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:good_will/view/screens/Auth/login.dart';
import 'package:good_will/view/screens/Auth/signup.dart';
import 'package:good_will/view/widgets/onboarding_widgets/login_buttom_widget.dart';
import 'package:lottie/lottie.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Align(
        alignment: Alignment.center,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset('assets/images/Vector.png', width: 150),
            // Lottie.asset('assets/lotties/trailt loading update.json', height: 150),
            SizedBox(height: 8),
            Text(
              'Healthcare',
              style: TextStyle(
                color: Color(0xff223A6A),
                fontSize: 25,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 25),
            Text(
              'Let’s get started!',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            Text(
              "Login to Stay healthy and fit",
              style: TextStyle(
                color: Colors.grey.shade500,
                fontSize: 16,
                fontWeight: FontWeight.normal,
              ),
            ),
            SizedBox(height: 26),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 110),
              child: LoginButtomWidget(
                name: 'Login',
                isLogin: true,
                onTap: () {
                  Get.to(
                    SignInScreen(),
                    transition: Transition.rightToLeft,
                    duration: Duration(milliseconds: 300),
                  );
                },
                opacity: 1,
              ),
            ),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 110),
              child: LoginButtomWidget(
                name: 'Sign Up',
                isLogin: false,
                onTap: () {
                  Get.to(
                    SignUpScreen(),
                    transition: Transition.rightToLeft,
                    duration: Duration(milliseconds: 300),
                  );
                },
                opacity: 1,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
