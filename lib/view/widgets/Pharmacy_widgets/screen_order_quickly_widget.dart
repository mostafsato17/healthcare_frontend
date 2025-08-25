import 'package:flutter/material.dart';
import 'package:good_will/Core/Constant/Dimensions.dart';

class ScreenOrderQuicklyWidget extends StatelessWidget {
  const ScreenOrderQuicklyWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(15),
      margin: EdgeInsets.symmetric(horizontal: 30),
      height: 135,
      width: GetWidth,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: Color(0xffF0F5FD),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Text(
                "Order quickly with\nprescription",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              Container(
                height: 30,
                width: 136,
                decoration: BoxDecoration(
                  color: Color(0xff407CE2),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Center(
                  child: Text(
                    "Upload Prescription",
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
          Image.asset('assets/images/contractrqe 1.png', height: 500),
        ],
      ),
    );
  }
}
