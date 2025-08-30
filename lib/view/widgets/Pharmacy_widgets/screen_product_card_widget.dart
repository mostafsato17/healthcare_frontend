import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:good_will/Controller/screenController/pharmacy_controller.dart';
import 'package:good_will/Core/Constant/appcolor.dart';
import 'package:good_will/Data/Model/product_model.dart';

class ScreenPopularProductCardWidget extends GetView<PharmacyControllerTemp> {
  final ProductModel productModel;
  final Function()? onTap;
  const ScreenPopularProductCardWidget({
    Key? key,
    required this.productModel,
    this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap:
          () => controller.getQuantitytData(
            productModel.id.toString(),
            productModel,
          ),
      child: Container(
        padding: EdgeInsets.all(7.5),
        height: 165,
        width: 118,
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border.all(color: Color(0xffE8EFFC)),
          borderRadius: BorderRadius.circular(15),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 10),
            Align(
              alignment: Alignment.center,
              child: Image.network(
                productModel.productPhoto!,
                width: 50,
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
                // 'assets/images/ef58faa9a71e47e02e217bca7aa11595.png',
              ),
            ),
            Spacer(),
            Text(
              productModel.productName!,
              style: TextStyle(fontWeight: FontWeight.w800),
              overflow: TextOverflow.fade,
              maxLines: 2,
            ),
            Text(
              "${productModel.productQuantity} ${productModel.productMlOrPcs == 1 ? "ml" : 'pcs'}",
              style: TextStyle(fontSize: 12, color: Appcolor.Grey),
            ),
            SizedBox(height: 3),
            Row(
              children: [
                Text(
                  "\$${productModel.productNewPrice}",
                  style: TextStyle(fontWeight: FontWeight.w800, fontSize: 14),
                ),

                Spacer(),
                GestureDetector(
                  onTap: onTap,
                  child: Container(
                    height: 18,
                    width: 18,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(2.5),
                      color: Color(0xff407CE2),
                    ),
                    child: Center(
                      child: Icon(Icons.add, color: Colors.white, size: 15),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class ScreenOnSaleProductCardWidget extends GetView<PharmacyControllerTemp> {
  final ProductModel productModel;
  final Function()? onTap;
  const ScreenOnSaleProductCardWidget({
    Key? key,
    required this.productModel,
    this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap:
          () => controller.getQuantitytData(
            productModel.id.toString(),
            productModel,
          ),
      child: Container(
        padding: EdgeInsets.all(7.5),
        height: 165,
        width: 118,
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border.all(color: Color(0xffE8EFFC)),
          borderRadius: BorderRadius.circular(15),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 10),
            Align(
              alignment: Alignment.center,
              child: Image.network(
                productModel.productPhoto!,
                width: 50,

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
                // 'assets/images/ef58faa9a71e47e02e217bca7aa11595.png',
              ),
            ),
            Spacer(),
            Text(
              productModel.productName!,
              style: TextStyle(fontWeight: FontWeight.w800),
              maxLines: 2,
              overflow: TextOverflow.fade,
            ),
            Text(
              "${productModel.productQuantity} ${productModel.productMlOrPcs == 1 ? "ml" : 'pcs'}",
              style: TextStyle(fontSize: 12, color: Appcolor.Grey),
            ),
            SizedBox(height: 3),
            Row(
              children: [
                Text(
                  "\$${productModel.productNewPrice}",
                  style: TextStyle(fontWeight: FontWeight.w800, fontSize: 14),
                ),
                SizedBox(width: 5),

                if (productModel.productPrice != productModel.productNewPrice)
                  Text(
                    '\$${productModel.productPrice}',
                    style: TextStyle(
                      decoration: TextDecoration.lineThrough,
                      decorationColor: Appcolor.Grey,
                      decorationThickness: 2.0,
                      color: Appcolor.Grey,
                      fontSize: 8,
                    ),
                  ),

                Spacer(),
                GestureDetector(
                  onTap: onTap,
                  child: Container(
                    height: 18,
                    width: 18,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(2.5),
                      color: Color(0xff407CE2),
                    ),
                    child: Center(
                      child: Icon(Icons.add, color: Colors.white, size: 15),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
