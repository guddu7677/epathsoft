import 'package:epathosoft/core/constant/app_colors.dart';
import 'package:epathosoft/core/constant/app_textstyle.dart';
import 'package:flutter/material.dart';

class RegisterTextfield extends StatelessWidget {
  final String textHint;
  final String labelText;
  final TextEditingController controller;
  final TextInputType keyboardType;

  const RegisterTextfield({
    super.key,
    required this.labelText,
    required this.textHint,
    required this.controller,
    this.keyboardType = TextInputType.text,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 6,
              offset: Offset(0, 3),
            )
          ],
        ),
        child: TextField(
          controller: controller,
          keyboardType: keyboardType,
          decoration: InputDecoration(
            hintText: textHint,
            labelText: labelText,
            hintStyle: AppTextstyle.Grey16w500,
            labelStyle: AppTextstyle.black14,

            filled: true,
            fillColor: Colors.white,

            contentPadding:
                const EdgeInsets.symmetric(horizontal: 16, vertical: 14),

            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(20),
              borderSide:
                  BorderSide(color: Colors.grey.shade300),
            ),

            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(20),
              borderSide:
                  const BorderSide(color: Color(0xFF1A73E8), width: 1.5),
            ),

            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(20),
            ),
          ),
        ),
      ),
    );
  }
}
