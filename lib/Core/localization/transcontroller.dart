// import 'package:flutter/material.dart';
// import 'package:geolocator/geolocator.dart';
// import 'package:get/get.dart';
// import 'package:good_will/Core/services/servises.dart';

// class localtrans extends GetxController {
//   Locale? language;

//   Myservicec myserv = Get.find();

//   changelang(String langcode) {
//     Locale local = Locale(langcode);
//     myserv.sharedd.setString("lang", langcode);
//     Get.updateLocale(local);
//   }

//   requestperlocation() async {
//     bool serviceEnabled;
//     LocationPermission permission;
//     serviceEnabled = await Geolocator.isLocationServiceEnabled();
//     if (!serviceEnabled) {
//       return Get.snackbar("dancing", "with me hands up and say ...");
//     }
//     permission = await Geolocator.checkPermission();
//     if (permission == LocationPermission.denied) {
//       permission = await Geolocator.requestPermission();
//       if (permission == LocationPermission.denied) {
//         return Get.snackbar("Ma'am", "dont redum the card pleace ");
//       }
//     }
//     if (permission == LocationPermission.deniedForever) {
//       return Get.snackbar("fuck", "nooooooooooooooonoo ");
//     }
//   }

//   @override
//   void onInit() {
//     String? cho = myserv.sharedd.getString("lang");
//     if (cho == "ar") {
//       language = Locale("ar");
//     } else if (cho == "en") {
//       language = Locale("en");
//     } else {
//       language = Locale(Get.deviceLocale!.languageCode);
//     }
//     super.onInit();
//   }
// }
