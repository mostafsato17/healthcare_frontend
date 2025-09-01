import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:good_will/Controller/screenController/doctor_details_controller.dart';
import 'package:good_will/Controller/screenController/top_doctor_controller.dart';
import 'package:good_will/Core/Shared/appbar_with_name.dart';
import 'package:good_will/view/screens/Home/Secend/doctor_detail_screen.dart';
import 'package:good_will/view/screens/Home/Secend/home_screen.dart';
import 'package:good_will/view/widgets/home_widgets/TopDoctor/Doctor_card_widget.dart';

class TopDoctorsScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    Get.put(TopDoctorControllerTemp());
    DoctorDetailsControllerTemp controllerDeatils = Get.put(
      DoctorDetailsControllerTemp(),
    );

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppbarWithName(name: 'Top Doctors'),
      body: GetBuilder<TopDoctorControllerTemp>(
        builder: (controller) {
          return Padding(
            padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            child: ListView.separated(
              separatorBuilder: (BuildContext context, int index) {
                return SizedBox(height: 20);
              },
              itemCount: controller.topDoctors.length,
              itemBuilder: (context, index) {
                return GestureDetector(
                  onTap: () {
                    print(controller.topDoctors[index]['id'].toString());
                    print("---------------------------------");
                    controllerDeatils.loadDoctorDetails(
                      controller.topDoctors[index]['id'].toString(),
                    );
                    print(controller.topDoctors[index]['id'].toString());
                    print("---------------------------------");
                    controllerDeatils.getData(
                      controller.topDoctors[index]['id'].toString(),
                    );
                    Get.to(
                      DoctorDetailScreen(
                        doctorId: controller.topDoctors[index]['id'],
                      ),
                    );
                  },
                  child: DoctorCardWidget(
                    name: controller.topDoctors[index]['doctor_name'],
                    spec: controller.topDoctors[index]['specialty'],
                    rating: controller.topDoctors[index]['rating'],
                    location: controller.topDoctors[index]['location'],
                    image: controller.topDoctors[index]['doctor_photo'],
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
