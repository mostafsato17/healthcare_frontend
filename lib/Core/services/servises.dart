// import 'package:firebase_core/firebase_core.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Myservicec extends GetxService {
  late SharedPreferences sharedd;
  Future<Myservicec> init() async {
    // await Firebase.initializeApp();
    sharedd = await SharedPreferences.getInstance(); 
    return this;
  }
}

initservice() async {
  await Get.putAsync(() => Myservicec().init());
}
