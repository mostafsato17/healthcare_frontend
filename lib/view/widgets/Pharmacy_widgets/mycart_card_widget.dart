// import 'package:flutter/material.dart';
// import 'package:good_will/Core/Constant/Dimensions.dart';
// import 'package:good_will/Core/Constant/appcolor.dart';

// class MycartCardWidget extends StatelessWidget {
//   final String name;
//   final String quantity;
//   final String price;
//   final String cart_quantity;
//   const MycartCardWidget({
//     super.key,
//     required this.name,
//     required this.quantity,
//     required this.price,
//     required this.cart_quantity,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: EdgeInsets.all(15),
//       margin: EdgeInsets.only(bottom: 15),
//       height: 121,
//       width: GetWidth,
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(20),
//         color: Colors.white,
//         border: Border.all(color: Color(0xffE6EEFB)),
//       ),
//       child: Row(
//         children: [
//           Image.asset('assets/images/ef58faa9a71e47e02e217bca7aa11595.png'),
//           SizedBox(width: 20),
//           Expanded(
//             child: Column(
//               // mainAxisAlignment: MainAxisAlignment.spaceAround,
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     Text(
//                       name, // "OBH Combi",
//                       style: TextStyle(
//                         fontWeight: FontWeight.w800,
//                         fontSize: 18,
//                       ),
//                       overflow: TextOverflow.fade,
//                       softWrap: true,
//                       maxLines: 1,
//                     ),
//                     Icon(Icons.delete_outline),
//                   ],
//                 ),
//                 Text(
//                   "$quantity ml",
//                   style: TextStyle(fontSize: 12, color: Appcolor.Grey),
//                 ),
//                 Spacer(),
//                 Row(
//                   children: [
//                     Icon(Icons.remove),
//                     SizedBox(width: 10),
//                     Text(cart_quantity, style: TextStyle(fontSize: 16)),

//                     Container(
//                       margin: EdgeInsets.only(left: 10),
//                       height: 18,
//                       width: 18,
//                       decoration: BoxDecoration(
//                         borderRadius: BorderRadius.circular(2.5),
//                         color: Color(0xff407CE2),
//                       ),
//                       child: Center(
//                         child: Icon(Icons.add, color: Colors.white, size: 15),
//                       ),
//                     ),
//                     Spacer(),
//                     Text(
//                       "\$$price",
//                       style: TextStyle(
//                         fontSize: 18,
//                         fontWeight: FontWeight.w900,
//                       ),
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:good_will/Core/Constant/Dimensions.dart';
import 'package:good_will/Core/Constant/appcolor.dart';

class ScrollingText extends StatelessWidget {
  final String text;
  final TextStyle textStyle;
  final double maxWidth;

  const ScrollingText({
    Key? key,
    required this.text,
    required this.textStyle,
    required this.maxWidth,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: maxWidth,
      height: textStyle.fontSize != null ? textStyle.fontSize! + 4 : 22,
      child: Stack(
        children: [
          // Scrolling text container
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            physics: AlwaysScrollableScrollPhysics(),
            child: Text(
              text,
              style: textStyle,
              overflow: TextOverflow.visible,
              maxLines: 1,
            ),
          ),

          // Right fade gradient
          Positioned(
            right: 0,
            top: 0,
            bottom: 0,
            child: Container(
              width: 15,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                  colors: [Colors.white.withOpacity(0), Colors.white],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class MycartCardWidget extends StatelessWidget {
  final String name;
  final String quantity;
  final String price;
  final String cart_quantity;
  final String image;
  final Function()? add;
  final void Function()? remove;
  final void Function()? garbage;
  const MycartCardWidget({
    super.key,
    required this.name,
    required this.quantity,
    required this.price,
    required this.cart_quantity,
    this.remove,
    this.add,
    this.garbage,
    required this.image,
  });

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
          Image.network(image),
          // Image.asset('assets/images/ef58faa9a71e47e02e217bca7aa11595.png'),
          SizedBox(width: 20),
          Expanded(
            child: Column(
              // mainAxisAlignment: MainAxisAlignment.spaceAround,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: ScrollingText(
                        text: name,
                        textStyle: TextStyle(
                          fontWeight: FontWeight.w800,
                          fontSize: 18,
                        ),
                        maxWidth: MediaQuery.of(context).size.width - 140,
                      ),
                    ),
                    SizedBox(width: 10),
                    // IconButton(
                    //   onPressed: garbage,
                    //   icon: Icon(Icons.delete_outline),
                    // ),
                    GestureDetector(
                      onTap: garbage,
                      child: Icon(Icons.delete_outline),
                    ),
                  ],
                ),
                Text(
                  "$quantity ml",
                  style: TextStyle(fontSize: 12, color: Appcolor.Grey),
                ),
                Spacer(),
                Row(
                  children: [
                    // IconButton(icon: Icon(Icons.remove), onPressed: remove),
                    GestureDetector(onTap: remove, child: Icon(Icons.remove)),
                    SizedBox(width: 10),
                    Text(cart_quantity, style: TextStyle(fontSize: 16)),

                    GestureDetector(
                      onTap: add,
                      child: Container(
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
                    ),
                    Spacer(),
                    Text(
                      "\$$price",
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
