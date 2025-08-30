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

  ProductSaledata() async {
    var response = await crud.getData(applinks.getSaleProducts);
    // return response.fold((l) => l, (r) => r);
    return response;
  }

  productsSearchdata(String search) async {
    var response = await crud.postData(applinks.productSearch, {
      "search": search,
    });
    // return response.fold((l) => l, (r) => r);
    return response;
  }

  favoriteProductdata(String id) async {
    var response = await crud.postData(applinks.favoriteProduct, {"id": id});
    // return response.fold((l) => l, (r) => r);
    return response;
  }
}
