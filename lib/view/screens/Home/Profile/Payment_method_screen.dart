import 'package:flutter/material.dart';
import 'package:good_will/Core/Constant/appcolor.dart';
import 'package:good_will/Core/Shared/appbar_with_name.dart';

class PaymentMethodScreen extends StatelessWidget {
  const PaymentMethodScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppbarWithName(name: 'Payment Method'),
      body: Center(
        child: Text(
          "Coming soon",
          style: TextStyle(fontWeight: FontWeight.bold, color: Appcolor.Blue,fontSize: 40),
        ),
      ),
    );
  }
}
