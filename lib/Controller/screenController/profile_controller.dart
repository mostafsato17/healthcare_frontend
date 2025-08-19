import 'dart:io';

import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:good_will/Core/Class/StatutsRequest.dart';
import 'package:good_will/Core/Functions/handlingdata.dart';
import 'package:good_will/Data/Datasource/remote/screenData/profile_data.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:path/path.dart' as path;

abstract class ProfileController extends GetxController {
  // getData();
}

class ProfileControllerTemp extends ProfileController {
  late TextEditingController newName;

  StatutsRequest statutsRequest = StatutsRequest.none;
  ProfileData profileData = ProfileData(Get.find());
  List profiles = [];
  String name = '';
  String blood = '';
  String image = '';
  int heart = 0;
  int caleories = 0;
  int weight = 0;

  @override
  void onInit() async {
    newName = TextEditingController();
    loadData();
    super.onInit();
  }

  void loadData() async {
    final prefs = await SharedPreferences.getInstance();
    name = prefs.getString('username') ?? 'Guest';
    blood = prefs.getString('blood') ?? 'Unknown';
    heart = prefs.getInt('heart') ?? 0;
    weight = prefs.getInt('weight') ?? 0;
    caleories = prefs.getInt('caleories') ?? 0;
    image = prefs.getString("photo")!;

    update();
  }

  @override
  editName() async {
    final prefs = await SharedPreferences.getInstance();

    int? id = prefs.getInt('id');
    update();
    var response = await profileData.Editname(id.toString(), newName.text);
    statutsRequest = handlingdata(response);
    if (StatutsRequest.success == statutsRequest) {
      if (StatutsRequest.success == statutsRequest && response != null) {
        changeName(newName.text);
        print("================ data fetch success ===============");
      } else {
        statutsRequest = StatutsRequest.failure;
      }
    }
    update();
  }

  @override
  editPhoto(File? myFile) async {
    final prefs = await SharedPreferences.getInstance();
    int? id = prefs.getInt('id');
    print("id is ----------- $id");
    statutsRequest = StatutsRequest.loading;
    update();
    var response = await profileData.Editdata(id.toString(), myFile!);
    print('file is ----------$myFile');
    print("==========================$response");
    statutsRequest = handlingdata(response);
    if (StatutsRequest.success == statutsRequest) {
      if (StatutsRequest.success == statutsRequest && response != null) {
        changePhoto(myFile);
        print("================ data fetch success ===============");
      } else {
        statutsRequest = StatutsRequest.failure;
      }
    }
    update();
  }

  changePhoto(File? myFile1) async {
    //        final prefs = await SharedPreferences.getInstance();

    String photoName = path.basename(myFile1!.path);
    // String now = DateTime.now()
    //     .toString()
    //     .replaceAll(RegExp(r'[-: ]'), '')
    //     .substring(0, 12);
    String now = DateFormat('yyyyMMddHHmm').format(DateTime.now().toUtc());

    now = 'uploads/' + now + '_' + photoName;

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString("photo", now);
    print('new name $now');
  }

  changeName(String name1) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString("username", name1);
    print('the ne wname is $name1');
  }
}
