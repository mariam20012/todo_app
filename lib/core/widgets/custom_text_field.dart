import 'package:flutter/material.dart';
import '../utils/app_colors.dart';
import '../utils/app_fonts.dart';
class CustomTextField extends StatelessWidget {
  final Color? hintColor;
  final String hintText;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final bool isPassword;
  final int maxLines;
  final TextEditingController? controller;
  final String? Function(String?)? validator;

  const CustomTextField({
    super.key,
    this.hintColor,
    required this.hintText,
    this.prefixIcon,
    this.suffixIcon,
    this.isPassword = false,
    this.maxLines = 1,
    this.controller,
    this.validator,
  });

  @override
  Widget build(BuildContext context) {
    final double screenWidth = MediaQuery.of(context).size.width;

    return TextFormField(
      controller: controller,
      validator: validator ?? (value) {
        if (value == null || value.isEmpty) {
          return 'This field is required';
        }
        return null;
      },
      maxLines: isPassword ? 1 : maxLines,
      obscureText: isPassword,
      style: AppFonts.hintFont(context).copyWith(
        fontSize: screenWidth * 0.04,
      ),
      decoration: InputDecoration(
        contentPadding: EdgeInsets.symmetric(
          vertical: MediaQuery.of(context).size.height * 0.02,
          horizontal: screenWidth * 0.03,
        ),
        hintText: hintText,
        hintStyle: AppFonts.hintFont(context).copyWith(
          color: hintColor ?? const Color(0xff6E6A7C),
          fontSize: screenWidth * 0.04,
        ),
        prefixIcon: prefixIcon,
        suffixIcon: suffixIcon,
        filled: true,
        fillColor: const Color(0xFFF9F9F9),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(screenWidth * 0.04),
          borderSide: const BorderSide(color: Color(0xFFCDCDCD)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(screenWidth * 0.04),
          borderSide: const BorderSide(color: Color(0xFF838383), width: 1.5),
        ),

        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(screenWidth * 0.04),
          borderSide: const BorderSide(color: Colors.red),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(screenWidth * 0.04),
          borderSide: const BorderSide(color: Colors.red, width: 1.5),
        ),
      ),
    );
  }
}
// class CustomTextField extends StatelessWidget {
//   final Color? hintColor;
//   final String hintText;
//   final Widget? prefixIcon;
//   final Widget? suffixIcon;
//   final bool isPassword;
//   final int maxLines;
//
//
//   const CustomTextField({
//     super.key,
//     this.hintColor,
//     required this.hintText,
//     this.prefixIcon,
//     this.suffixIcon,
//     this.isPassword = false,
//     this.maxLines = 1,
//
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     final double screenWidth = MediaQuery.of(context).size.width;
//
//     return TextFormField(
//       maxLines: isPassword ? 1 : maxLines,
//       obscureText: isPassword,
//       style: AppFonts.hintFont(context).copyWith(
//         fontSize: screenWidth * 0.04,
//       ),
//       decoration: InputDecoration(
//         contentPadding : EdgeInsets.symmetric(vertical: MediaQuery.of(context).size.height*0.02,
//         horizontal: screenWidth*0.03,),
//         hintText: hintText,
//         hintStyle: AppFonts.hintFont(context).copyWith(
//           color : hintColor?? const Color(0xff6E6A7C),
//           fontSize: screenWidth * 0.04,
//         ),
//         prefixIcon: prefixIcon,
//         suffixIcon: suffixIcon,
//         filled: true,
//         fillColor: const Color(0xFFF9F9F9),
//         //contentPadding: EdgeInsets.symmetric(vertical: screenWidth*0.045,
//        // horizontal: screenWidth*0.04,
//         //),
//
//         enabledBorder: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(screenWidth * 0.04),
//           borderSide: const BorderSide(color: Color(0xFFCDCDCD)),
//         ),
//         focusedBorder: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(screenWidth * 0.04),
//           borderSide: const BorderSide(color: Color(0xFF838383), width: 1.5),
//         ),
//
//       ),
//     );
//   }
// }

