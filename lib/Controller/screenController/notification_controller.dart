import 'package:get/get.dart';
import 'package:good_will/Core/Class/StatutsRequest.dart';
import 'package:good_will/Core/Functions/handlingdata.dart';
import 'package:good_will/Data/Datasource/remote/screenData/notification_data.dart';

abstract class NotificationController extends GetxController {
  getData();
}

class NotificationControllerTemp extends NotificationController {
  StatutsRequest statutsRequest = StatutsRequest.none;
  NotificationData notificationData = NotificationData(Get.find());
  List notifications = [];

  @override
  void onInit() {
    super.onInit();
  }

  @override
  getData() async {
    statutsRequest = StatutsRequest.loading;
    update();
    var response = await notificationData.Postdata();
    print("==========================$response");
    statutsRequest = handlingdata(response);
    if (StatutsRequest.success == statutsRequest) {
      if (StatutsRequest.success==statutsRequest &&response != null) {
        print("================ data fetch success ===============");
        notifications.addAll(response['data']);
      } else {
        statutsRequest = StatutsRequest.failure;
      }
    }
    update();
  }
} 