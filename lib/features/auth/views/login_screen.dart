import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get_utils/src/extensions/internacionalization.dart';
import 'package:todo_app/core/network/api_helper.dart';
import 'package:todo_app/core/translation/translation_keys.dart';
import 'package:todo_app/core/widgets/custom_button.dart';
import 'package:todo_app/core/widgets/custom_text_field.dart';
import 'package:todo_app/features/auth/data/models/user_model.dart';
import '../../../core/routes/app_routes.dart';
import '../../../core/utils/app_assets.dart';
import '../../../core/utils/app_colors.dart';
import '../../../core/utils/app_fonts.dart';
import '../cubits/login/login_cubit.dart';
import '../cubits/login/login_states.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final double screenWidth = MediaQuery.of(context).size.width;
    final double screenHeight = MediaQuery.of(context).size.height;

    return BlocConsumer<LoginCubit, LoginState>(
      listener: (context, state) {
        if (state is LoginSuccess) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text("Welcome back ${state.userModel.username}"), backgroundColor: AppColors.primary),
          );
          Navigator.pushReplacementNamed(context, AppRoutes.home);
        } else if (state is LoginError) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(state.error), backgroundColor: Colors.red),
          );
        }
      },
      builder: (context, state) {
        var cubit = LoginCubit.get(context);
        return Scaffold(
          backgroundColor: AppColors.scaffoldBg,
          body: Form(
            key: cubit.formKey, // استخدام الـ Key من الكيوبت
            child: SingleChildScrollView(
              child: Column(
                children: [
                  Container(
                    width: screenWidth,
                    height: screenHeight * 0.35,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.only(
                            bottomLeft: Radius.circular(screenWidth * 0.08),
                            bottomRight: Radius.circular(screenWidth * 0.08))),
                    child: Image.asset(AppAssets.profile, fit: BoxFit.contain),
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
                          prefixIcon: Image.asset(AppAssets.passwordIcon),
                          suffixIcon: IconButton(
                            onPressed: () => cubit.changePasswordVisibility(),
                            icon: Icon(cubit.passwordSecure ? Icons.visibility_off : Icons.visibility),
                          ),
                        ),
                        const SizedBox(height: 23),
                        state is LoginLoading
                            ? const CircularProgressIndicator()
                            : CustomButton(
                          text: TranslationKeys.login.tr,
                          isActive: true,
                          onTap: () => cubit.login(),
                        ),
                        const SizedBox(height: 41),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(TranslationKeys.doNotHaveAccount.tr, style: AppFonts.hintFont(context)),
                            InkWell(
                              onTap: () => Navigator.pushReplacementNamed(context, AppRoutes.register),
                              child: Text(TranslationKeys.register.tr,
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




// class LoginScreen extends StatefulWidget {
//   const LoginScreen({super.key});
//
//   @override
//   State<LoginScreen> createState() => _LoginScreenState();
// }
//
// class _LoginScreenState extends State<LoginScreen> {
//   final _formKey = GlobalKey<FormState>();
//   final _userController = TextEditingController();
//   final _passController = TextEditingController();
//   bool _isLoading = false;
//
//   void _login() async{
//     if(_formKey.currentState!.validate()){
//       setState(() => _isLoading = true);
//       final result = await APIHelper.login(username: _userController.text, password: _passController.text);
//       setState(() => _isLoading= false);
//       result.fold(
//           (error) => _showErrorSnackBar(error),
//           (userModel){
//             _showSuccessSnackBar("welcome back ${userModel.username}");
//             Navigator.pushReplacementNamed(context, AppRoutes.home);
//           },
//       );
//     }
//   }
//   void _showSuccessSnackBar(String message){
//     ScaffoldMessenger.of(context).showSnackBar(SnackBar(content : Text(message),backgroundColor: AppColors.primary),);
//   }
//   void _showErrorSnackBar(String message){
//     ScaffoldMessenger.of(context).showSnackBar(SnackBar(content : Text(message),backgroundColor: Colors.red),);
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final double screenWidth = MediaQuery.of(context).size.width;
//     final double screenHeight = MediaQuery.of(context).size.height;
//     return Scaffold(
//       backgroundColor: AppColors.scaffoldBg,
//       body: Form(
//         key: _formKey,
//       child :Column(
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
//                 ),
//
//                 SizedBox(height: 23,),
//                 Padding(
//                   padding: EdgeInsets.symmetric(horizontal: screenWidth*0.06),
//                   child: Column(
//                   children: [
//                 CustomTextField(hintText:'Username' ,
//                   prefixIcon:Image.asset(AppAssets.personIcon),),
//                 SizedBox(height: 10,),
//                 CustomTextField(hintText:'Password' ,
//                   prefixIcon: Image.asset(AppAssets.passwordIcon),
//                   suffixIcon:Image.asset(AppAssets.lockIcon) ,),
//
//                 SizedBox(height: 23,),
//                 CustomButton(text: 'Login', isActive: true,onTap: (){
//                   Navigator.pushReplacementNamed(context, AppRoutes.home);
//                 },),
//                 SizedBox(height: 41,),
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     Text('Don’t Have An Account? ',
//                       style: AppFonts.hintFont(context),),
//                     InkWell(onTap: (){
//                       Navigator.pushReplacementNamed(context, AppRoutes.register);
//                     },
//                       child: Text('     Register ',
//                       style: AppFonts.hintFont(context).copyWith(fontWeight: FontWeight.w800),
//                     ),
//                 ),
//                   ],
//                 )
//               ],
//             ),
//           )
//         ],
//       ),
//       ),
//
//     );
//   }
// }