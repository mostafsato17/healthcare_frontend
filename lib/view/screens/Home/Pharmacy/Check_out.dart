import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:good_will/Controller/screenController/cart_controller.dart';
import 'package:good_will/Core/Constant/appcolor.dart';
import 'package:good_will/Core/Shared/appbar_with_name.dart';
import 'package:good_will/Core/Shared/big_title_widget.dart';
import 'package:good_will/Core/Shared/thin_black_line.dart';
import 'package:good_will/view/widgets/Pharmacy_widgets/mycart_card_widget.dart';
import 'package:good_will/view/widgets/Pharmacy_widgets/mycart_deatils_title_price_widget.dart';
import 'package:good_will/view/widgets/Pharmacy_widgets/mycart_final_totan_checkout_widget.dart';
import 'package:good_will/view/widgets/Pharmacy_widgets/mycart_payment_method_card_widget.dart';
import 'package:good_will/view/widgets/payment_success_widget.dart';

class CheckOut extends StatelessWidget {
  const CheckOut({super.key});
  @override
  Widget build(BuildContext context) {
    Get.put(CartControllerTemp());
    return Scaffold(
      appBar: AppbarWithName(name: 'My cart'),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 30),
        child: GetBuilder<CartControllerTemp>(
          builder: (controller) {
            if (controller.cart.isEmpty) {
              return Center(
                child: Text(
                  "The Cart is Empty",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              );
            }
            double total =
                controller.calculateTotal(controller.cart) +
                controller.calculateTax(
                  controller.calculateTotal(controller.cart),
                );
 
            return ListView(
              children: [
                SizedBox(height: 15), 
                ListView.builder(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  itemCount: controller.cart.length,
                  itemBuilder: (BuildContext context, int index) {
                    return MycartCardWidget(
                      name: controller.cart[index]['product']['product_name'],
                      quantity:
                          controller.cart[index]['product']['product_quantity']
                              .toString(),
                      price: controller.cart[index]['product']['product_price'],
                      cart_quantity:
                          controller.cart[index]['quantity'].toString(),

                      add:
                          () => controller.addCart(
                            controller.cart[index]['product']['id'].toString(),
                          ),
                      remove:
                          () => controller.removeCart(
                            controller.cart[index]['product']['id'].toString(),
                          ),
                      garbage:
                          () => controller.garbageIcon(
                            controller.cart[index]['product']['id'].toString(),
                          ),
                      image: controller.cart[index]['product']['product_photo'],
                    );
                  },
                ),
                SizedBox(height: 15),
                BigTitleWidget(title: 'Payment Detail'),
                SizedBox(height: 10),
                MycartDeatilsTitlePriceWidget(
                  title: 'Subtotal',
                  price: controller
                      .calculateTotal(controller.cart)
                      .toStringAsFixed(2),
                  grey: true,
                ),
                SizedBox(height: 5),
                MycartDeatilsTitlePriceWidget(
                  title: 'Taxes',
                  price: controller
                      .calculateTax(controller.calculateTotal(controller.cart))
                      .toStringAsFixed(2),
                  grey: true,
                ),
                SizedBox(height: 5),
                MycartDeatilsTitlePriceWidget(
                  title: 'Total',
                  price: total.toStringAsFixed(2),
                  grey: false,
                ),
                ThinBlackLine(),
                BigTitleWidget(title: 'Payment Method'),
                GestureDetector(
                  onTap: () {
                    TextEditingController couponController =
                        TextEditingController();

                    Get.defaultDialog(
                      title: "Enter Coupon",
                      content: GetBuilder<CartControllerTemp>(
                        builder: (c) {
                          if (c.hasValidCoupon) {
                            return Column(
                              children: [
                                Icon(
                                  Icons.check_circle,
                                  color: Colors.green,
                                  size: 36,
                                ),
                                SizedBox(height: 8),
                                Text(
                                  "Coupon applied",
                                  style: TextStyle(
                                    color: Colors.green,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            );
                          }
                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              TextField(
                                controller: couponController,
                                decoration: InputDecoration(
                                  hintText: "Coupon code",
                                  errorText: c.couponErrorMessage,
                                ),
                              ),
                              SizedBox(height: 10),
                              ElevatedButton(
                                onPressed: () {
                                  Get.find<CartControllerTemp>().validateCoupon(
                                    couponController.text,
                                  );
                                },
                                child: Text("Apply"),
                              ),
                            ],
                          );
                        },
                      ),
                    );
                  },
                  child: Container(
                    margin: EdgeInsets.only(top: 10),
                    height: 50,
                    width: Get.width,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: Colors.white,
                      border: Border.all(color: Appcolor.IightBlue),
                    ),
                    child: Row(
                      children: [
                        SizedBox(width: 20),
                        GetBuilder<CartControllerTemp>(
                          builder:
                              (controller) => Icon(
                                controller.hasValidCoupon
                                    ? Icons.check_circle
                                    : Icons.circle_outlined,
                                color:
                                    controller.hasValidCoupon
                                        ? Colors.green
                                        : Colors.grey,
                              ),
                        ),
                        Spacer(),
                        Text("Coupon", style: TextStyle(color: Appcolor.Grey)),
                        SizedBox(width: 20),
                      ],
                    ),
                  ),
                ),
                MycartPaymentMethodCardWidget(),
                MycartFinalTotanCheckoutWidget(
                  onPressed: () {
                    controller.checkoutCart(
                      controller
                          .calculateTotal(controller.cart)
                          .toStringAsFixed(2),
                      controller.couponDis > 0 ? "1" : "0",
                      controller
                          .calculateChechoutTotal(total)
                          .toStringAsFixed(2),
                    );
                    showDialog(
                      context: context,
                      builder: (BuildContext context) {
                        return PaymentSuccessWidget();
                      },
                    );
                  },
                  price: controller
                      .calculateChechoutTotal(total)
                      .toStringAsFixed(2),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
