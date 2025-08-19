import 'package:get/get.dart';
import 'package:good_will/Core/Class/crud.dart';
import 'package:good_will/links.dart';

class ReportData extends GetxController {
  Crud crud;
  ReportData(this.crud);
  Postdata(String userId) async {
    var response = await crud.postData(applinks.getUserDetails, {
      "userId": userId,
    });
    // return response.fold((l) => l, (r) => r);
    return response;
  }
}
