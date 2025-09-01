import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:good_will/test2.dart';
import 'package:good_will/test3.dart';
import 'package:toastification/toastification.dart';
import 'package:good_will/Core/Class/crud.dart';
// import 'package:good_will/Core/Constant/Dimensions.dart';
import 'package:good_will/Core/services/servises.dart';
import 'package:good_will/routes.dart';
// The following imports were unused and removed to satisfy lints.
// import 'package:good_will/Core/Constant/Dimensions.dart';
// import 'package:good_will/test2.dart';
// import 'package:good_will/view/screens/Auth/signup.dart';
// import 'package:good_will/view/screens/Home/Main/home_page.dart';
// import 'package:good_will/view/screens/Home/Pharmacy/Check_out.dart';
// import 'package:good_will/view/screens/Home/Pharmacy/Pharmacy_product.dart';
// import 'package:good_will/view/screens/Home/Pharmacy/Pharmacy_screen.dart';
// import 'package:good_will/view/screens/Home/Pharmacy/all_products_screen.dart';
// import 'package:good_will/view/screens/Home/Secend/ambilance_screen.dart';
// import 'package:good_will/view/screens/onboarding/introdection.dart';
// import 'package:good_will/view/widgets/home_widgets/bottomappbar_widget.dart';
// import '../view/screens/Auth/login.dart';
// import 'view/screens/Home/Secend/doctor_detail_screen.dart';
// import 'view/screens/Home/Main/notification_screen.dart';
// import 'view/screens/Home/Profile/profile_screen.dart';
// import 'view/screens/Home/Main/reports_screen.dart';
// import 'view/screens/Home/Secend/top_doctors_screen.dart';
// import 'package:good_will/test.dart';
// import 'view/screens/Home/Secend/home_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initservice();
  Get.put(Crud());
  runApp(HealthcareApp());
}

class HealthcareApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Healthcare App',
      theme: ThemeData(
        scaffoldBackgroundColor: Colors.white,
        fontFamily: "Poppins",
      ),
      getPages: getroutes,
      // home: NotificationCard(),
      debugShowCheckedModeBanner: false,
      builder: (context, child) {
        return ToastificationWrapper(
          child: ToastificationConfigProvider(
            config: const ToastificationConfig(
              alignment: Alignment.bottomCenter,
              animationDuration: Duration(milliseconds: 250),
              itemWidth: 360,
            ),
            child: child!,
          ),
        );
      },
    );
  }
}
