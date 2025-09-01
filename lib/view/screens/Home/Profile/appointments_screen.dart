import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:good_will/Controller/screenController/appointment_controller.dart';
import 'package:good_will/Core/Constant/appcolor.dart';
import 'package:good_will/test3.dart';
import 'package:intl/intl.dart';

class AppointmentsScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    Get.put(AppointmentControllerTemp());
    return Scaffold(
      body: GetBuilder<AppointmentControllerTemp>(
        builder: (controller) {
          if (controller.notifications.isEmpty) {
            return Center(
              child: Text(
                "There is no appointmnet",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Appcolor.Blue,
                  fontSize: 40,
                ),
              ),
            );
          } else {
            return Padding(
              padding: EdgeInsets.all(10),
              child: ListView.builder(
                itemCount: controller.notifications.length,
                itemBuilder: (context, i) {
                  String rawDate =
                      controller.notifications[i]["appointment_date"];
                  DateTime appointmentDate = DateTime.parse(rawDate);
                  String today = DateFormat(
                    'yyyy-MM-dd',
                  ).format(DateTime.now());
                  String tomorrow = DateFormat(
                    'yyyy-MM-dd',
                  ).format(DateTime.now().add(Duration(days: 1)));

                  String displayDate =
                      rawDate == today
                          ? "Today"
                          : rawDate == tomorrow
                          ? "Tomorrow"
                          : DateFormat('yyyy-MM-dd').format(appointmentDate);

                  return AppointmentNotificationCard(
                    doctorName: controller.notifications[i]["doctor_name"],
                    date: displayDate,
                    time: controller.notifications[i]["appointment_time"],
                    isNew:
                        (rawDate == today || rawDate == tomorrow)
                            ? true
                            : false,
                  );
                },
              ),
            );
          }
        },
      ),
    );
  }
}
