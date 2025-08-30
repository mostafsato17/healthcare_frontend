import 'package:get/get.dart';
import 'package:good_will/Core/Class/crud.dart';
import 'package:good_will/links.dart';

class FavoriteData extends GetxController {
  Crud crud;
  FavoriteData(this.crud);
  // Postdata(String articalId, String userId) async {
  //   var response = await crud.postData(applinks.addFavorite, {
  //     "user_id": userId,
  //     "article_id": articalId,
  //   });
  //   // return response.fold((l) => l, (r) => r);
  //   return response;
  // }

  // Getdata() async {
  //   var response = await crud.getData(applinks.getFavorites);
  //   return response;
  // }

  // checkFavorite(String userId) async {
  //   var response = await crud.postData(applinks.checkFavorite, {
  //     "user_id": userId,
  //   });
  //   // return response.fold((l) => l, (r) => r);
  //   return response;
  // }

  addfavorite(String userid, String articleId) async {
    var response = await crud.postData(applinks.addFavorite, {
      "user_id": userid,
      "article_id": articleId,
    });
    // return response.fold((l) => l, (r) => r);
    return response;
  }

  removefavorite(String userid, String articleId) async {
    var response = await crud.postData(applinks.removeFavorite, {
      "user_id": userid,
      "article_id": articleId,
    });
    // return response.fold((l) => l, (r) => r);
    return response;
  }

  productfavorite(String userid, String productId) async {
    var response = await crud.postData(applinks.favoriteProductAddOrRmv, {
      "user_id": userid,
      "product_id": productId,
    });
    // return response.fold((l) => l, (r) => r);
    return response;
  }

  // removeproductfavorite(String userid, String productId) async {
  //   var response = await crud.postData(applinks.removeProductFavorite, {
  //     "user_id": userid,
  //     "product_id": productId,
  //   });
  //   // return response.fold((l) => l, (r) => r);
  //   return response;
  // }

  ShowArticlesFavorite(String userId) async {
    var response = await crud.postData(applinks.showArticlesFavorites, {
      "id": userId,
    });
    // return response.fold((l) => l, (r) => r);
    return response;
  }
}
