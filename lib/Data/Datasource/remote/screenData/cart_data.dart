import 'package:get/get.dart';
import 'package:good_will/Core/Class/crud.dart';
import 'package:good_will/links.dart';

class CartData extends GetxController {
  Crud crud;
  CartData(this.crud);
  addCart(String userid, String productId) async {
    var response = await crud.postData(applinks.addCart, {
      "user_id": userid,
      "product_id": productId,
    });
    // return response.fold((l) => l, (r) => r);
    return response;
  }

  removeCart(String userid, String productId) async {
    var response = await crud.postData(applinks.removeCart, {
      "user_id": userid,
      "product_id": productId,
    });
    // return response.fold((l) => l, (r) => r);
    return response;
  }

  getCart() async {
    var response = await crud.getData(applinks.getCart);
    return response;
  }
}
