import 'package:flutter/material.dart';
import 'package:get/get_utils/src/extensions/internacionalization.dart';
import 'package:todo_app/core/widgets/custom_button.dart';
import 'package:todo_app/core/widgets/custom_text_field.dart';
import '../../../core/translation/translation_keys.dart';
import '../../../core/utils/app_assets.dart';
import '../../../core/utils/app_colors.dart';
import '../../../core/utils/app_fonts.dart';
import '../../../core/routes/app_routes.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../cubits/user/user_cubit.dart';
import '../cubits/user/user_states.dart';

class UpdateProfileScreen extends StatelessWidget {
  const UpdateProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final double screenWidth = MediaQuery.of(context).size.width;
    final double screenHeight = MediaQuery.of(context).size.height;

    return BlocConsumer<UserCubit, UserState>(
      listener: (context, state) {
        if (state is UpdateProfileSuccess) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(state.message), backgroundColor: Colors.green),
          );
          Navigator.pop(context);
        }
        if (state is UpdateProfileError) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(state.error), backgroundColor: Colors.red),
          );
        }
      },
      builder: (context, state) {
        var cubit = UserCubit.get(context);
        return Scaffold(
          backgroundColor: AppColors.scaffoldBg,
          body: SingleChildScrollView(
            child: Column(
              children: [
                Container(
                  width: screenWidth,
                  height: screenHeight * 0.35,
                  child: Image.asset(AppAssets.profile, fit: BoxFit.contain),
                ),
                const SizedBox(height: 23),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.06),
                  child: Column(
                    children: [
                      CustomTextField(
                        hintText: TranslationKeys.userName.tr,
                        controller: cubit.nameController,
                      ),
                      const SizedBox(height: 23),
                      state is UpdateProfileLoading
                          ? CircularProgressIndicator(color: AppColors.primary)
                          : CustomButton(
                        text: TranslationKeys.save.tr,
                        isActive: true,
                        onTap: () {
                          cubit.updateProfile();
                        },
                      ),
                    ],
                  ),
                )
              ],
            ),
          ),
        );
      },
    );
  }
}
// class UpdateProfileScreen extends StatelessWidget {
//   const UpdateProfileScreen({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     final double screenWidth = MediaQuery.of(context).size.width;
//     final double screenHeight = MediaQuery.of(context).size.height;
//     return Scaffold(
//       backgroundColor: AppColors.scaffoldBg,
//       body: Column(
//           mainAxisAlignment: MainAxisAlignment.start,
//           children: [
//             Container(
//               width: screenWidth,
//               height: screenHeight*0.35,
//               decoration: BoxDecoration(
//                   borderRadius: BorderRadius.only(bottomLeft: Radius.circular(screenWidth*0.08),
//                       bottomRight: Radius.circular(screenWidth*0.08))
//               ),
//               child : Image.asset(AppAssets.profile,
//                 fit: BoxFit.contain,),
//
//
//             ),
//             SizedBox(height: 23,),
//             Padding(
//               padding: EdgeInsets.symmetric(horizontal: screenWidth*0.06),
//               child: Column(
//                 children: [
//                   CustomTextField(hintText:TranslationKeys.userName.tr ,),
//                   SizedBox(height: 23,),
//                   CustomButton(text: TranslationKeys.save.tr, isActive: true,onTap: (){
//                     Navigator.pushReplacementNamed(context, AppRoutes.profile);
//                   },),
//
//                 ],
//               ),
//             )
//
//
//           ]
//       ),
//
//     );
//
//
//   }
// }