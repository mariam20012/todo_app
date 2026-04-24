import 'package:flutter/material.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppFonts {
  static double _getResFont(BuildContext context, double size) {
    return (size * MediaQuery.of(context).size.width) / 375;
  }

  static String? mainFont = GoogleFonts.lexendDeca().fontFamily;

  static TextStyle coreFont(BuildContext context) => GoogleFonts.lexendDeca(
      fontSize: _getResFont(context, 40),
      fontWeight: FontWeight.w500, // FontWeight(500)
      color: const Color(0xFFFFFFFF),
      height: 1.0);

  static TextStyle font24Bold(BuildContext context) => GoogleFonts.lexendDeca(
      fontSize: _getResFont(context, 24),
      fontWeight: FontWeight.bold,
      color: const Color(0xFF24252C),
      height: 1.0);

  static TextStyle settingsFont(BuildContext context) => GoogleFonts.lexendDeca(
      fontSize: _getResFont(context, 20),
      fontWeight: FontWeight.w300, // FontWeight(300)
      color: const Color(0xFF24252C),
      height: 1.0);

  static TextStyle buttonFont(BuildContext context) => GoogleFonts.lexendDeca(
      fontSize: _getResFont(context, 19),
      fontWeight: FontWeight.w300,
      color: const Color(0xFFFFFFFF),
      height: 1.0);

  static TextStyle disableButtonFont(BuildContext context) => GoogleFonts.lexendDeca(
      fontSize: _getResFont(context, 19),
      fontWeight: FontWeight.w300,
      color: const Color(0xFF149954),
      height: 1.0);

  static TextStyle titleFont(BuildContext context) => GoogleFonts.lexendDeca(
      fontSize: _getResFont(context, 19),
      fontWeight: FontWeight.w300,
      color: const Color(0xFF24252C),
      height: 1.0);

  static TextStyle descriptionFont(BuildContext context) => GoogleFonts.lexendDeca(
      fontSize: _getResFont(context, 16),
      fontWeight: FontWeight.w400,
      color: const Color(0xFF6E6A7C),
      height: 1.0);

  static TextStyle userOptionFont(BuildContext context) => GoogleFonts.lexendDeca(
      fontSize: _getResFont(context, 16),
      fontWeight: FontWeight.w300,
      color: const Color(0xFF24252C),
      height: 1.0);

  static TextStyle viewTaskFont(BuildContext context) => GoogleFonts.lexendDeca(
      fontSize: _getResFont(context, 15),
      fontWeight: FontWeight.w400,
      color: const Color(0xFFFFFFFF),
      height: 1.0);

  static TextStyle hintFont(BuildContext context) => GoogleFonts.lexendDeca(
      fontSize: _getResFont(context, 14),
      fontWeight: FontWeight.w300,
      color: const Color(0xFF6E6A7C),
      height: 1.0);

  static TextStyle taskFont(BuildContext context) => GoogleFonts.lexendDeca(
      fontSize: _getResFont(context, 14),
      fontWeight: FontWeight.w300,
      color: Colors.black54,
      height: 1.0);

  static TextStyle taskTitleFont(BuildContext context) => GoogleFonts.lexendDeca(
      fontSize: _getResFont(context, 12),
      fontWeight: FontWeight.w400,
      color: const Color(0xFFFFFFFF),
      height: 1.0);

  static TextStyle deleteFont(BuildContext context) => GoogleFonts.lexendDeca(
      fontSize: _getResFont(context, 12),
      fontWeight: FontWeight.w300,
      color: const Color(0xFFFFFFFF),
      height: 1.0);

  static TextStyle helloFont(BuildContext context) => GoogleFonts.lexendDeca(
      fontSize: _getResFont(context, 12),
      fontWeight: FontWeight.w300,
      color: const Color(0xFF24252C),
      height: 1.0);

  static TextStyle taskStateFont(BuildContext context) => GoogleFonts.lexendDeca(
      fontSize: _getResFont(context, 10),
      fontWeight: FontWeight.w600,
      color: const Color(0xFF24252C),
      height: 1.0);

  static TextStyle taskNameFont(BuildContext context) => GoogleFonts.lexendDeca(
      fontSize: _getResFont(context, 9),
      fontWeight: FontWeight.w400,
      color: const Color(0xFF24252C),
      height: 1.0);
}