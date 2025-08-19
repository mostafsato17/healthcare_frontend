import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:good_will/Controller/authController/login_controller.dart';
import 'package:good_will/Core/Shared/textField.dart';
import 'package:good_will/view/screens/onboarding/onboarding_screen.dart';

class SignInScreen extends StatelessWidget {
  const SignInScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(logincontrollertemp());
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios, color: Colors.black),
          onPressed: () {
            Get.back(
              // OnboardingScreen(),
              // transition: Transition.leftToRightWithFade,
              // duration: Duration(milliseconds: 300),
            );
          },
        ),
        title: Text(
          'Sign In',
          style: TextStyle(
            color: Colors.black,
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: true,
      ),
      body: GetBuilder<logincontrollertemp>( 
        builder: (controller) {
          return SafeArea(
            child: Padding(
              padding: EdgeInsets.all(24.0),
              child: Form(
                key: controller.formKey,
                child: Column(
                  children: [
                    SizedBox(height: 40),

                    TextfieldDefault( 
                      controller: controller.email,//srbasi@gmail.com 123456
                      hintText: 'Enter your email',
                      icon: Icons.email_outlined,
                      isPasswordText: false,
                      isPasswordShow: false,
                      validator: controller.validateEmail,
                    ),

                    SizedBox(height: 20),

                    TextfieldDefault(
                      controller: controller.password,
                      hintText: 'Enter your password',
                      icon: Icons.lock_outline,
                      isPasswordText: true,
                      isPasswordShow: !controller.isshowtemp,
                      funcPassword: () {
                        controller.isshoww();
                      },
                      validator: controller.validatePassword,
                    ),

                    SizedBox(height: 16),

                    Align(
                      alignment: Alignment.centerRight,
                      child: GestureDetector(
                        onTap: () {},
                        child: Text(
                          'Forgot password?',
                          style: TextStyle(
                            color: Color(0xFF4A90E2),
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ),

                    SizedBox(height: 40),

                    Container(
                      width: double.infinity,
                      height: 56,
                      child: ElevatedButton(
                        onPressed: () {
                          controller.login();
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Color(0xFF4A90E2),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(28),
                          ),
                          elevation: 0,
                        ),
                        child: Text(
                          'Sign In',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),

                    SizedBox(height: 16),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "Don't have an account? ",
                          style: TextStyle(color: Colors.black, fontSize: 14),
                        ),
                        GestureDetector(
                          onTap: () {
                            controller.gotosignin();
                          },
                          child: Text(
                            'Sign up',
                            style: TextStyle(
                              color: Color(0xFF4A90E2),
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),

                    SizedBox(height: 40),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}



// class SignInScreen extends StatefulWidget {
//   final VoidCallback onSwitchToSignUp;

//   SignInScreen({required this.onSwitchToSignUp});

//   @override
//   _SignInScreenState createState() => _SignInScreenState();
// }

// class _SignInScreenState extends State<SignInScreen> {
//   final _emailController = TextEditingController();
//   final _passwordController = TextEditingController();
//   bool _isPasswordVisible = false;

//   @override
//   Widget build(BuildContext context) {
   
//   }
// }
