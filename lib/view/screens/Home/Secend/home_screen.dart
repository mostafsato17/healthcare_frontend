import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:good_will/Controller/otherController/bottomAppBar_Controller.dart';
import 'package:good_will/Core/Shared/popscope_page.dart';
import 'package:good_will/view/widgets/home_widgets/bottomappbar_widget.dart';

class Homescreen extends StatelessWidget {
  const Homescreen({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(BottomappbarControllertemp());
    return GetBuilder<BottomappbarControllertemp>(
      builder: (controller) {
        return Scaffold(
          body: PopScopePage(
            page: controller.pages.elementAt(controller.current),
          ),
          bottomNavigationBar: Material(
            color: Colors.transparent,
            child: Container(
              height: 80,
              decoration: BoxDecoration(
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 12,
                    offset: Offset(0, -4),
                  ),
                ],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,

                children: [
                  ...List.generate(
                    controller.pages.length,
                    ((index) => cunstomBottomappbar(
                      fun: () {
                        controller.changepage(index);
                      },
                      name: controller.pagesName[index],
                      icon:
                          (controller.current == index)
                              ? controller.pageicons_Active[index]
                              : controller.pageicons_disActive[index],
                      active: (controller.current == index) ? true : false,
                    )),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
