import 'package:get/get.dart';
import 'package:good_will/Core/Class/StatutsRequest.dart';
import 'package:good_will/Core/Functions/handlingdata.dart';
import 'package:good_will/Data/Datasource/remote/screenData/cart_data.dart';
import 'package:good_will/Data/Datasource/remote/screenData/Appointment_data.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:toastification/toastification.dart';
import 'package:good_will/Core/Functions/toast_helper.dart';

abstract class AppointmentController extends GetxController {}

class AppointmentControllerTemp extends AppointmentController {
  StatutsRequest statutsRequest = StatutsRequest.none;
  AppointmentData appointmentData = AppointmentData(Get.find());
  List appointment = [];
  List notifications = [];

  @override
  void onInit() {
    super.onInit();
    getNotifications();
  }

  getDoctorData(String doctorId) async {
    statutsRequest = StatutsRequest.loading;
    var response = await appointmentData.getData(doctorId);
    print(
      "==========================$response XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX",
    );
    statutsRequest = handlingdata(response);
    if (StatutsRequest.success == statutsRequest) {
      if (response != null) {
        appointment.addAll(response['appointment']);
      } else {
        statutsRequest = StatutsRequest.failure;
      }
    }
    update();
  }

  getNotifications() async {
    statutsRequest = StatutsRequest.loading;
    final prefs = await SharedPreferences.getInstance();
    int? id = prefs.getInt('id');
    var response = await appointmentData.getNotification(id.toString());
    print(
      "==========================$response XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX",
    );
    statutsRequest = handlingdata(response);
    if (StatutsRequest.success == statutsRequest) {
      if (response != null) {
        notifications.addAll(response['notification']);
      } else {
        statutsRequest = StatutsRequest.failure;
      }
    }
    update();
  }

  bookAppointment(String doctorId, String date, String time) async {
    statutsRequest = StatutsRequest.loading;
    final prefs = await SharedPreferences.getInstance();
    int? id = prefs.getInt('id');
    var response = await appointmentData.postData(
      id.toString(),
      doctorId,
      date,
      time,
    );
    print(
      "==========================$response XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX",
    );
    statutsRequest = handlingdata(response);
    if (StatutsRequest.success == statutsRequest) {
      if (response != null) {
        showAppToast(
          title: "Appointment",
          message: "The appointment is booked for you!",
          type: ToastificationType.success,
        );
      } else {
        statutsRequest = StatutsRequest.failure;
      }
    }
    update();
  }
}
