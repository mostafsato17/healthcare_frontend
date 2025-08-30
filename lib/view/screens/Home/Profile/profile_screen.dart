import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:good_will/Controller/screenController/profile_controller.dart';
import 'package:good_will/Core/Constant/Dimensions.dart';
import 'package:good_will/Core/Shared/appbar_with_name.dart';
import 'package:good_will/view/screens/Home/Profile/Payment_method_screen.dart';
import 'package:good_will/view/screens/Home/Profile/edit_profile_screen.dart';
import 'package:good_will/view/screens/Home/Profile/faq_screen.dart';
import 'package:good_will/view/screens/Home/Profile/my_saved_screen.dart';
import 'package:good_will/view/screens/onboarding/onboarding_screen.dart';
import 'package:good_will/view/widgets/userprofile_deatils_widget.dart';
import 'package:good_will/view/widgets/userprofile_longcard.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ProfileScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    Get.put(ProfileControllerTemp());
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        actions: [
          PopupMenuButton<String>(
            onSelected: (value) {
              if (value == 'edit') {
                Get.to(() => EditProfileScreen());
              }
            },
            itemBuilder:
                (context) => [
                  PopupMenuItem<String>(
                    value: 'edit',
                    child: Text('Edit profile'),
                  ),
                ],
          ),
        ],
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20),
        child: Center(
          child: GetBuilder<ProfileControllerTemp>(
            builder: (controller) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SizedBox(height: 30),
                  CircleAvatar(
                    radius: 40,
                    backgroundImage: NetworkImage(
                      'http://10.0.2.2:8000/storage/${controller.image}',
                    ),
                  ),
                  SizedBox(height: 10),
                  Text(
                    controller.name,
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      UserprofileDeatilsWidget(
                        categorie: 'bpm',
                        number: controller.heart.toString(),
                        name: 'Heart rate',
                        icon: '1.png',
                      ),
                      Container(height: 44, width: 1, color: Color(0xffE6EEFB)),
                      UserprofileDeatilsWidget(
                        categorie: 'cal',
                        number: controller.caleories.toString(),
                        name: 'Calories',
                        icon: '3.png',
                      ),
                      Container(height: 44, width: 1, color: Color(0xffE6EEFB)),
                      UserprofileDeatilsWidget(
                        categorie: 'lbs',
                        number: controller.weight.toString(),
                        name: 'Weight',
                        icon: '2.png',
                      ),
                    ],
                  ),
                  Container(
                    margin: EdgeInsets.only(top: 15),
                    height: 350,
                    width: GetWidth,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        UserprofileLongcard(
                          onTap: () => Get.to(MySavedScreen()),
                          icon: Icons.favorite_outline,
                          name: 'My Saved',
                        ),
                        Container(
                          height: 1,
                          width: 320,
                          color: Color(0xffE6EEFB),
                        ),
                        UserprofileLongcard(
                          icon: Icons.calendar_today_outlined,
                          name: 'Appointmnet',
                        ),
                        Container(
                          height: 1,
                          width: 320,
                          color: Color(0xffE6EEFB),
                        ),
                        UserprofileLongcard(
                          onTap: () => Get.to(PaymentMethodScreen()),
                          icon: Icons.payment_outlined,
                          name: 'Payment Method',
                        ),
                        Container(
                          height: 1,
                          width: 320,
                          color: Color(0xffE6EEFB),
                        ),
                        UserprofileLongcard(
                          onTap: () => Get.to(FAQPage()),
                          icon: Icons.help_outline,
                          name: 'FAQs',
                        ),
                        Container(
                          height: 1,
                          width: 320,
                          color: Color(0xffE6EEFB),
                        ),
                        UserprofileLongcard(
                          icon: Icons.logout_outlined,
                          name: 'Logout',
                          onTap: () async {
                            final prefs = await SharedPreferences.getInstance();
                            await prefs.setString("step", "1");
                            Get.off(OnboardingScreen());
                          },
                        ),
                      ],
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
