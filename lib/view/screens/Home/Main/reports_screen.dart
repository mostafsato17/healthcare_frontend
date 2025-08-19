import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:good_will/Controller/screenController/profile_controller.dart';
import 'package:good_will/Core/Constant/Dimensions.dart';
import 'package:lottie/lottie.dart';
import '../Secend/home_screen.dart';
import 'notification_screen.dart';
import '../Profile/profile_screen.dart';

class ReportsScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    Get.put(ProfileControllerTemp());

    return Scaffold(
      body: GetBuilder<ProfileControllerTemp>(
        builder: (controller) {
          return Column(
            children: [
              Container(
                margin: EdgeInsets.only(top: 65, bottom: 20),
                height: 131,
                width: (GetWidth * 300) / 360,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: Color(0xffdbe6f9),
                ),
                child: Padding(
                  padding: EdgeInsets.all(20),
                  child: Row(
                    children: [
                      Column(
                        children: [
                          Text(
                            "Heart rate",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                          Expanded(
                            child: SingleChildScrollView(
                              child: Text(
                                controller.heart.toString(),
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 56,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(width: 20),
                      Lottie.asset(
                        'assets/lotties/X3aJMfDAkr.json',
                        height: 150,
                      ),
                    ],
                  ),
                ),
              ),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Container(
                    height: 145,
                    width: (GetWidth * 139) / 360,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: Color(0xffdfc5cf),
                    ),
                    child: Padding(
                      padding: EdgeInsets.all(20),
                      child: Column( 
                        mainAxisAlignment: MainAxisAlignment.spaceAround,

                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(Icons.bloodtype, color: Color(0xff9C4A6B)),
                          Text(
                            "Blood Group",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 14,
                            ),
                          ),
                          Text(
                            controller.blood,
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 30,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Container(
                    height: 145,
                    width: (GetWidth * 139) / 360,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: Color(0xfffbf0dc),
                    ),
                    child: Padding(
                      padding: EdgeInsets.all(20),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(Icons.fitness_center, color: Color(0xffD2B47D)),
                          Text(
                            "Weight",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 14,
                            ),
                          ),
                          Text(
                            "${controller.caleories.toString()}lbs",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 30,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 20),
              Align(
                alignment: Alignment(-0.8, 0),
                child: Text(
                  "Latest report",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
              ),

              Container(
                margin: EdgeInsets.symmetric(vertical: 25),
                padding: EdgeInsets.symmetric(horizontal: 10),
                height: 67,
                width: (GetWidth * 300) / 360,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: Color(0xffe9e9e9)),
                ),
                child: Row(
                  children: [
                    Container(
                      margin: EdgeInsets.only(right: 12),
                      height: 54,
                      width: 54,

                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        color: Color(0xffe8efff),
                      ),
                      child: Icon(
                        Icons.battery_0_bar,
                        color: Color(0xff407ce2),
                      ),
                    ),
                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "General  report",
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        Text(
                          "Jul 10, 2023",
                          style: TextStyle(color: Colors.grey),
                        ),
                      ],
                    ),
                    Spacer(),
                    Align(
                      alignment: Alignment(1.0, -0.5),
                      child: Icon(Icons.more_horiz),
                    ),
                  ],
                ),
              ),
            ],
            // ),
          );
        },
      ),
    );
  }
}
