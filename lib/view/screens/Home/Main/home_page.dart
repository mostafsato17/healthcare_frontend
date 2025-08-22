import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:good_will/Controller/screenController/favorite_controller.dart';
import 'package:good_will/Controller/screenController/home_article_controller.dart';
import 'package:good_will/view/screens/Home/Secend/all_articals_screen.dart';
import 'package:good_will/view/widgets/articale_card_widget.dart';
import 'package:good_will/view/widgets/home_circular_widget.dart';
import 'package:good_will/view/widgets/search_bar_widget.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    // FavoriteControllerTemp favoriteController = Get.put(
    //   FavoriteControllerTemp(),
    // );
    Get.put(FavoriteControllerTemp()); // Initialize FavoriteController here

    Get.put(HomeArticleControllerTemp());
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xffd5ecf4), Color(0xffd5ecf4)],
            stops: [0.0, 0.3],
          ),
        ),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Container(
                height: 240,
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  children: [
                    Expanded(
                      flex: 2,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          // IconButton(
                          //   onPressed: () async {
                          //     final prefs =
                          //         await SharedPreferences.getInstance();
                          //     await prefs.setString("step", "1");
                          //     Get.off(OnboardingScreen());
                          //   },
                          //   icon: Icon(Icons.logout),
                          // ),
                          // IconButton(
                          //   onPressed: () async {
                          //     final prefs =
                          //         await SharedPreferences.getInstance();
                          //     // await prefs.
                          //     await prefs.setString("step", "0");

                          //     Get.off(Introdectionpage());
                          //   },
                          //   icon: Icon(Icons.exposure_zero),
                          // ),
                          GetBuilder<HomeArticleControllerTemp>(
                            builder: (controller) {
                              return CircleAvatar(
                                radius: 40,
                                backgroundImage: NetworkImage(
                                  'http://10.0.2.2:8000/storage/${controller.image}',
                                ),
                              );
                            },
                          ),
                          SizedBox(height: 10),
                          Text(
                            "Welcome !",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: 8),

                          GetBuilder<HomeArticleControllerTemp>(
                            //dr
                            builder: (controller) {
                              return Text(
                                // controller.userName[0].toUpperCase() +
                                // controller.userName.substring(1) ??
                                // 'Default',
                                controller.userName,
                                style: TextStyle(fontSize: 16),
                              );
                            },
                          ),
                          SizedBox(height: 8),
                          Text(
                            "How is it going today ?",
                            style: TextStyle(
                              fontSize: 13,
                              color: Color(0xffADC3C9),
                            ),
                          ),
                        ],
                      ),
                    ),
                    SingleChildScrollView(
                      child: Column(
                        children: [
                          SizedBox(height: 20),
                          Image.asset('assets/images/young-woman.png'),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(20),
                    topRight: Radius.circular(20),
                  ),
                ),
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 30, vertical: 20),
                  child: Column(
                    children: [
                      // SearchBarWidget(),
                      GetBuilder<HomeArticleControllerTemp>(
                        builder: (controller) {
                          return RoundedTextField(
                            controller: controller.searchcontroller,
                            onChanged: (val) {
                              controller.checkchange(val);
                            },
                            onSubmitted: (val) {
                              controller.onSearch();
                            },
                            hint: 'Search doctor, drugs, articles...',
                          );
                        }, 
                      ),
                      GetBuilder<HomeArticleControllerTemp>(
                        builder: (controller) {
                          return Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              HomeCircularWidget(
                                name: 'Top Doctors',
                                icon: Icons.dock_outlined,
                                onTap: () => controller.goToTopDoctor(),
                              ),
                              HomeCircularWidget(
                                name: 'Pharmacy',
                                icon: Icons.local_pharmacy,
                                onTap: () => controller.goToPharmacy(),
                              ),
                              HomeCircularWidget(
                                name: 'Ambulance',
                                icon: Icons.album_outlined,
                                onTap: () => controller.goToAmbulance(),
                              ),
                            ],
                          );
                        },
                      ),
                      SizedBox(height: 30),
                      Row(
                        children: [
                          Text(
                            "Health article",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Spacer(),
                          GestureDetector(
                            onTap: () => Get.to(AllArticalsScreen()),
                            child: Text(
                              'See all',
                              style: TextStyle(
                                color: Color(0xff407CE2),
                                fontSize: 12,
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 10), //dr
                      GetBuilder<HomeArticleControllerTemp>(
                        builder: (controller) {
                          return Column(
                            children: List.generate(
                              controller.articels.length,
                              (index) => ArticaleCardWidget(
                                title: controller.articels[index].title!,
                                date:
                                    controller.articels[index].createdAt!.split(
                                      'T',
                                    )[0],
                                // articalId:
                                // 1,
                                // controller.articels[index].articleId!,
                                image: controller.articels[index].articlePhoto!,
                                icon: GetBuilder<FavoriteControllerTemp>(
                                  builder: (controller) {
                                    return Align(
                                      alignment: Alignment(0.0, -0.8),
                                      child: GestureDetector(
                                        onTap: () {
                                          print(
                                            controller
                                                .showFavoriteArticles[index]
                                                .articleId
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
                                              // homeController
                                              //     .articels[index]
                                              //     .articleId
                                              //     .toString(),
                                            );
                                          } else {
                                            controller.addfavorite(
                                              controller
                                                  .showFavoriteArticles[index]
                                                  .articleId
                                                  .toString(),

                                              // homeController
                                              //     .articels[index]
                                              //     .articleId
                                              //     .toString(),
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
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
