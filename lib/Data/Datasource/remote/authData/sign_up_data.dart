import 'package:good_will/Core/Class/crud.dart';
import 'package:good_will/links.dart';

class SignUpData {
  Crud crud; 
  SignUpData(this.crud);
  Postdata(String username, String email, String password) async {
    var response = await crud.postData(applinks.userRegister, {
      "username": username,
      "email": email,
      "password": password,
    });
    //return response.fold((l) => l, (r) => r);
    return response;
  }
}
