import 'package:get/get.dart';
import 'package:good_will/Core/Class/StatutsRequest.dart';
import 'package:good_will/Core/Functions/handlingdata.dart';
import 'package:good_will/Data/Datasource/remote/screenData/coupon_data.dart';

abstract class CouponController extends GetxController {}

class CouponControllerTemp extends CouponController {
  StatutsRequest statutsRequest = StatutsRequest.none;
  CouponData couponData = CouponData(Get.find());
  List coupon = [];
 
  findCoupon(String couponName) async {
    statutsRequest = StatutsRequest.loading;
    var response = await couponData.Postdata(couponName);
    print("==========================$response");
    statutsRequest = handlingdata(response);
    if (StatutsRequest.success == statutsRequest) {
      if (response['status'] == "success") {
        coupon.addAll(response['coupon']);
      } else {
        print('Failed');
        statutsRequest = StatutsRequest.failure;
      }
    }
    update();
  }
}
