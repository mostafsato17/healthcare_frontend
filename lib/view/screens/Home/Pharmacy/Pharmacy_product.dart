import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:good_will/Controller/screenController/product_controller.dart';
import 'package:good_will/Core/Constant/appcolor.dart';
import 'package:good_will/Core/Shared/appbar_with_name.dart';
 
class PharmacyProduct extends StatelessWidget {
  const PharmacyProduct({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(ProductControllertemp());
    return Scaffold(
      appBar: AppbarWithName(name: 'Pharmacy',isCheckout: true,),
      body: Padding(
        padding: const EdgeInsets.all(30),
        child: GetBuilder<ProductControllertemp>(
          builder: (controller) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Align(
                  alignment: Alignment.center,
                  child: Image.asset(
                    'assets/images/calcium-l-lysine-hydrochloride-and-vitamin-d3-tablets-500x500.png',
                  ),
                ),
                Text(
                  // "OBH Combi",
                  controller.productModel.productName!,
                  style: TextStyle(fontWeight: FontWeight.w900, fontSize: 20),
                ),
                Row(
                  children: [
                    Text(
                      // "75ml",
                      '${controller.productModel.productQuantity.toString()}${controller.productModel.productMlOrPcs == 1 ? 'ml' : 'pcs'}',
                      style: TextStyle(
                        color: Appcolor.Grey,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Spacer(),
                    Icon(Icons.favorite, color: Colors.red),
                  ],
                ),
                Row(
                  children: [
                    Icon(Icons.star, size: 15, color: Color(0xff407CE2)),
                    Icon(Icons.star, size: 15, color: Color(0xff407CE2)),
                    Icon(Icons.star, size: 15, color: Color(0xff407CE2)),
                    Icon(Icons.star, size: 15, color: Color(0xff407CE2)),
                    SizedBox(width: 2.5),
                    Text(
                      "4.0",
                      style: TextStyle(
                        color: Color(0xff407CE2),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 30),
                Row(
                  children: [
                    Icon(Icons.remove),
                    SizedBox(width: 23),
                    Text('1', style: TextStyle(fontSize: 24)),
                    SizedBox(width: 23),

                    Container(
                      height: 32,
                      width: 32,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(2.5),
                        color: Color(0xff407CE2),
                      ),
                      child: Center(
                        child: Icon(Icons.add, color: Colors.white, size: 15),
                      ),
                    ),
                    Spacer(),
                    Text(
                      "\$${controller.productModel.productNewPrice}",
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 32),

                Text(
                  'Description',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 5),

                Wrap(
                  children: [
                    Text(
                      // "OBH COMBI  is a cough medicine containing, Paracetamol, Ephedrine HCl, and Chlorphenamine maleate which is used to relieve coughs accompanied by flu symptoms such as fever, headache, and sneezing... Read more",
                      controller.productModel.productDesc!,
                      style: TextStyle(
                        color: Colors.grey.shade600,
                        fontWeight: FontWeight.normal,
                      ),
                    ),
                  ],
                ),
                // SizedBox(height: 42),
                Spacer(),
                Container(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color(0xff407CE2),
                      padding: EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                    child: Text(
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
