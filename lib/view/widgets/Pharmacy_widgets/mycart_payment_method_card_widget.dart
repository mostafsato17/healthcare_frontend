import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:good_will/Core/Constant/Dimensions.dart';
import 'package:good_will/Core/Constant/appcolor.dart';

class MycartPaymentMethodCardWidget extends StatelessWidget {
  const MycartPaymentMethodCardWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(top: 10, bottom: 25),
      height: 50,
      width: GetWidth,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: Colors.white,
        border: Border.all(color: Appcolor.IightBlue),
      ),
      child: Row(
        children: [
          SizedBox(width: 20),
          Image.asset("assets/images/visa-svgrepo-com.png"),
          Spacer(),
          Text("Change", style: TextStyle(color: Appcolor.Grey)),
          SizedBox(width: 20),
        ],
      ),
    );
  }
}
