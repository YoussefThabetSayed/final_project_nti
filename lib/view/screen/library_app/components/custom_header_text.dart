import 'package:final_project_nti/utilites/app_colors.dart';
import 'package:flutter/material.dart';

// big title + small text under it
class CustomHeaderText extends StatelessWidget {
  final String title;
  final String subtitle;

  const CustomHeaderText({
    super.key,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.bold,
              color: appDarkTextColor,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            subtitle,
            style: const TextStyle(fontSize: 15, color: appGreyTextColor),
          ),
        ],
      ),
    );
  }
}