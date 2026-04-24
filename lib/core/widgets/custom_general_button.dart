import 'package:flutter/material.dart';
import 'package:todo_app/core/utils/app_assets.dart';
import 'package:todo_app/core/utils/app_fonts.dart';

class CustomGeneralButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final Color backgroundColor;
  final Color textColor;
  final IconData? icon;
  final double? width;

  const CustomGeneralButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.backgroundColor = const Color(0xffE4312B),
    this.textColor = Colors.white,
    this.icon,
    this.width,
  });

  @override
  Widget build(BuildContext context) {
    final double sw = MediaQuery.of(context).size.width;
    return InkWell(
      onTap: onPressed,
      borderRadius: BorderRadius.circular(sw * 0.1),
      child: Container(
        width: width,
        padding: EdgeInsets.symmetric(
          horizontal: sw * 0.03,
          vertical: sw * 0.01,
        ),
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: BorderRadius.circular(sw * 0.1),
        ),
        child: FittedBox(
          fit: BoxFit.scaleDown,
          child: Center(
            child: Row(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (icon != null) ...[
                  Icon(icon!, color: Colors.white),
                  SizedBox(width: sw * 0.03),
                ],
                Text(
                  text,
                  style: AppFonts.deleteFont(context).copyWith(color: textColor),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
// class CustomGeneralButton extends StatelessWidget {
//   final String text;
//   final VoidCallback onPressed;
//   final Color backgroundColor;
//   final Color textColor;
//   final IconData? icon;
//   final double? width;
//
//   const CustomGeneralButton({
//     super.key,
//     required this.text,
//     required this.onPressed,
//     this.backgroundColor = const Color(0xffE4312B),
//     this.textColor = Colors.white,
//     this.icon,
//     this.width,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     final double sw = MediaQuery.of(context).size.width;
//
//     return Container(
//         width: width,
//         padding: EdgeInsets.symmetric(
//           horizontal: sw * 0.03,
//           vertical: sw * 0.01,
//         ),
//         decoration: BoxDecoration(
//           color: backgroundColor,
//           borderRadius: BorderRadius.circular(sw * 0.1),
//         ),child : FittedBox(
//       fit: BoxFit.scaleDown,
//         child: Center(
//           child: Row(
//             mainAxisSize: MainAxisSize.min,
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//
//               if (icon != null) ...[
//                Icon( icon! ,color: Colors.white,),
//                 SizedBox(width: sw * 0.03),
//               ],
//               Text(
//                 text,
//                 style: AppFonts.deleteFont(context),
//               ),
//             ],
//               ),
//         ),
//         ),
//     );
//   }
// }
