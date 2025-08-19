import 'package:get/get.dart';
import 'package:good_will/Core/Class/crud.dart';
import 'package:good_will/links.dart';

class TopdoctorData extends GetxController {
  Crud crud;
  TopdoctorData(this.crud);
  Postdata() async { 
    var response = await crud.getData(applinks.getAllDoctors);
    // return response.fold((l) => l, (r) => r);
    return response;
  }
}
