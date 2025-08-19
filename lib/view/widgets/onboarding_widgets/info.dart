import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:good_will/Controller/otherController/introdection_controller.dart';
import 'package:good_will/Data/Datasource/static/static.dart';
import 'package:good_will/view/widgets/onboarding_widgets/bottom.dart';
import 'package:good_will/view/widgets/onboarding_widgets/points.dart';

class introinform extends GetView<introcontrollerimp> {
  const introinform({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      // color: Colors.amber,
      height: 580,
      child: SafeArea(
        child: PageView.builder(
          controller: controller.PageControllera,
          onPageChanged: (value) {
            controller.onPageChange(value);
          },
          itemCount: intropages.length,
          itemBuilder: (context, i) {
            return Column(
              children: [
                Image.asset(intropages[i].image!),
                SizedBox(height: 30),
                Align(
                  alignment: Alignment(-0.8, 0.0),
                  child: Text(
                    intropages[i].text!,
                    style: TextStyle(fontWeight: FontWeight.w900, fontSize: 25),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
