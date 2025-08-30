// import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:good_will/Core/Class/StatutsRequest.dart';
import 'package:good_will/Core/Functions/handlingdata.dart';
import 'package:good_will/Data/Datasource/remote/screenData/cart_data.dart';
import 'package:good_will/Data/Datasource/remote/screenData/coupon_data.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:toastification/toastification.dart';
import 'package:good_will/Core/Functions/toast_helper.dart';

abstract class CartController extends GetxController {
  calculateTotal(List cartCal);
}

class CartControllerTemp extends CartController {
  StatutsRequest statutsRequest = StatutsRequest.none;
  CartData cartData = CartData(Get.find());
  CouponData couponData = CouponData(Get.find());
  List cart = [];
  Map? appliedCoupon;
  bool hasValidCoupon = false;
  String? couponErrorMessage;
  int couponDis = 0;
  @override
  void onInit() {
    getCartData();
    super.onInit();
  }

  getCartData() async {
    cart.clear();
    statutsRequest = StatutsRequest.loading;
    final prefs = await SharedPreferences.getInstance();
    int? id = prefs.getInt('id');
    var response = await cartData.getCart(id.toString());
    print(
      "==========================$response XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX",
    );
    statutsRequest = handlingdata(response);
    if (StatutsRequest.success == statutsRequest) {
      if (response != null) {
        cart.addAll(response['cart']);
        print('Kanye East ====================== cart ');
        calculateTotal(cart);
      } else {
        statutsRequest = StatutsRequest.failure;
      }
    }
    update();
  }

  addCart(String productId) async {
    statutsRequest = StatutsRequest.loading;
    final prefs = await SharedPreferences.getInstance();
    int? id = prefs.getInt('id');
    var response = await cartData.addCart(id.toString(), productId);
    print("==========================$response");
    statutsRequest = handlingdata(response);
    if (StatutsRequest.success == statutsRequest) {
      if (response['status'] == "success") {
        showAppToast(
          title: "Cart",
          message: "Added to Cart !",
          type: ToastificationType.success,
        );
        await getCartData();
      } else {
        print('Failed');
        statutsRequest = StatutsRequest.failure;
      }
    }
    update();
  }

  removeCart(String productId) async {
    statutsRequest = StatutsRequest.loading;
    final prefs = await SharedPreferences.getInstance();
    int? id = prefs.getInt('id');
    var response = await cartData.removeCart(id.toString(), productId);
    print("==========================$response");
    statutsRequest = handlingdata(response);
    if (StatutsRequest.success == statutsRequest) {
      if (response['status'] == "success") {
        showAppToast(
          title: "Cart",
          message: "Removed from Cart !",
          type: ToastificationType.info,
        );
        await getCartData();
      } else {
        print('Failed');
        statutsRequest = StatutsRequest.failure;
      }
    }
    update();
  }

  garbageIcon(String productId) async {
    statutsRequest = StatutsRequest.loading;
    final prefs = await SharedPreferences.getInstance();
    int? id = prefs.getInt('id');
    var response = await cartData.garbageIcon(id.toString(), productId);
    print("==========================$response");
    statutsRequest = handlingdata(response);
    if (StatutsRequest.success == statutsRequest) {
      if (response['status'] == "success") {
        showAppToast(
          title: "Cart",
          message: "Removed from Cart !",
          type: ToastificationType.info,
        );
        await getCartData();
      } else {
        print('Failed');
        statutsRequest = StatutsRequest.failure;
      }
    }
    update();
  }

  checkoutCart(orderPrice, orderCoupon, orderPriceTotal) async {
    statutsRequest = StatutsRequest.loading;
    final prefs = await SharedPreferences.getInstance();
    int? id = prefs.getInt('id');
    var response = await cartData.checkoutCart(
      id.toString(),
      orderPrice,
      orderCoupon,
      orderPriceTotal,
    );
    print("==========================$response");
    statutsRequest = handlingdata(response);
    if (StatutsRequest.success == statutsRequest) {
      if (response['status'] == "success") {
        showAppToast(
          title: "Cart",
          message: "Checkout success !",
          type: ToastificationType.success,
        );
        await getCartData();
      } else {
        print('Failed');
        statutsRequest = StatutsRequest.failure;
      }
    }
    update();
  }

  add(int i, int id) {
    i++;
    update();
    addCart(id.toString());
  }

  remove(int i, int id) {
    i--;
    update();

    removeCart(id.toString());
  }

  double calculateTotal(cartCal) {
    double total = 0.0;

    for (var item in cart) {
      double price =
          double.tryParse(item['product']['product_newprice'].toString()) ??
          0.0;
      int quantity = int.tryParse(item['quantity'].toString()) ?? 0;

      total += price * quantity;
    }
    print(total);
    return total;
  }

  double calculateTax(cartCal) {
    double tax = 0.07;
    return cartCal * tax;
  }

  double calculateChechoutTotal(cartCal) {
    double nmi = couponDis / 100.0;
    return cartCal - (cartCal * nmi);
  }

  validateCoupon(String coupon) async {
    statutsRequest = StatutsRequest.loading;
    update();

    var response = await couponData.Postdata(coupon);
    print("==========================$response");
    statutsRequest = handlingdata(response);

    if (StatutsRequest.success == statutsRequest) {
      if (response['status'] == "success") {
        showAppToast(
          title: "Coupon",
          message: "Coupon applied successfully",
          type: ToastificationType.success,
        );
        couponDis = response['coupon']['coupon_discount'];
        appliedCoupon = response['coupon'];
        hasValidCoupon = true;
        couponErrorMessage = null;
      } else {
        showAppToast(
          title: "Coupon",
          message: response['message'] ?? "Invalid coupon",
          type: ToastificationType.error,
        );
        hasValidCoupon = false;
        appliedCoupon = null;
        statutsRequest = StatutsRequest.failure;
        couponErrorMessage = response['message'] ?? "Invalid coupon";
      }
    } else {
      hasValidCoupon = false;
      appliedCoupon = null;
      couponErrorMessage = "Couldn't validate coupon. Please try again.";
      showAppToast(
        title: "Coupon",
        message: couponErrorMessage,
        type: ToastificationType.error,
      );
    }
    update();
  }
}
