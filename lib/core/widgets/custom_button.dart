import 'package:flutter/material.dart';
import '../utils/app_colors.dart';
import '../utils/app_fonts.dart';
class CustomButton extends StatelessWidget {
  final String text;
  final bool isActive;
  final VoidCallback? onTap;
  const CustomButton({
    super.key,
    required this.text,
    required this.isActive ,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final double screenWidth = MediaQuery.of(context).size.width;
    final double screenHeight = MediaQuery.of(context).size.height;
    return GestureDetector(
      onTap: onTap,
      child :Container(
      width: screenWidth*0.9,
      height: screenHeight*0.07,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: isActive?AppColors.primary : AppColors.backgroundTextField,
        borderRadius: BorderRadius.circular(screenWidth*0.04),
        boxShadow: isActive ?[
          BoxShadow(
            color: AppColors.primary.withOpacity(0.50),
            blurRadius: screenWidth*0.01,
            offset: Offset(0,screenHeight*0.01),
            spreadRadius: 2,
          )
        ] : [],
        border: isActive? null : Border.all(color: AppColors.primary,
        width: 1.5),
      ),
      child: Text(text,
      style:isActive? AppFonts.buttonFont(context) : AppFonts.disableButtonFont(context),
      ),
    ),

    );
  }
}

