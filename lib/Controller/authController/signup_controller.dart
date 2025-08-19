import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:good_will/Core/Class/StatutsRequest.dart';
import 'package:good_will/Core/Functions/handlingdata.dart';
import 'package:good_will/Data/Datasource/remote/authData/sign_up_data.dart';
import 'package:good_will/view/screens/Home/Main/home_page.dart';
import 'package:good_will/view/screens/Home/Secend/home_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../view/screens/Auth/login.dart';

abstract class signiupontroller extends GetxController {
  signup();
  gotologin();
  isshoww();
  gotocheckcode();
  toggleCheckbox(bool? value);
  Nothing();
}

class signupcontrollertemp extends signiupontroller {
  late TextEditingController username;
  late TextEditingController email;
  late TextEditingController password;
  final formKey = GlobalKey<FormState>();

  late bool pic;
  late bool num;
  bool isChecked = false;
  bool boxValue = false;
  bool isshowtemp = true;
  SignUpData signUpData = SignUpData(Get.find());
  List user = [];

  StatutsRequest statutsRequest = StatutsRequest.none;

  @override
  gotologin() {
    dispose(); 
    Get.to(SignInScreen());
  }

  @override
  signup() async {
     if (!validateForm()) return;
    statutsRequest = StatutsRequest.loading;
    final prefs = await SharedPreferences.getInstance();
    update();
    var response = await signUpData.Postdata(
      username.text,
      email.text,
      password.text,
    );
    print("==========================$response");
    statutsRequest = handlingdata(response);

    if (StatutsRequest.success == statutsRequest) {
      if (response != null /*response["status"] == "success"*/ ) {
        await prefs.setString("step", "2");
        await prefs.setInt("id", response['id']);
        await prefs.setString("username", response['username']);
        await prefs.setString("email", response['email']);
        await prefs.setString("photo", response['user_photo']); 
        await prefs.setInt("heart", response['heart_rate']);
        await prefs.setInt("caleories", response['caleories']);
        await prefs.setInt("weight", response['weight']);
        await prefs.setString("blood", response['blood']);

        print("================log in success ===============");
        user.add(response);

        Get.to(Homescreen());
      } else {
        print("==================== failed ====================");
        statutsRequest = StatutsRequest.failure;
      }
    } else {
      print(
        "==================== StatutsRequest is failed ====================",
      );
    }

    update();
  }

  @override
  void onInit() {
    username = TextEditingController();
    email = TextEditingController();
    password = TextEditingController();
    pic = false;
    num = false;
    super.onInit();
  }

  @override
  void dispose() { 
    username.dispose();
    email.dispose();
    password.dispose();
    super.dispose();
  }

  @override
  gotocheckcode() {}

  @override
  isshoww() {
    isshowtemp = !isshowtemp;
    update();
  }

  String? validateUsername(String? value) {
    if (value == null || value.isEmpty) {
      return "Username is required";
    }
    if (value.length < 3) {
      return "Username must be at least 3 characters";
    }
    return null;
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

  @override
  void signUpCondition(bool Numbers, bool Picture) {
    (Picture == false && Numbers == true)
        ? Get.dialog(
          Dialog(
            child: Container(
              padding: EdgeInsets.all(20),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SizedBox(height: 16),
                  Text("Error!", style: TextStyle(fontSize: 18)),
                  SizedBox(height: 8),
                  Text("The Password Is To Short !."),
                  SizedBox(height: 24),
                  ElevatedButton(
                    onPressed: () => Get.back(),
                    child: Text("OK"),
                  ),
                ],
              ),
            ),
          ),
        )
        : (Picture == true && Numbers == false)
        ? Get.dialog(
          Dialog(
            child: Container(
              padding: EdgeInsets.all(20),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SizedBox(height: 16),
                  Text("Error!", style: TextStyle(fontSize: 18)),
                  SizedBox(height: 8),
                  Text("The Password Dosen't Contain Numbers !"),
                  SizedBox(height: 24),
                  ElevatedButton(
                    onPressed: () => Get.back(),
                    child: Text("OK"),
                  ),
                ],
              ),
            ),
          ),
        )
        : (Picture == false && Numbers == false)
        ? Dialog(
          child: Container(
            padding: EdgeInsets.all(20),
            decoration: BoxDecoration(borderRadius: BorderRadius.circular(16)),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                SizedBox(height: 16),
                Text("Error!", style: TextStyle(fontSize: 18)),
                SizedBox(height: 8),
                Text(
                  "Rewrite The Password To Have Numbers And Longer Then 6 Letters.",
                ),
                SizedBox(height: 24),
                ElevatedButton(onPressed: () => Get.back(), child: Text("OK")),
              ],
            ),
          ),
        )
        : null;
    update();
  }

  void toggleCheckbox(bool? value) {
    isChecked = value!;
    update();
  }

  @override
  Nothing() {}
}
