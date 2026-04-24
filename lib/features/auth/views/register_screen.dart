import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get_utils/src/extensions/internacionalization.dart';
import 'package:todo_app/core/widgets/custom_button.dart';
import 'package:todo_app/core/widgets/custom_text_field.dart';
import '../../../core/routes/app_routes.dart';
import '../../../core/translation/translation_keys.dart';
import '../../../core/utils/app_assets.dart';
import '../../../core/utils/app_colors.dart';
import '../../../core/utils/app_fonts.dart';
import '../../../core/widgets/image_manager.dart';
import '../cubits/register/register_cubit.dart';
import '../cubits/register/register_states.dart';

class RegisterScreen extends StatelessWidget {
  const RegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final double screenWidth = MediaQuery.of(context).size.width;
    final double screenHeight = MediaQuery.of(context).size.height;

    return BlocConsumer<RegisterCubit, RegisterState>(
      listener: (context, state) {
        if (state is RegisterSuccess) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(state.message), backgroundColor: AppColors.primary),
          );
          Navigator.pushReplacementNamed(context, AppRoutes.login);
        } else if (state is RegisterError) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(state.error), backgroundColor: Colors.red),
          );
        }
      },
      builder: (context, state) {
        var cubit = RegisterCubit.get(context);
        return Scaffold(
          backgroundColor: AppColors.scaffoldBg,
          body: Form(
            key: cubit.formKey,
            child: SingleChildScrollView(
              child: Column(
                children: [
                  Stack(
                    alignment: Alignment.bottomCenter,
                    children: [
                      Container(
                        width: screenWidth,
                        height: screenHeight * 0.35,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.only(
                            bottomLeft: Radius.circular(screenWidth * 0.08),
                            bottomRight: Radius.circular(screenWidth * 0.08),
                          ),
                        ),
                        child: Image.asset(AppAssets.profile, fit: BoxFit.contain),
                      ),
                      Padding(
                        padding:  EdgeInsets.only(bottom:10),
                        child: ImageManager(
                          unselectedImageBuilder: Container(
                            alignment: Alignment.center,
                            width: 113,
                            height: 23,
                            decoration: BoxDecoration(
                              color: const Color(0xffD9D9D9),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text('Pick image', style: AppFonts.taskTitleFont(context)),
                          ),
                          onImageSelected: (path) => cubit.imagePath = path,
                          selectedImageBuilder: (path) => ClipRRect(
                            borderRadius: BorderRadius.circular(50),
                            child: Image.file(File(path), width: 100, height: 100, fit: BoxFit.cover),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 23),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.06),
                    child: Column(
                      children: [
                        CustomTextField(
                          controller: cubit.emailController,
                          hintText: TranslationKeys.userName.tr,
                          prefixIcon: Image.asset(AppAssets.personIcon),
                        ),
                        const SizedBox(height: 10),
                        CustomTextField(
                          controller: cubit.passwordController,
                          hintText: TranslationKeys.password.tr,
                          isPassword: cubit.passwordSecure,
                          prefixIcon: Image.asset(AppAssets.passwordIcon),
                        ),
                        const SizedBox(height: 23),
                        state is RegisterLoading
                            ? const CircularProgressIndicator()
                            : CustomButton(
                          text: TranslationKeys.register.tr,
                          isActive: true,
                          onTap: () => cubit.register(),
                        ),
                        const SizedBox(height: 41),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(TranslationKeys.haveAccount.tr, style: AppFonts.hintFont(context)),
                            InkWell(
                              onTap: () => Navigator.pushReplacementNamed(context, AppRoutes.login),
                              child: Text(TranslationKeys.login.tr,
                                  style: AppFonts.hintFont(context).copyWith(fontWeight: FontWeight.w800)),
                            ),
                          ],
                        )
                      ],
                    ),
                  )
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}



// class RegisterScreenWithoutData extends StatelessWidget {
//   const RegisterScreenWithoutData({super.key});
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
//           Stack(
//             children: [
//               Container(
//                 width: screenWidth,
//                 height: screenHeight*0.35,
//                 decoration: BoxDecoration(
//                   borderRadius: BorderRadius.only(bottomLeft: Radius.circular(screenWidth*0.08),
//                   bottomRight: Radius.circular(screenWidth*0.08))
//                 ),
//                 child : Image.asset(AppAssets.profile,
//                   fit: BoxFit.contain,),
//               ),
//               Positioned(
//                 bottom: screenHeight*0.01,
//                   left: 0,
//                   right: 0,
//                   child: Center(
//                 child: Container(
//                   alignment: Alignment.center,
//                   width: 113,
//                   height: 23,
//                   decoration: BoxDecoration(
//                     color: Color(0xffD9D9D9),
//                     borderRadius: BorderRadius.circular(20),
//                   ),
//                   child: Text('Pick image', style: AppFonts.taskTitleFont(context),),
//
//                 ),
//               )
//               )
//
//             ]
//           ),
//           SizedBox(height: 23,),
//           Padding(
//             padding: EdgeInsets.symmetric(horizontal: screenWidth*0.06),
//             child: Column(
//               children: [
//                 CustomTextField(hintText:'Username' ,
//                   prefixIcon:Image.asset(AppAssets.personIcon),),
//                 SizedBox(height: 10,),
//                 CustomTextField(hintText:'Password' ,
//                   prefixIcon: Image.asset(AppAssets.passwordIcon),
//                   suffixIcon:Image.asset(AppAssets.lockIcon) ,),
//                 SizedBox(height: 10,),
//                 CustomTextField(hintText:'Confirm Password' ,
//                   prefixIcon: Image.asset(AppAssets.passwordIcon),
//                   suffixIcon:Image.asset(AppAssets.lockIcon) ,
//                 ),
//                 SizedBox(height: 23,),
//                 CustomButton(text: 'Register', isActive: true,onTap: (){
//                   Navigator.pushReplacementNamed(context, AppRoutes.login);
//                 },),
//                 SizedBox(height: 41,),
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     Text('Already Have An Account? ',
//                       style: AppFonts.hintFont(context),),
//                     InkWell(onTap: (){
//                       Navigator.pushReplacementNamed(context, AppRoutes.login);
//                     },
//                       child:Text('   Login ',
//                       style: AppFonts.hintFont(context).copyWith(fontWeight: FontWeight.w800),
//                     ),
//                     ),
//                   ],
//                 )
//               ],
//             ),
//           )
//         ],
//       ),
//
//     );
//   }
// }
