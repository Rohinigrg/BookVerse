
import 'package:flutter/material.dart';

class MyTextFormFieldWidget extends StatelessWidget {
  const MyTextFormFieldWidget({
    super.key,
    required this.controller,
    required this.labelText,
    required this.errorText,
    required this.keyboardType,
    required this.prefixIcon,
    this.isObscure = false,
  });

  final TextEditingController controller;
  final String labelText;
  final String errorText;
  final TextInputType keyboardType;
  final IconData prefixIcon;
  final bool isObscure;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      obscureText: isObscure,
      keyboardType: keyboardType,

      decoration: InputDecoration(
        labelText: labelText,
        prefixIcon: Icon(prefixIcon),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
        ),
      ),

      validator: (value) {
        if (value == null || value.isEmpty) {
          return errorText;
        }
        return null;
      },
    );
  }
}
