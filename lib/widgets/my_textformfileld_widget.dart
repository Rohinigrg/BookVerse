
import 'package:flutter/material.dart';

class MyTextFormFieldWidget extends StatelessWidget {
  const MyTextFormFieldWidget({
    super.key,
    required this.controller,
    required this.labelText,
    required this.errorText,
    required this.keyboardType,
    required this.prefixIcon,
    required this.onVisibilityToggle,
    this.isObscure = false,
  });

  final TextEditingController controller;
  final String labelText;
  final String errorText;
  final TextInputType keyboardType;
  final IconData prefixIcon;
  final VoidCallback? onVisibilityToggle;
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
        suffixIcon: onVisibilityToggle == null
           ? null
           : IconButton(
              icon: Icon(
                 isObscure ? Icons.visibility_off : Icons.visibility,
              ),
             onPressed: onVisibilityToggle,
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
