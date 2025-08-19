import 'package:flutter/material.dart';
import 'package:good_will/view/widgets/payment_success_widget.dart';

class MycartFinalTotanCheckoutWidget extends StatelessWidget {
  const MycartFinalTotanCheckoutWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Total", style: TextStyle(color: Color(0xff7A7979))),
            Text(
              "\$ 28.98",
              style: TextStyle(fontWeight: FontWeight.w800, fontSize: 18),
            ),
          ],
        ),
        Spacer(),
        Container(
          height: 51,
          width: 136,
          child: ElevatedButton(
            onPressed:
                () => showDialog(
                  context: context,
                  builder: (BuildContext context) {
                    return PaymentSuccessWidget();
                  },
                ),
            style: ElevatedButton.styleFrom(
              backgroundColor: Color(0xff407CE2),
              padding: EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(30),
              ),
            ),
            child: Text(
              'Checkout',
              style: TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
