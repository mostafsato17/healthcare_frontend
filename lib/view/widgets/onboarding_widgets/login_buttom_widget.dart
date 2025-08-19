import 'package:flutter/material.dart';
import 'package:good_will/Core/Constant/Dimensions.dart';

class LoginButtomWidget extends StatelessWidget {
  final String name;
  final bool isLogin;
  final Function() onTap;
  final double opacity;
  const LoginButtomWidget({
    super.key,
    required this.name,
    required this.isLogin,
    required this.onTap,
    required this.opacity,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        onTap();
      },
      child: Container(
        margin: EdgeInsets.only(top: 16),
        height: 56,
        width: GetWidth,
        decoration: BoxDecoration(
          color:
              isLogin
                  ? Color(0xff407CE2).withOpacity(opacity /*0.5*/)
                  : Colors.white,
          borderRadius: BorderRadius.circular(40),
          border: Border.all(
            color: Color(0xff407CE2).withOpacity(opacity /*0.5*/),
          ),
        ),
        child: Align(
          alignment: Alignment.center,
          child: Text(
            name,
            style: TextStyle(
              color: isLogin ? Colors.white : Color(0xff407CE2),
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
        ),
      ),
    );
  }
}
