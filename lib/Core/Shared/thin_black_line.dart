import 'package:flutter/material.dart';
import 'package:good_will/Core/Constant/Dimensions.dart';
import 'package:good_will/Core/Constant/appcolor.dart';

class ThinBlackLine extends StatelessWidget {
  const ThinBlackLine({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(top: 10, bottom: 16),
      height: 1,
      width: GetWidth,
      color: Appcolor.IightBlue,
    );
  }
}
