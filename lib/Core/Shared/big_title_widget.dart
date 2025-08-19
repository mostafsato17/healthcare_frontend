import 'package:flutter/material.dart';

class BigTitleWidget extends StatelessWidget {
  final String title;
  const BigTitleWidget({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: TextStyle(fontWeight: FontWeight.w900, fontSize: 16),
    );
  }
}
