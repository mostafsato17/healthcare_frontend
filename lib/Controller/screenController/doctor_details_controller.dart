import 'package:get/get.dart';
import 'package:good_will/Core/Class/StatutsRequest.dart';
import 'package:good_will/Core/Functions/handlingdata.dart';
import 'package:good_will/Data/Datasource/remote/screenData/doctorDeatils_data.dart';
import 'package:good_will/view/screens/Home/Secend/doctor_detail_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

abstract class DoctorDetailsController extends GetxController {
  getData(String id);
}

class DoctorDetailsControllerTemp extends DoctorDetailsController {
  StatutsRequest statutsRequest = StatutsRequest.none;
  DoctordeatilsData doctorDetailsData = DoctordeatilsData(Get.find());
  List doctorDetails = [];

  @override
  void onInit() {
    super.onInit();
  }

  @override
  getData(String id) async { 
    doctorDetails.clear();

    final prefs = await SharedPreferences.getInstance();
    statutsRequest = StatutsRequest.loading;
    update();
    var response = await doctorDetailsData.Postdata(id);
    print("==========================$response");
    statutsRequest = handlingdata(response);
    if (StatutsRequest.success == statutsRequest) {
      if (StatutsRequest.success == statutsRequest && response != null) {
        print("================ data fetch success ===============");
        doctorDetails.add(response['doctor']);
        // Get.to(DoctorDetailScreen(doctorId: ,));
      } else {
        statutsRequest = StatutsRequest.failure;
      }
    }
    update();
  }
}
