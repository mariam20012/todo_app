import 'package:flutter/material.dart';
import 'package:get/get_utils/src/extensions/internacionalization.dart';
import 'package:todo_app/core/utils/app_assets.dart';
import 'package:todo_app/core/widgets/custom_profile_header.dart';
import 'package:todo_app/core/widgets/custom_profile_options.dart';
import 'package:todo_app/features/auth/data/models/user_model.dart';
import '../../../core/cache/cache_helper.dart';
import '../../../core/routes/app_routes.dart';
import '../../../core/translation/translation_keys.dart';
class ProfileProperties extends StatelessWidget {

  const ProfileProperties({super.key,});
  @override
  Widget build(BuildContext context) {
    final double screenWidth = MediaQuery.of(context).size.width;
    final double screenHeight = MediaQuery.of(context).size.height;
    return Scaffold(
      backgroundColor: Color(0xffF3F5F4),
      body: Padding(
        padding:  EdgeInsets.only(top: screenHeight*0.06,
          left: screenWidth*0.06,
          right:screenWidth*0.06, ),
        child: Column(
          children: [
            CustomProfileHeader(title: TranslationKeys.hello.tr, subtitle: CacheHelper.getValue('username') ??'user'),
            SizedBox(height:screenHeight*0.04),
            CustomProfileOptions(title: TranslationKeys.profile.tr,
                icon: AppAssets.personIcon, onTap: (){
                  Navigator.pushReplacementNamed(context, AppRoutes.updateProfile);
                }),
            SizedBox(height:screenHeight*0.03),
            CustomProfileOptions(title: TranslationKeys.changePassword.tr,
                icon: AppAssets.lockIcon, onTap: (){
                  Navigator.pushReplacementNamed(context, AppRoutes.changePassword);
                }),
            SizedBox(height:screenHeight*0.03),
            CustomProfileOptions(title: TranslationKeys.settings.tr,
                icon: AppAssets.settingsIcon, onTap: (){
                  Navigator.pushNamed(context, AppRoutes.settings);
                }),

          ],

        ),
      ),
    );
  }
}
