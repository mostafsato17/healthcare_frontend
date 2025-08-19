import 'package:get/get.dart';
import 'package:good_will/Core/Class/crud.dart';
import 'package:good_will/links.dart';

class DoctordeatilsData extends GetxController {
  Crud crud;
  DoctordeatilsData(this.crud);
  Postdata(String doctorId) async {
    var response = await crud.postData(applinks.getDoctorDetails, {
      "doctorId": doctorId,
    });
    // return response.fold((l) => l, (r) => r);
    return response;
  }
}
