import 'package:get/get.dart';
import 'package:good_will/Core/Class/crud.dart';
import 'package:good_will/links.dart';

class PharmacyData extends GetxController {
  Crud crud;
  PharmacyData(this.crud);
  Coupondata() async {
    var response = await crud.getData(applinks.getCoupon);
    // return response.fold((l) => l, (r) => r);
    return response;
  } 

  Productdata() async { 
    var response = await crud.getData(applinks.getAllProducts);
    // return response.fold((l) => l, (r) => r);
    return response;
  }
  ProductOnSaledata() async { 
    var response = await crud.getData(applinks.getOnSaleProducts);
    // return response.fold((l) => l, (r) => r);
    return response;
  }
}
