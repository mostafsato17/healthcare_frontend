import 'package:flutter/material.dart';

class ProductStarsWidget extends StatelessWidget {
  const ProductStarsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(Icons.star, size: 15, color: Color(0xff407CE2)),
        Icon(Icons.star, size: 15, color: Color(0xff407CE2)),
        Icon(Icons.star, size: 15, color: Color(0xff407CE2)),
        Icon(Icons.star, size: 15, color: Color(0xff407CE2)),
        SizedBox(width: 2.5),
        Text(
          "4.0",
          style: TextStyle(
            color: Color(0xff407CE2),
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}
