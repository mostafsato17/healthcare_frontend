import 'package:get/get.dart';
import 'package:good_will/Core/Class/StatutsRequest.dart';
import 'package:good_will/Core/Functions/handlingdata.dart';
import 'package:good_will/Data/Datasource/remote/screenData/pharmacy_data.dart';
import 'package:good_will/Data/Model/product_model.dart';
import 'package:good_will/view/screens/Home/Pharmacy/Pharmacy_product.dart';

abstract class PharmacyController extends GetxController {
  getProducts();
  getCoupons();
  goToPageProductDetails(ProductModel productModel);
}

class PharmacyControllerTemp extends PharmacyController {
  StatutsRequest statutsRequest = StatutsRequest.none;
  PharmacyData pharmacyData = PharmacyData(Get.find()); 
  List products = [];
  List coupons = [];

  @override
  void onInit() {
    getProducts();
    getCoupons();
    super.onInit();
  }

  @override
  getProducts() async {
    statutsRequest = StatutsRequest.loading; 
    update();
    var response = await pharmacyData.Productdata();
    print("==========================$response");
    statutsRequest = handlingdata(response);
    if (StatutsRequest.success == statutsRequest) {
      if (StatutsRequest.success == statutsRequest && response != null) {
        print("================ data fetch success ===============");
        products.addAll(response['products']);
        print(products.length);
      } else {
        statutsRequest = StatutsRequest.failure;
      }
    }
    update();
  }

  @override
  getCoupons() async {
    statutsRequest = StatutsRequest.loading;
    update();
    var response = await pharmacyData.Coupondata();
    print("==========================$response");
    statutsRequest = handlingdata(response);
    if (StatutsRequest.success == statutsRequest) {
      if (StatutsRequest.success == statutsRequest && response != null) {
        print("================ data fetch success ===============");
        coupons.addAll(response['coupon']);
      } else {
        statutsRequest = StatutsRequest.failure;
      }
    }
    update();
  }

  goToPageProductDetails(productModel) {
    Get.to(PharmacyProduct(), arguments: {"productModel": productModel});
  }
}
