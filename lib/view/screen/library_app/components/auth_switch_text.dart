import 'package:final_project_nti/utilites/app_colors.dart';
import 'package:flutter/material.dart';

// "Don't have an account? Sign Up"
class AuthSwitchText extends StatelessWidget {
  final String text;
  final String actionText;
  final VoidCallback onTap;

  const AuthSwitchText({
    super.key,
    required this.text,
    required this.actionText,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          text,
          style: const TextStyle(fontSize: 14, color: appGreyTextColor),
        ),
        GestureDetector(
          onTap: onTap,
          child: Text(
            actionText,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: appPrimaryColor,
            ),
          ),
        ),
      ],
    );
  }
}