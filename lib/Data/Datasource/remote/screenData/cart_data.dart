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
  productQuantity(String userid, String productId) async {
    var response = await crud.postData(applinks.productQuantity, {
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

  garbageIcon(String userid, String productId) async {
    var response = await crud.postData(applinks.garbageIcon, {
      "user_id": userid,
      "product_id": productId,
    });
    // return response.fold((l) => l, (r) => r);
    return response;
  }

  getCart(String userid) async {
    var response = await crud.postData(applinks.getCart, {"user_id": userid});
    return response;
  }

  checkoutCart(
    String userId,
    String orderPrice,
    String orderCoupon,
    String orderPriceTotal,
  ) async {
    var response = await crud.postData(applinks.checkoutCart, {
      "user_id": userId,
      "orderPrice": orderPrice,
      "orderCoupon": orderCoupon,
      "orderPriceTotal": orderPriceTotal,
    });
    return response;
  } 
}
