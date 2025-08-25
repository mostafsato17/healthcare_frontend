import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:good_will/Controller/screenController/cart_controller.dart';
import 'package:good_will/Controller/screenController/pharmacy_controller.dart';
import 'package:good_will/Core/Shared/appbar_with_name.dart';
import 'package:good_will/Data/Model/product_model.dart';
import 'package:good_will/view/widgets/Pharmacy_widgets/screen_product_card_widget.dart';

class AllOnSaleProductsScreen extends StatelessWidget {
  const AllOnSaleProductsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(PharmacyControllerTemp());
    CartControllerTemp cartController = Get.put(CartControllerTemp()); 

    return Scaffold(
      appBar: AppbarWithName(name: "Products", isCheckout: true),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: GetBuilder<PharmacyControllerTemp>(
          builder: (controller) {
            return SingleChildScrollView(
              child: Wrap(
                spacing: 12,
                runSpacing: 12,
                children: List.generate(controller.products.length, (i) {
                  return SizedBox(
                    width: (MediaQuery.of(context).size.width - 48) / 3,

                    child: ScreenOnSaleProductCardWidget(
                      productModel: ProductModel.fromJson(
                        controller.productsOnSale[i],
                      ),
                      onTap:
                          () => cartController.addCart(
                            controller.products[i]['id'].toString(),
                          ),
                    ),
                  );
                }),
              ),
            );
          },
        ),
      ),
    );
  }
}
