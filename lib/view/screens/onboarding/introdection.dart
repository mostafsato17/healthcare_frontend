import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:good_will/Controller/otherController/introdection_controller.dart';
import 'package:good_will/view/widgets/onboarding_widgets/bottom.dart';
import 'package:good_will/view/widgets/onboarding_widgets/info.dart';
import 'package:good_will/view/widgets/onboarding_widgets/points.dart';

class Introdectionpage extends StatelessWidget {
  const Introdectionpage({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(introcontrollerimp()); 
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [ 
            GetBuilder<introcontrollerimp>( 
              builder: (controller) {
                return GestureDetector(
                  onTap: () => controller.Skip(),
                  child: Align(
                    alignment: Alignment(0.8, 0.0),
                    child: Text(
                      'Skip',
                      style: TextStyle(color: Color(0xffA1A8B0), fontSize: 16),
                    ),
                  ),
                );
              },
            ),
            introinform(),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 25),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [intropoints(), introbuttom()],
              ),
            ),
            // SizedBox(height: 50,),
          ],
        ),
      ),
    );
  }
}
