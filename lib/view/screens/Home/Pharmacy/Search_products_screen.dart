import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:good_will/Controller/screenController/cart_controller.dart';
import 'package:good_will/Controller/screenController/pharmacy_controller.dart';
import 'package:good_will/Core/Shared/appbar_with_name.dart';
import 'package:good_will/Data/Model/product_model.dart';
import 'package:good_will/view/widgets/Pharmacy_widgets/screen_product_card_widget.dart';

class SearchProductsScreen extends StatelessWidget {
  const SearchProductsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(PharmacyControllerTemp());
    CartControllerTemp cartController = Get.put(CartControllerTemp());
    return Scaffold(
      appBar: AppbarWithName(name: 'Search'),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              GetBuilder<PharmacyControllerTemp>(
                builder: (controller) {
                  return Wrap(
                    spacing: 12,
                    runSpacing: 12,
                    children: List.generate(
                      controller.searchProducts.length,
                      (index) => Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: GestureDetector(
                          child: ScreenPopularProductCardWidget(
                            productModel: ProductModel.fromJson(
                              controller.products[index],
                            ),
                            onTap:
                                () => cartController.addCart(
                                  controller.products[index]['id'].toString(),
                                ),
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
