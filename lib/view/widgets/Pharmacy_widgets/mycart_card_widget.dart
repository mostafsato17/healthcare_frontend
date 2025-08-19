import 'package:flutter/material.dart';
import 'package:good_will/Core/Constant/Dimensions.dart';
import 'package:good_will/Core/Constant/appcolor.dart';

class MycartCardWidget extends StatelessWidget {
  const MycartCardWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(15),
      margin: EdgeInsets.only(bottom: 15),
      height: 121,
      width: GetWidth,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: Colors.white,
        border: Border.all(color: Color(0xffE6EEFB)),
      ),
      child: Row(
        children: [
          Image.asset('assets/images/ef58faa9a71e47e02e217bca7aa11595.png'),
          SizedBox(width: 20),
          Expanded(
            child: Column(
              // mainAxisAlignment: MainAxisAlignment.spaceAround,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "OBH Combi",
                      style: TextStyle(
                        fontWeight: FontWeight.w800,
                        fontSize: 18,
                      ),
                    ),
                    Icon(Icons.delete_outline),
                  ],
                ),
                Text(
                  "75ml",
                  style: TextStyle(fontSize: 12, color: Appcolor.Grey),
                ),
                Spacer(),
                Row(
                  children: [
                    Icon(Icons.remove),
                    SizedBox(width: 10),
                    Text('1', style: TextStyle(fontSize: 16)),

                    Container(
                      margin: EdgeInsets.only(left: 10),
                      height: 18,
                      width: 18,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(2.5),
                        color: Color(0xff407CE2),
                      ),
                      child: Center(
                        child: Icon(Icons.add, color: Colors.white, size: 15),
                      ),
                    ),
                    Spacer(),
                    Text(
                      "\$9.99",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
