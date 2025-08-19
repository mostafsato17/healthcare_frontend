import 'package:flutter/material.dart';

class TextfieldDefault extends StatelessWidget {
  final TextEditingController controller;
  final String hintText;
  final IconData icon;
  final bool isPasswordText;
  final bool isPasswordShow;
  final VoidCallback? funcPassword;
  final FormFieldValidator<String>? validator; 
  const TextfieldDefault({
    super.key,
    required this.controller,
    required this.hintText,
    required this.icon,
    required this.isPasswordText,
    required this.isPasswordShow,
    required this.validator,
    this.funcPassword,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Color(0xFFE5E5E5)),
        color: Colors.white,
      ),
      child: TextFormField(
        validator: validator,
        obscureText: isPasswordText ? !isPasswordShow : false,
        controller: controller,
        decoration: InputDecoration(
          hintText: hintText,
          hintStyle: TextStyle(color: Color(0xFFAAAAAA), fontSize: 16),
          prefixIcon: Icon(icon, color: Color(0xFFAAAAAA), size: 20),
          border: InputBorder.none,
          contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          suffixIcon: IconButton(
            icon: Icon(
              isPasswordText
                  ? isPasswordShow
                      ? Icons.visibility
                      : Icons.visibility_off
                  : null,
              color: Color(0xFFAAAAAA),
              size: 20,
            ),
            onPressed: funcPassword,
          ),
        ),
      ),
    );
  }
}
