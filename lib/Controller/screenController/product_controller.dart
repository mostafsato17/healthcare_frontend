import 'package:get/get.dart';
import 'package:good_will/Controller/screenController/pharmacy_controller.dart';
import 'package:good_will/Core/Class/StatutsRequest.dart';
import 'package:good_will/Data/Model/product_model.dart';

abstract class ProductController extends GetxController {}

class ProductControllertemp extends ProductController {
  PharmacyControllerTemp pharmacyControllerTemp = Get.put(
    PharmacyControllerTemp(),
  );
  late StatutsRequest statutsRequest;

  late ProductModel productModel;
  @override
  void onInit() {
    intialdata();
    super.onInit();
  }

  @override
  intialdata() async {
    statutsRequest = StatutsRequest.loading;
    productModel = Get.arguments['productModel'];
    statutsRequest = StatutsRequest.success;
    update();
  }
}
