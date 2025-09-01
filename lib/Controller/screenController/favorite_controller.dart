import 'package:get/get.dart';
import 'package:toastification/toastification.dart';
import 'package:good_will/Core/Functions/toast_helper.dart';
import 'package:good_will/Core/Class/StatutsRequest.dart';
import 'package:good_will/Core/Functions/handlingdata.dart';
import 'package:good_will/Data/Datasource/remote/screenData/favorite_data.dart';
import 'package:good_will/Data/Model/artical_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

abstract class FavoriteController extends GetxController {}

class FavoriteControllerTemp extends FavoriteController {
  StatutsRequest statutsRequest = StatutsRequest.none;
  FavoriteData favoriteData = FavoriteData(Get.find());
  List<ArticleModel> showFavoriteArticles = [];
  List favorite = [];

  @override
  void onInit() {
    checkArticlesdata();
    super.onInit();
  } 

  checkArticlesdata() async {
    statutsRequest = StatutsRequest.loading;
    final prefs = await SharedPreferences.getInstance();
    int? id = prefs.getInt('id');
    var response = await favoriteData.ShowArticlesFavorite(id.toString());

    statutsRequest = handlingdata(response);
    if (StatutsRequest.success == statutsRequest) {
      if (response != null) {
        favorite.addAll(response['articles']);
        showFavoriteArticles.addAll(
          favorite.map((e) => ArticleModel.fromJson(e)),
        );

        print('Kanye East ====================== $showFavoriteArticles');
      } else {
        statutsRequest = StatutsRequest.failure;
      }
    }
    update();
  }
 
  addfavorite(String articleId) async {
    statutsRequest = StatutsRequest.loading;
    final prefs = await SharedPreferences.getInstance();
    int? id = prefs.getInt('id');
    var response = await favoriteData.addfavorite(id.toString(), articleId);
    print("==========================$response");
    statutsRequest = handlingdata(response);
    if (StatutsRequest.success == statutsRequest) {
      if (response['status'] == "success") {
        int index = showFavoriteArticles.indexWhere(
          (article) => article.articleId.toString() == articleId,
        );
        if (index != -1) {
          showFavoriteArticles[index].isFavorite = 1;
        }

        showAppToast(
          title: "Favorite",
          message: "Added to Favorite!",
          type: ToastificationType.success,
        );
      } else {
        print('Failed');
        statutsRequest = StatutsRequest.failure;
      }
    }
    update();
  }

  removefavorite(String articleId) async {
    statutsRequest = StatutsRequest.loading;
    final prefs = await SharedPreferences.getInstance();
    int? id = prefs.getInt('id');
    var response = await favoriteData.removefavorite(id.toString(), articleId);
    print("==========================$response");
    statutsRequest = handlingdata(response);
    if (StatutsRequest.success == statutsRequest) {
      if (response['status'] == "success") {
        int index = showFavoriteArticles.indexWhere(
          (article) => article.articleId.toString() == articleId,
        );
        if (index != -1) {
          showFavoriteArticles[index].isFavorite = 0;
        }
        showAppToast(
          title: "Favorite",
          message: "Removed from Favorite!",
          type: ToastificationType.info,
        );
      } else {
        print('Failed');
        statutsRequest = StatutsRequest.failure;
      }
    }
    update();
  }

  // removeproductfavorite(String productId) async {
  //   statutsRequest = StatutsRequest.loading;
  //   final prefs = await SharedPreferences.getInstance();
  //   int? id = prefs.getInt('id');
  //   var response = await favoriteData.removeproductfavorite(
  //     id.toString(),
  //     productId,
  //   );
  //   print("==========================$response");
  //   statutsRequest = handlingdata(response);
  //   if (StatutsRequest.success == statutsRequest) {
  //     if (response['status'] == "success") {
  //       // int index = showFavoriteArticles.indexWhere(
  //       //   (article) => article.articleId.toString() == articleId,
  //       // );
  //       // if (index != -1) {
  //       //   showFavoriteArticles[index].isFavorite = 0;
  //       // }
  //       showAppToast(
  //         title: "Favorite",
  //         message: "Removed from Favorite!",
  //         type: ToastificationType.info,
  //       );
  //     } else {
  //       print('Failed');
  //       statutsRequest = StatutsRequest.failure;
  //     }
  //   }
  //   update();
  // }

  productfavorite(String productId) async {
    statutsRequest = StatutsRequest.loading;
    final prefs = await SharedPreferences.getInstance();
    int? id = prefs.getInt('id');
    var response = await favoriteData.productfavorite(id.toString(), productId);
    print("==========================$response");
    statutsRequest = handlingdata(response);
    if (StatutsRequest.success == statutsRequest) {
      if (response['status'] == "success") {
        // int index = showFavoriteArticles.indexWhere(
        //   (article) => article.articleId.toString() == articleId,
        // );
        // if (index != -1) {
        //   showFavoriteArticles[index].isFavorite = 0;
        // }
        showAppToast(
          title: "Favorite",
          // message: "Add to Favorite!",
          type: ToastificationType.info,
        );
      } else {
        print('Failed');
        statutsRequest = StatutsRequest.failure;
      }
    }
    update();
  }
}
