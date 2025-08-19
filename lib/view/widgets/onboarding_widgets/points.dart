import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:good_will/Controller/otherController/introdection_controller.dart';
import 'package:good_will/Data/Datasource/static/static.dart';

class intropoints extends StatelessWidget {
  const intropoints({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<introcontrollerimp>(
      builder: (controller) {
        return Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ...List.generate(intropages.length, (index) {
              return AnimatedContainer(
                margin: EdgeInsets.only(right: 5),
                duration: Duration(milliseconds: 900),
                width: 14,
                height: 4,
                decoration: BoxDecoration(
                  color:
                      controller.current == index
                          ? Color(0xff407ce2)
                          : Color(0xffc6d8f6),
                  borderRadius: BorderRadius.circular(10),
                ),
              );
            }),
          ],
        );
      },
    );
  }
}
