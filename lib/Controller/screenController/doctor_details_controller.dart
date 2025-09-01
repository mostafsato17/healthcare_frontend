import 'package:get/get.dart';
import 'package:good_will/Core/Class/StatutsRequest.dart';
import 'package:good_will/Core/Functions/handlingdata.dart';
import 'package:good_will/Core/Functions/toast_helper.dart';
import 'package:good_will/Data/Datasource/remote/screenData/appointment_data.dart';
import 'package:good_will/Data/Datasource/remote/screenData/doctorDeatils_data.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:toastification/toastification.dart';
import 'package:intl/intl.dart';

abstract class DoctorDetailsController extends GetxController {
  getData(String id);
}

class DoctorDetailsControllerTemp extends DoctorDetailsController {
  StatutsRequest statutsRequest = StatutsRequest.none;
  DoctordeatilsData doctorDetailsData = DoctordeatilsData(Get.find());
  AppointmentData appointmentData = AppointmentData(Get.find());
 
  int selectedDateIndex = 0;
  String? selectedTime;
  List doctorDetails = [
    {
      'doctor_photo': 'assets/images/doctor1.jpg',
      'doctor_name': 'Dr. John Smith',
      'specialty': 'Cardiologist',
      'rating': 4.8,
    },
  ];

  List<String> allTimes = [
    '08:00 AM',
    '09:00 AM',
    '10:00 AM',
    '11:00 AM',
    '01:00 PM',
    '02:00 PM',
    '03:00 PM',
    '04:00 PM',
    '05:00 PM',
  ];

  List bookedTimes = [];

  @override
  void onInit() {
    super.onInit();
  }

  @override
  getData(String id) async {
    doctorDetails.clear();
    statutsRequest = StatutsRequest.loading;
    update();
    var response = await doctorDetailsData.Postdata(id);
    statutsRequest = handlingdata(response);
    if (StatutsRequest.success == statutsRequest && response != null) {
      doctorDetails.add(response['doctor']);
    } else {
      statutsRequest = StatutsRequest.failure;
    }
    update();
  }

  loadDoctorDetails(String doctorId) async {
    statutsRequest = StatutsRequest.loading;
    update();
    var response = await appointmentData.getData(doctorId);
    print("Appointment response: $response");
    statutsRequest = handlingdata(response);
    if (StatutsRequest.success == statutsRequest && response != null) {
      bookedTimes = response['appointment'];
      print("Loaded booked times: $bookedTimes");
    } else {
      statutsRequest = StatutsRequest.failure;
    }
    update();
  }

  addAppointment(String doctorId, String date, String time) async {
    statutsRequest = StatutsRequest.loading;
    update();
    final prefs = await SharedPreferences.getInstance();
    int? id = prefs.getInt('id');

    print("Booking appointment with:");
    print("User ID: $id");
    print("Doctor ID: $doctorId");
    print("Date: $date");
    print("Time: $time");

    var response = await appointmentData.postData(
      id.toString(),
      doctorId,
      date,
      time,
    );

    print("Appointment booking response: $response");
    statutsRequest = handlingdata(response);

    if (StatutsRequest.success == statutsRequest) {
      if (response != null && response['message'] == "Booked successfully") {
        showAppToast(
          title: "Appointment",
          message: "Appointment booked successfully!",
          type: ToastificationType.success,
        );
        loadDoctorDetails(doctorId);
      } else if (response != null && response['error'] != null) {
        showAppToast(
          title: "Error",
          message: response['error'],
          type: ToastificationType.error,
        );
      } else {
        statutsRequest = StatutsRequest.failure;
        showAppToast(
          title: "Error",
          message: "Failed to book appointment",
          type: ToastificationType.error,
        );
      }
    } else {
      showAppToast(
        title: "Error",
        message: "Network error. Please try again.",
        type: ToastificationType.error,
      );
    }
    update();
  }

  void selectDate(int index) {
    selectedDateIndex = index;
    selectedTime = null;
    update();
  }

  void selectTime(String time) {
    if (isLocked(time)) return;
    selectedTime = time;
    update();
  }

  String getSelectedDateString() {
    DateTime today = DateTime.now();
    DateTime selectedDate = today.add(Duration(days: selectedDateIndex));
    return DateFormat('yyyy-MM-dd').format(selectedDate);
  }

  bool isLocked(String time) {
    String selectedDate = getSelectedDateString();
    print("Checking if $time is locked for date: $selectedDate");
    print("Booked times: $bookedTimes");

    return bookedTimes.any((appointment) {
      String appointmentDate = appointment['appointment_date'];
      String backendTime = appointment['appointment_time'];

      bool isLocked = appointmentDate == selectedDate && backendTime == time;
      if (isLocked) {
        print(
          "LOCKED: $time on $selectedDate matches appointment: $appointmentDate at $backendTime",
        );
      }

      return isLocked;
    });
  }

  List<String> getAvailableTimesForSelectedDate() {
    return allTimes.where((t) => !isLocked(t)).toList();
  }
}
