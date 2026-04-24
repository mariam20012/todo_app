import 'package:flutter/material.dart';
import 'package:todo_app/core/utils/app_assets.dart';
import 'package:todo_app/core/utils/app_colors.dart';
class CustomFAB extends StatelessWidget {
  final String icon;
  final VoidCallback onPressed;

  const CustomFAB({super.key, required this.icon, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    final double screenWidth = MediaQuery.of(context).size.width;

    return SizedBox(
      width: screenWidth * 0.15,
      height: screenWidth * 0.15,
      child: FloatingActionButton(
        onPressed: onPressed,
        backgroundColor: AppColors.primary,
        shape: const CircleBorder(),
        elevation: 4,
        child: Image.asset(icon),
      ),
    );
  }
}