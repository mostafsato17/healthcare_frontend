import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:good_will/Core/Class/StatutsRequest.dart';
import 'package:good_will/Core/Functions/handlingdata.dart';
import 'package:good_will/Data/Datasource/remote/authData/log_in_data.dart';
import 'package:good_will/Data/Datasource/remote/authData/sign_up_data.dart';
import 'package:good_will/view/screens/Home/Main/home_page.dart';
import '../../../view/screens/Auth/signup.dart';
import '../../view/screens/Home/Secend/home_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

abstract class logincontroller extends GetxController {
  login();
  gotosignin();
  isshoww();
}

class logincontrollertemp extends logincontroller {
  Logindata logindata = Logindata(Get.find());
  late TextEditingController email;
  late TextEditingController password;
  bool isshowtemp = true;
  final formKey = GlobalKey<FormState>();

  StatutsRequest statutsRequest = StatutsRequest.none;
  List user = [];

  @override
  gotosignin() {
    dispose();
    Get.to(SignUpScreen());
  }

  @override
  isshoww() {
    isshowtemp = !isshowtemp; 
    update();
  }

  @override 
  login() async {
    if (!validateForm()) return;
    final prefs = await SharedPreferences.getInstance();
    statutsRequest = StatutsRequest.loading;
    update();
    var response = await logindata.Postdata(email.text, password.text);
    print("==========================$response");
    statutsRequest = handlingdata(response); //////////////// changes |
    if (StatutsRequest.success == statutsRequest) {
      if ( /*StatutsRequest.success==statutsRequest &&response != null*/ StatutsRequest
                  .success ==
              statutsRequest &&
          response != null) {
        await prefs.setString("step", "2"); //srbasi@gmail.com 123456
        await prefs.setInt("id", response['id']);
        await prefs.setString("username", response['username']); 
        await prefs.setString("email", response['email']);
           await prefs.setString("photo", response['user_photo']) ?? '';
        await prefs.setInt("heart", response['heart_rate']); 
        await prefs.setInt("caleories", response['caleories']);
        await prefs.setInt("weight", response['weight']);
        await prefs.setString("blood", response['blood']);
        // int? id = prefs.getInt("id");
        // String? username = prefs.getString("username");
        // String? email = prefs.getString("email");
        // print('*************$id ********* $username ********** $email');
        print("================log in success ===============");
        user.add(response);
        Get.to(Homescreen());
      } else {
        statutsRequest = StatutsRequest.failure;
      }
    }
    update();
  }

  @override
  void onInit() {
    // FirebaseMessaging.instance.getToken().then((value) {
    //   String? token = value;
    //   print(value);
    // });
    email = TextEditingController();
    password = TextEditingController();

    super.onInit();
  }

  @override
  void dispose() {
    email.dispose();
    password.dispose();
    super.dispose();
  }

  String? validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return "Email is required";
    }
    if (!GetUtils.isEmail(value)) {
      return "Enter a valid email";
    }
    return null;
  }

  String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return "Password is required";
    }
    if (value.length < 6) {
      return "Password must be at least 6 characters";
    }
    return null;
  }

  bool validateForm() {
    return formKey.currentState?.validate() ?? false;
  }
}
