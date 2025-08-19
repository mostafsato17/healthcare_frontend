import 'package:get/get.dart';
import 'package:good_will/Core/Class/crud.dart';
import 'package:good_will/links.dart';

class NotificationData extends GetxController {
  Crud crud;
  NotificationData(this.crud);
  Postdata() async { 
    var response = await crud.postData(applinks.getAllDoctors, {});// later add
    // return response.fold((l) => l, (r) => r);
    return response;
  }
}
