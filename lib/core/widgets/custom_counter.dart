import 'package:flutter/material.dart';
import 'package:todo_app/core/utils/app_colors.dart';

import '../utils/app_fonts.dart';

class TaskCounter extends StatelessWidget {
  final String count;
  final Color backgroundColor;
  final Color textColor;

  const TaskCounter({
    super.key,
    required this.count,
    this.backgroundColor =  AppColors.task,
    this.textColor =  AppColors.primary,
  });

  @override
  Widget build(BuildContext context) {
    final double sw = MediaQuery.of(context).size.width;
    return Container(
      padding:  EdgeInsets.symmetric(horizontal: sw*0.018, vertical: sw*0.008),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(5),
      ),
      child: Text(
        count,
        style: AppFonts.taskFont(context).copyWith(
            fontSize: sw * 0.042,
          color: AppColors.primary,
        ),
      ),
    );
  }
}