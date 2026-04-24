import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get_utils/src/extensions/internacionalization.dart';
import 'package:todo_app/core/widgets/custom_button.dart';
import 'package:todo_app/core/widgets/custom_text_field.dart';
import '../../../core/routes/app_routes.dart';
import '../../../core/translation/translation_keys.dart';
import '../../../core/utils/app_assets.dart';
import '../../../core/utils/app_colors.dart';
import '../cubits/user/user_cubit.dart';
import '../cubits/user/user_states.dart';

class ChangePasswordScreen extends StatelessWidget {
  const ChangePasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final double screenWidth = MediaQuery.of(context).size.width;
    final double screenHeight = MediaQuery.of(context).size.height;

    return BlocConsumer<UserCubit, UserState>(
      listener: (context, state) {
        if (state is ChangePasswordSuccess) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text("Password Changed!"), backgroundColor: Colors.green),
          );
          Navigator.pushReplacementNamed(context, AppRoutes.login);
        }
        if (state is ChangePasswordError) {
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
                        hintText: TranslationKeys.oldPassword.tr,
                        controller: cubit.oldPasswordController,
                      ),
                      const SizedBox(height: 10),
                      CustomTextField(
                        hintText: TranslationKeys.newPassword.tr,
                        controller: cubit.newPasswordController,
                      ),
                      const SizedBox(height: 10),
                      CustomTextField(
                        hintText: TranslationKeys.confirmPassword.tr,
                        controller: cubit.confirmPasswordController,
                      ),
                      const SizedBox(height: 23),
                      state is ChangePasswordLoading
                          ?  CircularProgressIndicator(color: AppColors.primary)
                          : CustomButton(
                        text: TranslationKeys.save.tr,
                        isActive: true,
                        onTap: () {
                          cubit.changePassword();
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
// class ChangePasswordScreen extends StatelessWidget {
//   const ChangePasswordScreen({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     final double screenWidth = MediaQuery.of(context).size.width;
//     final double screenHeight = MediaQuery.of(context).size.height;
//     return Scaffold(
//       backgroundColor: AppColors.scaffoldBg,
//       body: Column(
//         mainAxisAlignment: MainAxisAlignment.start,
//         children: [
//                 Container(
//                   width: screenWidth,
//                   height: screenHeight*0.35,
//                   decoration: BoxDecoration(
//                       borderRadius: BorderRadius.only(bottomLeft: Radius.circular(screenWidth*0.08),
//                           bottomRight: Radius.circular(screenWidth*0.08))
//                   ),
//                   child : Image.asset(AppAssets.profile,
//                     fit: BoxFit.contain,),
//
//
//                 ),
//           SizedBox(height: 23,),
//           Padding(
//             padding: EdgeInsets.symmetric(horizontal: screenWidth*0.06),
//             child: Column(
//               children: [
//                 CustomTextField(hintText:TranslationKeys.oldPassword.tr ,),
//                 SizedBox(height: 10,),
//                 CustomTextField(hintText:TranslationKeys.newPassword.tr ,),
//                 SizedBox(height: 10,),
//                 CustomTextField(hintText:TranslationKeys.confirmPassword.tr ,),
//                 SizedBox(height: 23,),
//                 CustomButton(text: TranslationKeys.save.tr, isActive: true,onTap: (){
//                   Navigator.pushReplacementNamed(context, AppRoutes.login);
//                 },),
//               ],
//             ),
//           )
//
//
//         ]
//       ),
//
//     );
//
//
//   }
// }
