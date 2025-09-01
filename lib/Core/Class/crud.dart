import 'dart:convert';
import 'dart:io';
// import 'package:good_will/Core/Class/StatutsRequest.dart';
// import 'package:good_will/Core/Functions/checkinternatfunction.dart';
// import 'package:dartz/dartz.dart';
import 'package:http/http.dart' as http;
import 'package:path/path.dart';
import 'package:good_will/Core/Class/StatutsRequest.dart';

class Crud {
  // Future<Either<StatutsRequest, Map>> postData(String linkurl, Map data) async {
  //   try {
  //     if (await checkinternat()) {
  //       var response = await http.post(Uri.parse(linkurl), body: data);
  //       if (response.statusCode == 200 || response.statusCode == 201) {
  //         Map responsebody = jsonDecode(response.body);
  //         return Right(responsebody);
  //       } else {
  //         return const Left(StatutsRequest.serverfailure);
  //       }
  //     } else {
  //       return const Left(StatutsRequest.offlinefailure);
  //     }
  //   } catch (_) {
  //     return const Left(StatutsRequest.serverexception);
  //   }
  // }

  postData(String url, Map data) async {
    try {
      var response = await http.post(
        Uri.parse(url), 
        body: data,
        headers: {
          'Content-Type': 'application/x-www-form-urlencoded',
          'Accept': 'application/json',
        },
      );
      if (response.statusCode == 200 || response.statusCode == 201) {
        var responsebody = jsonDecode(response.body);
        return responsebody;
      } else {
        print("Error ${response.statusCode}");
        print("Response body: ${response.body}");
        return StatutsRequest.serverfailure;
      }
    } catch (e) {
      print("Error Catch $e");
      return StatutsRequest.serverexception;
    }
  }

  getData(String url) async {
    try {
      var response = await http.get(Uri.parse(url));
      if (response.statusCode == 200) {
        var responsebody = jsonDecode(response.body);
        return responsebody;
      } else {
        print("Error ${response.statusCode}");
        print("Response body: ${response.body}");
        return StatutsRequest.serverfailure;
      }
    } catch (e) {
      print("Error Catch $e");
      return StatutsRequest.serverexception;
    }
  }

  postRequestWithFile(String url, Map data, File file) async {
    var request = http.MultipartRequest('POST', Uri.parse(url));
    int length = await file.length();
    var stream = http.ByteStream(file.openRead());
    var multipartFile = http.MultipartFile(
      "user_photo",
      stream,
      length, 
      filename: basename(file.path),
    );
    request.files.add(multipartFile);
    data.forEach((key, value) {
      request.fields[key] = value;
    });
    var myRequest = await request.send();
    var response = await http.Response.fromStream(myRequest);
    if (response.statusCode == 200) {
      var responsebody = jsonDecode(response.body);
      return responsebody;
    } else {
      print("error ${myRequest.statusCode}");
    }
  }

  postRequestWithFileOnly(String url, File file) async {
    var request = http.MultipartRequest('POST', Uri.parse(url));
    int length = await file.length();
    var stream = http.ByteStream(file.openRead());
    var multipartFile = http.MultipartFile(
      "photo_user",
      stream,
      length,
      filename: basename(file.path),
    );
    request.files.add(multipartFile);
    var myRequest = await request.send();
    var response = await http.Response.fromStream(myRequest);
    if (response.statusCode == 200) {
      var responsebody = jsonDecode(response.body);
      return responsebody;
    } else {
      print("error ${myRequest.statusCode}");
    }
  }
}
