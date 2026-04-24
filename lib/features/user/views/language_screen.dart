import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get_utils/src/extensions/internacionalization.dart';
import 'package:todo_app/core/utils/app_assets.dart';
import 'package:todo_app/core/utils/app_colors.dart';
import '../../../core/translation/translation_keys.dart';
import '../../../core/utils/app_fonts.dart';
import '../cubits/settings/settings_cubit.dart';
import '../cubits/settings/settings_states.dart';


class LanguageScreen extends StatelessWidget {
  const LanguageScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final double screenWidth = MediaQuery.of(context).size.width;
    final double screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: const Color(0xffF3F5F4),
      appBar: AppBar(
        backgroundColor: const Color(0xffF3F5F4),
        leading: GestureDetector(
          onTap: () => Navigator.pop(context),
          child: Image.asset(AppAssets.arrowBackIcon),
        ),
        title: Text(
          TranslationKeys.settings.tr,
          style: TextStyle(fontSize: screenWidth * 0.05),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.06),
        child: Column(
          children: [
            SizedBox(height: screenHeight * 0.04),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [

                Text(
                  TranslationKeys.language.tr,
                  style: AppFonts.settingsFont(context),
                ),
                BlocBuilder<SettingsCubit, SettingsState>(
                  builder: (context, state) {
                    var cubit = SettingsCubit.get(context);
                    return Row(
                      children: [
                        GestureDetector(
                          onTap: () => cubit.changeLanguage('ar'),
                          child: Container(
                            alignment: Alignment.center,
                            width: screenWidth * 0.13,
                            height: screenHeight * 0.04,
                            decoration: BoxDecoration(
                                color: cubit.currentLang == 'ar' ? AppColors.primary : const Color(0xffD9D9D9),
                                borderRadius: BorderRadius.only(
                                  topLeft: Radius.circular(screenWidth * 0.02),
                                  bottomLeft: Radius.circular(screenWidth * 0.02),
                                )),
                            child: Text(
                              'AR',
                              style: AppFonts.settingsFont(context).copyWith(
                                color: cubit.currentLang == 'ar' ? Colors.white : Colors.black,
                              ),
                            ),
                          ),
                        ),
                        GestureDetector(
                          onTap: () => cubit.changeLanguage('en'),
                          child: Container(
                            alignment: Alignment.center,
                            width: screenWidth * 0.13,
                            height: screenHeight * 0.04,
                            decoration: BoxDecoration(
                                color: cubit.currentLang == 'en' ? AppColors.primary : const Color(0xffD9D9D9),
                                borderRadius: BorderRadius.only(
                                  topRight: Radius.circular(screenWidth * 0.02),
                                  bottomRight: Radius.circular(screenWidth * 0.02),
                                )),
                            child: Text(
                              'EN',
                              style: AppFonts.settingsFont(context).copyWith(
                                color: cubit.currentLang == 'en' ? Colors.white : Colors.black,
                              ),
                            ),
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
// class LanguageScreen extends StatelessWidget {
//   const LanguageScreen({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     final double screenWidth = MediaQuery.of(context).size.width;
//     final double screenHeight = MediaQuery.of(context).size.height;
//     return Scaffold(
//       backgroundColor: Color(0xffF3F5F4),
//       appBar: AppBar(
//         backgroundColor: Color(0xffF3F5F4),
//         leading: Image.asset(AppAssets.arrowBackIcon),
//         //Icon(Icons.arrow_back_ios_new, size: screenWidth*0.05,),
//         title: Text('Settings',
//         style: TextStyle(fontSize: screenWidth*0.05),
//         ),
//         centerTitle: true,
//       ),
//       body: Padding(
//         padding: EdgeInsets.symmetric(horizontal: screenWidth*0.06),
//         child: Column(
//           children: [
//             SizedBox(height: screenHeight*0.04,),
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 Text('Language',style: AppFonts.settingsFont(context),),
//                  Row(
//                     children: [
//                       Container(
//                         alignment: Alignment.center,
//                         width: screenWidth*0.13,
//                         height: screenHeight*0.04,
//                         //color: Color(0xffD9D9D9),
//                         decoration: BoxDecoration(
//                             color: Color(0xffD9D9D9),
//                             borderRadius: BorderRadius.only(topLeft: Radius.circular(screenWidth*0.02),
//                               bottomLeft: Radius.circular(screenWidth*0.02),
//                             )
//                         ),
//                           child: Text('AR',style: AppFonts.settingsFont(context),
//                           ),
//                         ),
//                       Container(
//                         alignment: Alignment.center,
//                         width: screenWidth*0.13,
//                         height: screenHeight*0.04,
//                         //color: AppColors.primary,
//                         decoration: BoxDecoration(
//                           color: AppColors.primary,
//                           borderRadius: BorderRadius.only(topRight: Radius.circular(screenWidth*0.02),
//                             bottomRight: Radius.circular(screenWidth*0.02),
//                           )
//                         ),
//                         child: Text('EN',
//                           style: AppFonts.settingsFont(context).copyWith(color: Colors.white),
//                         ),
//                       ),
//                     ],
//                   ),
//
//               ],
//             )
//           ],
//         ),
//       ),
//     );
//   }
// }
