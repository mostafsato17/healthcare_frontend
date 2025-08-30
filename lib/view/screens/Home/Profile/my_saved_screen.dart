import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:good_will/Controller/screenController/cart_controller.dart';
import 'package:good_will/Controller/screenController/pharmacy_controller.dart';
import 'package:good_will/Core/Constant/appcolor.dart';
import 'package:good_will/Core/Shared/appbar_with_name.dart';
import 'package:good_will/Data/Model/product_model.dart';
import 'package:good_will/view/widgets/Pharmacy_widgets/screen_product_card_widget.dart';

class MySavedScreen extends StatelessWidget {
  const MySavedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    CartControllerTemp cartController = Get.put(CartControllerTemp());

    Get.put(PharmacyControllerTemp());
    return Scaffold(
      appBar: AppbarWithName(name: 'My Saved'),
      body: Padding(
        padding: EdgeInsets.all(12),
        child: GetBuilder<PharmacyControllerTemp>(
          builder: (controller) {
            if (controller.favoriteProduct.isEmpty) {
              return Center(
                child: Text(
                  'Nothing in saved',
                  style: TextStyle(fontSize: 35, color: Appcolor.Blue,fontWeight: FontWeight.bold),
                ),
              );
            }

            return SingleChildScrollView(
              child: Wrap(
                spacing: 12,
                runSpacing: 12,
                children: List.generate(controller.favoriteProduct.length, (i) {
                  return SizedBox(
                    width: (MediaQuery.of(context).size.width - 48) / 3,
                    child: ScreenPopularProductCardWidget(
                      productModel: ProductModel.fromJson(
                        controller.favoriteProduct[i],
                      ),
                      onTap:
                          () => cartController.addCart(
                            controller.favoriteProduct[i]['id'].toString(),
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
