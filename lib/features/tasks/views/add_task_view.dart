import 'package:flutter/material.dart';
import 'package:get/get_utils/src/extensions/internacionalization.dart';
import 'package:todo_app/core/utils/app_assets.dart';
import 'package:todo_app/core/utils/app_colors.dart';
import 'package:todo_app/core/utils/app_fonts.dart';
import 'package:todo_app/core/widgets/custom_button.dart';
import 'package:todo_app/core/widgets/custom_text_field.dart';
import '../../../core/routes/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo_app/core/utils/app_assets.dart';
import 'package:todo_app/core/utils/app_colors.dart';
import 'package:todo_app/core/utils/app_fonts.dart';
import 'package:todo_app/core/widgets/custom_button.dart';
import 'package:todo_app/core/widgets/custom_text_field.dart';
import '../../../core/translation/translation_keys.dart';
import '../cubit/add_task/add_task_cubit.dart';
import '../cubit/add_task/add_task_states.dart';


class AddTaskScreen extends StatefulWidget {
  const AddTaskScreen({super.key});

  @override
  State<AddTaskScreen> createState() => _AddTaskScreenState();
}

class _AddTaskScreenState extends State<AddTaskScreen> {
  // 1. Controllers to capture text input
  final TextEditingController titleController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();

  @override
  void dispose() {
    // Clean up controllers when the screen is closed
    titleController.dispose();
    descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final double screenWidth = MediaQuery.of(context).size.width;
    final double screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: AppColors.scaffoldBg,
      appBar: AppBar(
        backgroundColor: AppColors.scaffoldBg,
        title: Text(TranslationKeys.addTask.tr, style: AppFonts.settingsFont(context)),
        centerTitle: true,
      ),
      // 2. BlocConsumer to handle UI updates and Navigation
      body: BlocConsumer<AddTaskCubit, AddTaskStates>(
        listener: (context, state) {
          if (state is AddTaskSuccess) {
            // Success: Show message and go back to Home
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.message), backgroundColor: Colors.green),
            );
            Navigator.pop(context);
          } else if (state is AddTaskError) {
            // Failure: Show error message
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.error), backgroundColor: Colors.red),
            );
          }
        },
        builder: (context, state) {
          return Padding(
            padding: EdgeInsets.symmetric(
              vertical: screenWidth * 0.1,
              horizontal: screenWidth * 0.06,
            ),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  // Image/Profile Placeholder
                  Center(
                    child: Container(
                      width: screenWidth * 0.5,
                      height: screenHeight * 0.2,
                      decoration: BoxDecoration(
                        color: Colors.grey[200],
                        borderRadius: BorderRadius.circular(screenWidth * 0.04),
                        image: DecorationImage(
                          image: AssetImage(AppAssets.profile),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: screenHeight * 0.03),

                  // Title Input
                  CustomTextField(
                    hintText: TranslationKeys.title.tr,
                    controller: titleController,
                  ),
                  SizedBox(height: screenHeight * 0.019),

                  // Description Input
                  CustomTextField(
                    hintText: TranslationKeys.description.tr,
                    controller: descriptionController,
                  ),
                  SizedBox(height: screenHeight * 0.05),

                  // 3. Dynamic Button: Shows Loader when waiting for API
                  state is AddTaskLoading
                      ? const CircularProgressIndicator(color: AppColors.primary)
                      : CustomButton(
                    text: TranslationKeys.addTask.tr,
                    isActive: true,
                    onTap: () {
                      if (titleController.text.isNotEmpty &&
                          descriptionController.text.isNotEmpty) {
                        // Trigger the Cubit to send data
                        AddTaskCubit.get(context).addNewTask(
                          title: titleController.text,
                          description: descriptionController.text,
                        );
                      } else {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Please fill all fields')),
                        );
                      }
                    },
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
// class AddTask extends StatelessWidget {
//   const AddTask({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     final double screenWidth = MediaQuery.of(context).size.width;
//     final double screenHeight = MediaQuery.of(context).size.height;
//     return Scaffold(
//       backgroundColor: AppColors.scaffoldBg,
//       appBar: AppBar(
//         backgroundColor: AppColors.scaffoldBg,
//         title: Text('Add Task',style: AppFonts.settingsFont(context),),
//         centerTitle: true,
//       ),
//       body: Padding(
//         padding:  EdgeInsets.symmetric(vertical :screenWidth*0.1,
//         horizontal: screenWidth*0.06,),
//         child: Column(
//           children: [
//             Center(
//               child: Container(
//                 width: screenWidth*0.5,
//                 height: screenHeight*0.2,
//                 //color: Colors.red,
//                 decoration: BoxDecoration(
//                     color: Colors.red,
//                   borderRadius: BorderRadius.circular(screenWidth*0.04),
//                   image: DecorationImage(image: AssetImage(AppAssets.profile,),
//                     fit:BoxFit.cover,)
//                 ),
//                 //child: Image.asset(AppAssets.profile,fit:BoxFit.contain,),
//               ),
//             ),
//             SizedBox(height: screenHeight*0.03,),
//             CustomTextField(hintText: 'Title'),
//             SizedBox(height: screenHeight*0.019,),
//             CustomTextField(hintText: 'Description'),
//             SizedBox(height: screenHeight*0.019,),
//             SizedBox(height: screenHeight*0.019,),
//             // CustomTextField(hintText: 'End Time',
//             //   prefixIcon: SizedBox(
//             //       width:screenWidth*0.05,
//             //       child: Center(
//             //           child: Image.asset(AppAssets.calendarIcon,
//             //           width: screenWidth*0.06,fit:BoxFit.contain,)
//             //       ),
//             //   ),
//             // ),
//             SizedBox(height: screenHeight*0.023,),
//             CustomButton(text: 'Add Task', isActive: true,onTap: (){
//               Navigator.pushReplacementNamed(context, AppRoutes.home);
//             },)
//           ],
//         ),
//       ),
//     );
//   }
// }
