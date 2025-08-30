import 'package:flutter/material.dart';
import 'package:get/get_navigation/src/snackbar/snackbar.dart';

class HomeCircularWidget extends StatelessWidget {
  final Function()? onTap;
  final String name;
  final String icon;
  const HomeCircularWidget({
    super.key,
    required this.name,
    required this.icon,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Container(
            margin: EdgeInsets.only(bottom: 5),
            height: 45,
            width: 45,
            decoration: BoxDecoration(
              color: Color(0xff407ce2),
              borderRadius: BorderRadius.circular(50),
            ),
            child: Align(
              alignment: Alignment.center,
              child: Image.asset('assets/images/$icon',height: 35,),
              // child: Icon(icon, color: Colors.white),
            ),
          ),
          Text(name, style: TextStyle()),
        ],
      ),
    );
  }
}
