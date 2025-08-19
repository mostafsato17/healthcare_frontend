import 'package:good_will/Core/Class/crud.dart';
import 'package:good_will/links.dart';
 
class Logindata {
  Crud crud; 
  Logindata(this.crud);   
  Postdata(String email, String password) async {
    var response = await crud.postData(applinks.userLogin, {
      "email": email,
      "password": password, 
    });
    // return response.fold((l) => l, (r) => r);
    return response;
  }
}
 