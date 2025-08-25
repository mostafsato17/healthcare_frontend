import 'package:flutter/material.dart';
import 'package:good_will/view/widgets/payment_success_widget.dart';

class MycartFinalTotanCheckoutWidget extends StatelessWidget {
  final String price;
  final void Function()? onPressed;
  const MycartFinalTotanCheckoutWidget({
    super.key,
    required this.price,
    this.onPressed,
  });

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
              "\$ $price",
              style: TextStyle(fontWeight: FontWeight.w800, fontSize: 18),
            ),
          ],
        ),
        Spacer(),
        Container(
          height: 51,
          width: 136,
          child: ElevatedButton(
            // onPressed: () {
            //   onPressed;
            //   showDialog(
            //     context: context,
            //     builder: (BuildContext context) {
            //       return PaymentSuccessWidget();
            //     },
            //   );
            // },
            onPressed: onPressed,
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
