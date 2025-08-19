import 'package:flutter/material.dart';
import 'package:good_will/Core/Constant/Dimensions.dart';
import 'package:good_will/Core/Constant/appcolor.dart';
import 'package:good_will/Core/Shared/appbar_with_name.dart';
import 'package:good_will/Core/Shared/big_title_widget.dart';
import 'package:good_will/view/widgets/Pharmacy_widgets/mycart_card_widget.dart';
import 'package:good_will/view/widgets/Pharmacy_widgets/mycart_deatils_title_price_widget.dart';
import 'package:good_will/view/widgets/Pharmacy_widgets/mycart_final_totan_checkout_widget.dart';
import 'package:good_will/view/widgets/Pharmacy_widgets/mycart_payment_method_card_widget.dart';

class CheckOut extends StatelessWidget {
  const CheckOut({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppbarWithName(name: 'My cart'),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 30),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 15),

            MycartCardWidget(),
            MycartCardWidget(),
            SizedBox(height: 15),

            BigTitleWidget(title: 'Payment Detail'),

            SizedBox(height: 10),
            MycartDeatilsTitlePriceWidget(
              title: 'Subtotal',
              price: '25.98',
              grey: true,
            ),
            SizedBox(height: 5),

            MycartDeatilsTitlePriceWidget(
              title: 'Taxes',
              price: '1.00',
              grey: true,
            ),
            SizedBox(height: 5),

            MycartDeatilsTitlePriceWidget(
              title: 'Total',
              price: '26.98',
              grey: false,
            ),

            Container(
              margin: EdgeInsets.only(top: 10, bottom: 16),
              height: 1,
              width: GetWidth,
              color: Appcolor.IightBlue,
            ),
            BigTitleWidget(title: 'Payment Method'),

            MycartPaymentMethodCardWidget(),
            MycartFinalTotanCheckoutWidget(),
          ],
        ),
      ),
    );
  }
}
