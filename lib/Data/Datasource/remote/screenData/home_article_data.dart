import 'package:get/get.dart';
import 'package:good_will/Core/Class/crud.dart';
import 'package:good_will/links.dart';

class HomeArticleData extends GetxController {
  Crud crud;
  HomeArticleData(this.crud);
  Postdata() async {
    var response = await crud.getData(applinks.getAllArticles); 
    // return response.fold((l) => l, (r) => r);
    return response;
  }
 
  searchdata(String search) async {
    var response = await crud.postData(applinks.searching, {"search": search});
    // return response.fold((l) => l, (r) => r);
    return response;
  }

}
