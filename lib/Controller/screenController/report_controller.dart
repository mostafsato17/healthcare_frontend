import 'package:get/get.dart';
import 'package:good_will/Core/Class/StatutsRequest.dart';
import 'package:good_will/Core/Functions/handlingdata.dart';
import 'package:good_will/Data/Datasource/remote/screenData/report_data.dart';
import 'package:shared_preferences/shared_preferences.dart';

abstract class ReportController extends GetxController {
  getData();
}

class ReportControllerTemp extends ReportController {
  StatutsRequest statutsRequest = StatutsRequest.none; 
  ReportData reportData = ReportData(Get.find());
  List reports = [];

  @override
  void onInit() {
    super.onInit();
  }

  @override
  getData() async {
    final prefs = await SharedPreferences.getInstance();
    int? id = prefs.getInt('user_id');
    statutsRequest = StatutsRequest.loading;
    update();
    var response = await reportData.Postdata(id.toString());
    print("==========================$response");
    statutsRequest = handlingdata(response);
    if (StatutsRequest.success == statutsRequest) {
      if (StatutsRequest.success==statutsRequest &&response != null) {
        print("================ data fetch success ===============");
        reports.addAll(response['data']);
      } else {
        statutsRequest = StatutsRequest.failure;
      }
    }
    update();
  }
} 