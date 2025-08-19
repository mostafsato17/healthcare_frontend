import 'package:flutter/material.dart';
import 'package:good_will/view/widgets/payment_success_widget.dart';

class SimpleDialogExample extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: ElevatedButton(
          onPressed:
              () => showDialog(
                context: context,
                builder: (BuildContext context) {
                  return PaymentSuccessWidget();
                },
              ),
          child: Center(child: Text('Show Dialog')),
        ),
      ),
    );
  }
}
