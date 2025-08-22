import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:good_will/Core/Class/StatutsRequest.dart';
import 'package:good_will/Core/Functions/handlingdata.dart';
import 'package:good_will/Data/Datasource/remote/screenData/home_article_data.dart';
import 'package:good_will/Data/Model/artical_model.dart';
import 'package:good_will/view/screens/Home/Pharmacy/Pharmacy_screen.dart';
import 'package:good_will/view/screens/Home/Secend/ambilance_screen.dart';
import 'package:good_will/view/screens/Home/Secend/searchPage.dart';
import 'package:good_will/view/screens/Home/Secend/top_doctors_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

abstract class HomeArticleController extends GetxController {
  goToTopDoctor();
  goToPharmacy();
  goToAmbulance();
  getData();
} 

class HomeArticleControllerTemp extends HomeArticleController {
  StatutsRequest statutsRequest = StatutsRequest.none;
  HomeArticleData homeData = HomeArticleData(Get.find());
  TextEditingController? searchcontroller;
  List<ArticleModel> articels = [];
  List articelsResponse = [];
  List searchArticals = [];
  List searchDoctors = []; //dr
  String userName = '';
  String image = '';
  bool isSearch = false;

  @override
  void onInit() async {
    final prefs = await SharedPreferences.getInstance();
    image = prefs.getString("photo")!;
    // checkArticlesdata();
    print('------------------------http://10.0.2.2:8000/storage/$image');
    userName =
        await prefs.getString("username")![0].toUpperCase() +
        prefs.getString("username")!.substring(1);
    searchcontroller = TextEditingController();
    getData();
    super.onInit();
  }

  @override
  getData() async {
    // final prefs = await SharedPreferences.getInstance();
    statutsRequest = StatutsRequest.loading;
    update();
    var response = await homeData.Postdata();
    print("==========================$response");
    statutsRequest = handlingdata(response); //////////////// changes |
    if (StatutsRequest.success == statutsRequest) {
      if (response != null) {
        print("================ data fetch success ===============");
        articelsResponse.addAll(response['articles']);
        articels.addAll(articelsResponse.map((e) => ArticleModel.fromJson(e)));

        print("+++++++++++++===============================$articels");
      } else {
        statutsRequest = StatutsRequest.failure;
      }
    }
    update();
  }

  @override
  goToAmbulance() {
    Get.to(AmbilanceScreen());
    update();
  }

  @override
  goToPharmacy() {
    Get.to(PharmacyScreen());
    update();
  }

  @override
  goToTopDoctor() {
    Get.to(TopDoctorsScreen());
    update();
  }

  checkchange(val) {
    if (val == "") {
      statutsRequest = StatutsRequest.none;
      isSearch = false;
    }
    update();
  }

  onSearch() {
    isSearch = true;
    Get.to(Searchpage());
    getSearchdata();

    searchcontroller?.clear();
    update(); //dr
  }

  getSearchdata() async {
    statutsRequest = StatutsRequest.loading;
    var response = await homeData.searchdata(searchcontroller!.text);
    print("==========================$response");
    statutsRequest = handlingdata(response);
    if (StatutsRequest.success == statutsRequest) {
      if (response != null) {
        searchArticals = response['articles'];
        searchDoctors = response['doctors'];
        print('SEARCH *************** $searchArticals');
        print('SEARCH *************** $searchDoctors');
        // bookdata.addAll(responsedata.map((e) => BookModel.fromJson(e)));
      } else {
        statutsRequest = StatutsRequest.failure;
      }
    }
    update();
  }
}
