import 'dart:io';

import 'package:get/get.dart';
import 'package:good_will/Core/Class/crud.dart';
import 'package:good_will/links.dart';

class ProfileData extends GetxController {
  Crud crud;
  ProfileData(this.crud);
  Postdata(String userId) async {
    var response = await crud.postData(applinks.getUserDetails, {
      "userId": userId,
    });
    // return response.fold((l) => l, (r) => r);
    return response;
  }

  Editdata(String userId, /*String username,*/ File file) async {
    var response = await crud.postRequestWithFile(applinks.updateUserData, {
      // "username": username,
      "id": userId,
    }, file);
    // return response.fold((l) => l, (r) => r);
    return response;
  }

  Editname(String userId, String userName) async {
    var response = await crud.postData(applinks.updateUserName, {
      "username": userName,
      "id": userId,
    });
    return response;
  }
}
