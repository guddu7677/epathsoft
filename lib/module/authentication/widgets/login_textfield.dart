import 'package:epathosoft/core/constant/app_textstyle.dart';
import 'package:flutter/material.dart';

class LoginTextfield extends StatefulWidget {
  final String textHint;
  final String labelText;
  final bool isPassword;
  final TextEditingController controller;
  final TextInputType keyboardType;

  const LoginTextfield({
    super.key,
    required this.labelText,
    required this.textHint,
    required this.controller,
    this.isPassword = false,
    this.keyboardType = TextInputType.text,
  });

  @override
  State<LoginTextfield> createState() => _LoginTextfieldState();
}

class _LoginTextfieldState extends State<LoginTextfield> {
  bool _obscureText = true;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: const [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 6,
              offset: Offset(0, 3),
            )
          ],
        ),
        child: TextField(
          controller: widget.controller,
          keyboardType: widget.keyboardType,
          obscureText: widget.isPassword ? _obscureText : false,
          decoration: InputDecoration(
            hintText: widget.textHint,
            labelText: widget.labelText,
            hintStyle: AppTextstyle.Grey16w500,
            labelStyle: AppTextstyle.black14,

            filled: true,
            fillColor: Colors.white,

            contentPadding:
                const EdgeInsets.symmetric(horizontal: 16, vertical: 14),

            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(20),
              borderSide: BorderSide(color: Colors.grey.shade300),
            ),

            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(20),
              borderSide:
                  const BorderSide(color: Color(0xFF1A73E8), width: 1.5),
            ),

            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(20),
            ),

            suffixIcon: widget.isPassword
                ? IconButton(
                    icon: Icon(
                      _obscureText
                          ? Icons.visibility_off_outlined
                          : Icons.visibility_outlined,
                      color: Colors.grey,
                      size: 20,
                    ),
                    onPressed: () {
                      setState(() {
                        _obscureText = !_obscureText;
                      });
                    },
                  )
                : null,
          ),
        ),
      ),
    );
  }
}
