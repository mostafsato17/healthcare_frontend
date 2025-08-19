import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:good_will/Controller/authController/signup_controller.dart';
import 'package:good_will/Core/Shared/textField.dart';
import 'package:good_will/view/screens/onboarding/onboarding_screen.dart';
import 'package:good_will/view/widgets/onboarding_widgets/login_buttom_widget.dart';

class SignUpScreen extends StatelessWidget {
  const SignUpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(signupcontrollertemp());
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios, color: Colors.black),
          onPressed: () {
            Get.back();
          },
        ),
        title: Text(
          'Sign Up',
          style: TextStyle(
            color: Colors.black,
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(24.0),
          child: GetBuilder<signupcontrollertemp>(
            builder: (controller) {
              return Form(
                key: controller.formKey,
                child: Column(
                  children: [
                    SizedBox(height: 40),

                    TextfieldDefault(
                      controller: controller.username, 
                      hintText: 'Enter your name',
                      icon: Icons.person_outline,
                      isPasswordText: false,
                      isPasswordShow: false,
                      validator: controller.validateUsername,
                    ),

                    SizedBox(height: 20),

                    TextfieldDefault(
                      controller: controller.email,//mostafa@gmail.com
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

                    // Container(
                    //   decoration: BoxDecoration(
                    //     borderRadius: BorderRadius.circular(12),
                    //     border: Border.all(color: Color(0xFFE5E5E5)),
                    //     color: Colors.white,
                    //   ),
                    //   child: TextField(
                    //     controller: controller.password,
                    //     obscureText: !controller.isshowtemp,
                    //     decoration: InputDecoration(
                    //       hintText: 'Enter your password',
                    //       hintStyle: TextStyle(
                    //         color: Color(0xFFAAAAAA),
                    //         fontSize: 16,
                    //       ),
                    //       prefixIcon: Icon(
                    //         Icons.lock_outline,
                    //         color: Color(0xFFAAAAAA),
                    //         size: 20,
                    //       ),

                    //       suffixIcon: IconButton(
                    //         icon: Icon(
                    //           controller.isshowtemp
                    //               ? Icons.visibility
                    //               : Icons.visibility_off,
                    //           color: Color(0xFFAAAAAA),
                    //           size: 20,
                    //         ),
                    //         onPressed: () {
                    //           controller.isshoww();
                    //         },
                    //       ),

                    //       border: InputBorder.none,
                    //       contentPadding: EdgeInsets.symmetric(
                    //         horizontal: 16,
                    //         vertical: 16,
                    //       ),
                    //     ),
                    //   ),
                    // ),
                    SizedBox(height: 24),

                    Row(
                      children: [
                        Checkbox(
                          activeColor: Color(0xff407CE2),
                          value: controller.isChecked,
                          onChanged: controller.toggleCheckbox,
                        ),
                        Expanded(
                          child: RichText(
                            text: TextSpan(
                              text: 'I agree to the healthcare ',
                              style: TextStyle(
                                color: Colors.black,
                                fontSize: 14,
                              ),
                              children: [
                                TextSpan(
                                  text: 'Terms of Service',
                                  style: TextStyle(
                                    color: Color(0xFF4A90E2),
                                    decoration: TextDecoration.underline,
                                  ),
                                ),
                                TextSpan(text: ' and '),
                                TextSpan(
                                  text: 'Privacy Policy',
                                  style: TextStyle(
                                    color: Color(0xFF4A90E2),
                                    decoration: TextDecoration.underline,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),

                    Spacer(),
                    LoginButtomWidget(
                      name: 'Sign up',
                      isLogin: true,
                      onTap:
                          controller.isChecked
                              ? controller.signup
                              : controller.Nothing,
                      opacity: controller.isChecked ? 1 : 0.5,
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
                            controller.gotologin();
                          },
                          child: Text(
                            'Sign In',
                            style: TextStyle(
                              color: Color(0xff407CE2),
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),

                    SizedBox(height: 24),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
