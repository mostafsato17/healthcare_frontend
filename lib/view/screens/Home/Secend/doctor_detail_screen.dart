import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:good_will/Controller/screenController/doctor_details_controller.dart';
import 'package:good_will/Core/Class/StatutsRequest.dart';
import 'package:good_will/Core/Constant/appcolor.dart';
import 'package:good_will/Core/Shared/appbar_with_name.dart';
import 'package:good_will/view/screens/Home/Secend/top_doctors_screen.dart';
import 'package:good_will/view/widgets/doctor_deatils_HouresFree_widget.dart';
import 'package:good_will/view/widgets/doctor_deatils_days_widget.dart';
import 'package:good_will/view/widgets/home_widgets/doctor_book_appointment_widget.dart';
import 'package:good_will/view/widgets/home_widgets/doctor_name_info_widegt.dart';
import 'package:good_will/view/widgets/home_widgets/doctor_pfp_widget.dart';
import 'package:intl/intl.dart';

class DoctorDetailScreen extends StatelessWidget {
  final int doctorId;
  const DoctorDetailScreen({Key? key, required this.doctorId});
  @override
  Widget build(BuildContext context) {
    Get.put(DoctorDetailsControllerTemp());

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppbarWithName(name: 'Doctor Detail'),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(16),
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
                      DoctorPfpWidget(
                        img: controller.doctorDetails[0]['doctor_photo'],
                      ),
                      SizedBox(width: 20),
                      DoctorNameInfoWidegt(
                        name: controller.doctorDetails[0]['doctor_name'],
                        specialty: controller.doctorDetails[0]['specialty'],
                        rating: controller.doctorDetails[0]['rating']
                            .toStringAsFixed(1),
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
                  Container(
                    margin: EdgeInsets.symmetric(vertical: 24),
                    height: 80,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: 7,
                      itemBuilder: (context, index) {
                        DateTime date = DateTime.now().add(
                          Duration(days: index),
                        );
                        String dayName = DateFormat('E').format(date);
                        String dayNumber = DateFormat('d').format(date);
                        bool isSelected = controller.selectedDateIndex == index;

                        return GestureDetector(
                          onTap: () => controller.selectDate(index),
                          child: DateCardWidget(
                            day: dayName,
                            date: dayNumber,
                            isSelected: isSelected,
                          ),
                        );
                      },
                    ),
                  ),

                  Text(
                    'Available Times',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.grey[800],
                    ),
                  ),
                  SizedBox(height: 12),

                  Center(
                    child: Wrap(
                      spacing: 12,
                      runSpacing: 12,
                      children:
                          controller.allTimes.map((time) {
                            bool isLocked = controller.isLocked(time);
                            bool isSelected = controller.selectedTime == time;

                            return GestureDetector(
                              onTap:
                                  isLocked
                                      ? null
                                      : () => controller.selectTime(time),
                              child: TimeSlotWidget(
                                time: time,
                                isSelected: isSelected,
                                isLocked: isLocked,
                              ),
                            );
                          }).toList(),
                    ),
                  ),
                  // SizedBox(height: 12),
                  DoctorBookAppointmentWidget(
                    onPressed: () {
                      print(doctorId);
                      print(doctorId);
                      print(doctorId);
                      print(doctorId);
                      print(doctorId);
                      print(doctorId);
                      print(doctorId);
                      print(doctorId);
                      print(doctorId);
                      print(doctorId);
                      print(doctorId);
                      print(doctorId);
                      if (controller.selectedTime != null) {
                        DateTime selectedDate = DateTime.now().add(
                          Duration(days: controller.selectedDateIndex),
                        );
                        String formattedDate = DateFormat(
                          'yyyy-MM-dd',
                        ).format(selectedDate);
                        print(
                          "date: $formattedDate ---------- time: ${controller.selectedTime}",
                        );
                        controller.addAppointment(
                          doctorId.toString(),
                          formattedDate.toString(),
                          controller.selectedTime.toString(),
                        );
                        print(
                          "1 , $formattedDate - ${controller.selectedTime}",
                        );
                        Get.snackbar(
                          'Appointment Booked',
                          'Appointment scheduled for $formattedDate at ${controller.selectedTime}',
                          backgroundColor: Appcolor.Blue,
                          colorText: Colors.white,
                        );
                      } else {
                        Get.snackbar(
                          'Select Time',
                          'Please select an available time slot',
                          backgroundColor: Colors.red,
                          colorText: Colors.white,
                        );
                      }
                    },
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
