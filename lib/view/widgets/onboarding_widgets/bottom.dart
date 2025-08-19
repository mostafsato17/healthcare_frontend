import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:good_will/Controller/otherController/introdection_controller.dart';

class introbuttom extends GetView<introcontrollerimp> {
  const introbuttom({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Color(0xff407ce2),
        borderRadius: BorderRadius.circular(50),
      ),
      height: 56,
      width: 56,
      child: MaterialButton(
        onPressed: () {
          controller.Next();
        },
        child: Align(child: Icon(Icons.arrow_forward, color: Colors.white)),
      ),
    );
  }
}
