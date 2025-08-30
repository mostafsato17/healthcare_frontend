import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:good_will/Controller/screenController/cart_controller.dart';
import 'package:good_will/Controller/screenController/pharmacy_controller.dart';
import 'package:good_will/Core/Constant/Dimensions.dart';
import 'package:good_will/Core/Constant/appcolor.dart';
import 'package:good_will/Core/Shared/appbar_with_name.dart';
import 'package:good_will/Data/Model/product_model.dart';
import 'package:good_will/view/screens/Home/Pharmacy/all_onsale_products_screen.dart';
import 'package:good_will/view/screens/Home/Pharmacy/all_products_screen.dart';
import 'package:good_will/view/widgets/Pharmacy_widgets/screen_order_quickly_widget.dart';
import 'package:good_will/view/widgets/Pharmacy_widgets/screen_product_card_widget.dart';
import 'package:good_will/view/widgets/Pharmacy_widgets/see_more_widget.dart';
import 'package:good_will/view/widgets/search_bar_widget.dart';

class PharmacyScreen extends StatelessWidget {
  const PharmacyScreen({super.key}); 

  @override
  Widget build(BuildContext context) {
    Get.put(PharmacyControllerTemp()); 
    CartControllerTemp cartController = Get.put(CartControllerTemp());
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppbarWithName(name: 'Pharmacy', isCheckout: true),
      body: Column(
        children: [
          GetBuilder<PharmacyControllerTemp>(
            builder: (controller) {
              return Padding(
                padding: EdgeInsets.symmetric(horizontal: 30, vertical: 10),
                child: RoundedTextField(
                  controller: controller.searchcontroller,
                  onChanged: (val) {
                    controller.checkchange(val);
                  },
                  onSubmitted: (val) {
                    controller.onSearch();
                  },
                  hint: 'Search drugs, category...',
                ),
              );
            },
          ),
          ScreenOrderQuicklyWidget(),
          SizedBox(height: 20),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 30),
            child: Row(
              children: [
                Text(
                  "Popular Product",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
                ),
                Spacer(),
                GestureDetector(
                  onTap: () => Get.to(AllProductsScreen()),
                  child: Text(
                    'See all',
                    style: TextStyle(color: Color(0xff407CE2), fontSize: 12),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 20),
 
          Container(
            padding: EdgeInsets.symmetric(horizontal: 30),
            width: GetWidth,
            height: 165,
            child: GetBuilder<PharmacyControllerTemp>( 
              builder: (controller) {
                int displayCount =
                    controller.products.length > 5
                        ? 6
                        : controller.products.length;
                return ListView.separated(
                  separatorBuilder: (context, index) => SizedBox(width: 20),
                  scrollDirection: Axis.horizontal,
                  itemCount: displayCount, 
                  itemBuilder: (context, i) {
                    if (i < 5) {
                      return ScreenPopularProductCardWidget(
                        productModel: ProductModel.fromJson(
                          controller.products[i],
                        ),
                        onTap:
                            () => cartController.addCart(
                              controller.products[i]['id'].toString(),
                            ),
                      );
                    } else {
                      return SeeMoreWidget(
                        onTap: () => controller.goToSeeMorePopularProducts(),
                      );
                    }
                  },
                );
              },
            ),
          ),
          SizedBox(height: 20),

          Padding(
            padding: EdgeInsets.symmetric(horizontal: 30),
            child: Row(
              children: [
                Text(
                  "Product on Sale",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
                ),
                Spacer(),
                GestureDetector(
                  onTap: () => Get.to(AllOnSaleProductsScreen()),
                  child: Text(
                    'See all',
                    style: TextStyle(color: Color(0xff407CE2), fontSize: 12),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 20),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 30),
            width: GetWidth,
            height: 165,
            child: GetBuilder<PharmacyControllerTemp>(
              builder: (controller) {
                int displayCount =
                    controller.productsOnSale.length > 5
                        ? 6
                        : controller.productsOnSale.length;
                return ListView.separated(
                  separatorBuilder: (context, index) => SizedBox(width: 20),
                  scrollDirection: Axis.horizontal,
                  itemCount: displayCount,
                  itemBuilder: (context, i) {
                    if (i < 5) {
                      return ScreenOnSaleProductCardWidget(
                        productModel: ProductModel.fromJson(
                          controller.productsOnSale[i],
                        ),
                        onTap:
                            () => cartController.addCart(
                              controller.productsOnSale[i]['id'].toString(),
                            ),
                      );
                    } else {
                      return SeeMoreWidget(
                        onTap: () => controller.goToSeeMoreOnSaleProducts(),
                      );
                    }
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
