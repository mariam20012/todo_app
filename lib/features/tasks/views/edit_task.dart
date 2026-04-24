import 'package:dartz/dartz.dart' as task;
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get_utils/src/extensions/internacionalization.dart';
import 'package:todo_app/core/utils/app_assets.dart';
import 'package:todo_app/core/utils/app_colors.dart';
import 'package:todo_app/core/widgets/custom_button.dart';
import 'package:todo_app/core/widgets/custom_general_button.dart';
import 'package:todo_app/core/widgets/custom_profile_header.dart';
import 'package:todo_app/core/widgets/custom_text_field.dart';
import 'package:todo_app/features/home/cubit/home_cubit.dart';
import '../../../core/routes/app_routes.dart';
import '../../../core/translation/translation_keys.dart';
import '../../home/data/models/task_model.dart';
import '../cubit/update_delete_task/ubdate_delete_task_states.dart';
import '../cubit/update_delete_task/update_delete_task_cubit.dart';

class EditTask extends StatefulWidget {
  final TaskModel task;

  const EditTask({super.key, required this.task});

  @override
  State<EditTask> createState() => _EditTaskState();
}

class _EditTaskState extends State<EditTask> {

  late TextEditingController titleController;
  late TextEditingController descController;

  @override
  void initState() {
    super.initState();
    titleController = TextEditingController(text: widget.task.title);
    descController = TextEditingController(text: widget.task.description);
  }

  @override
  void dispose() {
    titleController.dispose();
    descController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final double screenWidth = MediaQuery.of(context).size.width;
    final double screenHeight = MediaQuery.of(context).size.height;

    return BlocConsumer<UpdateDeleteTaskCubit, UpdateDeleteTaskStates>(
      listener: (context, state) {
        if (state is UpdateTaskSuccess || state is DeleteTaskSuccess) {
          HomeCubit.get(context).getHomeData();
          Navigator.pop(context,true);
        }
        if (state is UpdateTaskError) {
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(state.error)));
        }
      },
      builder: (context, state) {
        return Scaffold(
          backgroundColor: AppColors.scaffoldBg,
          appBar: AppBar(
            backgroundColor: AppColors.scaffoldBg,
            title:  Text(TranslationKeys.editeTask.tr),
            centerTitle: true,
            actions: [
              state is DeleteTaskLoading
                  ? const CircularProgressIndicator()
                  : CustomGeneralButton(
                text: TranslationKeys.delete.tr,
                onPressed: () {
                  UpdateDeleteTaskCubit.get(context).removeTask( taskId:widget.task.id! );
                },
                icon: Icons.delete_outline_rounded,
              ),
              SizedBox(width: screenWidth * 0.03),
            ],
          ),
          body: Padding(
            padding: EdgeInsets.only(
              top: screenHeight * 0.03,
              left: screenWidth * 0.05,
              right: screenWidth * 0.05,
            ),
            child: SingleChildScrollView(
              child: Column(
                children: [
                      CustomProfileHeader(
                    title: TranslationKeys.inProgress.tr,
                    subtitle: TranslationKeys.motivation.tr,
                    hasShadow: true,
                  ),
                  SizedBox(height: screenHeight * 0.03),
                  CustomTextField(
                    hintText: TranslationKeys.title.tr,
                    controller: titleController,
                  ),
                  SizedBox(height: screenHeight * 0.03),
                  CustomTextField(
                    hintText: TranslationKeys.description.tr,
                    maxLines: 6,
                    controller: descController,
                  ),
                  SizedBox(height: screenHeight * 0.03),
                  SizedBox(height: screenHeight * 0.1),

                  state is UpdateTaskLoading
                      ? const CircularProgressIndicator()
                      : CustomButton(
                    text: TranslationKeys.update.tr,
                    isActive: true,
                    onTap: () {
                      UpdateDeleteTaskCubit.get(context).updateExistingTask(
                        taskId: widget.task.id!,
                        title: titleController.text,
                        description: descController.text,
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}



// class EditTask extends StatelessWidget {
//   const EditTask({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     final double screenWidth = MediaQuery.of(context).size.width;
//     final double screenHeight = MediaQuery.of(context).size.height;
//     return Scaffold(
//       backgroundColor: AppColors.scaffoldBg,
//       appBar: AppBar(
//         backgroundColor: AppColors.scaffoldBg,
//         title: Text('Edit Task'),
//         centerTitle: true,
//         actions: [
//           CustomGeneralButton(text:'Delete', onPressed:() {
//             UpdateDeleteTaskCubit.get(context).removeTask(taskId:task.id.toString());
//           },icon:Icons.delete_outline_rounded ,),
//           SizedBox(width: screenWidth*0.03,),
//         ],
//       ),
//       body: Padding(
//         padding: EdgeInsets.only(top: screenHeight*0.03,
//           left: screenWidth*0.05,
//           right:screenWidth*0.05, ),
//         child: Column(
//           children: [
//             CustomProfileHeader(title: 'In Progress',
//                 subtitle: "Believe you can, and you're halfway there.",
//             onImageTap: (){
//               Navigator.pushReplacementNamed(context, AppRoutes.profile);
//             },
//             hasShadow: true,),
//             SizedBox(height: screenHeight*0.03,),
//             CustomTextField(hintText: 'Grocery Shopping App'),
//             SizedBox(height: screenHeight*0.03,),
//             CustomTextField(hintText: "\nGo for grocery to buy some products.Go for grocery to buy some products.Go for grocery to buy some products.Go for grocery to buy some products.",
//               maxLines: 6,),
//             SizedBox(height: screenHeight*0.03,),
//             CustomTextField(hintText: '30 June, 2022    10:00 pm',
//               prefixIcon: SizedBox(
//                 width:screenWidth*0.05,
//                 child: Center(
//                     child: Image.asset(AppAssets.calendarIcon,
//                       width: screenWidth*0.06,fit:BoxFit.contain,)
//                 ),
//               ),
//             ),
//             SizedBox(height: screenHeight*0.25,),
//             CustomButton(text: 'Mark as Done', isActive: true,onTap: (){
//               Navigator.pushNamed(context, AppRoutes.doneTask);
//             },),
//             SizedBox(height: screenHeight*0.03,),
//             CustomButton(text: 'Update', isActive: false,onTap: (){
//               Navigator.pushReplacementNamed(context, AppRoutes.home);
//             },),
//
//           ],
//
//         ),
//       ),
//     );
//   }
// }
