import 'package:flutter/material.dart';
import 'package:good_will/Core/Constant/appcolor.dart';

class SeeMoreWidget extends StatelessWidget {
  final Function()? onTap;
  const SeeMoreWidget({super.key, this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 120,
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border.all(color: Color(0xffE8EFFC)),
          borderRadius: BorderRadius.circular(15),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Container(
                height: 60,
                width: 60,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(50),
                  color: Appcolor.IightBlue,
                ),
                child: Align(alignment: Alignment.center, child: Icon(Icons.add)),
              ),
              Text(
                "See More",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
