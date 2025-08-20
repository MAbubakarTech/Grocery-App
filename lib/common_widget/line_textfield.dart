import 'package:flutter/material.dart';
import 'package:groceryapp/common/color_extension.dart';

class LineTextfield extends StatelessWidget {
  final TextEditingController controller;
  final String title;
  final String placeholder;
  final TextInputType? KeyboardType;
  final bool obscureText;
  final Widget? right;
  const LineTextfield({
    super.key,
    required this.title,
    required this.placeholder,
    required this.controller,
    this.right,
    this.KeyboardType,
    this.obscureText=false
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          title,
          style: TextStyle(
            color: TColor.textTitle,
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),

        TextField(
          controller: controller,
          keyboardType: KeyboardType,
          obscureText: obscureText,
          decoration: InputDecoration(
            suffixIcon: right,
            border: InputBorder.none,
            enabledBorder: InputBorder.none,
            focusedBorder: InputBorder.none,
            hintText: placeholder,
            hintStyle: TextStyle(
              color: TColor.placeholder,
              fontSize: 17,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }
}
