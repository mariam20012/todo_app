import 'package:flutter/material.dart';
import '../utils/app_colors.dart';
import '../utils/app_fonts.dart';
import 'custom_counter.dart';


class CounterWithTitle extends StatelessWidget {
  final String? title;
  final String count;
  final Color? backgroundColor;
  final Color? textColor;

  const CounterWithTitle({
    super.key,
    this.title,
    required this.count,
    this.backgroundColor,
    this.textColor,
  });

  @override
  Widget build(BuildContext context) {

    final double sw = MediaQuery.of(context).size.width;

    return Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        if (title != null) ...[
          Text(
            title!,

            style: AppFonts.taskFont(context).copyWith(
              fontSize: sw * 0.045,
            ),
          ),

          SizedBox(width: sw * 0.09),
        ],

        TaskCounter(
          count: count,
          backgroundColor: backgroundColor ??  AppColors.task,
          textColor: textColor ?? AppColors.primary,
        ),
      ],
    );
  }
}