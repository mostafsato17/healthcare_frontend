import 'package:flutter/material.dart';

class UserprofileDeatilsWidget extends StatelessWidget {
  final String categorie;
  final String number;
  final String name;
  final String icon;
  // final String
  const UserprofileDeatilsWidget({
    super.key,
    required this.categorie,
    required this.number,
    required this.name,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      child: Column(
        children: [
          Image.asset(
            'assets/images/Vector-$icon' /* color: Color(0xff407bff), size: 35*/,
          ),
          Text(
            name,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: Color(0xff729eea),
            ),
          ),
          Text(
            "$number $categorie",
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: Color(0xff407BFF),
              fontSize: 20,
            ),
          ),
        ],
      ),
    );
  }
}
