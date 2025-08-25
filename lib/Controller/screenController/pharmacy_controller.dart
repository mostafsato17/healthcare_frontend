import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:good_will/Core/Class/StatutsRequest.dart';
import 'package:good_will/Core/Functions/handlingdata.dart';
import 'package:good_will/Data/Datasource/remote/screenData/pharmacy_data.dart';
import 'package:good_will/Data/Model/product_model.dart';
import 'package:good_will/view/screens/Home/Pharmacy/Pharmacy_product.dart';
import 'package:good_will/view/screens/Home/Pharmacy/Search_products_screen.dart';
import 'package:good_will/view/screens/Home/Pharmacy/all_onsale_products_screen.dart';
import 'package:good_will/view/screens/Home/Pharmacy/all_products_screen.dart';

abstract class PharmacyController extends GetxController {
  getProducts();
  getOnSaleProducts();
  getCoupons();
  goToPageProductDetails(ProductModel productModel);
  goToSeeMorePopularProducts();
  goToSeeMoreOnSaleProducts();
}

class PharmacyControllerTemp extends PharmacyController {
  StatutsRequest statutsRequest = StatutsRequest.none;
  PharmacyData pharmacyData = PharmacyData(Get.find());
  List products = [];
  List productsOnSale = [];
  List coupons = [];
  List searchProducts = [];
  bool isSearch = false;
  TextEditingController? searchcontroller;

  @override
  void onInit() {
    searchcontroller = TextEditingController();
    getProducts();
    getCoupons();
    getOnSaleProducts();
    super.onInit();
  }

  @override
  getProducts() async {
    statutsRequest = StatutsRequest.loading;
    update();
    var response = await pharmacyData.ProductSaledata();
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
  getOnSaleProducts() async {
    statutsRequest = StatutsRequest.loading;
    update();
    var response = await pharmacyData.ProductOnSaledata();
    print("==========================$response");
    statutsRequest = handlingdata(response);
    if (StatutsRequest.success == statutsRequest) {
      if (StatutsRequest.success == statutsRequest && response != null) {
        print("================ data fetch success ===============");
        productsOnSale.addAll(response['products']);
        print(productsOnSale.length);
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

  @override
  goToSeeMoreOnSaleProducts() {
    Get.to(AllOnSaleProductsScreen());
  }

  @override
  goToSeeMorePopularProducts() {
    Get.to(AllProductsScreen());
  }

  getSearchdata() async {
    statutsRequest = StatutsRequest.loading;
    var response = await pharmacyData.productsSearchdata(
      searchcontroller!.text,
    );
    print("==========================$response");
    statutsRequest = handlingdata(response);
    if (StatutsRequest.success == statutsRequest) {
      if (response != null) {
        searchProducts = response['products'];
        print('SEARCH *************** $searchProducts');
      } else {
        statutsRequest = StatutsRequest.failure;
      }
    }
    update();
  }

  checkchange(val) {
    if (val == "") {
      statutsRequest = StatutsRequest.none;
      isSearch = false;
    }
    update();
  }

  onSearch() {
    isSearch = true;
    Get.to(SearchProductsScreen());
    getSearchdata();
    searchcontroller?.clear();
    update();
  }
}
