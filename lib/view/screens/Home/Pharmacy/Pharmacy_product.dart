import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:good_will/Controller/screenController/cart_controller.dart';
import 'package:good_will/Controller/screenController/favorite_controller.dart';
import 'package:good_will/Controller/screenController/product_controller.dart';
import 'package:good_will/Core/Constant/appcolor.dart';
import 'package:good_will/Core/Shared/appbar_with_name.dart';
import 'package:good_will/view/widgets/Pharmacy_widgets/product_stars_widget.dart';

class PharmacyProduct extends StatefulWidget {
  final int quantity;
  const PharmacyProduct({super.key, required this.quantity});

  @override
  State<PharmacyProduct> createState() => _PharmacyProductState();
}

class _PharmacyProductState extends State<PharmacyProduct> {
  late int quantity2;

  @override
  void initState() {
    super.initState();
    quantity2 = widget.quantity;
  }

  @override
  Widget build(BuildContext context) {
    Get.put(ProductControllertemp());
    CartControllerTemp cartController = Get.put(CartControllerTemp());
    FavoriteControllerTemp favController = Get.put(FavoriteControllerTemp());

    return Scaffold(
      appBar: AppbarWithName(name: 'Pharmacy', isCheckout: true),
      body: Padding(
        padding: const EdgeInsets.all(30),
        child: GetBuilder<ProductControllertemp>(
          builder: (controller) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Align(
                  alignment: Alignment.center,
                  child: Image.network(
                    controller.productModel.productPhoto!,
                    width: 150,
                    loadingBuilder: (context, child, loadingProgress) {
                      if (loadingProgress == null) return child;
                      return SizedBox(
                        width: 55,
                        height: 53,
                        child: Center(
                          child: CircularProgressIndicator(strokeWidth: 2),
                        ),
                      );
                    },
                    errorBuilder: (context, error, stackTrace) {
                      return Icon(Icons.broken_image, size: 55);
                    },
                  ),
                ),
                const SizedBox(height: 20),
                Text(
                  controller.productModel.productName!,
                  style: const TextStyle(
                    fontWeight: FontWeight.w900,
                    fontSize: 20,
                  ),
                ),
                const SizedBox(height: 10),

                Row(
                  children: [
                    Text(
                      '${controller.productModel.productQuantity.toString()}${controller.productModel.productMlOrPcs == 1 ? 'ml' : 'pcs'}',
                      style: const TextStyle(
                        color: Appcolor.Grey,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const Spacer(),
                    GestureDetector(
                      onTap: () { 
                        favController.productfavorite(
                          controller.productModel.id.toString(),
                        );
                        controller.changeHeart();
                      },
                      child: Image.asset(controller.heart),
                    ),
                  ],
                ),
                const ProductStarsWidget(),
                const SizedBox(height: 30),

                Row(
                  children: [
                    GestureDetector(
                      onTap: () {
                        if (quantity2 > 0) {
                          setState(() {
                            quantity2--;
                          });
                          cartController.removeCart(
                            controller.productModel.id.toString(),
                          );
                        }
                      },
                      child: const Icon(Icons.remove),
                    ),
                    const SizedBox(width: 23),
                    Text(
                      quantity2.toString(),
                      style: const TextStyle(fontSize: 24),
                    ),
                    const SizedBox(width: 23),
                    GestureDetector(
                      onTap: () {
                        setState(() {
                          quantity2++;
                        });
                        cartController.addCart(
                          controller.productModel.id.toString(),
                        );
                      },
                      child: Container(
                        height: 32,
                        width: 32,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(2.5),
                          color: const Color(0xff407CE2),
                        ),
                        child: const Center(
                          child: Icon(Icons.add, color: Colors.white, size: 15),
                        ),
                      ),
                    ),
                    const Spacer(),
                    Text(
                      "\$${controller.productModel.productNewPrice}",
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 32),
                const Text(
                  'Description',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 5),

                Wrap(
                  children: [
                    Text(
                      controller.productModel.productDesc!,
                      style: TextStyle(
                        color: Colors.grey.shade600,
                        fontWeight: FontWeight.normal,
                      ),
                    ),
                  ],
                ),

                const Spacer(),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xff407CE2),
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                    child: const Text(
                      'Buy',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
