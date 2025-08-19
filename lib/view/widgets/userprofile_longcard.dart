import 'package:flutter/material.dart';

class UserprofileLongcard extends StatelessWidget {
  final IconData icon;
  final String name;
  final Function()? onTap;
  const UserprofileLongcard({
    super.key,
    required this.icon,
    required this.name, this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20),
        child: Row(
          children: [
            Container(
              margin: EdgeInsets.only(right: 20),
              height: 50,
              width: 50,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(50),
                color: Color(0xffe6eefb),
              ),
              child: Icon(icon, color: Color(0xff407BFF)),
            ),
            Text(
              name,
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
            ),
            Spacer(),
            Icon(Icons.arrow_forward_ios),
          ],
        ),
      ),
    );
  }
}
