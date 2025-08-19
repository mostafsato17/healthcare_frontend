import 'package:flutter/material.dart';
import 'package:good_will/Core/Constant/appcolor.dart';

class MycartDeatilsTitlePriceWidget extends StatelessWidget {
  final String title;
  final String price;
  final bool grey;
  const MycartDeatilsTitlePriceWidget({
    super.key,
    required this.title,
    required this.price,
    required this.grey,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          title,
          style: TextStyle(
            color: grey ? Appcolor.Grey : Colors.black,
            fontWeight: grey ? FontWeight.normal : FontWeight.bold,
          ),
        ),
        Spacer(),
        Text(
          "\$$price",
          style: TextStyle(
            color: grey ? Appcolor.Grey : Colors.black,
            fontWeight: grey ? FontWeight.normal : FontWeight.bold,
          ),
        ),
      ],
    );
  }
}
