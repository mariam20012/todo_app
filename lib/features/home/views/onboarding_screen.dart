import 'package:flutter/material.dart';
import 'package:get/get_utils/src/extensions/internacionalization.dart';
import '../../../core/routes/app_routes.dart';
import '../../../core/translation/translation_keys.dart';
import '../../../core/utils/app_assets.dart';
import '../../../core/utils/app_colors.dart';
import '../../../core/utils/app_fonts.dart';
import '../../../../core/widgets/custom_button.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final double screenWidth = MediaQuery.of(context).size.width;
    final double screenHeight = MediaQuery.of(context).size.height;
    return Scaffold(
      backgroundColor: AppColors.scaffoldBg,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Image.asset(AppAssets.onboarding,
            width: screenWidth*0.8,
            height: screenHeight*0.6,
            fit: BoxFit.contain,
            ),
            SizedBox(height: screenHeight*0.01,),
            Text(TranslationKeys.welcome.tr,
              textAlign: TextAlign.center,
              style: AppFonts.font24Bold(context),
            ),
            SizedBox(height: screenHeight*0.05,),
            Text(TranslationKeys.welcome2.tr,
              textAlign: TextAlign.center,
              style: AppFonts.descriptionFont(context),
            ),
            SizedBox(height: screenHeight*0.05,),
            CustomButton(text: TranslationKeys.letToStart.tr, isActive: true,onTap: (){
              Navigator.pushReplacementNamed(context, AppRoutes.login);
            },),



          ],
        ),
      )


    );
  }
}
