import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:good_will/Controller/screenController/doctor_details_controller.dart';
import 'package:good_will/Core/Class/StatutsRequest.dart';
import 'package:good_will/Core/Constant/appcolor.dart';
import 'package:good_will/Core/Shared/appbar_with_name.dart';
import 'package:good_will/test3.dart';
import 'package:good_will/view/screens/Home/Secend/top_doctors_screen.dart';
import 'package:good_will/view/widgets/doctor_deatils_HouresFree_widget.dart';
import 'package:good_will/view/widgets/doctor_deatils_days_widget.dart';
import 'package:good_will/view/widgets/home_widgets/doctor_book_appointment_widget.dart';
import 'package:good_will/view/widgets/home_widgets/doctor_name_info_widegt.dart';
import 'package:good_will/view/widgets/home_widgets/doctor_pfp_widget.dart';
import 'package:intl/intl.dart';

class DoctorDetailScreenX extends StatelessWidget {
  const DoctorDetailScreenX({Key? key}) : super(key: key);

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
                          child: Container(
                            margin: EdgeInsets.only(right: 12),
                            width: 60,
                            decoration: BoxDecoration(
                              color:
                                  isSelected ? Appcolor.Blue : Colors.grey[100],
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                color:
                                    isSelected
                                        ? Appcolor.Blue
                                        : Colors.grey[300]!,
                                width: 1,
                              ),
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  dayName,
                                  style: TextStyle(
                                    fontSize: 12,
                                    color:
                                        isSelected
                                            ? Colors.white
                                            : Colors.grey[600],
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                SizedBox(height: 4),
                                Text(
                                  dayNumber,
                                  style: TextStyle(
                                    fontSize: 16,
                                    color:
                                        isSelected
                                            ? Colors.white
                                            : Colors.black,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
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
                          controller.getAvailableTimesForSelectedDate().map((
                            time,
                          ) {
                            bool isLocked = controller.isLocked(time);
                            bool isSelected = controller.selectedTime == time;

                            return GestureDetector(
                              onTap:
                                  isLocked
                                      ? null
                                      : () => controller.selectTime(time),
                              child: Container(
                                padding: EdgeInsets.symmetric(
                                  horizontal: 16,
                                  vertical: 12,
                                ),
                                decoration: BoxDecoration(
                                  color:
                                      isLocked
                                          ? Colors.grey[400]
                                          : (isSelected
                                              ? Appcolor.Blue
                                              : Colors.grey[100]),
                                  borderRadius: BorderRadius.circular(8),
                                  border: Border.all(
                                    color:
                                        isLocked
                                            ? Colors.grey[500]!
                                            : (isSelected
                                                ? Appcolor.Blue
                                                : Colors.grey[300]!),
                                  ),
                                ),
                                child: Text(
                                  time,
                                  style: TextStyle(
                                    fontSize: 14,
                                    color:
                                        isLocked
                                            ? Colors.white
                                            : (isSelected
                                                ? Colors.white
                                                : Colors.grey[700]),
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                            );
                          }).toList(),
                    ),
                  ),
                  SizedBox(height: 24),
                  DoctorBookAppointmentWidget(
                    onPressed: () {
                      if (controller.selectedTime != null) {
                        DateTime selectedDate = DateTime.now().add(
                          Duration(days: controller.selectedDateIndex),
                        );
                        String formattedDate = DateFormat(
                          'yyyy-MM-dd',
                        ).format(selectedDate);
                        print(
                          "date: $formattedDate ////////// time: ${controller.selectedTime}",
                        );
                        controller.addAppointment(
                          1.toString(),
                          formattedDate.toString(),
                          controller.selectedTime.toString(),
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
