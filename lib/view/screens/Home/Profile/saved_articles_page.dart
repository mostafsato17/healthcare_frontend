import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:good_will/Controller/screenController/favorite_controller.dart';
import 'package:good_will/Controller/screenController/home_article_controller.dart';
import 'package:good_will/Core/Shared/appbar_with_name.dart';
import 'package:good_will/view/widgets/articale_card_widget.dart';

class SavedArticlesPage extends StatelessWidget {
  const SavedArticlesPage({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(FavoriteControllerTemp());
    Get.put(HomeArticleControllerTemp());
    return Scaffold(
      appBar: AppbarWithName(name: 'Saved'),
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
                            onTap: () {},
                            child: Icon(
                              controller
                                          .showFavoriteArticles[index]
                                          .isFavorite ==
                                      '1'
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
