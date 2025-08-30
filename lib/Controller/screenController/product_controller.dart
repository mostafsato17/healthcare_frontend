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
  late bool isFavorite;
  late String heart;

  late ProductModel productModel;
  @override
  void onInit() {
    intialdata();
    super.onInit();
  }

  @override
  intialdata() async {
    statutsRequest = StatutsRequest.loading;
    isFavorite = Get.arguments['bool'];
    productModel = Get.arguments['productModel'];
    print("******************************************");
    print(isFavorite);
    print("******************************************");
    heart =
        (isFavorite == true)
            ? "assets/images/Heart.png"
            : "assets/images/BHeart.png";
    statutsRequest = StatutsRequest.success;
    update();
  }

  String changeHeart() {
    if (heart == "assets/images/Heart.png") {
      update();
      return heart = "assets/images/BHeart.png";
    } else {
      update();

      return heart = "assets/images/Heart.png";
    }
  }
}
