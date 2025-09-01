import 'package:get/get.dart';
import 'package:good_will/Core/Class/crud.dart';
import 'package:good_will/links.dart';

class AppointmentData extends GetxController {
  Crud crud;
  AppointmentData(this.crud);
  postData(String userId, String doctorId, String date, String time) async {
    var response = await crud.postData(applinks.addAppointment, {
      "user_id": userId,
      "doctor_id": doctorId,
      "date": date,
      "time": time,
    });

    return response;
  }

  getData(String doctorId) async {
    var response = await crud.postData(applinks.showAppointment, {
      "doctor_id": doctorId,
    });
    // return response.fold((l) => l, (r) => r);
    return response;
  }

  getNotification(String userId) async {
    var response = await crud.postData(applinks.showNotificationAppointment, {
      "user_id": userId,
    });
    // return response.fold((l) => l, (r) => r);
    return response;
  }
}
