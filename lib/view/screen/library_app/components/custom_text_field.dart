import 'package:final_project_nti/utilites/app_colors.dart';
import 'package:flutter/material.dart';

// label on top + white rounded text field
class CustomTextField extends StatelessWidget {
  final String label;
  final String hint;
  final TextEditingController controller;
  final bool obscureText;
  final TextInputType keyboardType;
  final String? errorText;
  final Widget? suffixIcon;

  const CustomTextField({
    super.key,
    required this.label,
    required this.hint,
    required this.controller,
    this.obscureText = false,
    this.keyboardType = TextInputType.text,
    this.errorText,
    this.suffixIcon,
  });

  OutlineInputBorder buildBorder(Color color) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: BorderSide(color: color),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.bold,
            color: appDarkTextColor,
          ),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: controller,
          obscureText: obscureText,
          keyboardType: keyboardType,
          style: const TextStyle(fontSize: 16, color: appDarkTextColor),
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: const TextStyle(color: appHintColor),
            errorText: errorText,
            filled: true,
            fillColor: Colors.white,
            suffixIcon: suffixIcon,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 18,
              vertical: 18,
            ),
            enabledBorder: buildBorder(appBorderColor),
            focusedBorder: buildBorder(appPrimaryColor),
            errorBorder: buildBorder(appErrorColor),
            focusedErrorBorder: buildBorder(appErrorColor),
          ),
        ),
        const SizedBox(height: 16),
      ],
    );
  }
}