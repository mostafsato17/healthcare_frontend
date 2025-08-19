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
          // onPressed: () => Navigator.pop(context),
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
            padding: EdgeInsets.all(10),//dr 
            child: ListView.builder(
              // separatorBuilder: (BuildContext context, int index) {
              //   return SizedBox(height: 20);
              // },
              itemCount: controller.articels.length,
              itemBuilder: (context, index) {
                return GestureDetector(
                  // onTap: () {
                  //   controllerDeatils.getData(
                  //     controller.topDoctors[index]['id'].toString(),
                  //   );
                  //   Get.to(DoctorDetailScreen());
                  // },
                  child: ArticaleCardWidget(
                    title: controller.articels[index].title!,
                    date: controller.articels[index].createdAt!.split('T')[0],
                    // articalId: controller.articels[index].articleId!,
                    image: controller.articels[index].articlePhoto!,
                     icon: GetBuilder<FavoriteControllerTemp>(
                                  builder: (controller) {
                                    return Align(
                                      alignment: Alignment(0.0, -0.8),
                                      child: GestureDetector(
                                        onTap: () {},
                                        child: Icon(
                                          controller.showFavoriteArticles[index].isFavorite ==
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
