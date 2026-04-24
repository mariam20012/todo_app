import 'package:flutter/material.dart';
import 'package:todo_app/core/utils/app_assets.dart';
import 'package:todo_app/core/utils/app_colors.dart';

import '../../../core/widgets/custom_floating_button.dart';
import '../../../core/widgets/custom_profile_header.dart';
class EmptyHome extends StatelessWidget {
  const EmptyHome({super.key});

  @override
  Widget build(BuildContext context) {
    final double screenWidth = MediaQuery.of(context).size.width;
    final double screenHeight = MediaQuery.of(context).size.height;
    return Scaffold(
      backgroundColor: Color(0xffF3F5F4),
      body: Padding(
        padding:  EdgeInsets.only(top: screenHeight*0.06,
          left: screenWidth*0.06,
          right:screenWidth*0.08, ),
        child: Column(
          children: [
            SizedBox(height:screenHeight*0.1),
            Image.asset(AppAssets.emptyHome),
          ],
        ),
      ),
    );
  }
}
