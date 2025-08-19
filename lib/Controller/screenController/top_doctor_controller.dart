import 'package:get/get.dart';
import 'package:good_will/Core/Class/StatutsRequest.dart';
import 'package:good_will/Core/Functions/handlingdata.dart';
import 'package:good_will/Data/Datasource/remote/screenData/topDoctor_data.dart';

abstract class TopDoctorController extends GetxController {
  getData();
}

class TopDoctorControllerTemp extends TopDoctorController { 
  StatutsRequest statutsRequest = StatutsRequest.none;
  TopdoctorData topDoctorData = TopdoctorData(Get.find());
  List topDoctors = [];

  @override
  void onInit() {
    getData();
    super.onInit();
  } 

  @override
  getData() async {
    statutsRequest = StatutsRequest.loading;
    update();
    var response = await topDoctorData.Postdata();
    print("==========================$response");
    statutsRequest = handlingdata(response);
    if (StatutsRequest.success == statutsRequest) {
      if (response != null) {
        print("================ data fetch success ===============");
        topDoctors.addAll(response['doctors']);
      } else {
        statutsRequest = StatutsRequest.failure;
      }
    }
    update();
  }
}
