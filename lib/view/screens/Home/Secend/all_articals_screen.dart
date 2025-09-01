import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:good_will/Controller/screenController/favorite_controller.dart';
import 'package:good_will/Controller/screenController/home_article_controller.dart';
import 'package:good_will/view/widgets/articale_card_widget.dart';

import 'home_screen.dart';

class AllArticalsScreen extends StatelessWidget {
  const AllArticalsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(FavoriteControllerTemp());
    Get.put(HomeArticleControllerTemp());
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.black),

          onPressed: () => Get.to(Homescreen()),
        ),
        title: Text(
          'All Articles',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: GetBuilder<HomeArticleControllerTemp>(
        builder: (controller) {
          return Padding( 
            padding: EdgeInsets.all(10), 
            child: ListView.builder(
              itemCount: controller.articels.length,
              itemBuilder: (context, index) {
                return GestureDetector(
                  child: ArticaleCardWidget(
                    title: controller.articels[index].title!,
                    date: controller.articels[index].createdAt!.split('T')[0],
                    image: controller.articels[index].articlePhoto!,
                    icon: GetBuilder<FavoriteControllerTemp>(
                      builder: (controller) {
                        return Align(
                          alignment: Alignment(0.0, -0.8),
                          child: GestureDetector(
                            onTap: () {
                              print(
                                controller.showFavoriteArticles[index].articleId
                                    .toString(),
                              );
                              if (controller
                                      .showFavoriteArticles[index]
                                      .isFavorite ==
                                  1) {
                                controller.removefavorite(
                                  controller
                                      .showFavoriteArticles[index]
                                      .articleId
                                      .toString(),
                                );
                              } else {
                                controller.addfavorite(
                                  controller
                                      .showFavoriteArticles[index]
                                      .articleId
                                      .toString(),
                                );
                              }
                            },
                            child: Icon(
                              controller
                                          .showFavoriteArticles[index]
                                          .isFavorite ==
                                      1
                                  ? Icons.bookmark
                                  : Icons.bookmark_outline_outlined,
                              color: Color(0xff407ce2),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
