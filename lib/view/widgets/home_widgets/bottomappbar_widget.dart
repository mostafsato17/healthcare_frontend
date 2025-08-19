import 'package:flutter_svg/svg.dart';
import 'package:good_will/Controller/otherController/bottomAppBar_Controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class cunstomBottomappbar extends GetView<BottomappbarControllertemp> {
  final void Function()? fun;
  final String name;
  final String icon;
  final bool active;
  const cunstomBottomappbar({
    super.key,
    required this.fun,
    required this.name,
    required this.icon,
    required this.active,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 47,
      child: MaterialButton(
        onPressed: fun,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            SvgPicture.asset(icon),
            Text(
              name,
              style: TextStyle(
                color: active == true ? Color(0xff407ce2) : Color(0xff7a7979),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
