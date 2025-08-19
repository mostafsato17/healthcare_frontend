import 'package:flutter/material.dart';
import 'package:good_will/Core/Constant/appcolor.dart';

class RoundedTextField extends StatelessWidget {
  final TextEditingController? controller;
  final Function(String)? onChanged;
  final Function(String)? onSubmitted;
  final String hint;
  final bool icon;
  const RoundedTextField({
    Key? key,
    this.controller,
    this.icon = true,
    this.onChanged,
    this.onSubmitted,
    required this.hint,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 20),
      padding: EdgeInsets.symmetric(horizontal: 15),
      decoration: BoxDecoration(
        color: Color(0xFFF5F5F5),
        borderRadius: BorderRadius.circular(50),
        border: Border.all(color: Color(0xffB2C9F1) /*Color(0xffE8F3F1)*/),
      ),
      child: TextField(
        onSubmitted: onSubmitted,
        controller: controller,
        onChanged: onChanged,
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: TextStyle(color: Colors.grey[500], fontSize: 16),
          prefixIcon:
              icon == true ? Icon(Icons.search, color: Colors.grey[600]) : null,
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 20,
            vertical: 16,
          ),
        ),
      ),
    );
  }
}

// class SearchBarWidget extends StatelessWidget {
//   const SearchBarWidget({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       margin: EdgeInsets.only(bottom: 20),
//       padding: EdgeInsets.symmetric(horizontal: 15, vertical: 12),
//       decoration: BoxDecoration(
//         color: Color(0xFFF5F5F5),
//         borderRadius: BorderRadius.circular(25),
//       ),
//       child: Row(
//         children: [
//           Icon(Icons.search, color: Colors.grey[600]),
//           SizedBox(width: 10),
//           Text( 
//             'Search doctor, drugs, articles...',
//             style: TextStyle(color: Colors.grey[600], fontSize: 16),
//           ),
//         ],
//       ),
//     );
//   }
// }