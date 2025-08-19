import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:good_will/Core/Constant/Dimensions.dart';
import 'package:lottie/lottie.dart';

class ScrollableWithBackground extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 40),
        child: Column(
          children: [
            Container(
              margin: EdgeInsets.only(top: 65, bottom: 20),
              height: 131,
              width: GetWidth,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                color: Color(0xffdbe6f9),
              ),
            ),
            Center(child: Lottie.asset('assets/lotties/X3aJMfDAkr.json')),
            SvgPicture.asset('assets/images/Home_blue.svg'),
          ],
        ),
      ),
    );
  }
}
