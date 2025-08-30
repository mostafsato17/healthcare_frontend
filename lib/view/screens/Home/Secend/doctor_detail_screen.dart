import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:good_will/Controller/screenController/doctor_details_controller.dart';
import 'package:good_will/Core/Class/StatutsRequest.dart';
import 'package:good_will/Core/Constant/appcolor.dart';
import 'package:good_will/Core/Shared/appbar_with_name.dart';
import 'package:good_will/view/screens/Home/Secend/top_doctors_screen.dart';
import 'package:good_will/view/widgets/doctor_deatils_HouresFree_widget.dart';
import 'package:good_will/view/widgets/doctor_deatils_days_widget.dart';

class DoctorDetailScreen extends StatelessWidget {
  const DoctorDetailScreen({Key? key});
  @override
  Widget build(BuildContext context) {
    Get.put(DoctorDetailsControllerTemp());
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppbarWithName(name: 'Doctor Detail'),

      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 30),
        child: GetBuilder<DoctorDetailsControllerTemp>(
          builder: (controller) {
            if (controller.statutsRequest == StatutsRequest.loading) {
              return Center(child: CircularProgressIndicator());
            }

            if (controller.doctorDetails.isEmpty) {
              return Center(child: Text("No doctor details found"));
            }
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(10),

                      child: Image.network(
                        controller.doctorDetails[0]['doctor_photo'],
                        width: 100,
                        height: 100,
                        fit: BoxFit.cover,
                        loadingBuilder: (context, child, loadingProgress) {
                          if (loadingProgress == null) return child;
                          return SizedBox(
                            width: 55,
                            height: 53,
                            child: Center(
                              child: CircularProgressIndicator(strokeWidth: 2),
                            ),
                          );
                        },
                        errorBuilder: (context, error, stackTrace) {
                          return Icon(Icons.broken_image, size: 55);
                        },
                      ),
                    ),
                    SizedBox(width: 20),

                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        SizedBox(),
                        Text(
                          controller.doctorDetails[0]['doctor_name'],

                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                          ),
                        ),
                        Text(
                          controller.doctorDetails[0]['specialty'],

                          style: TextStyle(
                            fontWeight: FontWeight.normal,
                            color: Colors.grey,
                            fontSize: 15,
                          ),
                        ),
                        Container(
                          height: 18,
                          width: 40,
                          color: Color(0xffdfe9fa),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              Icon(Icons.star, color: Appcolor.Blue, size: 15),
                              Text(
                                controller.doctorDetails[0]['rating']
                                    .toStringAsFixed(1),
                                style: TextStyle(
                                  color: Appcolor.Blue,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                        ),

                        Row(
                          children: [
                            Icon(
                              Icons.location_on,
                              size: 15,
                              color: Colors.grey,
                            ),
                            Text(
                              "800m away",

                              style: TextStyle(
                                fontWeight: FontWeight.normal,
                                color: Colors.grey,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(),
                      ],
                    ),
                  ],
                ),
                SizedBox(height: 24),

                Text(
                  'About',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 8),
                Text(
                  'Lorem ipsum dolor sit amet, consectetur adipi elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. Ut enim ad minim veniam...',
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey[600],
                    height: 1.5,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  'Read more',
                  style: TextStyle(
                    fontSize: 14,
                    color: Appcolor.Blue,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                DoctorDeatilsDaysWidget(),
                DoctorDeatilsHouresfreeWidget(),
                SizedBox(height: 35),
                Container(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Appcolor.Blue,
                      padding: EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: Text(
                      'Book Appointment',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
