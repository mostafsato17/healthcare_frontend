import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:good_will/Controller/screenController/doctor_details_controller.dart';
import 'package:good_will/Controller/screenController/favorite_controller.dart';
import 'package:good_will/Controller/screenController/home_article_controller.dart';
import 'package:good_will/Core/Shared/appbar_with_name.dart';
import 'package:good_will/view/screens/Home/Secend/doctor_detail_screen.dart';
import 'package:good_will/view/widgets/articale_card_widget.dart';
import 'package:good_will/view/widgets/home_widgets/TopDoctor/Doctor_card_widget.dart';

class Searchpage extends StatelessWidget {
  const Searchpage({super.key});

  @override
  Widget build(BuildContext context) {
    DoctorDetailsControllerTemp controllerDeatils = Get.put(
      DoctorDetailsControllerTemp(),
    );
    Get.put(HomeArticleControllerTemp());
    Get.put(FavoriteControllerTemp());

    return Scaffold(
      appBar: AppbarWithName(name: 'Search'),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const Align(
                alignment: Alignment.center,
                child: Text("Doctors"),
              ), //la
              const SizedBox(height: 20),

              /// Doctors List
              GetBuilder<HomeArticleControllerTemp>(
                //dr
                builder: (controller) {
                  return Column(
                    children: List.generate(
                      controller.searchDoctors.length,
                      (index) => Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: GestureDetector(
                          onTap: () {
                            controllerDeatils.getData(
                              controller.searchDoctors[index]['id'].toString(),
                            );
                            Get.to(
                               DoctorDetailScreen(
                                doctorId: controller.searchDoctors[index]['id'],
                              ),
                            );
                          },
                          child: DoctorCardWidget(
                            name:
                                controller.searchDoctors[index]['doctor_name'],
                            spec: controller.searchDoctors[index]['specialty'],
                            rating: controller.searchDoctors[index]['rating'],
                            location:
                                controller.searchDoctors[index]['location'],
                            image:
                                'assets/images/5b69b8e2b7ae340f2b71022f77a55de8.jpg',
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),

              const SizedBox(height: 20),
              const Align(
                alignment: Alignment.center,
                child: Text("Articales"),
              ),
              const SizedBox(height: 20),

              /// Articles List
              GetBuilder<HomeArticleControllerTemp>(
                builder: (controller) {
                  return Column(
                    children: List.generate(
                      controller.searchArticals.length,
                      (index) => Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: ArticaleCardWidget(
                          title: controller.articels[index].title!,
                          date:
                              controller.articels[index].createdAt!.split(
                                'T',
                              )[0],
                          // articalId: controller.articels[index].articleId!,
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
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
