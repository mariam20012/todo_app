import 'package:flutter/material.dart';
import 'package:get/get_utils/src/extensions/internacionalization.dart';
import 'package:todo_app/core/utils/app_assets.dart';
import 'package:todo_app/core/utils/app_colors.dart';
import 'package:todo_app/core/widgets/custom_button.dart';
import 'package:todo_app/core/widgets/custom_general_button.dart';
import 'package:todo_app/core/widgets/custom_profile_header.dart';
import 'package:todo_app/core/widgets/custom_text_field.dart';

import '../../../core/routes/app_routes.dart';
import '../../../core/translation/translation_keys.dart';
class DoneTask extends StatelessWidget {
  const DoneTask({super.key});

  @override
  Widget build(BuildContext context) {
    final double screenWidth = MediaQuery.of(context).size.width;
    final double screenHeight = MediaQuery.of(context).size.height;
    return Scaffold(
      backgroundColor: AppColors.scaffoldBg,
      appBar: AppBar(
        backgroundColor: AppColors.scaffoldBg,
        title: Text(TranslationKeys.editeTask.tr),
        centerTitle: true,
        actions: [
          CustomGeneralButton(text:TranslationKeys.delete.tr, onPressed:() {},icon:Icons.delete_outline_rounded ,),
          SizedBox(width: screenWidth*0.03,),
        ],
      ),
      body: Padding(
        padding: EdgeInsets.only(top: screenHeight*0.03,
          left: screenWidth*0.05,
          right:screenWidth*0.05, ),
        child: Column(
          children: [
            CustomProfileHeader(title: TranslationKeys.done.tr,
                subtitle: TranslationKeys.congrats.tr,
              onImageTap: (){
                Navigator.pushReplacementNamed(context, AppRoutes.profile);
              },
              hasShadow: true,),
            SizedBox(height: screenHeight*0.03,),
            CustomTextField(hintText: 'Grocery Shopping App'),
            SizedBox(height: screenHeight*0.03,),
            CustomTextField(hintText: "\nGo for grocery to buy some products.Go for grocery to buy some products.Go for grocery to buy some products.Go for grocery to buy some products.",
              maxLines: 6,),
            SizedBox(height: screenHeight*0.03,),
            CustomTextField(hintText: '30 June, 2022    10:00 pm',
              prefixIcon: SizedBox(
                width:screenWidth*0.05,
                child: Center(
                    child: Image.asset(AppAssets.calendarIcon,
                      width: screenWidth*0.06,fit:BoxFit.contain,)
                ),
              ),
            ),


          ],

        ),
      ),
    );
  }
}