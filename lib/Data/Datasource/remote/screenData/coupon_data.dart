import 'package:get/get.dart';
import 'package:good_will/Core/Class/crud.dart';
import 'package:good_will/links.dart';

class CouponData extends GetxController {
  Crud crud;
  CouponData(this.crud);
  Postdata(String coupon) async {
    var response = await crud.postData(applinks.findCoupon, {"coupon": coupon});
    // return response.fold((l) => l, (r) => r);
    return response;
  }
}
