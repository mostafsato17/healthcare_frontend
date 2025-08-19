import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:good_will/view/screens/Home/Secend/home_screen.dart';

class AppbarWithName extends StatelessWidget implements PreferredSizeWidget {
  final String name;
  // final void Function()? onPressed;
  const AppbarWithName({super.key, required this.name /*this.onPressed*/});
  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0,
      leading: IconButton(
        icon: Icon(Icons.arrow_back_ios, color: Colors.black),
        onPressed: () => Get.back(),
        // onPressed: () {
        //   if (onPressed != null) {
        //     onPressed!();
        //   } else {
        //     Get.to(Homescreen());
        //   }
        // },
      ),
      title: Text(
        name,
        style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
      ),
      centerTitle: true,
    );
  }
}
