import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:good_will/Controller/screenController/pharmacy_controller.dart';
import 'package:good_will/Core/Constant/Dimensions.dart';
import 'package:good_will/Core/Constant/appcolor.dart';
import 'package:good_will/Core/Shared/appbar_with_name.dart';
import 'package:good_will/Data/Model/product_model.dart';
import 'package:good_will/view/screens/Home/Secend/home_screen.dart';
import 'package:good_will/view/widgets/Pharmacy_widgets/screen_order_quickly_widget.dart';
import 'package:good_will/view/widgets/Pharmacy_widgets/screen_product_card_widget.dart';
import 'package:good_will/view/widgets/search_bar_widget.dart';

class PharmacyScreen extends StatelessWidget {
  const PharmacyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(PharmacyControllerTemp());
    TextEditingController? searchcontroller;
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppbarWithName(name: 'Pharmacy'),
      body: Column(
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 30, vertical: 10),
            child: RoundedTextField(
              controller: searchcontroller,
              onChanged: (val) {},
              onSubmitted: (val) {},
              hint: 'Search drugs, category...',
            ),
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
                return ListView.separated(
                  separatorBuilder: (context, index) => SizedBox(width: 20),
                  scrollDirection: Axis.horizontal,
                  itemCount: controller.coupons.length,
                  itemBuilder: (context, i) {
                    return ScreenPopularProductCardWidget(
                      productModel: ProductModel.fromJson(
                        controller.products[i],
                      ),
                    );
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
                // 5;
                return ListView.separated(
                  separatorBuilder: (context, index) => SizedBox(width: 20),
                  scrollDirection: Axis.horizontal,
                  itemCount: displayCount,
                  itemBuilder: (context, i) {
                    if (i < 5) {
                      return ScreenOnSaleProductCardWidget(
                        productModel: ProductModel.fromJson(
                          controller.products[i],
                        ),
                      );
                    } else {
                      return Container(
                        width: 120,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          border: Border.all(color: Color(0xffE8EFFC)),
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              Container(
                                height: 60,
                                width: 60,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(50),
                                  color: Appcolor.IightBlue,
                                ),
                                child: Align(
                                  alignment: Alignment.center,
                                  child: Icon(Icons.add),
                                ),
                              ),
                              Text(
                                "See More",
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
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
